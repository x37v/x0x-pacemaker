#!/usr/bin/env python3
"""Check complete symbol-to-pad coverage and polarity-sensitive mappings."""
import json
from pathlib import Path
import sys
import xml.etree.ElementTree as ET
from kicad_sexp import parse, children, child, value

root=Path(__file__).resolve().parents[1]
net=ET.parse(sys.argv[1]).getroot()
plan=json.loads((root/'footprint-plan.json').read_text())
errors=[]; pads={}; banana_cutouts=0
for c in net.findall('components/comp'):
    ref=c.get('ref'); fp=c.findtext('footprint')
    if fp!=plan[ref]['footprint']:errors.append('Assignment mismatch '+ref)
    node=parse((root/'pacemaker.pretty'/(fp.split(':')[1]+'.kicad_mod')).read_text())
    pads[ref]={value(p[1]):p for p in children(node,'pad') if value(p[1])}
    part=c.find('libsource').get('part')
    expected={p.get('num') for p in net.findall("libparts/libpart[@part='%s']/pins/pin"%part)}
    if set(pads[ref])!=expected:errors.append({'pin_coverage':ref,'expected':sorted(expected),'actual':sorted(pads[ref])})
    if any(p[2]!='thru_hole' for p in pads[ref].values()):errors.append('Non-THT pad '+ref)
    if part=='Banana':
        edges=[e for e in children(node,'fp_arc')+children(node,'fp_line')
               if value(child(e,'layer')[1])=='Edge.Cuts']
        endpoints=[]
        for edge in edges:
            endpoints.extend(tuple(map(float,child(edge,k)[1:3])) for k in ('start','end'))
        if len(edges)!=4 or any(endpoints.count(p)!=2 for p in endpoints):
            errors.append('Banana cutout is not a closed four-edge outline '+ref)
        if tuple(map(float,child(pads[ref]['1'],'at')[1:3]))!=(0,7):
            errors.append('Banana wire pad is not offset from body opening '+ref)
        if len(children(node,'pad'))!=1:errors.append('Unexpected plated body or extra banana terminal '+ref)
        banana_cutouts+=1

def at(ref,p):return tuple(map(float,child(pads[ref][p],'at')[1:3]))
def square(ref,p):return pads[ref][p][3] in ('rect','roundrect')
for ref in ['C5','C6','C7','C10','C11','C12']:
    if not square(ref,'P$1'):errors.append('Positive pad mismatch '+ref)
for ref,p in [('C30','2'),('C34','2'),('C35','1')]+[(f'D{i}','1') for i in range(5,14)]:
    if not square(ref,p):errors.append('Polarized pad mismatch '+ref)
for ref,count in [('J24',4),('J25',6),('JP2',2)]:
    if not square(ref,'1') or any(at(ref,str(i+1))!=(0,round(2.54*i,2)) for i in range(count)):
        errors.append('Expansion header pin map '+ref)
if at('U7','1')!=(-7.62,-16.51) or at('U7','28')!=(7.62,-16.51) or at('U7','14')!=(-7.62,16.51) or at('U7','15')!=(7.62,16.51):errors.append('Teensy physical header map')
for i in range(4):
    if at('J0',str(i+1))!=(0,i*3.96):errors.append('MTA physical header map')
report={'status':'FAIL' if errors else 'PASS','components':len(pads),'electrical_pads':sum(map(len,pads.values())),
        'banana_clearance_cutouts':banana_cutouts,
        'limits':'Pad coverage and explicit polarity checks; provisional mechanical parts still need manufacturer drawing verification.',
        'errors':errors}
print(json.dumps(report,indent=2));sys.exit(bool(errors))
