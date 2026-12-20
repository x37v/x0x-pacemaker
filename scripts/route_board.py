#!/usr/bin/env python3
"""Prepare a two-layer routing exchange, or import a local router session.

Run with KiCad's bundled Python. `prepare` exports DSN without pours, then
adds/refills GND pours. `import path.ses` imports tracks then refills pours.
'export' saves only the DSN. Route GND explicitly, then refill both pours.
Never run build_placement.py after routing: it replaces the board.
"""
import argparse
import re
from pathlib import Path
import pcbnew as k

ROOT=Path(__file__).resolve().parents[1]
p=argparse.ArgumentParser()
p.add_argument('action',choices=['export','prepare','import','refill'])
p.add_argument('session',nargs='?')
a=p.parse_args()
board=k.LoadBoard(str(ROOT/'pacemaker.kicad_pcb'))
assert board.GetCopperLayerCount()==2
ground_code=board.FindNet('GND').GetNetCode()
# Keep detached SWIG wrappers alive through export/fill.
removed_zones=list(board.Zones())
for zone in removed_zones:board.Remove(zone)
if a.action in ('export','prepare'):
    (ROOT/'routing').mkdir(exist_ok=True)
    path=ROOT/'routing/pacemaker.dsn'
    assert k.ExportSpecctraDSN(board,str(path))
    # DSN keepouts default to the 0.25 mm routing clearance. The internal
    # cutouts require 0.381 mm. Add radial margin in the exchange file only.
    def expand(match):
        coords=list(map(float,match[1].split()))
        center=[(min(coords[i::2])+max(coords[i::2]))/2 for i in range(2)]
        points=[str(round(center[i%2]+1.09*(v-center[i%2]),1)) for i,v in enumerate(coords)]
        return '(keepout "" (polygon signal 0 '+' '.join(points)+'))'
    data=path.read_text().split('\n',1)[1]
    data,count=re.subn(r'\(keepout "" \(polygon signal 0 ([^)]*)\)\)',expand,data)
    if count!=11:raise ValueError('Check banana cutouts before routing this DSN')
    path.write_text('(pcb pacemaker.dsn\n'+data)
    if a.action=='export':
        for zone in removed_zones:board.Add(zone)
        raise SystemExit(0)
elif a.action=='import':
    assert a.session, 'Supply the .ses file to import'
    assert k.ImportSpecctraSES(board,str(Path(a.session).resolve()))
for layer in (k.F_Cu,k.B_Cu):
    z=k.ZONE(board)
    z.SetLayer(layer);z.SetNetCode(ground_code)
    z.SetZoneName('GND '+k.LayerName(layer))
    z.SetLocalClearance(k.FromMM(.25));z.SetMinThickness(k.FromMM(.2))
    z.SetPadConnection(k.ZONE_CONNECTION_THERMAL)
    z.SetThermalReliefGap(k.FromMM(.3));z.SetThermalReliefSpokeWidth(k.FromMM(.4))
    z.SetIslandRemovalMode(k.ISLAND_REMOVAL_MODE_ALWAYS)
    outline=z.Outline();outline.NewOutline()
    for x,y in [(50.5,40.5),(151.1,40.5),(151.1,184.28),(50.5,184.28)]:
        outline.Append(k.FromMM(x),k.FromMM(y))
    board.Add(z)
board.BuildConnectivity()
assert k.ZONE_FILLER(board).Fill(board.Zones()), 'Ground fill failed'
for item in board.GetDrawings():
    if isinstance(item,k.PCB_TEXT) and item.GetText()=='PLACEMENT STUDY - UNROUTED':
        item.SetText('ROUTING DRAFT - NOT FOR FABRICATION')
k.SaveBoard(str(ROOT/'pacemaker.kicad_pcb'),board)
print('Saved board with two filled GND zones.')
