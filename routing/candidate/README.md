# Two-layer routing review

[pacemaker.kicad_pcb](pacemaker.kicad_pcb) is a fully connected layout study based on 466e12b. It predates the interface modifications and revised layout. Use the project files from commit 466e12b for this board only. The current project has different connectivity and library footprints. See [the active revision](../../MODIFICATIONS.md).

## What passed

KiCad 10.0.8 ERC passed in the source project. All 133 footprint positions, orientations and sides match the source board. The repository verifier matched 387 pads, 23 panel centers and 11 cutouts. The candidate has 1,095 segments, 59 through vias (0.8/0.4 mm), two filled ground zones and about 6.04 m of traces. Widths are 0.25, 0.5 and 0.8 mm.

[Native DRC](drc.json) found zero unconnected items, zero parity issues and zero errors. The 63 warnings are 52 silk overlaps and 11 silk over copper. To repeat from a copy of 466e12b with this candidate directory added with kicad-cli on PATH, use a temporary project copy.

```sh
work=$(mktemp -d)
cp -R *.kicad_sch pacemaker.kicad_pro pacemaker.kicad_sym sym-lib-table fp-lib-table pacemaker.pretty scripts validation routing/candidate/pacemaker.kicad_pcb "$work/"
(
  cd "$work" || exit 1
  kicad-cli sch export netlist --format kicadxml -o pm.net pacemaker.kicad_sch
  python3 scripts/verify_board.py pm.net --routing
  kicad-cli pcb drc --schematic-parity --all-track-errors --refill-zones --format json -o drc.json pacemaker.kicad_pcb
)
```

Freerouting CLI 2.6.0 used the existing DSN with each banana keepout scaled by 1.09 about its bounding-box center in the routing input only. The original keepouts produced 45 edge errors on the first attempt. Routing ground explicitly fixed disconnected pads left by pours alone. After session import, ten ground pads with incomplete thermals received solid zone connections on both layers. These are S2 P$3 and P$6, C22/C28/C29/C32 pin 1, R29 P$1, R47 pin 2 and R49/R66 pin 1. Expect more heat required for hand soldering there. The saved PCB includes these overrides.

## What to fix before fabrication

1. **Move the ADC filters and PWM resistors.** C21, C23, C25 and C27 signal pads are respectively 29, 20, 24 and 61 mm straight-line from U7 pads 16–19. ADC_DECAY alone has 130 mm of trace including branches. The four high-impedance SENSE nets each total 115–149 mm. Cluster each divider, clamps and filter at its U8 input. Put the ADC capacitors at U7. Move R60–R63 to U9 outputs, where the current trace lengths before the resistors are 45, 36, 31 and 51 mm.
2. **Separate PWM and analog routing.** Counting strict centerline crossings on opposite layers between PWM_* or U9 output nets and ADC_*, SENSE_* or PITCH_CV gives 37. Two involve pitch, one on each side of R61. This measures geometry only. Inspect parallel runs and ground return continuity too, then measure feedthrough and pitch stability with PWM active. The two pours are fragmented.
3. **Verify wiring and assembly.** S1 and S2 each need a middle position connecting P$2 to P$1 and P$5 to P$4 together. Check continuity in all three positions and map the wire lugs accordingly. Check rear header orientation, J0 polarity markings, bracket and heatsink clearance before cleaning silk. The J0 markings themselves have overlap warnings. Firmware and bench tests are still outstanding.

## Rabid Elephant modifications

Compared the [article](https://rabidelephant.com/blogs/general/x0x-heart-modifications) and its [annotated voice schematic dated 10.8.13](https://cdn.shopify.com/s/files/1/1092/5480/files/p0x2_schem_MOD_1.png?v=1539789685) with the exported Pacemaker netlist. Verify the actual core revision and cable numbering first. References in the two designs overlap. In particular Pacemaker C20/C21 are ADC filters and R61/R63 are PWM resistors.

| Change | Location and circuit |
|---|---|
| Finer tune | Interface. Insert resistance between VR7 P$2 and TUNE1 pin 2. It adds to the core's 100 kΩ R118. A 100 kΩ trial gives 200 kΩ total. Recalibrate. Leave the pitch CV path alone. |
| Longer filter envelope | Interface. Use a 2 MΩ audio VR1 or add a bypassable 500 kΩ between VR1 P$3 and DECAY1 pin 3. The core ties pins 1 and 2 and U12C bypasses the pot branch on accent. The added resistor raises the minimum when engaged. Verify pot fit. C62 and R138/R139 changes require core access and can affect accents. |
| VCF output level vs resonance | Interface. R30 from RES1 pin 2 and R34 from pin 1 feed U1 pin 3. Here they are 220 kΩ and 470 kΩ. Changing only R30 to 100 kΩ weights the wiper about 4.7 to 1 instead of 2.14 to 1 assuming stiff sources. The author's reported pair of 100 kΩ parts gives equal weighting. Audition socketed values at VCF_OUT1. This mixer does not directly change the internal VCA mix. |
| Cutoff offset and range | Core TM3 and R47. CUTOFF pin 3 exposes only one end of R47. |
| Envelope minimum and depth | Core R61 and R63. ENVMOD pins 3 and 2 expose one end each. The shared R47/R61 return is a filter node, not ground. |
| Longer VCA decay | Core R123. The drawing already shows 1.5 MΩ. Test longer gates first. |
| Resonance boost | Core R97 is inside the feedback path. RES1 does not expose both ends. |
| Accent resonance | Exact R46 change needs core access. An experimental interface alternative is a series diode and resistor from ACCENT1 pin 2 toward RES2 pin 3, diode anode at ACCENT1. This parallels the entire D24/R46 branch and has a different diode characteristic. Verify on the bench. |
| Bass boost | Core C20 and C21 are internal to the VCA signal path. Output EQ would be a different effect. |
