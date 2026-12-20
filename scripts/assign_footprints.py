#!/usr/bin/env python3
"""Create project-local THT footprints and assign every schematic component.

Run after exporting /tmp/pacemaker.net. Control footprints are explicitly
provisional until the preferred manufacturer part numbers are available.
Legacy Eagle pad identifiers are preserved, never silently renumbered.
"""
import json
import math
import os
import re
from pathlib import Path
import xml.etree.ElementTree as ET
from kicad_sexp import parse, dump, child, children, value, property_value

ROOT=Path(__file__).resolve().parents[1]
SYSTEM=Path(os.environ.get('KICAD_FOOTPRINT_DIR','/Applications/KiCad/KiCad.app/Contents/SharedSupport/footprints'))
DEST=ROOT/'pacemaker.pretty'
DEST.mkdir(exist_ok=True)
q=json.dumps
net=ET.parse('/tmp/pacemaker.net').getroot()
source=ET.parse(ROOT/'reference/pacemaker-eagle6.sch').getroot().find('drawing/schematic')
manifest={}

def save(name,node):
    node[1]=q(name)
    # The reference field already prints on silk. Avoid a second, often
    # coincident designator when displaying Fab and silk together.
    for text in children(node,'fp_text'):
        if value(text[2])=='${REFERENCE}' and value(child(text,'layer')[1])=='F.Fab':
            node.remove(text)
    # Avoid reusing library UUIDs across derived footprints.
    def strip(n):
        n[:]=[v for v in n if not (isinstance(v,list) and v[0]=='uuid')]
        for v in n:
            if isinstance(v,list):strip(v)
    strip(node)
    (DEST/(name+'.kicad_mod')).write_text(dump(node)+'\n')
    return 'pacemaker:'+name

def copy(lib,name,mapping=None,suffix=''):
    node=parse((SYSTEM/(lib+'.pretty')/(name+'.kicad_mod')).read_text())
    if lib=='Diode_THT':
        # The cathode band and square pad remain. The extra K ran into adjacent parts.
        for text in children(node,'fp_text'):
            if value(text[2])=='K' and value(child(text,'layer')[1])=='F.SilkS':
                node.remove(text)
        # Widen only the DO-35 printed outline and cathode stripe to
        # enclose two lines of text. Leave copper, Fab and courtyard intact.
        for item in children(node,'fp_rect')+children(node,'fp_line'):
            if value(child(item,'layer')[1])=='F.SilkS':
                for key in ('start','end'):
                    pt=child(item,key)
                    if abs(float(pt[2]))==1.12:
                        pt[2]='1.32' if float(pt[2])>0 else '-1.32'
    if lib=='MountingHole':
        child(node,'attr')[:]=['attr','through_hole']
    for pad in children(node,'pad'):
        if mapping and value(pad[1]) in mapping:pad[1]=q(mapping[value(pad[1])])
    return save(name+suffix,node)

def rect(x1,y1,x2,y2,layer='F.CrtYd'):
    return f'(fp_rect (start {x1} {y1}) (end {x2} {y2}) (stroke (width 0.05) (type solid)) (fill none) (layer "{layer}"))'

def pad(num,x,y,drill=1,size=2,shape='circle'):
    return f'(pad {q(num)} thru_hole {shape} (at {x} {y}) (size {size} {size}) (drill {drill}) (layers "*.Cu" "*.Mask"))'

def custom(name,body,descr):
    return save(name,parse(f'(footprint {q(name)} (version 20241229) (generator "pcbnew") (layer "F.Cu") (descr {q(descr)}) (attr through_hole) (property "Reference" "REF**" (at 0 -3) (layer "F.SilkS") (effects (font (size 1 1) (thickness .15)))) (property "Value" {q(name)} (at 0 3) (layer "F.Fab") (effects (font (size 1 1) (thickness .15)))) {body})'))

# The connector is fixed to the PANEL. Its body passes through a nonplated
# board cutout; only the separate wire pin is electrically attached to the PCB.
# Cinch specifies a panel opening of 8.33 mm diameter / 6.35 mm across flats.
# Our 8.8 / 6.8 mm PCB opening deliberately adds clearance. These allowances
# require a physical fit check at the chosen panel-to-board spacing.
banana_radius=4.4
banana_flat=3.4
banana_y=round(math.sqrt(banana_radius**2-banana_flat**2),6)
cutout=(
    f'(fp_arc (start {-banana_flat} {-banana_y}) (mid 0 {-banana_radius}) (end {banana_flat} {-banana_y}) (stroke (width .05) (type solid)) (layer "Edge.Cuts"))'
    f'(fp_line (start {banana_flat} {-banana_y}) (end {banana_flat} {banana_y}) (stroke (width .05) (type solid)) (layer "Edge.Cuts"))'
    f'(fp_arc (start {banana_flat} {banana_y}) (mid 0 {banana_radius}) (end {-banana_flat} {banana_y}) (stroke (width .05) (type solid)) (layer "Edge.Cuts"))'
    f'(fp_line (start {-banana_flat} {banana_y}) (end {-banana_flat} {-banana_y}) (stroke (width .05) (type solid)) (layer "Edge.Cuts"))')
wire=custom('Cinch_108_0903_Panel_Clearance',
            cutout+pad('1',0,7,1,2.4,'rect')+rect(-3.9,-4.9,3.9,8.7)+
            rect(-3.9,-4.9,3.9,8.7,'B.CrtYd'),
            'Cinch 108-0903-001 PANEL-mounted banana: nonplated routed PCB clearance 8.8 mm high, 6.8 mm across flats. Separate pin 1 wire pad at (0,7), 1 mm drill. Origin is connector center, not solder pad. Panel opening per manufacturer 8.33/6.35 mm; PCB clearance and standoff require fit check. Not a PCB-mounted jack.')
mta=custom('MTA156_640445_4_DRAFT',
           ''.join(pad(str(i+1),0,i*3.96,1.4,2.8,'rect' if i==0 else 'circle') for i in range(4))+
           rect(-3.81,-1.985,3.81,13.865,'F.Fab')+rect(-4.31,-2.485,4.31,14.365)+
           ''.join(f'(fp_text user "{label}" (at 3 {i*3.96} 0) (layer "F.SilkS") (effects (font (size 1 1) (thickness .15))))' for i,label in enumerate(['+','0V','0V','-'])),
           'TE 640445-4: 3.96 mm pitch; nominal 15.85 x 7.62 mm body. DRAFT: verify drill and friction-lock orientation against customer drawing before fabrication. Pin 1 positive.')
teensy=custom('Teensy40_Header28',
             ''.join(pad(str(i+1),-7.62,-16.51+i*2.54,1,1.8,'rect' if i==0 else 'circle')+pad(str(28-i),7.62,-16.51+i*2.54,1,1.8) for i in range(14))+
             rect(-8.89,-17.78,8.89,17.78,'F.Fab')+rect(-10,-18.8,10,18.8)+
             rect(-4,-23,4,-17.78,'Dwgs.User')+
             '(fp_text user "USB / CUT VUSB-VIN" (at 0 -20 0) (layer "F.SilkS") (effects (font (size .8 .8) (thickness .12))))',
             'PJRC Teensy 4.0; socketed 2x14 headers, 15.24 mm row spacing. Clockwise physical numbering, USB at negative Y. Reserve USB cable access and module underside clearance.')

def eagle_control(partname,name):
    p=source.find("parts/part[@name='%s']"%partname)
    lib=source.find("libraries/library[@name='%s']"%p.get('library'))
    ds=lib.find("devicesets/deviceset[@name='%s']"%p.get('deviceset'))
    dev=next(d for d in ds.findall('devices/device') if d.get('name','')==p.get('device',''))
    pkg=lib.find("packages/package[@name='%s']"%dev.get('package'))
    body=''
    for e in pkg.findall('pad'):
        body+=pad(e.get('name'),float(e.get('x')),-float(e.get('y')),float(e.get('drill')),2.2)
    body+=rect(-6.5,-9,6.5,7.5) if partname=='VR1' else rect(-5.5,-5,5.5,5)
    body+='(fp_circle (center 0 0) (end 3 0) (stroke (width .12) (type solid)) (fill none) (layer "F.SilkS"))'
    return custom(name,body,'PROVISIONAL original Eagle package '+dev.get('package')+'; replace with preferred Prism BOM family before manufacture.')

# P0915N: stock pins 1/2/3 are CCW/wiper/CW; original Eagle pad names
# are reversed end-to-end. The two metal mounting tabs remain grounded.
node=parse((SYSTEM/'Potentiometer_THT.pretty/Potentiometer_TT_P0915N.kicad_mod').read_text())
mount=iter(['P$4','P$5'])
for pp in children(node,'pad'):
    num=value(pp[1])
    pp[1]=q({'1':'P$3','2':'P$2','3':'P$1'}[num] if num else next(mount))
pot=save('Potentiometer_TT_P0915N_Eagle',node)
# These are wire termination footprints, NOT solder-lug PCB land patterns.
# Envelope reserves the panel switch body; actual panel standoff still TBD.
spdt=custom('NKK_MN12_Panel_Wires', ''.join(pad(str(i+1),0,(i-1)*2.54,1,2) for i in range(3))+rect(-4.5,-7,4.5,7)+rect(-4.5,-7,4.5,7,'F.Fab'),
            'Panel-mounted MN12SS1W01 solder-lug switch, wired to three PCB holes. 2 common, 1 CV, 3 FULL. Body envelope only; not a direct-mount footprint.')
dpdt=custom('NKK_MN24_Panel_Wires_DRAFT', ''.join(pad('P$'+str(i+1),-2.54 if i<3 else 2.54,(-2.54+i*2.54) if i<3 else (10.16-i*2.54),1,2) for i in range(6))+rect(-7,-7,7,7)+rect(-7,-7,7,7,'F.Fab'),
            'DRAFT wired termination for three-position double-pole switch. MN24 family candidate; original Eagle P$ terminal IDs preserved. Verify center-state/contact wiring before assembly; not a direct-mount footprint.')

for c in net.findall('components/comp'):
    ref=c.get('ref'); part=c.find('libsource').get('part'); val=c.findtext('value')
    old=part.startswith('audioint__')
    mapping={'1':'P$1','2':'P$2','3':'P$3'} if old else None
    status='package assigned; exact BOM dimensions to verify'
    if ref.startswith('VR'):fp=pot;status='TT P0915N family; stock footprint remapped to original CCW/wiper/CW pins; choose required taper/value'
    elif part=='Banana':fp=wire;status='Cinch 108-0903-001 panel-mounted: 8.8 x 6.8 mm double-flat PCB clearance and offset wire pin; verify body/standoff fit'
    elif ref in ('S1','S2'):fp=dpdt;status='NKK MN24 family candidate; wired panel switch; center-state/contact mapping pending'
    elif ref in ('S3','S4'):fp=spdt;status='NKK MN12SS1W01 solder lug: wired PCB holes, not direct-mount pads; evaluate gold-contact variant for low-level CV'
    elif ref in ('J24','J25','JP2'):
        count={'J24':4,'J25':6,'JP2':2}[ref]
        fp=copy('Connector_PinHeader_2.54mm',f'PinHeader_1x0{count}_P2.54mm_Vertical')
        status='Optional rear header, normally unpopulated'
    elif ref=='JP1':fp=copy('Connector_PinHeader_2.54mm','PinHeader_1x02_P2.54mm_Vertical');status='2.54 mm decay bypass shunt'
    elif ref=='J0':fp=mta;status='DRAFT: verify header drawing orientation and hole size'
    elif ref=='U7':fp=teensy;status='header numbering checked; socket height/USB clearance pending'
    elif ref.startswith('FB'):fp=copy('Ferrite_THT','LairdTech_28C0236-0JW-10');status='manufacturer-specific library footprint'
    elif re.fullmatch(r'R[0-9]+',ref):
        fp=copy('Resistor_THT','R_Axial_DIN0207_L6.3mm_D2.5mm_P10.16mm_Horizontal',mapping,'_Eagle' if old else '')
    elif re.fullmatch(r'D[0-9]+',ref):fp=copy('Diode_THT','D_DO-35_SOD27_P7.62mm_Horizontal');status=val+'; pad 1 cathode, pad 2 anode'
    elif re.fullmatch(r'C[0-9]+',ref):
        pol='CAPACITOR-POL' in part or ref in ('C30','C34','C35')
        if pol:
            diameter='6.3' if ref in ('C10','C11','C12','C34','C35') else '5.0'
            base='CP_Radial_D'+diameter+'mm_P2.50mm'
            # Stock pad 1 is positive; custom schematic capacitors use 2
            # as positive except C35 on the negative rail.
            if not old and ref!='C35':mapping={'1':'2','2':'1'}
            fp=copy('Capacitor_THT',base,mapping,'_Eagle' if old else '_Positive2' if ref!='C35' else '')
        else:fp=copy('Capacitor_THT','C_Disc_D5.0mm_W2.5mm_P5.00mm',mapping,'_Eagle' if old else '')
    elif ref in ('U1','U4','U5','U8','U9'):
        fp=copy('Package_DIP','DIP-'+('8' if ref=='U1' else '14')+'_W7.62mm_Socket')
    elif ref=='U6':fp=copy('Package_TO_SOT_THT','TO-220-3_Vertical',mapping,'_Eagle');status='pin map 1 IN, 2 GND/tab, 3 OUT; heatsink envelope pending'
    elif ref in ('J20','J22','J23'):
        fp=copy('MountingHole','MountingHole_3.2mm_M3_Pad',{'1':'P$1'},'_Eagle');status='PROVISIONAL grounded mounting hole; bracket location pending'
    else:
        count=len(net.find("libparts/libpart[@part='%s']/pins"%part))
        fp=copy('Connector_PinHeader_2.54mm',f'PinHeader_1x{count:02}_P2.54mm_Vertical')
        status='2.54 mm cable header; check x0x-heart harness orientation'
    manifest[ref]={'value':val,'footprint':fp,'status':status}

def apply_assignments():
    for filename in ('pacemaker.kicad_sch','controller.kicad_sch','power.kicad_sch'):
        path=ROOT/filename;sch=parse(path.read_text())
        for sym in children(sch,'symbol'):
            ref=property_value(sym,'Reference')
            if ref not in manifest:continue
            for prop in children(sym,'property'):
                if value(prop[1])=='Footprint':prop[2]=q(manifest[ref]['footprint'])
        # Keep top-level objects on separate lines for reviewable diffs.
        path.write_text('('+sch[0]+'\n'+'\n'.join(dump(v) for v in sch[1:])+')\n')

apply_assignments()
(ROOT/'fp-lib-table').write_text('(fp_lib_table (version 7) (lib (name "pacemaker") (type "KiCad") (uri "${KIPRJMOD}/pacemaker.pretty") (options "") (descr "Project-local THT footprints and explicitly provisional mechanical parts")))\n')
(ROOT/'footprint-plan.json').write_text(json.dumps(manifest,indent=2)+'\n')
print('Assigned',len(manifest),'components using project-local through-hole footprints.')
