#!/usr/bin/env python3
"""Independently compare every PCB pad with the exported schematic netlist."""
import json
import argparse
import math
from pathlib import Path
import sys
import xml.etree.ElementTree as ET
from kicad_sexp import parse, child, children, value

root=Path(__file__).resolve().parents[1]
cli=argparse.ArgumentParser()
cli.add_argument('netlist')
cli.add_argument('--routing',action='store_true',help='Allow routing and validate the two GND pours')
args=cli.parse_args()
schematic=ET.parse(args.netlist).getroot()
board=parse((root/'pacemaker.kicad_pcb').read_text())
expected={}
for net in schematic.findall('nets/net'):
    name=net.get('name')
    if name.startswith('unconnected-'):name=name.replace('/','{slash}')
    for p in net.findall('node'):expected[(p.get('ref'),p.get('pin'))]=name
dnp={c.get('ref') for c in schematic.findall('components/comp') if c.find("property[@name='dnp']") is not None}
actual={}; refs=set();errors=[];paths=[]; banana_cutouts=0
bananas={c.get('ref') for c in schematic.findall('components/comp') if c.find('libsource').get('part')=='Banana'}
panel={p['reference']:p for p in json.loads((root/'validation/placement.json').read_text())['panel']}
if len(panel)!=23 or len({(p['row'],p['column']) for p in panel.values()})!=23:
    errors.append('Expected 23 distinct panel positions')
for ref,p in panel.items():
    if not (1<=p['row']<=6 and 1<=p['column']<=4):errors.append('Panel position outside 4x6 grid '+ref)
    if abs(p['x_mm']-(12.7+(p['column']-1)*25.4))>1e-5 or abs(p['y_mm']-(8.89+(p['row']-1)*25.4))>1e-5:
        errors.append('Panel position is not on the one-inch square grid '+ref)
for fp in children(board,'footprint'):
    props={value(p[1]):value(p[2]) for p in children(fp,'property')}
    ref=props['Reference'];refs.add(ref)
    if ('dnp' in (child(fp,'attr') or [])) != (ref in dnp):
        errors.append('DNP mismatch '+ref)
    paths.append(value(child(fp,'path')[1]))
    side=value(child(fp,'layer')[1])
    expected_side='F.Cu' if ref in panel or ref in ('J20','J22','J23') else 'B.Cu'
    if side!=expected_side:errors.append('Wrong board side '+ref)
    if ref in panel:
        at=child(fp,'at');x,y=map(float,at[1:3])
        if ref.startswith('VR'):
            angle=math.radians(float(at[3]) if len(at)>3 else 0)
            x+=2.5*math.cos(angle)-7.5*math.sin(angle)
            y-=2.5*math.sin(angle)+7.5*math.cos(angle)
        if abs(x-50-panel[ref]['x_mm'])>1e-5 or abs(y-40-panel[ref]['y_mm'])>1e-5:
            errors.append('Panel control center is off grid '+ref)
    if ref in bananas:
        edges=[e for e in children(fp,'fp_arc')+children(fp,'fp_line')
               if value(child(e,'layer')[1])=='Edge.Cuts']
        if len(edges)!=4:errors.append('Missing banana body clearance '+ref)
        else:banana_cutouts+=1
        x,y=map(float,child(fp,'at')[1:3])
        if abs(x-50-panel[ref]['x_mm'])>1e-5 or abs(y-40-panel[ref]['y_mm'])>1e-5:
            errors.append('Banana body opening is off the panel grid '+ref)
    for pad in children(fp,'pad'):
        number=value(pad[1]);n=child(pad,'net')
        if number and n:actual[(ref,number)]=value(n[-1])
if refs!={p.get('ref') for p in schematic.findall('components/comp')}:errors.append('Component inventory mismatch')
if len(paths)!=len(set(paths)):errors.append('Duplicate schematic instance paths')
for pin in set(expected)|set(actual):
    if expected.get(pin)!=actual.get(pin):errors.append({'pad':pin,'expected':expected.get(pin),'actual':actual.get(pin)})
routing_counts={typ:len(children(board,typ)) for typ in ('segment','arc','via','zone')}
if args.routing:
    zones=children(board,'zone')
    if len(zones)!=2 or {value(child(z,'layer')[1]) for z in zones}!={'F.Cu','B.Cu'}:
        errors.append('Expected one ground pour on each copper layer')
    for z in zones:
        if value(child(z,'net')[-1])!='GND':errors.append('Unexpected zone net')
        if not children(z,'filled_polygon'):errors.append('Ground pour is not filled')
    for typ in ('segment','arc'):
        if any(value(child(t,'layer')[1]) not in ('F.Cu','B.Cu') for t in children(board,typ)):
            errors.append('Routing outside the two copper layers')
else:
    for typ,count in routing_counts.items():
        if count:errors.append('Unexpected routing object '+typ)
uuids=[]
def collect(node):
    for x in node:
        if isinstance(x,list):
            if x[0]=='uuid':uuids.append(value(x[1]))
            else:collect(x)
collect(board)
if len(uuids)!=len(set(uuids)):errors.append('Duplicate board UUIDs')
report={'status':'FAIL' if errors else 'PASS','components':len(refs),'pads_checked':len(expected),
        'banana_clearance_cutouts':banana_cutouts,
        'panel_centers_checked':len(panel),'panel_grid_mm':[25.4,25.4],
        'schematic_paths_unique':len(paths)==len(set(paths)),'unrouted':not args.routing,'routing_objects':routing_counts,'errors':errors}
print(json.dumps(report,indent=2));sys.exit(bool(errors))
