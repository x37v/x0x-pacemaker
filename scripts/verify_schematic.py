#!/usr/bin/env python3
"""Compare a KiCad XML netlist with the archived Eagle XML schematic.

Usage: python3 scripts/verify_schematic.py path/to/exported.net
Does not modify the schematic. Checks every part, value, connected pin and net,
as well as all source pins that were intentionally left unconnected.
"""
from pathlib import Path
import collections
import hashlib
import json
import sys
import xml.etree.ElementTree as ET

ROOT=Path(__file__).resolve().parents[1]
src=ROOT/'reference/pacemaker-eagle6.sch'
sch=ET.parse(src).getroot().find('drawing/schematic')
netlist=ET.parse(sys.argv[1]).getroot()
libraries={l.get('name'):l for l in sch.findall('libraries/library')}
parts={p.get('name'):p for p in sch.findall('parts/part') if p.get('library')!='supply2'}
pinmap={}; allpins=set(); errors=[]
for name,part in parts.items():
    lib=libraries[part.get('library')]
    ds=next(d for d in lib.findall('devicesets/deviceset') if d.get('name')==part.get('deviceset'))
    dv=next(d for d in ds.findall('devices/device') if d.get('name','')==part.get('device',''))
    for c in dv.findall('connects/connect'):
        pins={(name,pad) for pad in c.get('pad').split()}
        pinmap[(name,c.get('gate'),c.get('pin'))]=pins
        allpins.update(pins)
expected={}
for net in sch.findall('sheets/sheet/nets/net'):
    nodes=set()
    for p in net.findall('segment/pinref'):
        if p.get('part') in parts:
            nodes.update(pinmap[(p.get('part'),p.get('gate'),p.get('pin'))])
    if nodes: expected[net.get('name')]=frozenset(nodes)
components=netlist.findall('components/comp')
refmap={c.get('ref'):next((p.get('value') for p in c.findall('property') if p.get('name')=='Eagle_Reference'),None) for c in components}
actualparts=set(refmap.values())
if actualparts!=set(parts): errors.append({'component_inventory':{'missing':sorted(set(parts)-actualparts),'extra':sorted(str(x) for x in actualparts-set(parts))}})
if len(components)!=len(parts): errors.append({'component_count':[len(parts),len(components)]})
for c in components:
    name=refmap[c.get('ref')]
    if name not in parts: continue
    sourcevalue=parts[name].get('value')
    # KiCad's XML netlist represents an empty value as a tilde.
    actualvalue=c.findtext('value') or ''
    if actualvalue=='~': actualvalue=''
    if sourcevalue is not None and actualvalue!=sourcevalue:
        errors.append({'value_mismatch':name,'expected':sourcevalue,'actual':c.findtext('value')})
actual={}
for net in netlist.findall('nets/net'):
    pins=frozenset((refmap[p.get('ref')],p.get('pin')) for p in net.findall('node') if p.get('ref') in refmap)
    if pins: actual[net.get('name')]=pins
connected=set().union(*expected.values())
unused=allpins-connected
expectedgroups=collections.Counter(expected.values())
actualgroups=collections.Counter(pins for pins in actual.values() if pins & connected)
if expectedgroups!=actualgroups:
    for name,pins in expected.items():
        if pins not in actualgroups: errors.append({'missing_or_changed_net':name,'source_pins':sorted(pins)})
    for name,pins in actual.items():
        if pins & connected and pins not in expectedgroups: errors.append({'unexpected_net':name,'pins':sorted(pins)})
actualunused=set()
for name,pins in actual.items():
    if not pins & connected:
        if len(pins)!=1 or not pins<=unused: errors.append({'unexpected_unused_net':name,'pins':sorted(pins)})
        actualunused.update(pins)
if unused!=actualunused: errors.append({'unused_pins_changed':{'missing':sorted(unused-actualunused),'extra':sorted(actualunused-unused)}})
report={'status':'PASS' if not errors else 'FAIL','source':'reference/pacemaker-eagle6.sch','source_sha256':hashlib.sha256(src.read_bytes()).hexdigest(),'components':len(parts),'connected_nets':len(expected),'connected_component_pins':len(connected),'intentionally_unconnected_pins':len(unused),'errors':errors}
print(json.dumps(report,indent=2))
sys.exit(bool(errors))
