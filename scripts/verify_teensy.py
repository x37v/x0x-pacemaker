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
jack_names={p.get('name') for p in source.findall('parts/part') if 'JACK' in p.get('deviceset','')}
banana_refs={name+'1' for name in jack_names}
parts={p.get('name'):p for p in source.findall('parts/part') if p.get('library')!='supply2' and p.get('name') not in removed|jack_names|{'J0'}}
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
# Two original pairs are split by the tune and decay options.
for pair in [(('VR7','P$2'),('TUNE1','2')),(('VR1','P$3'),('DECAY1','3'))]:
    expected_original.remove(frozenset(pair))
    expected_original.extend(frozenset([pin]) for pin in pair)
projected=[pins & original_pins for pins in actual.values() if pins & original_pins]
if collections.Counter(projected)!=collections.Counter(expected_original):
    errors.append({'original_topology_changed':{'missing':[sorted(x) for x in set(expected_original)-set(projected)],'unexpected':[sorted(x) for x in set(projected)-set(expected_original)]}})
components={c.get('ref'):c for c in netlist.findall('components/comp')}
newrefs={'U7','U8','U9'}|{f'R{i}' for i in range(44,70)}|{f'C{i}' for i in range(18,32)}|{f'D{i}' for i in range(5,13)}
newrefs |= banana_refs|{'S3','S4','J0','FB1','FB2','R70','R71','C32','C33','C34','C35'}
options={'JP2':'Short = boost','J24':'PWR OUT','J25':'GPIO 3V3','R72':'100k','R73':'499k','JP1':'Short = stock','R74':'180k','R75':'100k','D13':'1N4148'}
newrefs.update(options)
for ref,val in options.items():
    if ref not in components or components[ref].findtext('value')!=val:
        errors.append({'option_value':ref})
dnp={r for r,c in components.items() if c.find("property[@name='dnp']") is not None}
if dnp!={'JP2','J24','J25','D13','R75'}:errors.append({'unexpected_DNP':sorted(dnp)})
if set(components)!=set(refs.values())|newrefs:errors.append('Component inventory mismatch')
for name,p in parts.items():
    expected={'U6':'L7805CV + heatsink','C10':'100uF/35V','C12':'100uF/35V'}.get(name,p.get('value'))
    expected={'ACCENT1': 'Header 1x3', 'CUTOFF1': 'Header 1x3', 'DECAY1': 'Header 1x3', 'ENVMOD1': 'Header 1x3', 'RES1': 'Header 1x3', 'RES2': 'Header 1x3', 'TUNE1': 'Header 1x3', 'VOL1': 'Header 1x3', 'J3': 'Header 1x3', 'J6': 'Header 1x3', 'J1': 'Header 1x6', 'J2': 'Header 1x6', 'J7': 'Header 1x2', 'J8': 'Header 1x2', 'J20': 'Ground mount (provisional)', 'J22': 'Ground mount (provisional)', 'J23': 'Ground mount (provisional)', 'S1': 'ON-ON-ON', 'S2': 'ON-ON-ON'}.get(refs[name],expected)
    actualvalue=components[refs[name]].findtext('value')
    if actualvalue=='~':actualvalue=''
    if expected is not None and expected!=actualvalue:errors.append({'value_changed':name,'expected':expected,'actual':actualvalue})

def check(name,pins):
    wanted=frozenset(pins)
    if actual.get(name)!=wanted:errors.append({'net':name,'expected':sorted(wanted),'actual':sorted(actual.get(name,[]))})
def group(pins):
    wanted=frozenset(pins)
    if wanted not in actual.values():errors.append({'missing_exact_group':sorted(wanted)})

group([('TUNE1','2'),('R72','1')])
group([('VR7','P$2'),('R72','2')])
check('DP',[('VR1','P$3'),('JP1','1'),('R73','1')])
check('DH',[('DECAY1','3'),('JP1','2'),('R73','2')])
check('RES_W',[('VR3','P$2'),('RES1','2'),('R30','P$1'),('R74','1')])
check('VCF_MIX',[('U1','3'),('R30','P$2'),('R34','P$2'),('R74','2')])
check('AW',[('ACCENT1','2'),('VR4','P$2'),('D13','2')])
group([('D13','1'),('JP2','2')])
group([('R75','2'),('JP2','1')])
for pin,gpio in enumerate((12,11,10,9),1):
    check(f'EXP_GPIO{gpio}',[('U7',str(gpio+2)),('J25',str(pin))])
check('RA',[('RES2','3'),('VR8','P$1'),('R75','1')])

# Pin numbering independently checked against PJRC's card (GPIO IDs differ).
channels=[('ENV','ENVMOD_CV1','16','4','3','2','1','2','3',('J3','3')),
          ('CUTOFF','CUTOFF_CV1','17','5','5','6','7','5','6',('J3','2')),
          ('ACCENT','ACCENT_CV1','18','6','10','9','8','9','8',('U5','4')),
          ('DECAY','DECAY_CV1','19','7','12','13','14','12','11',('U5','2'))]
for i,(name,jack,adc,pwm,non,inv,out,bi,bo,dest) in enumerate(channels):
    rin,rsh,rs,rpd=(f'R{44+4*i+j}' for j in range(4));cin,cout=f'C{20+2*i}',f'C{21+2*i}'
    hi,lo=f'D{5+2*i}',f'D{6+2*i}';rout=f'R{60+i}'
    if name in ('ACCENT','DECAY'):
        sw,pulldown=('S3','R68') if name=='ACCENT' else ('S4','R69')
        check('CV_'+name,[('S3' if name=='ACCENT' else 'S4','2'),(rin,'1')])
        check('CV_'+name+'_EXT',[(jack,'1'),(sw,'1'),(pulldown,'2')])
    else:
        check('CV_'+name,[(jack,'1'),(rin,'1')])
    check('SENSE_'+name,[(rin,'2'),(rsh,'2'),(cin,'2'),(hi,'2'),(lo,'1'),('U8',non)])
    group([('U8',inv),('U8',out),(rs,'1')])
    check('ADC_'+name,[(rs,'2'),(cout,'2'),('U7',adc)])
    check('PWM_'+name+'_3V3',[('U7',pwm),('U9',bi),(rpd,'1')])
    group([('U9',bo),(rout,'1')])
    check('PWM_'+name+'_5V',[(rout,'2'),dest])
    for ref,expected in [(rin,'100k 0.1%'),(rsh,'150k 0.1%'),(rs,'100R'),(rpd,'100k'),(rout,'100R'),(cin,'1nF C0G'),(cout,'1nF C0G'),(hi,'BAT41'),(lo,'BAT41')]:
        if components[ref].findtext('value')!=expected:errors.append({'new_value_mismatch':ref})
# Every original rail member is preserved; check all added rail members exactly.
for oldname,name,extras in [
    ('PE','GND', [('J24','2'),('J25','6'),('J0','2'),('J0','3'),('C32','1'),('C33','1'),('C34','1'),('C35','1'),('U7','1'),('U7','27'),('U8','11'),('R64','2')]+[(f'R{i}','1') for i in range(65,70)]+[('U9',p) for p in ('1','4','7','10','13')]+[(f'R{i}','1') for i in (45,49,53,57)]+[(f'R{i}','2') for i in (47,51,55,59)]+[(f'D{i}','2') for i in (6,8,10,12)]+[(f'C{i}','1') for i in range(18,32)]),
    ('+5V','+5V',[('J24','3'),('U7','28'),('U9','14'),('C19','2'),('C29','2'),('C30','2'),('S3','3'),('S4','3')]),
    ('V+','+V_IN',[('J24','1'),('C18','2'),('FB1','2'),('C32','2'),('R70','1')]),('V-','-V_IN',[('J24','4'),('FB2','2'),('C33','2'),('R71','1')])]:
    orig=set()
    net=next(x for x in source.findall('sheets/sheet/nets/net') if x.get('name')==oldname)
    for pr in net.findall('segment/pinref'):orig.update(pinmap.get((pr.get('part'),pr.get('gate'),pr.get('pin')),set()))
    check(name,orig|set(extras))
check('+V_RAW',[('J0','1'),('FB1','1')])
check('-V_RAW',[('J0','4'),('FB2','1')])
group([('R70','2'),('C34','2')])
group([('R71','2'),('C35','2')])
for ref,expected in [('FB1','28C0236-0JW-10'),('FB2','28C0236-0JW-10'),('R70','2.2R'),('R71','2.2R'),('C32','100nF/50V'),('C33','100nF/50V'),('C34','47uF/35V'),('C35','47uF/35V')]:
    if components[ref].findtext('value')!=expected:errors.append({'power_value_mismatch':ref})
check('+3V3',[('J25','5'),('U7','26'),('U8','4'),('R64','1'),('C28','2'),('C31','2')]+[(f'D{i}','1') for i in (5,7,9,11)])
# Banana terminals and replacement idle bias. Each socket has exactly one pin.
check('PITCH_CV',[('CV_IN1','1'),('J1','5'),('R67','2')])
check('GATE_IN',[('GATE_IN1','1'),('R31','P$2'),('R43','P$1')])
check('ACCENT_GATE',[('ACCENT_IN1','1'),('R32','P$2'),('R65','2')])
check('SLIDE_GATE',[('SLIDE_IN1','1'),('R33','P$2'),('R66','2')])
for jack,res in [('VCF_IN1','R19'),('VCF_OUT1','R24'),('VCA_OUT1','R27')]:
    group([(jack,'1'),(res,'P$2')])
for ref in banana_refs:
    pins={p for nodes in actual.values() for r,p in nodes if r==ref}
    if pins!={'1'}:errors.append({'banana_pin_map':ref,'actual':sorted(pins)})
for ref,expected in [('R65','100k'),('R66','100k'),('R67','1M'),('R68','1M'),('R69','1M'),('S3','CV / FULL (BBM)'),('S4','CV / FULL (BBM)')]:
    if components[ref].findtext('value')!=expected:errors.append({'banana_value_mismatch':ref})

# Evaluate the two source switches independently in both stable positions.
# They must select only one source, leave an unpatched CV input grounded
# through resistors, and keep +5 V disconnected from the external terminal.
switch_results=[]
for ch,sw,jack,rin,rsh,pull in [('ACCENT','S3','ACCENT_CV1','R52','R53','R68'),('DECAY','S4','DECAY_CV1','R56','R57','R69')]:
    node_net={pin:name for name,nodes in actual.items() for pin in nodes}
    required=[(sw,'1'),(sw,'2'),(sw,'3'),(jack,'1'),(rin,'1'),(rin,'2'),(rsh,'1'),(rsh,'2'),(pull,'1'),(pull,'2')]
    if any(pin not in node_net for pin in required):continue
    ext=node_net[(jack,'1')];sel=node_net[(rin,'1')]
    for mode,contact in [('CV','1'),('FULL','3')]:
        parent={name:name for name in actual}
        def find(a):
            while parent[a]!=a:a=parent[a]
            return a
        def join(a,b):parent[find(a)]=find(b)
        join(node_net[(sw,'2')],node_net[(sw,contact)])
        full= find(sel)==find('+5V')
        external= find(sel)==find(ext)
        rail_on_socket=find(ext)==find('+5V')
        if (full,external,rail_on_socket)!=(mode=='FULL',mode=='CV',False):
            errors.append({'selector_state':sw,'mode':mode,'full':full,'external':external,'rail_on_socket':rail_on_socket})
        # DC path to ground through the divider and external-socket bleed.
        for ref in (rin,rsh,pull):join(node_net[(ref,'1')],node_net[(ref,'2')])
        dc_return=find(ext)==find('GND') and find(sel)==find('GND')
        if not dc_return:errors.append({'missing_dc_return':sw,'mode':mode})
        switch_results.append({'switch':sw,'mode':mode,'socket_isolated_from_5v':not rail_on_socket,'dc_return_present':dc_return})

report={'status':'FAIL' if errors else 'PASS','original_components_retained':len(parts),
        'obsolete_components_removed':len(removed),'switched_jacks_replaced':len(banana_refs),
        'new_or_replaced_components':len(newrefs),'total_components':len(components),
        'retained_original_pins_checked':len(original_pins),
        'retained_original_net_groups_checked':len(expected_original),
        'controller_channels_checked':4,'selector_states':switch_results,'errors':errors}
print(json.dumps(report,indent=2));sys.exit(bool(errors))
