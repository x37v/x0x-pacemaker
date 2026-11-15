x0x-heart pacemaker — KiCad schematic

Open pacemaker.kicad_pro in KiCad, then open pacemaker.kicad_sch.
The schematic contains editable symbols, wires and junctions on one A3 sheet.
pacemaker.pdf is a printable preview.

The original circuit is by guest / Open Music Labs, dated 2014-02-24.
Project and original design files:
https://www.openmusiclabs.com/wiki/EuroAdapter/
Requested schematic image:
https://www.openmusiclabs.com/wiki/EuroAdapter/attachments/pacemaker_sch.png

This conversion used the user-supplied pacemaker.sch (Eagle 4.11 binary),
archived unchanged as reference/pacemaker-eagle4.sch. The decoded Eagle XML
is reference/pacemaker-eagle6.sch. It includes the original symbol graphics,
component values, pad mappings, net membership and placements.

The binary-to-XML step used Eagle Exhumer's GPL-3.0 eagle_bin.py:
https://github.com/z2labs/eagle-exhumer/blob/main/plugins/eagle_bin.py
It decoded all 2,819 records without reported warnings or dropped records.
The decoder is not required to open this project or rebuild from the XML.

The KiCad schematic embeds its symbols. pacemaker.kicad_sym and sym-lib-table
also provide a project-local library for editing and placing symbols.

Conversion details:
- All 109 physical components, their values and original package pin names
  are preserved. Original package names are stored in Eagle_Package fields.
- The original layout and symbol drawings are retained, with repositioned
  text for readability. Multi-unit components use KiCad unit letters;
  for example, the main VR6 pot symbol is displayed as VR6A.
- KiCad requires numbered references. The 17 names without a numeric suffix
  gained a trailing 1 (ENVMOD_CV -> ENVMOD_CV1, TUNE -> TUNE1, etc.).
  Every component retains its original name in the Eagle_Reference field.
- Supply net names PE, V+ and V- become GND, +12V and -12V. They connect
  through native power symbols. Anonymous nets use KiCad-generated names.
- Seven unused pins are explicitly marked no-connect.
- Electrical pin types were corrected for the LM339, 555, logic gates,
  7805, switches and jacks. Three PWR_FLAG symbols describe external power
  arriving through J0. These changes do not change circuit connections.

Validation with KiCad CLI 10.0.8:
- 109 component identities and all specified values match the Eagle XML.
- All 87 connected nets and 337 connected component pins match exactly.
- All seven intentionally unconnected component pins match.
- ERC: zero errors and zero warnings.
See validation/connectivity.json and validation/erc.rpt.
The binary decoding could not be independently cross-checked against an
Eagle-generated XML export or a board file; neither was supplied.

This is a schematic conversion. PCB layout and KiCad footprint assignments
are not included. Assign footprints and check package pin numbering before
using Update PCB from Schematic; some original pad names use Eagle's P$ form.

Rebuild (overwrites the schematic, symbol library and library table):
  python3 scripts/convert_schematic.py

Check an edited schematic without rebuilding it:
  kicad-cli sch export netlist --format kicadxml -o /tmp/pacemaker.net pacemaker.kicad_sch
  python3 scripts/verify_schematic.py /tmp/pacemaker.net
  kicad-cli sch erc --exit-code-violations -o /tmp/pacemaker-erc.rpt pacemaker.kicad_sch

On this Mac, kicad-cli is located at:
  /Applications/KiCad/KiCad.app/Contents/MacOS/kicad-cli
