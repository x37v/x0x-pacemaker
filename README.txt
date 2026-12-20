x0x-heart pacemaker — Teensy 4.0 / banana revision

See MODIFICATIONS.md for assembly options, the x0x-heart mod guide,
layout comparisons and the prototype noise test plan.

Open pacemaker.kicad_pro in KiCad, then pacemaker.kicad_sch.
Enter the "Teensy CV controller" sheet for the new ADC/PWM circuit.
pacemaker.pdf contains all three printable A3 sheets. All symbols are editable
and embedded; pacemaker.kicad_sym supplies the same project-local symbols.

Versioned fabrication export
  After the prototype checks in MODIFICATIONS.md, commit tracked changes
  and run this from the repository root with KiCad 10 installed.

    python3 scripts/export_fab.py

  The script checks DRC and schematic parity, then plots from a temporary
  snapshot of HEAD. It compares the plotted layers and drill locations
  before writing these files under fab/ for the same committed revision.

    pacemaker-<sha>.zip          Standard Gerber X2 and metric Excellon
    pacemaker-<sha>-pcbway.zip   PCBWay RS-274X, .gko outline and metric
                                Excellon with leading zeros suppressed
    pacemaker-<sha>-rear.svg     Shared rear silkscreen proof

  For PCBWay, upload only the -pcbway.zip file. Inspect the proof and
  the fabricator's layer preview before ordering. The rear top edge shows
  "Pacemaker altered by xnor" and the short Git ID above the repository
  URL. Use git show <sha> to locate the revision. Both ZIP comments hold
  the full ID.
  The editor and ordinary manual plots show UNSTAMPED. Uploading the native
  PCB directly bypasses the stamp. This export does not submit an order.

Git history:
  main         Original verified redraw, commit 6665b8e.
  teensy-4.0   This redesign, based on that baseline.
Repository: https://github.com/x37v/x0x-pacemaker

What changed:
- Replaced U2/LM339, U3/LM555 and their CV conversion network with U7/Teensy
  4.0, four buffered ADC inputs, and four 5 V hardware-PWM output channels.
- Removed 37 obsolete conversion parts; replaced 11 switched jacks with
  banana sockets. There are now 142 footprints including five DNP options.
- Four 100k/150k input dividers map nominal 0..5 V CV to 0..3 V. BAT41
  clamps limit excursions; MCP6004 buffers drive the Teensy's internal ADC.
  Each input has a 1 nF filter (~2.65 kHz) and a 100 ohm / 1 nF ADC network.
- 74AHCT125 converts the four 3.3 V PWM signals to 5 V. The x0x-heart's
  downstream digital switching inputs still require PWM; no DAC is needed.
- Pitch CV remains directly wired from CV_IN1 to J1 pin 5, with a new 1M
  pulldown to define the unplugged state. No pitch is sampled or generated.
  R72 narrows tuning and R73/JP1 extends decay. R74 adjusts the VCF output
  mix. D13/R75/JP2 provide an optional accent branch, normally unpopulated.
  J24 (power out) and J25 (GPIO 12/11/10/9, 3V3, GND) are optional
  rear headers. See MODIFICATIONS.md for pinouts and switch wiring.
  Waveform switches and downstream gate/slide/accent logic are retained. Jack normalization
  is replaced by resistors and two explicit source-selector switches.
- Supply labels are +V_IN / -V_IN: use either +/-12 V or +/-15 V DC.
  The same BOM serves both. C10/C12 are specified as 100 uF / 35 V.
- U6 remains a LINEAR L7805CV regulator for the noise-sensitive design.
  Input/output ceramic bypass capacitors were added. Fit a heatsink.

Banana panel interface:
  All eleven signal sockets are ordinary, unswitched, single-terminal 4 mm
  bananas. This includes VCF audio input and VCF/VCA audio outputs. Signal
  sockets have only pin 1: no grounded sleeve, ring or switched contact.
  Use insulated panel sockets. Modules need a common circuit 0 V through
  their power wiring or an existing system ground connection; banana patch
  cables carry no ground conductor. No separate ground banana is fitted.
  J0 is now MTA-156: pin 1 positive, pins 2/3 ground, pin 4 negative.

  Input                 Unpatched behavior / replacement for normalization
  Env mod / cutoff CV   ADC divider pulls input to 0 V (250k DC path).
  Accent / decay CV     S3 / S4 selects CV or FULL, independently.
  Gate                  R43, existing 100k pulldown: LOW.
  Accent gate / slide   R65 / R66, new 100k pulldowns: LOW.
  Pitch                 R67, new 1M pulldown: nominal 0 V.
  VCF audio input       Existing R19 + R20 gives a 200k DC path to ground.

  S3 = accent CV source; S4 = decay CV source. Use SPDT ON-ON,
  non-shorting (break-before-make) switches, with the following pin map:
    1 = CV: external banana signal
    2 = COM: selected signal to the existing 100k ADC input resistor
    3 = FULL: regulated +5 V
  Identify the physical common lug with the actual switch data sheet or
  a continuity meter before assigning a footprint or wiring the panel.
  The drawn switch position selects CV. FULL restores the original +5 V
  normalized behavior and disconnects the external socket. There is no
  automatic plug detection: select FULL manually when that default is wanted.
  In CV mode, an unpatched socket produces zero duty; negative CV clips low.
  FULL requests maximum raw PWM duty; existing downstream logic still applies.

  R68/R69 are 1M pulldowns on the external accent/decay sockets. They keep
  those socket nodes defined even when FULL disconnects them from the ADC.
  The socket load in CV mode is 1M || 250k = 200k; in FULL mode it is 1M.
  The selected CV-to-ADC voltage ratio remains 0.6 with a low-impedance source.
  Neither stable switch position connects +5 V to the external socket.
  The specified break-before-make action also avoids briefly tying a patched
  source to +5 V while moving the switch.

  R67 adds a 1M shunt load to external pitch CV, in addition to the x0x-heart
  input load. A source with appreciable output resistance can therefore
  suffer additional pitch error. Calibrate with the intended source and
  patch loading, or add a high-input-impedance pitch buffer in a later
  revision if required. At 0 V the voice may be below its useful pitch range;
  the pulldown prevents an undefined input, not a guaranteed audible note.
  Nominal CV ranges remain as documented below; banana connectors do not
  make the four modulation ADC channels measure bipolar voltages.

Supply and range:
  J0 pins: 1 = +V_RAW, 2/3 = GND, 4 = -V_RAW.
  FB1/FB2 feed the filtered +V_IN/-V_IN rails.
  Changing between +/-12 V and +/-15 V does not change the intended CV
  range, logic levels, analog gains or frequency responses. It changes
  TL072 clipping headroom and regulator dissipation. There is no range switch.
  These are bipolar supplies with a common 0 V; do not connect 24/30 V
  across a rail and GND.

  Budget about 150–200 mA at +5 V for the Teensy, x0x-heart and logic;
  this is a planning estimate, not a measured maximum. No USB-host devices
  or extra loads are included. At 200 mA, U6 dissipates about 2 W from
  +15 V or 1.4 W from +12 V, plus quiescent loss. A <=20 C/W heatsink is
  a starting point at 50 C ambient and this load, assuming about 1 C/W
  mounting interface and 5 C/W junction-to-case. Verify temperature in the
  actual enclosure, with supply tolerance and measured worst-case current.

  Cut the Teensy VUSB-to-VIN link before connecting USB and external power
  together. Supply U7 VIN from the regulated +5 V rail. USB is then for
  data/programming; the assembly requires its external bipolar supply.
  Do not feed +/-12 V or +/-15 V into the Teensy, logic or ADC pins.

Pin map (GPIO numbers used by firmware):
  Function    ADC pin       PWM pin     Destination after 5 V buffer
  Env mod     14 / A0       2           J3 pin 3
  Cutoff      15 / A1       3           J3 pin 2
  Accent      16 / A2       4           U5 pin 4
  Decay       17 / A3       5           U5 pin 2

  U7 symbol PIN NUMBERS are physical header positions, not GPIO IDs:
  with USB at top, left side top-to-bottom is 1..14, right side
  bottom-to-top is 15..28. GPIO 14/15/16/17 are pads 16/17/18/19;
  GPIO 2/3/4/5 are pads 4/5/6/7; VIN=28, 3V3=26, GND=1 and 27.
  Underside pads are unused and not modeled. The project-local footprint matches this numbering; do not assume another Teensy footprint
  uses it. The mapping follows PJRC's Teensy 4.0 reference card.

Firmware requirements (firmware is not included in this schematic revision):
- Read A0..A3 at a fixed, suitably fast control rate; 8 kHz/channel is a
  starting point. Select ADC acquisition/averaging for settling and noise.
- Start with 100 kHz hardware PWM, using analogWriteFrequency on GPIO
  2, 3, 4 and 5. Pins 2/3 share a timer frequency, but have independent
  duties. The other two outputs use different timer submodules. Arrange
  synchronized carriers if beating or coupling is measurable.
- Start with 10-bit PWM resolution; a higher requested resolution does
  not necessarily increase the timer's physical resolution at 100 kHz.
- Map the original documented 0.5..4.5 V CV window to 0..100% duty,
  clipping outside it; ADC-pin equivalents are nominally 0.3..2.7 V.
  Increasing input means increasing HIGH duty before U5 logic. This is
  an endpoint target, not an exact reproduction of the 555's curved ramp.
  Measure ADC reference and calibrate offsets/gain on each assembled board.
- Use constant LOW/HIGH at endpoints to avoid narrow unwanted PWM pulses.
  Initialize all four outputs and handle reset/recovery deliberately.
  Pulldowns hold raw PWM LOW during reset; this does not mute the retained
  audio path or override the downstream accent/decay logic.
- Unpatched env/cutoff inputs read 0 V. Accent/decay read +5 V in FULL
  mode, or 0 V in CV mode with no patch. The switches are entirely analog;
  firmware reads the selected input normally. Pitch is not sampled or generated.

Mechanical layout brief and placement assumptions:
- Through-hole components are preferred. Use axial resistors and diodes,
  leaded capacitors and ferrite beads, DIP ICs (with socket clearance),
  and through-hole connectors where suitable parts are available.
  Mount Teensy as an assembled module on through-hole headers/sockets.
  Allow for the larger footprints during the panel/PCB placement study.
  Input clamps D5..D12 now use leaded BAT41 (DO-35, cathode band = pin 1).
- New panel, with four columns and six rows on a 1 inch by 1 inch
  (25.4 x 25.4 mm) center grid. This applies to pot shafts, toggle centers
  and banana body openings; support components occupy the spaces between.
  The 23 controls occupy 23 of the 24 positions. The vacant bottom-row,
  third-column position leaves room for the Teensy on the rear.
  Centers are 12.7 mm from the board's left edge and 8.89 mm from the top
  for column 1 / row 1. Panel margin and drilling details remain to be set.
  Front-view control order, left to right:
    Row 1: Cutoff | Resonance | Res>Acc | Volume
    Row 2: Env mod | Decay | Accent | Tune
    Row 3: Cutoff CV | Env CV | Accent CV | Decay CV
    Row 4: Waveform | VCF source | Accent CV / Full | Decay CV / Full
    Row 5: V/Oct | Gate | Accent | Slide
    Row 6: VCF in | VCF out | vacant | VCA out
  S1 (Waveform) selects saw, both waveforms, or square. S2 (VCF source)
  selects the internal oscillator, both sources, or external VCF input.
  These describe the intended modes; physical toggle direction still
  requires the final switch contact/wiring check.
  VR3 (RES1) is Resonance, controlling filter feedback. VR8 (RES2) is
  Res>Acc, controlling how much accent affects cutoff (see section 3
  of the x0x-heart manual). Original Pacemaker pot wiring is retained:
  https://www.openmusiclabs.com/wiki/x0x-heart/attachments/x0xheartmanual.pdf
  Functional labels also appear on the PCB's Dwgs.User layer.
  Preferred control families: Prism Random Voltage Generator BOM at
  https://www.mouser.com/en/Tools/Project/Share?AccessId=92d6719f9b
- Target board height is approximately 5.7 inches (144.8 mm).
  Only pots, switches and banana jack footprints face the panel. All
  support components mount on the rear: resistors, capacitors, diodes,
  ICs, ferrite beads, Teensy, power connector, regulator and x0x-heart
  headers. J20/J22/J23 are mechanical holes, not populated components.
  Rear x0x-heart headers: J1, J2, J3, J6, J7, J8, ACCENT1, CUTOFF1, DECAY1,
  ENVMOD1, RES1, RES2, TUNE1 and VOL1. Check through-hole tails, mating
  cable housings and rear module clearance; verify harness pin 1 from
  the rear assembly view.
- Cabinet depth is generous. Mount x0x-heart perpendicular to the panel
  using the owner's bracket attached through pots or banana sockets.
  Bracket dimensions and mounting clearances are needed before final layout.
- J0 is a four-position MTA-156 power connector (TE 640445-4). In the supplied
  reference image, the triangle-marked end is positive, followed by 0 V,
  0 V and negative. Verify pad numbering and viewing side against the
  selected header drawing. The schematic now implements this pinout.

Noise and layout:
- Keep a continuous ground reference; place digital supply/return loops
  locally so PWM and Teensy currents do not share narrow audio/CV traces.
  Do not route PWM across an ADC node or beside pitch/audio signals.
- Place C28 at U8 and C29 at U9 supply pins; C30 at Teensy VIN and C31
  near its 3V3 connection. Place the ADC RC networks near their ADC pins.
- Keep the four 5 V PWM routes short; R60..R63 damp edges at the drivers.
  Use ground returns alongside any PWM wiring to the x0x-heart.
- Linear U6 removes an added switching converter, but Teensy itself still
  has digital switching activity and an onboard switching core supply.
  Confirm audio noise and PWM feedthrough with the actual layout and load.
- FB1/FB2 are leaded Laird 28C0236-0JW-10 ferrites on the positive and
  negative inputs, respectively (5 A rating, 10 milliohm maximum DCR).
  C32/C33 are 100 nF/50 V bypass capacitors. R70/C34 and R71/C35 are
  2.2 ohm / 47 uF series RC damping branches on the filtered rails.
  These damping values are starting points; measure ringing and load
  transients on the prototype. C35's positive terminal goes to GND.
  Wire links may replace beads for noise comparison. Ground is unfiltered.
  A separate Teensy +5 V branch filter remains an option, not implemented.
- BAT41 replaces the surface-mount BAS70H input clamps. The Vishay part
  specifies 100 nA maximum leakage at 50 V and 25 C, and 450 mV maximum
  forward drop at 1 mA. At 60k divider source resistance, 100 nA corresponds
  to 6 mV sense-node error; leakage increases with temperature. Bench-check
  accuracy and overrange behavior across temperature; this is not a
  guarantee of rail +/-0.3 V clamping or power-off protection.

Build status and limits:
  pacemaker.kicad_pcb contains a routed prototype. All 142 components
  have project-local through-hole footprints in pacemaker.pretty. Original
  Eagle P$ pad names are preserved using explicitly remapped footprints.
  footprint-plan.json records each assignment and its verification limits.
  Local stock footprint copies derive from the KiCad 10 footprint library;
  modified pad numbers preserve this project's legacy symbol mapping.
  Pots use the TT P0915N family, based on P0915N-FC20BR50K. Preserve each
  original value/taper: VR1 1M audio; VR2/5/6 50k audio; VR3/4/7/8 50k linear.
  S3/S4 use wired terminations for the panel-mounted NKK MN12SS1W01.
  Its suffix 01 denotes solder lugs, not PCB pins. Evaluate the gold-contact
  variant for these low-current signals before final BOM selection.
  S1/S2 require three-position switching; MN24 is the related family
  candidate. Their center-state/contact mapping remains to be verified.
  Switch footprints reserve body space and provide wire holes, not lug pads.
  Panel bananas use Cinch/Johnson 108-0903-001 (other colors in the same
  family share the mechanical arrangement). Each of the 11 footprints has
  an unplated routed opening centered on the panel grid, plus a separate
  plated wire-pin pad 7 mm from the center (1 mm drill, 2.4 mm pad).
  The connector is secured to the panel; the PCB does not support it.
  Cinch's panel opening is 8.33 mm diameter and 6.35 mm across flats.
  The PCB opening is intentionally larger: 8.8 mm tall, 6.8 mm across the
  vertical flats, matching the general Prism arrangement. This allowance
  is a design choice, not a manufacturer-specified PCB footprint.
  Verify a sample connector at the chosen panel/PCB standoff; this opening
  clears the body section, not the larger front flange or retaining nut.
  Copper must respect the internal Edge.Cuts clearance. Courtyards on both
  faces reserve the opening and wire connection. Wire-pad orientation is
  chosen to keep the terminals and rear USB cable path clear. Most bottom
  terminals face inward; VCA out points right and accent gate points up. The schematic still has only one electrical terminal per banana.
  J0 uses a draft MTA-156 footprint: verify the connector drawing before fab.
  J20/J22/J23 mounting holes and the U6 heatsink envelope remain provisional.
  Suggested packages: MCP6004-I/P PDIP-14; SN74AHCT125N PDIP-14;
  L7805CV TO-220; BAT41 DO-35 (1=K, 2=A). Match capacitor voltage ratings.
  Firmware, placement refinement, routing and hardware validation remain.

  The four ADC input networks limit current for accidental +/-15 V input
  excursions while powered; this is not an ESD or hot-plug qualification.
  R64 loads 3V3 to absorb small clamp currents and reduce phantom powering.
  On a prototype, check all four CV inputs driven together, supply-off
  behavior, clamp currents, reset states, and ADC settling before connecting
  valuable equipment. Negative CV clips to the low end; it is not measured
  as a bipolar modulation range. The gate, slide, pitch and audio interfaces retain their original
  protection circuitry and are not covered by the new ADC input network.

Placement study:
  The first conservative three-column packing pass (76.2 x 144.78 mm)
  left four capacitors outside the outline; see validation/three-column-fit.json.
  This is evidence of a cramped first pass, not proof that three columns
  are impossible. That was an earlier eight-row study. The current draft
  uses four columns and six rows on a 101.6 x 144.78 mm board, with a
  25.4 x 25.4 mm panel grid.
  All 142 footprints fit, with no courtyard bounding-box overlaps or
  components outside the outline. All 116 support components mount on
  the rear; the 23 panel controls and three mechanical hole footprints
  remain on the front. Packing conservatively keeps rear bodies clear
  of the panel controls and their through-hole tails. Rear component
  polarity and pin 1 follow the flipped footprint markings; electrical
  pin numbers are unchanged.
  Teensy is horizontal on the rear near the vacant bottom-row position;
  USB cable access is reserved toward the right edge. Heatsink volume is a
  provisional reservation, not a selected or thermally validated part.
  The panel-facing view is preview/pcb-front.svg; a native KiCad 3D preview
  showing the actual cutouts is preview/pcb-front-3d.png. The panel-center
  diagram is preview/panel-grid.svg. The rear view is
  preview/pcb-rear.svg, with a 3D view at preview/pcb-rear-3d.png.
  preview/silk-front.svg and preview/silk-rear.svg show only the printed
  markings with Edge.Cuts for orientation. The rear view is mirrored.
  Reference fields are on F.Silkscreen and B.Silkscreen. The project
  footprints omit duplicate Fab references. Display silk with Fab for an
  assembly drawing. Panel captions and clearance notes on Dwgs.User do
  not print on the PCB.
  Component values sit with the reference in or beside each outline.
  Capacitor labels use p/n/u for pF/nF/uF. Check voltage ratings and
  dielectric in the schematic. FB1/FB2 show the 28C0236 family. S3/S4
  need break-before-make (BBM) switches. D13 and R75 read DNP. J24 and
  J25 have pin labels. JP2 reads BOOST. See MODIFICATIONS.md for JP1/JP2.
  Some labels are covered after assembly. Use the silk previews for service.
  scripts/silk_values.py sets these labels during placement. Shortened
  labels use a separate PCB field named Silk. Recheck that field if you
  change a component value or DNP status in the schematic.
  validation/placement.json contains control centers
  and all component coordinates. This is NOT a panel drilling template.
  The two-layer board has 812 track segments, ten through vias and
  two filled GND pours. KiCad reports zero unconnected items, zero DRC
  violations and zero schematic parity issues. Mechanical verification,
  thermal tests and noise measurements remain open. Do not fabricate
  until the provisional items have been resolved.

Routing draft and continuation:
  Placement checkpoint: 33f6a87; project-settings checkpoint: 174d832.
  Default tracks/clearance: 0.25/0.25 mm; main supply tracks: 0.8 mm;
  +3V3 tracks: 0.5 mm; proposed vias: 0.8 mm diameter / 0.4 mm drill.
  Fabrication target: OSH Park standard 2-layer, nominal 1.6 mm / 1 oz.
  KiCad manufacturing limits follow OSH Park's published 2-layer rules:
    Track width / copper clearance / connection width: 0.1524 mm (6 mil).
    Annular ring: 0.127 mm (5 mil); via diameter: 0.508 mm (20 mil).
    Through drill: 0.254 mm (10 mil).
    Copper-to-hole and hole-to-hole: 0.127 mm (5 mil).
    Copper-to-edge: 0.381 mm (15 mil), including all internal cutouts.
  The net classes retain the wider routing defaults above. Initial routing
  keeps at least 0.5 mm edge clearance, and ground outlines remain inset
  0.5 mm. The 0.8/0.4 mm via default has a 0.2 mm annular ring.
  Use ordinary through vias only; this service does not offer blind or
  buried vias. No microvias are planned, despite KiCad's required numeric
  microvia-limit fields. The 6.8 mm-wide banana openings exceed OSH Park's
  1.01 mm interior milling tool diameter; final connector fit still needs
  the existing mechanical review.
  Sources checked 2026-11-15:
    https://docs.oshpark.com/services/two-layer/
    https://docs.oshpark.com/design-tools/kicad/kicad-design-rules/
  These settings do not constitute fabrication approval.
  Rear parts use the positions in scripts/build_placement.py and
  rear-placement.json. Freerouting CLI 2.6.0 completed the initial
  KiCad routes, including GND. Always refill the two ground pours
  and run native DRC with schematic parity after routing changes.
  Both ground fills contain interruptions. See MODIFICATIONS.md for
  the sensitive-net measurements and remaining tradeoffs.

  routing/pacemaker.dsn is an exchange snapshot of the routed root board.
  scripts/route_board.py export refreshes it without saving the PCB.
  The exchange keepouts around all 11 cutouts have 9% extra radial margin.
  The cutouts themselves are unchanged. Use the PCB as the source of truth.
  scripts/route_board.py prepare, import and refill rewrite the board
  and recreate both GND pours. Use a copy to test new routing sessions.
  scripts/route_short_connections.py is for an unrouted board only.
  routing/candidate/ documents the previous unmodified comparison board.

Daughterboard option:
  Prefer keeping Teensy on the main board. The six-row placement fits all
  142 components with Teensy on the rear, so no daughterboard or ribbon
  connector has been added. Routing and final assembly may still affect
  the fit. A remote controller board remains an accepted fallback if needed.
  If used, move the ADC input conditioning with Teensy, provide local power
  bypassing and multiple ground returns, and plan the cable pinout to limit
  coupling between PWM and CV. It adds connector/cable clearance and wiring
  work; it is not automatically quieter than the present arrangement.

Validation:
  KiCad 10.0.8 opens and exports all three sheets. ERC: zero errors/warnings.
  All 198 original pins on 60 retained components are checked against the
  Eagle baseline with two intentional net splits for R72 and R73/JP1.
  The verifier also checks the VCF mix, JP2, J24, J25 and DNP choices.
  Checks cover all new channel nets, rails, values, diode polarity, the
  direct pitch connection plus its pulldown, all 11 banana terminal maps,
  and both positions of each source switch. The selector checks verify
  DC return paths and absence of a direct +5 V connection to either
  external accent/decay socket in both stable positions.
  See validation/connectivity.json and validation/erc.rpt.
  Footprint pad coverage/polarity checks pass for all 142 components.
  All 11 banana openings are closed internal outlines with offset wire pads;
  all 23 pot, switch and banana centers are checked against the six-row,
  one-inch square panel grid.
  PCB-to-netlist checks cover 411 pads. Native schematic parity is clean.
  See validation/pcb-connectivity.json and validation/pcb-drc.json.
  The board is a prototype pending mechanical and electrical tests.
  Original baseline reports are validation/original-*. The old conversion
  notes are reference/README-original.txt. ERC does not verify analog
  performance, thermal behavior, assembly or firmware.

Rebuild (overwrites all three schematics and local symbol library):
  python3 scripts/build_teensy.py
Check without overwriting an edited schematic:
  kicad-cli sch export netlist --format kicadxml -o /tmp/pacemaker.net pacemaker.kicad_sch
  python3 scripts/verify_teensy.py /tmp/pacemaker.net
  kicad-cli sch erc --exit-code-violations -o /tmp/pacemaker-erc.rpt pacemaker.kicad_sch

Footprint assignment (after exporting /tmp/pacemaker.net):
  python3 scripts/assign_footprints.py
  Re-export the netlist, then run:
  python3 scripts/verify_footprints.py /tmp/pacemaker.net
  Schematic rebuilds preserve assignments from footprint-plan.json.

Placement rebuild (OVERWRITES PCB; use only before manual layout edits):
  Run scripts/build_placement.py using KiCad's bundled Python with pcbnew.
  On this Mac: /Applications/KiCad/KiCad.app/Contents/Frameworks/Python.framework/Versions/3.9/bin/python3
  For placement only, run python3 scripts/verify_board.py /tmp/pacemaker.net
  Add --routing after routing and filling both ground zones.

scripts/convert_schematic.py recreates the ORIGINAL revision. Do not run
it on this branch unless intentionally restoring the original circuit.
On this Mac, kicad-cli is /Applications/KiCad/KiCad.app/Contents/MacOS/kicad-cli.

Design sources:
  Ferrite filtering, DC bias and resonance/damping considerations:
  https://www.analog.com/en/resources/analog-dialogue/articles/ferrite-beads-demystified.html
  Original circuit, assembly/calibration notes, attribution:
  https://www.openmusiclabs.com/wiki/EuroAdapter/
  https://www.openmusiclabs.com/wiki/x0x-heart/attachments/x0xheartmanual.pdf
  PJRC board, header pinout, USB isolation and PWM timer documentation:
  https://www.pjrc.com/store/teensy40.html
  https://www.pjrc.com/teensy/card10a_rev2_web.pdf
  https://www.pjrc.com/teensy/td_pulse.html
  Component data sheets:
  https://www.st.com/resource/en/datasheet/l78.pdf
  https://www.ti.com/lit/ds/symlink/sn74ahct125.pdf
  https://ww1.microchip.com/downloads/aemDocuments/documents/MSLD/ProductDocuments/DataSheets/MCP6001-1R-1U-2-4-1-MHz-Low-Power-Op-Amp-DS20001733L.pdf
  https://www.vishay.com/docs/85659/bat41.pdf

  Power entry parts:
  https://www.te.com/en/product-640445-4.html
  https://www.laird.com/products/inductive-components-emc-components-and-ferrite-cores/ferrite-beads-on-wire/28c0236-series/28c0236-0jw-10

  Control family drawings:
  https://www.ttelectronics.com/TTElectronics/media/ProductFiles/Datasheets/P09x.pdf
  https://www.nkkswitches.com/pdf/MN_ToggleSections_DP.pdf

  Banana connector manufacturer drawing:
  https://www.cinch.com/media/drawings/products/rf-microwave/accessories/banana-and-tip-connectors/dr-ccs-john-108-0903-001.pdf

  Mixed-signal grounding and inter-board return-path guidance:
  https://www.analog.com/media/en/training-seminars/tutorials/MT-031.pdf
