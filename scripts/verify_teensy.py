#!/usr/bin/env python3
"""Verify exported Teensy netlist against original Eagle topology and design intent.

Usage: python3 scripts/verify_teensy.py /tmp/pacemaker-teensy.net
Read-only: checks all retained original pin groups, changed values, and complete
controller net membership independently of the drawing generator.
"""
import collections
import json
from pathlib import Path
import sys
import xml.etree.ElementTree as ET

root=Path(__file__).resolve().parents[1]
source=ET.parse(root/'reference/pacemaker-eagle6.sch').getroot().find('drawing/schematic')
netlist=ET.parse(sys.argv[1]).getroot()
removed={'U2','U3','C1','C2','C4','C8','C13'}|{f'R{i}' for i in list(range(1,19))+list(range(35,43))}|{f'D{i}' for i in range(1,5)}
parts={p.get('name'):p for p in source.findall('parts/part') if p.get('library')!='supply2' and p.get('name') not in removed}
refs={name:name if name[-1].isdigit() else name+'1' for name in parts}
libs={l.get('name'):l for l in source.findall('libraries/library')}
pinmap={}; original_pins=set()
for name,p in parts.items():
    ds=next(x for x in libs[p.get('library')].findall('devicesets/deviceset') if x.get('name')==p.get('deviceset'))
    dv=next(x for x in ds.findall('devices/device') if x.get('name','')==p.get('device',''))
    for c in dv.findall('connects/connect'):
        nodes={(refs[name],pad) for pad in c.get('pad').split()}
        pinmap[(name,c.get('gate'),c.get('pin'))]=nodes
        original_pins.update(nodes)
expected_original=[]
for net in source.findall('sheets/sheet/nets/net'):
    pins=set()
    for pr in net.findall('segment/pinref'):
        pins.update(pinmap.get((pr.get('part'),pr.get('gate'),pr.get('pin')),set()))
    if pins:expected_original.append(frozenset(pins))
original_connected=set().union(*expected_original)
expected_original.extend(frozenset({p}) for p in original_pins-original_connected)
actual={net.get('name'):frozenset((p.get('ref'),p.get('pin')) for p in net.findall('node')) for net in netlist.findall('nets/net')}
errors=[]
projected=[pins & original_pins for pins in actual.values() if pins & original_pins]
if collections.Counter(projected)!=collections.Counter(expected_original):
    errors.append({'original_topology_changed':{'missing':[sorted(x) for x in set(expected_original)-set(projected)],'unexpected':[sorted(x) for x in set(projected)-set(expected_original)]}})
components={c.get('ref'):c for c in netlist.findall('components/comp')}
newrefs={'U7','U8','U9'}|{f'R{i}' for i in range(44,65)}|{f'C{i}' for i in range(18,32)}|{f'D{i}' for i in range(5,13)}
if set(components)!=set(refs.values())|newrefs:errors.append('Component inventory mismatch')
for name,p in parts.items():
    expected={'U6':'L7805CV + heatsink','C10':'100uF/35V','C12':'100uF/35V'}.get(name,p.get('value'))
    actualvalue=components[refs[name]].findtext('value')
    if actualvalue=='~':actualvalue=''
    if expected is not None and expected!=actualvalue:errors.append({'value_changed':name,'expected':expected,'actual':actualvalue})

def check(name,pins):
    wanted=frozenset(pins)
    if actual.get(name)!=wanted:errors.append({'net':name,'expected':sorted(wanted),'actual':sorted(actual.get(name,[]))})
def group(pins):
    wanted=frozenset(pins)
    if wanted not in actual.values():errors.append({'missing_exact_group':sorted(wanted)})

# Pin numbering independently checked against PJRC's card (GPIO IDs differ).
channels=[('ENV','ENVMOD_CV1','16','4','3','2','1','2','3',('J3','3')),
          ('CUTOFF','CUTOFF_CV1','17','5','5','6','7','5','6',('J3','2')),
          ('ACCENT','ACCENT_CV1','18','6','10','9','8','9','8',('U5','4')),
          ('DECAY','DECAY_CV1','19','7','12','13','14','12','11',('U5','2'))]
for i,(name,jack,adc,pwm,non,inv,out,bi,bo,dest) in enumerate(channels):
    rin,rsh,rs,rpd=(f'R{44+4*i+j}' for j in range(4));cin,cout=f'C{20+2*i}',f'C{21+2*i}'
    hi,lo=f'D{5+2*i}',f'D{6+2*i}';rout=f'R{60+i}'
    check('CV_'+name,[(jack,'P$1'),(rin,'1')])
    check('SENSE_'+name,[(rin,'2'),(rsh,'2'),(cin,'2'),(hi,'2'),(lo,'1'),('U8',non)])
    group([('U8',inv),('U8',out),(rs,'1')])
    check('ADC_'+name,[(rs,'2'),(cout,'2'),('U7',adc)])
    check('PWM_'+name+'_3V3',[('U7',pwm),('U9',bi),(rpd,'1')])
    group([('U9',bo),(rout,'1')])
    check('PWM_'+name+'_5V',[(rout,'2'),dest])
    for ref,expected in [(rin,'100k 0.1%'),(rsh,'150k 0.1%'),(rs,'100R'),(rpd,'100k'),(rout,'100R'),(cin,'1nF C0G'),(cout,'1nF C0G'),(hi,'BAS70H'),(lo,'BAS70H')]:
        if components[ref].findtext('value')!=expected:errors.append({'new_value_mismatch':ref})
# Every original rail member is preserved; check all added rail members exactly.
for oldname,name,extras in [
    ('PE','GND', [('U7','1'),('U7','27'),('U8','11'),('R64','2')]+[('U9',p) for p in ('1','4','7','10','13')]+[(f'R{i}','1') for i in (45,49,53,57)]+[(f'R{i}','2') for i in (47,51,55,59)]+[(f'D{i}','2') for i in (6,8,10,12)]+[(f'C{i}','1') for i in range(18,32)]),
    ('+5V','+5V',[('U7','28'),('U9','14'),('C19','2'),('C29','2'),('C30','2')]),
    ('V+','+V_IN',[('C18','2')]),('V-','-V_IN',[])]:
    orig=set()
    net=next(x for x in source.findall('sheets/sheet/nets/net') if x.get('name')==oldname)
    for pr in net.findall('segment/pinref'):orig.update(pinmap.get((pr.get('part'),pr.get('gate'),pr.get('pin')),set()))
    check(name,orig|set(extras))
check('+3V3',[('U7','26'),('U8','4'),('R64','1'),('C28','2'),('C31','2')]+[(f'D{i}','1') for i in (5,7,9,11)])
# External pitch must remain a direct, exclusive connection.
group([('CV_IN1','P$1'),('J1','5')])
report={'status':'FAIL' if errors else 'PASS','original_components_retained':len(parts),'obsolete_components_removed':len(removed),'new_components':len(newrefs),'total_components':len(components),'retained_original_pins_checked':len(original_pins),'retained_original_net_groups_checked':len(expected_original),'controller_channels_checked':4,'external_pitch_direct':not any('missing_exact_group' in e and ('CV_IN1','P$1') in e['missing_exact_group'] for e in errors if isinstance(e,dict)),'errors':errors}
print(json.dumps(report,indent=2));sys.exit(bool(errors))
