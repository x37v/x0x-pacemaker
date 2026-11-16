#!/usr/bin/env python3
"""Conservative initial routes: 45-degree/two-bend paths, no new vias.

Run with KiCad's bundled Python before external autorouting. Uses KiCad
shape collision checks for pads, routed tracks and every board/cutout edge.
Only joins through-hole pads; does not claim a complete or optimized route.
Ground is connected by pours. Native DRC must run after refilling zones.
"""
from pathlib import Path
from collections import defaultdict
import math
import json
import pcbnew as k
ROOT=Path(__file__).resolve().parents[1]
b=k.LoadBoard(str(ROOT/'pacemaker.kicad_pcb'))
assert not list(b.GetTracks()), 'Run only on the unrouted placement'
M=k.FromMM
CLEAR=M(.27)  # slight margin above the 0.25 mm design rule
EDGE=M(.52)  # conservative margin above OSH Park 2-layer 0.381 mm minimum
def point(p):return p.x,p.y
def box(shape):
    bb=shape.BBox();return bb.GetX(),bb.GetY(),bb.GetRight(),bb.GetBottom()
def near(a,c,gap):return a[0]<=c[2]+gap and a[2]>=c[0]-gap and a[1]<=c[3]+gap and a[3]>=c[1]-gap
pads=[];nets=defaultdict(list)
for f in b.GetFootprints():
    for p in f.Pads():
        poly=k.SHAPE_POLY_SET();p.TransformShapeToPolygon(poly,k.B_Cu,0,1000,k.ERROR_OUTSIDE)
        pads.append((p.GetNetCode(),poly,box(poly)))
        if p.GetNetCode() and p.GetNetname()!='GND' and not p.GetNetname().startswith('unconnected-'):
            nets[p.GetNetCode()].append((point(p.GetPosition()),f.GetReference(),p.GetNumber(),p.GetNetname()))
edges=[]
for item in list(b.GetDrawings())+[x for f in b.GetFootprints() for x in f.GraphicalItems()]:
    if item.GetLayer()==k.Edge_Cuts and isinstance(item,k.PCB_SHAPE):
        poly=k.SHAPE_POLY_SET();item.TransformShapeToPolygon(poly,k.Edge_Cuts,0,1000,k.ERROR_OUTSIDE)
        edges.append((poly,box(poly)))
tracks={k.F_Cu:[],k.B_Cu:[]}
parents={net:list(range(len(ps))) for net,ps in nets.items()}
def root(net,i):
    while parents[net][i]!=i:i=parents[net][i]
    return i
pairs=[]
for net,ps in nets.items():
    for i,a in enumerate(ps):
        for j in range(i):
            d=math.dist(a[0],ps[j][0]);pairs.append((d,net,i,j))
count=0
for dist,net,i,j in sorted(pairs):
    if root(net,i)==root(net,j):continue
    a,bb=nets[net][i][0],nets[net][j][0];name=nets[net][i][3]
    width=M(.8 if name in ('+5V','+V_IN','+V_RAW','-V_IN','-V_RAW') else .5 if name=='+3V3' else .25)
    dx,dy=bb[0]-a[0],bb[1]-a[1];sx=1 if dx>=0 else -1;sy=1 if dy>=0 else -1;diag=min(abs(dx),abs(dy))
    paths=[[a,(a[0]+sx*diag,a[1]+sy*diag),bb],
           [a,(bb[0]-sx*diag,bb[1]-sy*diag),bb],
           [a,(a[0],bb[1]),bb],[a,(bb[0],a[1]),bb]]
    for off in (M(1.27),-M(1.27),M(2.54),-M(2.54)):
        paths.extend([[a,(a[0]+off,a[1]),(a[0]+off,bb[1]),bb],
                      [a,(a[0],a[1]+off),(bb[0],a[1]+off),bb]])
    found=False
    for layer in (k.B_Cu,k.F_Cu):
        for path in paths:
            segs=[k.SHAPE_SEGMENT(k.VECTOR2I(*x),k.VECTOR2I(*y),width) for x,y in zip(path,path[1:]) if x!=y]
            valid=True
            for s in segs:
                sb=box(s)
                if sb[0]<M(50.5) or sb[1]<M(40.5) or sb[2]>M(151.1) or sb[3]>M(184.28):valid=False;break
                if any(near(sb,pb,CLEAR) and poly.Collide(s,CLEAR) for pn,poly,pb in pads if pn!=net):valid=False;break
                if any(near(sb,pb,EDGE) and poly.Collide(s,EDGE) for poly,pb in edges):valid=False;break
                if any(near(sb,tb,CLEAR) and shape.Collide(s,CLEAR) for tn,shape,tb in tracks[layer] if tn!=net):valid=False;break
            if not valid:continue
            for x,y in zip(path,path[1:]):
                if x==y:continue
                t=k.PCB_TRACK(b);t.SetStart(k.VECTOR2I(*x));t.SetEnd(k.VECTOR2I(*y));t.SetWidth(width);t.SetLayer(layer);t.SetNetCode(net);b.Add(t)
            for s in segs:tracks[layer].append((net,s,box(s)))
            parents[net][root(net,i)]=root(net,j);count+=1;found=True;break
        if found:break
b.BuildConnectivity();k.SaveBoard(str(ROOT/'pacemaker.kicad_pcb'),b)
report={'method':'KiCad geometry-checked initial paths; no vias','connections_added':count,
        'segments':sum(len(x) for x in tracks.values()),'ground':'filled separately','requires_native_drc':True}
(ROOT/'validation/initial-routing.json').write_text(json.dumps(report,indent=2)+'\n')
print(json.dumps(report))
