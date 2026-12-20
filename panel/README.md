# Pacemaker wood panel

[Full-size SVG](pacemaker.svg) · [Scrap fit test](fit-test.svg) · [Assembly preview](preview.png)

<img src="preview.png" width="340" alt="Pacemaker with black knobs, blue CV, red gate and black audio jacks">

## Laser setup

Use millimeters at 100%. The outline measures **101.6 × 179.3332 mm** on the cut centerline, based on the four-column Serge sequencer in `../synth_panels`. The coupon measures 64 × 22 mm. Both files use the same two Inkscape layers.

1. Engrave **raster** as filled artwork. Klavika Light is converted to paths. The smaller labels have a 0.005 inch stroke for engraving. All the scale marks, rings and lettering belong to this pass.
2. Vector cut **cut** only. These are black 0.001 inch hairlines. Cut the interior openings first and the perimeter last. Both layers use black, so select by layer. If your importer flattens layers, export each visible layer separately from Inkscape using the full page bounds to preserve registration.

Use the coupon on scrap of the same thickness first. No kerf compensation has been applied. Check both pot types with washers, nuts and knobs installed, toggle travel, jack flats and rail screws. The preview illustrates the layout with approximate hardware sizes. Check the actual stack height, switch lugs and jack nuts against the PCB before soldering.

## Front view

The pot scales follow `../synth_panels/template.svg`. Tune uses the centered pattern. The other seven scales increase clockwise.

The PCB sits centered, its top edge 17.2766 mm below the panel top. The first control is at (12.7, 26.1666) mm from the upper left. Both pitches are 25.4 mm. The pulse trace leaves the rear Teensy position solid.

| Opening | Count | Nominal cut in mm |
|---|---:|---|
| Pot | 8 | Ø7.2 for M7 |
| Toggle | 4 | Ø6.5 for 1/4 inch bushings |
| Cinch banana | 11 | Ø8.33 with 6.35 across flats |
| Rail | 4 | Ø2.603 at x = 12.7 and 88.9, y = 3.9296 from either end |

The VCA OUT flats are horizontal. All other flats are vertical. The PCB has larger clearance openings. The four corner holes mount to rails independently of the PCB.

Wire and orient the toggles to match these legends. Check continuity before powering up, especially the MN24 center contacts. See the [BOM wiring notes](../bom/README.md).

| From left | Up | Middle | Down |
|---|---|---|---|
| S1 waveform | Saw | Both | Square |
| S2 filter source | VCO | Both | VCF IN |
| S3 accent | EXT CV from Accent CV | — | OFF |
| S4 decay | EXT CV from Decay CV | — | OFF |

S2 selects the audio feeding the filter. VCO uses the waveform selected by S1. BOTH mixes it with the black VCF IN jack. VCF IN uses only that jack, so patch an external audio source there to hear it.

On S3 and S4, OFF disables external CV only. Both knobs stay in the analog circuit in either position. Use OFF for playing without external modulation. This disconnects the corresponding blue jack and selects the internal +5 V reference (FULL in the schematic). With the intended firmware this gives 100% PWM duty before the gate logic. It leaves the knob setting in effect. The red Accent gate still determines which notes are accented.

EXT CV selects the blue jack directly above the switch. An empty jack reads 0 V.
