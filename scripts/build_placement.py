#!/usr/bin/env python3
"""Build an UNROUTED four-column/six-row placement study.

Run with KiCad's bundled Python (pcbnew), after exporting /tmp/pacemaker.net.
Overwrites the PCB. Mechanical assumptions and checks are emitted alongside it.
This is a placement study, not a fabrication release or routing optimization.
"""
import json
import re
import sys
from html import escape
from pathlib import Path
import xml.etree.ElementTree as ET
import pcbnew as k
from silk_values import add_values

ROOT=Path(__file__).resolve().parents[1]
existing=ROOT/'pacemaker.kicad_pcb'
if existing.exists() and re.search(r'^\t\((segment|arc|via|zone)\b',existing.read_text(),re.M):
    if '--replace-routing' not in sys.argv:
        raise SystemExit('Board contains routing/pours. Use --replace-routing only to deliberately discard them.')
W,H=101.6,144.78
OX,OY=50,40
net=ET.parse('/tmp/pacemaker.net').getroot()
plan=json.loads((ROOT/'footprint-plan.json').read_text())
board=k.BOARD()
board.SetCopperLayerCount(2)
def v(x,y):return k.VECTOR2I(round(x*1e6),round(y*1e6))
def mm(n):return n/1e6
nets={}
pin_net={}
for n in net.findall('nets/net'):
    ni=k.NETINFO_ITEM(board,n.get('name').replace('/','{slash}') if n.get('name').startswith('unconnected-') else n.get('name'));board.Add(ni);nets[n.get('name')]=ni
    for p in n.findall('node'):pin_net[(p.get('ref'),p.get('pin'))]=ni
fps={}
for c in net.findall('components/comp'):
    ref=c.get('ref');fpname=plan[ref]['footprint'].split(':')[1]
    fp=k.FootprintLoad(str(ROOT/'pacemaker.pretty'),fpname)
    assert fp is not None,fpname
    fp.SetReference(ref);fp.SetValue(c.findtext('value').replace('~',''))
    fp.SetFPID(k.LIB_ID('pacemaker',fpname))
    fp.SetAttributes(k.FP_THROUGH_HOLE)
    fp.SetDNP(c.find("property[@name='dnp']") is not None)
    for field in c.findall('fields/field'):
        if field.get('name').startswith('Eagle_'):
            fp.SetField(field.get('name'),field.text or '')
            fp.GetField(field.get('name')).SetVisible(False)
    rootid='7a6fa0c5-cc33-41fe-8f7a-a6be3d06aa7d'
    path='/'+rootid+c.find('sheetpath').get('tstamps')+c.findtext('tstamps').split()[0]
    fp.SetPath(k.KIID_PATH(path))
    for p in fp.Pads():
        if (ref,p.GetNumber()) in pin_net:p.SetNet(pin_net[(ref,p.GetNumber())])
    fp.Reference().SetTextSize(v(.8,.8));fp.Reference().SetTextThickness(k.FromMM(.12))
    fp.Value().SetVisible(False)
    board.Add(fp);fps[ref]=fp

def line(a,b,layer,width=.1):
    s=k.PCB_SHAPE();s.SetShape(k.SHAPE_T_SEGMENT);s.SetStart(v(*a));s.SetEnd(v(*b));s.SetLayer(layer);s.SetWidth(k.FromMM(width));board.Add(s)
for a,b in [((OX,OY),(OX+W,OY)),((OX+W,OY),(OX+W,OY+H)),((OX+W,OY+H),(OX,OY+H)),((OX,OY+H),(OX,OY))]:line(a,b,k.Edge_Cuts)
def text(s,x,y,layer=k.Dwgs_User,size=1):
    t=k.PCB_TEXT(board);t.SetText(s);t.SetPosition(v(OX+x,OY+y));t.SetLayer(layer);t.SetTextSize(v(size,size));t.SetTextThickness(k.FromMM(.15));board.Add(t)
    return t

GRID_PITCH=25.4
grid=[['VR5','VR3','VR8','VR2'],['VR6','VR1','VR4','VR7'],
      ['CUTOFF_CV1','ENVMOD_CV1','ACCENT_CV1','DECAY_CV1'],['S1','S2','S3','S4'],
      ['CV_IN1','GATE_IN1','ACCENT_IN1','SLIDE_IN1'],['VCF_IN1','VCF_OUT1',None,'VCA_OUT1']]

PANEL_REFS={ref for row in grid for ref in row if ref}
MOUNT_REFS={'J20','J22','J23'}  # Mechanical holes, not populated parts.
HEART_HEADERS={'J1','J2','J3','J6','J7','J8',
               'ACCENT1','CUTOFF1','DECAY1','ENVMOD1','RES1','RES2','TUNE1','VOL1'}
RADIAL_CAPS={ref for ref,item in plan.items() if ':CP_Radial_' in item['footprint']}
placed={}; boxes={}; roles={}
def bbox(fp):
    fp.BuildCourtyardCaches()
    bb=fp.GetCourtyard(fp.GetLayer()).BBox()
    return (mm(bb.GetX())-OX,mm(bb.GetY())-OY,mm(bb.GetRight())-OX,mm(bb.GetBottom())-OY)
def move(ref,x,y,angle=0,back=False):
    back=back or ref not in PANEL_REFS | MOUNT_REFS
    fp=fps[ref]
    if back and fp.GetLayer()!=k.B_Cu:fp.Flip(v(0,0),k.FLIP_DIRECTION_LEFT_RIGHT)
    fp.SetOrientationDegrees(angle);fp.SetPosition(v(OX+x,OY+y))
    return bbox(fp)
def fix(ref,x,y,angle=0,back=False,role='support'):
    back=back or ref not in PANEL_REFS | MOUNT_REFS
    if ref in HEART_HEADERS and role=='support':role='rear x0x-heart header'
    if ref in RADIAL_CAPS and role=='support':role='rear radial electrolytic'
    if back and role=='support':role='rear support'
    bb=move(ref,x,y,angle,back);placed[ref]=(x,y,angle,'B' if back else 'F');boxes[ref]=bb;roles[ref]=role
    fps[ref].Reference().SetPosition(v(OX+(bb[0]+bb[2])/2,OY+bb[1]-.65))
    fps[ref].Reference().SetTextAngle(k.EDA_ANGLE(0,k.DEGREES_T))
    return bb
def overlap(a,b,gap=.25):return a[0]<b[2]+gap and a[2]>b[0]-gap and a[1]<b[3]+gap and a[3]>b[1]-gap
def inside(a):return a[0]>=.7 and a[1]>=.7 and a[2]<=W-.7 and a[3]<=H-.7

labels={'VR1':'Decay','VR2':'Volume','VR3':'Resonance','VR4':'Accent',
        'VR5':'Cutoff','VR6':'Env mod','VR7':'Tune','VR8':'Res>Acc',
        'S1':'Waveform','S2':'VCF source',
        'S3':'Accent CV / Full','S4':'Decay CV / Full',
        'CV_IN1':'V/Oct','GATE_IN1':'Gate','ACCENT_IN1':'Accent','SLIDE_IN1':'Slide',
        'ENVMOD_CV1':'Env CV','CUTOFF_CV1':'Cutoff CV','ACCENT_CV1':'Accent CV','DECAY_CV1':'Decay CV',
        'VCF_IN1':'VCF in','VCF_OUT1':'VCF out','VCA_OUT1':'VCA out'}

panel=[]
for row,refs in enumerate(grid):
    y=(H-(len(grid)-1)*GRID_PITCH)/2+row*GRID_PITCH
    for col,ref in enumerate(refs):
        x=12.7+col*25.4
        if ref:
            # Pot library origin is terminal 1; shaft center is (2.5,-7.5).
            # Banana origin is the clearance opening, not the wire pad. Rotate
            # the bottom row to keep its solder terminal inside the board.
            angle=180 if row==len(grid)-1 and 'Cinch_108_0903' in plan[ref]['footprint'] else 0
            if ref=='ACCENT_IN1':angle=180  # wire pad above the rear Teensy
            if ref=='VCA_OUT1':angle=90  # wire pad beside, clear of USB access
            fix(ref,x-2.5 if ref.startswith('VR') else x,y+7.5 if ref.startswith('VR') else y,angle=angle,role='panel')
            if 'Cinch_108_0903' in plan[ref]['footprint']:
                fps[ref].Reference().SetPosition(v(OX+x,OY+y+(-10 if row==len(grid)-1 else 10)))
            text(labels[ref],x,y+(4.65 if row==3 else -5),size=1)
            panel.append({'reference':ref,'column':col+1,'row':row+1,'x_mm':x,'y_mm':y})
        line((OX+x-2,OY+y),(OX+x+2,OY+y),k.Dwgs_User,.05)
        line((OX+x,OY+y-2),(OX+x,OY+y+2),k.Dwgs_User,.05)
# Rear modules are kept clear of front-side bodies/through-hole tails in this
# conservative first study. Final connector/cable insertion volumes need 3D review.
fix('U7',63.5,125.8,angle=90,back=True,role='rear Teensy')
fps['U7'].Reference().SetPosition(v(OX+63.5,OY+137.2))
fix('J0',25.4,114,angle=180,back=True,role='rear power')
# Keep regulator at an edge, with an explicit provisional heatsink reservation.
fix('U6',5.08,99,back=True,role='rear regulator')
reserved=[('U6 heatsink provisional',(1,93,23,104)),('USB access',(82.3,121.8,101,129.8))]
# Grounded legacy mounting holes remain provisional; do not drill a panel from these.
for ref,x,y in [('J20',26,23.5),('J22',26,H-6),('J23',5.5,48)]:fix(ref,x,y,role='provisional mount')

# Keep the high impedance nodes around U8 on the ADC side of U7.
# The PWM driver and logic occupy a separate strip by the right edge.
fix('U8',47.625,83.185)
fix('U9',80.01,88.265,angle=180)
fix('U5',71.755,81.28)
fix('U4',71.755,61.595)
fix('U1',22.225,66.675)
for i in range(4):
    # Vertical cap, signal pad closest to Teensy. Keep clear of ACCENT_IN1.
    fix('C'+str(21+2*i),46.355+3.81*i,109.22,angle=270)
    fix('R'+str(46+4*i),46.355+3.81*i,96.2,angle=270)

# Rear passives and connectors optimized for pad-to-pad distances.
# Coordinates in mm relative to the upper left board corner, then degrees.
for ref,pose in json.loads((ROOT/'rear-placement.json').read_text()).items():
    assert ref not in placed,ref
    fix(ref,*pose)
assert set(placed)==set(fps)
unplaced=[]

# Four GND pads with insufficient thermal spokes on the selected route.
for ref,pin in [('U4','7'),('U5','7'),('U5','12'),('U5','13')]:
    pad=fps[ref].FindPadByNumber(pin)
    assert pad.GetNetname()=='GND'
    pad.SetLocalZoneConnection(k.ZONE_CONNECTION_FULL)

def silk_bounds(item):
    bb=item.GetBoundingBox()
    return mm(bb.GetX())-OX,mm(bb.GetY())-OY,mm(bb.GetRight())-OX,mm(bb.GetBottom())-OY

# Keep designators close to their components, including inside the unfilled
# body rectangle on axial resistors. Avoid holes and pads on either side.
keep={layer:[] for layer in (k.F_SilkS,k.B_SilkS)}
for fp in fps.values():
    for pad in fp.Pads():
        for obs in keep.values():obs.append(silk_bounds(pad))
    for item in fp.GraphicalItems():
        if item.GetLayer() in keep:keep[item.GetLayer()].append(silk_bounds(item))
        if item.GetLayer()==k.Edge_Cuts:
            for obs in keep.values():obs.append(silk_bounds(item))
for ref in sorted(fps,key=lambda r:(not re.fullmatch('R[0-9]+',r),-len(r),r)):
    fp=fps[ref]
    field=fp.Reference()
    layer=field.GetLayer()
    x1,y1,x2,y2=boxes[ref]
    cx,cy=(x1+x2)/2,(y1+y2)/2
    if re.fullmatch('R[0-9]+',ref):
        field.SetPosition(v(OX+cx,OY+cy))
        field.SetTextAngleDegrees(90 if y2-y1>x2-x1 else 0)
    else:
        best=None
        near=[a for a in keep[layer] if overlap(a,boxes[ref],10)]
        for angle in (0,90):
            field.SetTextAngleDegrees(angle)
            field.SetPosition(v(OX+cx,OY+cy))
            l,t,r,b=silk_bounds(field)
            for dx in range(-24,25):
                for dy in range(-24,25):
                    x,y=dx*.25,dy*.25
                    score=x*x+y*y+.5*bool(angle)
                    if best and score>=best[0]:continue
                    box=l+x,t+y,r+x,b+y
                    if not inside(box) or any(overlap(box,a,.18) for a in near):continue
                    best=(score,x,y,angle)
        if best:
            _,x,y,angle=best
            field.SetPosition(v(OX+cx+x,OY+cy+y))
            field.SetTextAngleDegrees(angle)
        else:
            # DIP centers and the narrow panel gap are clear in native DRC.
            field.SetTextAngleDegrees(90)
            field.SetPosition(v(OX+cx,OY+cy))
    keep[layer].append(silk_bounds(field))

text('PLACEMENT STUDY - UNROUTED',W/2,-7,size=1.5)
text('101.6 x 144.78 mm | 1 inch x 1 inch panel grid | 6 rows',W/2,-3,size=1)
text('F = pots, switches and jacks; B = all support components',W/2,H+4,size=1)
text('NOT FOR FABRICATION: switch wiring, brackets, heatsink and standoff TBD',W/2,H+7,size=1)
for name,b in reserved:
    for a,c in [((b[0],b[1]),(b[2],b[1])),((b[2],b[1]),(b[2],b[3])),((b[2],b[3]),(b[0],b[3])),((b[0],b[3]),(b[0],b[1]))]:line((OX+a[0],OY+a[1]),(OX+c[0],OY+c[1]),k.Dwgs_User,.12)
    text(name,(b[0]+b[2])/2,(b[1]+1.5 if name.startswith("U6") else b[3]-1.3),size=.7)

for caption,y in [('Pacemaker altered by xnor   ${GIT_SHA}',2.5),
                  ('https://github.com/x37v/x0x-pacemaker',5.5)]:
    stamp=text(caption,W/2,y,k.B_SilkS,1.2)
    stamp.SetMirrored(True)
    stamp.SetTextThickness(k.FromMM(.2))
add_values(fps)
collisions=[]
refs=list(boxes)
for i,a in enumerate(refs):
    for b in refs[i+1:]:
        if overlap(boxes[a],boxes[b],0):collisions.append([a,b])
outside=[r for r,b in boxes.items() if not inside(b)]
obstructions=[(r,name) for r,b in boxes.items() for name,area in reserved
              if r not in ('U6','U7') and overlap(b,area,0)]
if collisions or outside or obstructions:
    raise SystemExit(f'Placement failed: {collisions=} {outside=} {obstructions=}')
k.SaveBoard(str(ROOT/'pacemaker.kicad_pcb'),board)
report={'stage':'unrouted placement study','board_mm':[W,H], 'grid_pitch_mm':[GRID_PITCH,GRID_PITCH], 'grid_rows':len(grid), 'grid_columns':len(grid[0]), 'panel':panel,
        'footprints':len(fps),'unplaced':unplaced,'courtyard_box_overlaps':collisions,
        'outside_outline':outside,
        'placement':{ref:{'x_mm':p[0],'y_mm':p[1],'rotation':p[2],'side':p[3],'role':roles[ref]} for ref,p in sorted(placed.items())},
        'limits':['Courtyard packing is not routing or assembly validation.','Control wiring and mechanical mounting are provisional.','No tracks, vias, copper zones or manufacturing outputs.']}
(ROOT/'validation/placement.json').write_text(json.dumps(report,indent=2)+'\n')
# Panel-center drawing for grid review, deliberately not a drilling template.
svg=[f'<svg xmlns="http://www.w3.org/2000/svg" width="760" height="1140" viewBox="-8 -14 {W+16} {H+30}">',
     '<rect x="-8" y="-14" width="100%" height="100%" fill="#f9fafb"/>',
     f'<rect x="0" y="0" width="{W}" height="{H}" fill="white" stroke="#334155" stroke-width=".3"/>',
     f'<text x="{W/2}" y="-7" text-anchor="middle" font-family="sans-serif" font-size="3.2">4 columns × 6 rows · 1 inch square grid</text>']
for col in range(4):
    x=12.7+col*25.4
    svg.append(f'<path d="M{x},0 V{H}" stroke="#cbd5e1" stroke-width=".15" stroke-dasharray="1 1"/>')
for row in range(6):
    y=(H-5*25.4)/2+row*25.4
    svg.append(f'<path d="M0,{y} H{W}" stroke="#cbd5e1" stroke-width=".15" stroke-dasharray="1 1"/>')
for item in panel:
    ref=item['reference'];x=item['x_mm'];y=item['y_mm']
    color='#2563eb' if ref.startswith('VR') else '#059669' if ref.startswith('S') and ref in ('S1','S2','S3','S4') else '#b45309'
    svg.extend([f'<circle cx="{x}" cy="{y}" r="3" fill="white" stroke="{color}" stroke-width=".4"/>',
                f'<path d="M{x-1},{y} H{x+1} M{x},{y-1} V{y+1}" stroke="{color}" stroke-width=".2"/>',
                f'<text x="{x}" y="{y-5}" text-anchor="middle" font-family="sans-serif" font-size="2">{escape(labels.get(ref,ref))}</text>',
                f'<text x="{x}" y="{y+6}" text-anchor="middle" font-family="sans-serif" font-size="1.7" fill="#475569">{ref}</text>'])
svg.extend([f'<text x="{W/2}" y="{H+6}" text-anchor="middle" font-family="sans-serif" font-size="2.2">25.4 mm center spacing horizontally and vertically</text>',
            f'<text x="{W/2}" y="{H+11}" text-anchor="middle" font-family="sans-serif" font-size="1.9">Control centers only — not a panel drilling template</text>','</svg>'])
(ROOT/'preview').mkdir(exist_ok=True)
(ROOT/'preview/panel-grid.svg').write_text('\n'.join(svg)+'\n')
print(json.dumps({key:report[key] for key in ['footprints','unplaced','courtyard_box_overlaps','outside_outline']},indent=2))
