#!/usr/bin/env python3
"""Build the one-board Mouser upload and costing sheet. Requires openpyxl."""
import csv
import json
from decimal import Decimal, ROUND_HALF_UP
from pathlib import Path
from urllib.parse import quote

from openpyxl import Workbook
from openpyxl.styles import Font, PatternFill
from openpyxl.utils import get_column_letter

ROOT = Path(__file__).resolve().parents[1]
BOM = ROOT / 'bom'
OMIT = {'J20', 'J22', 'J23', 'JP2', 'J24', 'J25', 'R75', 'D13'}


def order(need, tiers):
    # Only the first eligible quantity in a tier can minimize its line total.
    prices = {int(q): Decimal(p) for q, p in (t.split(':') for t in tiers.split())}
    if need < 1 or 1 not in prices or min(prices.values()) <= 0:
        raise ValueError(f'Invalid quantity or price schedule: {need}, {tiers}')

    def cost(q):
        unit = prices[max(t for t in prices if t <= q)]
        total = (unit * q).quantize(Decimal('0.01'), rounding=ROUND_HALF_UP)
        return total, q, unit

    exact = cost(need)
    best = min(cost(max(need, q)) for q in prices)
    return best[1], best[2], best[0], exact[0] - best[0]


def sheet(book, title, widths, headers):
    ws = book.active
    ws.title = title
    ws.append(headers)
    ws.freeze_panes = 'A2'
    for col, width in enumerate(widths, 1):
        ws.column_dimensions[get_column_letter(col)].width = width
        cell = ws.cell(1, col)
        cell.font = Font(bold=True, color='FFFFFF')
        cell.fill = PatternFill('solid', fgColor='165267')
    return ws


def main():
    plan = json.loads((ROOT / 'footprint-plan.json').read_text())
    with (BOM / 'parts.csv').open(newline='') as file:
        rows = list(csv.DictReader(file))
    refs = [ref for row in rows for ref in row['References'].split()]
    missing = set(refs) ^ (plan.keys() - OMIT)
    if missing or len(refs) != len(set(refs)):
        raise ValueError(f'Check missing, extra or duplicate designators: {missing}')
    if len(rows) != len({row['MPN'] for row in rows}):
        raise ValueError('Consolidate duplicate part numbers before pricing.')

    upload, review = Workbook(), Workbook()
    cart = sheet(upload, 'Mouser', [34, 16], ['Manufacturer Part Number', 'Quantity'])
    costs = sheet(review, 'One interface board', [28, 21, 39, 12, 10, 12, 13, 13, 64, 23],
                  ['MPN', 'Manufacturer', 'Description', 'Required', 'Order', 'Unit USD',
                   'Total USD', 'Saved USD', 'References', 'Mouser'])
    total = saved = Decimal(0)
    for row in rows:
        mpn, refs = row['MPN'], row['References']
        need = int(row['Needed'])
        if refs and len(refs.split()) != need:
            raise ValueError(f'Quantity mismatch for {mpn}')
        qty, unit, line, saving = order(need, row['USD tiers (quantity:unit)'])
        cart.append([mpn, qty])
        cart.cell(cart.max_row, 1).number_format = '@'
        costs.append([mpn, row['Manufacturer'], row['Part'], need, qty, unit, line, saving,
                      refs, 'Check availability'])
        link = costs.cell(costs.max_row, 10)
        link.hyperlink = 'https://www.mouser.com/c/?q=' + quote(mpn, safe='')
        link.style = 'Hyperlink'
        costs.cell(costs.max_row, 6).number_format = '$0.000'
        for col in (7, 8):
            costs.cell(costs.max_row, col).number_format = '$0.00'
        if saving:
            for cell in costs[costs.max_row]:
                cell.fill = PatternFill('solid', fgColor='D9F2E2')
            print(mpn, need, '->', qty, 'saving', saving)
        total += line
        saved += saving
    costs.auto_filter.ref = costs.dimensions
    costs.append(['Parts estimate', None, 'Excludes freight, tax, tariffs and knobs',
                  None, None, None, total, saved])
    for col in (7, 8):
        costs.cell(costs.max_row, col).number_format = '$0.00'
    upload.save(BOM / 'mouser-one-board.xlsx')
    review.save(BOM / 'costs-one-board.xlsx')
    with (BOM / 'mouser-one-board.csv').open('w', newline='') as file:
        csv.writer(file, lineterminator='\n').writerows(cart.values)
    # Keep the complete order available for builders without spare ferrites.
    for index in range(cart.max_row, 1, -1):
        if cart.cell(index, 1).value == '28C0236-0JW-10':
            cart.delete_rows(index)
    upload.save(BOM / 'mouser-one-board-no-ferrites.xlsx')
    print(f'{len(rows)} order lines, USD {total}, saved USD {saved}')


if __name__ == '__main__':
    main()
