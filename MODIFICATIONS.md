# Pacemaker and x0x-heart modification guide

The [current PCB](pacemaker.kicad_pcb) and [three-sheet schematic](pacemaker.pdf) implement the interface options below. They need no cuts or extra wires to the voice board. Sheet 1 shows R72 and the connections to the existing controls. Sheet 3 contains JP1, R73–R75 and D13. All added parts mount on the rear. The original panel grid and 14 voice-board cable headers remain in place.

I traced [Phil Mease's modifications](https://rabidelephant.com/blogs/general/x0x-heart-modifications) against the [annotated Open Music Labs schematic marked 10.8.13](https://cdn.shopify.com/s/files/1/1092/5480/files/p0x2_schem_MOD_1.png?v=1539789685). Check the populated board revision and cable polarity before assembly. These are proposed component values for a prototype. No audio measurements have been made.

**Part numbers are local to each board.** Pacemaker R46, R47, R61, R63, C20 and C21 belong to the Teensy interface. Changing them according to the voice-board instructions would alter the ADC or PWM circuitry.

## Pacemaker assembly choices

| Function | Fit for the modified version | Restore original behavior |
|---|---|---|
| Finer tune | R72, 100 kΩ | Replace R72 with a wire link or 0 Ω resistor. Never leave it open. |
| Longer filter envelope | R73, 499 kΩ, and JP1, 1×2 header on 2.54 mm centers. Leave the shunt off for long decay. | Install the JP1 shunt. If omitting both parts, bridge the JP1 pads. |
| VCF output compensation | R74, 180 kΩ, with the existing R30 and R34 unchanged | Leave R74 empty. |
| Experimental accent response | D13, 1N4148, and R75, 100 kΩ, for a separate listening test | Leave both empty as marked DNP in KiCad. |

R72–R75 use horizontal axial footprints with 10.16 mm lead spacing. D13 uses DO-35 with 7.62 mm spacing. For the first comparison, fit the stock configuration and change one option at a time with power off. Photograph or mark resistor positions before assembly because bodies cover some reference text.

### Tune

R72 sits between VR7 pad P$2 and TUNE1 pin 2, directly in series with core R118. With the pictured 100 kΩ R118, the nominal series resistance becomes 200 kΩ. Expect a narrower tuning span. Measure the knob endpoints and recalibrate before judging tracking. The direct CV_IN1 to J1 pin 5 pitch path remains intact.

### Filter envelope decay

R73 and JP1 are in parallel between VR1 **physical pad P$3** (net DP) and DECAY1 pin 3 (DH). The Eagle symbol calls this terminal 1. The core joins DECAY1 pins 1 and 2, so adding resistance to just one of those wires would give a different result.

With JP1 open, the 1 MΩ audio pot branch ranges from roughly 499 kΩ to 1.499 MΩ. The minimum also rises. Closing JP1 restores the short end. The core's U12C still bypasses the whole branch on accent. Test repeated accents at both ends of the pot travel. A 2 MΩ audio pot or two series 1 MΩ gangs is another option with JP1 closed, subject to shaft, pinout and body fit.

### Filter output level

R74 parallels R30 from RES1 pin 2 (RES_W) to U1 pin 3 (VCF_MIX). The resulting 99 kΩ and the existing R34 at 470 kΩ give a nominal wiper-to-other-input weighting of 4.75 to 1, up from 2.14 to 1, ignoring source impedances. The article also describes a board with two 100 kΩ parts. That is a different mix. Compare VCF_OUT1 level and clipping through a resonance sweep with and without R74. The modification does not directly compensate the core's internal VCA path.

### Accent response

ACCENT1 pin 2 (AW) feeds D13 anode, then D13 cathode **band at square pad 1**, then R75 to RES2 pin 3 (RA). This parallels the entire D24/R46 branch. The second diode adds its own forward characteristic. The effect depends on signal level and the diode fitted on the core. Start with both parts omitted. If tested, check the accent envelope, retriggering, resonance peaks and output headroom. This is an experimental approximation of reducing R46.

## Possible later work on the populated x0x-heart

The references below are **voice-board references only**. None of these edits is included in the interface PCB. Record starting values and calibration before changing anything.

| Goal | Voice-board work and tradeoffs |
|---|---|
| Cutoff range | Check TM3 offset first. Reducing R47 from 10 kΩ changes the endpoint. CUTOFF pin 3 exposes only the pot side. Check the low cutoff and envelope sweep together. |
| Tune sensitivity | Increasing R118 is redundant with Pacemaker R72. Use one change at a time. |
| Longer filter envelope including accented notes | C62, R138 and R139 also affect timing when the pot is bypassed. The author reported missed accent retriggers with added capacitance. Try JP1 first. |
| VCA tail | Test longer sequencer gates first. R123 is shown as 1.5 MΩ already. Check the actual board before attempting a higher resistance or a variable replacement. |
| Lower minimum envelope modulation | The article settled on 3.3 kΩ for R61 in place of 10 kΩ. A short gives more extreme behavior. The R61/R47 return node is internal and must not be assumed to be ground. |
| Greater envelope depth | The example changes R63 from 220 kΩ to 82 kΩ. Check available headroom and interaction with the cutoff control. |
| Stronger resonance | A switchable 27 kΩ in parallel with 10 kΩ R97 gives about 7.3 kΩ. Both terminals are inside the filter feedback path. Check maximum output at low monitor gain. |
| Greater accent resonance | Reducing R46 changes the original path after D24. Leave Pacemaker D13/R75 empty if making this change. |
| Bass extension | C20 and C21 are internal 10 nF coupling capacitors. The proposed 100 nF values change the low-frequency response. Check switching transients if making this selectable. |

## Placement, routing and noise

The comparison uses the [previous connected study](routing/candidate/pacemaker.kicad_pcb) and the current root board. Both have two copper layers. Rear component locations were optimized for pad distances with extra weight on high-impedance nodes, bypass parts and driver resistors. U8 and the ADC filters occupy the analog side of the Teensy. U9, U5 and J3 group the PWM lines toward the right edge in front view. J1 is near the pitch socket. U6 moved to the left edge near power entry.

| Geometry | Previous study | Current |
|---|---:|---:|
| Total track length | 6,042 mm | 3,942 mm |
| Through vias | 59 | 8 |
| Pitch net including pulldown | 100.0 mm | 10.8 mm |
| ADC capacitor signal pad to Teensy input, straight line | 20.3–60.7 mm | 4.0–5.1 mm |
| ADC nets including branches | 33.7–129.7 mm | 14.6–15.7 mm |
| High-impedance SENSE nets including branches | 114.7–149.4 mm | 30.4–59.7 mm |
| U9 outputs to R60/R61/R62/R63 | 44.9 / 35.6 / 30.8 / 50.8 mm | 3.3 / 3.0 / 3.6 / 12.2 mm |
| PWM crossings over ADC, sense or pitch | 37 | 0 |
| PWM including U5 crossings over selected audio nets | 25 | 0 |
| Longest individual parallel PWM and ADC/sense/pitch segment overlap within 2 mm | 27.78 mm | 0.79 mm |

Run `scripts/measure_routing.py` with KiCad's Python, optionally passing a board path. The script counts strict opposite-layer centerline intersections and screens individual parallel segments in projection. It excludes endpoint touches, vias, pads, cable runs and shared return impedance. The [current measurements](validation/routing.json) are layout evidence only.

**Remaining tradeoffs.** The VCA output trace after R27 grew from 71.5 to 155.0 mm and the VCF output after R24 grew from 62.8 to 83.7 mm. These are buffered outputs. Check both with representative cables. The longest 3.3 V PWM net is 78.5 mm including its pulldown. U9 to R63 is still longer than the other three driver paths. Both ground fills are interrupted by traces and cutouts. Explicit ground traces connect the returns. U4 pin 7 and U5 pins 7, 12 and 13 use solid connections where thermal spokes were incomplete.

### Prototype checks before release

1. Confirm J0 pin 1 and rear cable orientation, switch contact maps, USB access, bracket, mounting holes and U6 heatsink fit. The heatsink space is provisional. Verify temperature at the intended supply and load. Follow the [power and USB notes](README.txt).
2. Check ADC readings with steady low-impedance CV sources while changing one PWM channel at a time and then all four together. Compare constant endpoints with mid-duty switching. Observe the 3.3 V and 5 V supplies at U8 and U9 and check settling at U7.
3. Hold pitch fixed. Measure pitch drift and record VCF and VCA spectra with carrier activity off and on, including with USB attached after isolating VUSB. Look for carrier leakage, sidebands, beating and audible noise. Repeat with the final harness and enclosure.
4. Try the modifications independently. Compare decay and accent retriggering, tuning span, resonance level and headroom. Firmware is still needed to exercise the controller. No electrical rule check verifies these behaviors.
