# Pacemaker • one interface board

Built against board revision `69321d32`. Choose one upload for [Mouser FORTE](https://www.mouser.com/bom/).

- **[Use ferrites from stock](mouser-one-board-no-ferrites.xlsx)** – 45 lines, 143 pieces. Supply FB1 and FB2 separately. Check replacement fit and ratings before assembly.
- **[Full Mouser order](mouser-one-board.xlsx)** or [CSV](mouser-one-board.csv) – 46 lines, 145 pieces including both ferrites.

Select the first row as headers, map Manufacturer Part Number and Quantity, and keep the build multiplier at one. Review packaging, stock, exact matches, surcharges and the cart total before checkout. Select single pieces or cut tape, without a custom reel.

[Cost sheet](costs-one-board.xlsx) gives placement references, distributor links and the four lines where buying extra saves money. The estimate is **$139.52 USD** with ferrites from stock or **$141.74 USD** for the full order, before shipping, tax, tariffs or knobs. This uses publicly listed prices sampled December 20, 2026, which may be cached. It is not a live cart quote. No order has been submitted.

## Banana jacks

| Color | Panel signals | Cinch part | Mouser number | Quantity |
|---|---|---|---|---:|
| Red | Gate, accent gate, slide gate | 108-0902-001 | [530-108-0902-1](https://www.mouser.com/c/?q=530-108-0902-1) | 3 |
| Blue | Pitch CV, envelope modulation CV, cutoff CV, accent CV, decay CV | 108-0910-001 | [530-108-0910-1](https://www.mouser.com/c/?q=530-108-0910-1) | 5 |
| Black | VCF in, VCF out, VCA out | 108-0903-001 | [530-108-0903-1](https://www.mouser.com/c/?q=530-108-0903-1) | 3 |

ACCENT_IN1 is the red gate input. ACCENT_CV1 is the blue modulation input.

## Quantity choices

| Item | Needed | Buy | Exact cost | Order cost |
|---|---:|---:|---:|---:|
| 100 Ω metal film | 8 | 10 | $0.80 | $0.42 |
| 1 nF C0G | 8 | 10 | $4.64 | $2.66 |
| 100 nF X7R | 9 | 10 | $2.61 | $1.23 |
| BAT41 | 8 | 10 | $4.16 | $2.31 |

All 16 installed 100 kΩ resistors and all five 150 kΩ resistors use 0.1% parts. All nine 100 nF ceramics are 50 V. All three 100 µF electrolytics are 35 V. C31 stays ceramic while C5–C7 remain polarized electrolytics. The 50 kΩ pots retain separate audio and linear tapers.

[parts.csv](parts.csv) records the unit-price tiers used. Only published breaks captured for the selected ordering codes are included. The single 470 kΩ resistor had limited tier data. Run `python3 scripts/build_bom.py` with openpyxl installed after updating prices. The script compares the required line total with each larger break and keeps the smaller quantity on a tie. It checks reference coverage against footprint-plan.json. Review values and physical fit again after design changes.

## Controls and knobs

| Controls | Order | Shaft |
|---|---|---|
| VR1 decay | 1 × Same Sky PTN091-V11115DA, 1 MΩ log | 15 mm aluminum D |
| VR2 volume, VR5 cutoff, VR6 envelope | 3 × TT P0915N-FC15AR50K, 50 kΩ audio | 15 mm metal D |
| VR3 resonance, VR4 accent, VR7 tune, VR8 resonance to accent | 4 × TT P0915N-FC15BR50K, 50 kΩ linear | 15 mm metal D |

Buy eight [Thonk 1900h clones, standard Black (D-Shaft)](https://www.thonk.co.uk/shop/1900h-d/) separately. The [pointer faces the round side](https://www.thonk.co.uk/wp-content/uploads/2014/08/1900h_D_Guide.jpg). The [TT drawing, page 8](https://www.ttelectronics.com/TTElectronics/media/ProductFiles/Datasheet/P09x.pdf#page=8) and [Same Sky drawing, page 4](https://www.sameskydevices.com/product/resource/ptn09x.pdf#page=4) show a 6 mm shaft with a 4.5 mm D and the same flat angle at full CCW. With the three terminals down as laid out, expect about **7 → 12 → 5** clockwise. Midpoint here means mechanical travel. Audio taper has a nonlinear electrical midpoint. Do not swap pins.

Dry-fit one of each pot type and a knob through the panel before soldering. The TT parts use a shorter shaft than the 20 mm reference model. VR1 matches the 2.5 mm pin pitch and 7.5 mm shaft offset, but Same Sky specifies rectangular support slots with an 11.5 mm outside span. The board has 2 mm round holes on 9.5 mm centers. Check the tabs, panel seating and available shaft engagement without forcing them.

## Assembly scope and checks

- Covers 134 populated board references. Includes R72, R73, R74 and JP1. A loose JP1 shunt is included for stock decay. Leave it off for long decay. Omit D13, R75, JP2, J24 and J25. J20, J22 and J23 are mounting points. See [modification notes](../MODIFICATIONS.md).
- Includes the Teensy 4.0 with fitted pins and two 14-position socket strips. The other DIP ICs are direct solder. See [power and USB precautions](../README.txt) before connecting external power and USB together.
- S1/S2 are wired panel toggles. [NKK MN24 contact table, page 5](https://www.nkkswitches.com/pdf/MN_ToggleSections_DP.pdf#page=5) gives center contacts 2–3 and 5–4. For the intended both-on center, wire PCB P$1 to switch lug 3 and P$3 to lug 1, with 2, 4, 5 and 6 straight through. Check continuity before power. The silver W contacts have a higher recommended minimum load than these signals. For gold contacts consider [C&K 7211SYZBE](https://www.mouser.com/c/?q=7211SYZBE) instead, after checking panel and contact layout. S3/S4 use gold MN12 contacts. Confirm break-before-make switching before connecting external CV.
- Includes 11 color-coded Cinch panel jacks. Verify nut and standoff clearance. C5–C7 and C30 have 2 mm lead spacing for 2.5 mm pads. Form the leads gently away from the seals. Check C18/C31 clearance since the selected parts are 3.2 mm thick against a nominal 2.5 mm footprint.
- U6 includes a provisional slide-on 16 °C/W sink. Allow for the 35 mm sink height. Its 21.84 mm width centered on U6 at 7.62 mm from the edge implies about 3.3 mm overhang. Check enclosure space, nearby parts, tab contact and operating temperature before use.
- Supply separately the populated x0x-heart, panel, standoffs, wire, mating harnesses, power cable and knobs. This list covers the board-side headers. Confirm the draft J0 footprint and cable polarity before assembly.
