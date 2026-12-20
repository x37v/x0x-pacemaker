#!/usr/bin/env python3
"""Recreate this project's Eagle XML schematic in native KiCad 9 format.

Uses the embedded Eagle libraries, original pad mappings, and original layout.
The archived XML was decoded from Eagle 4.11 using Eagle Exhumer eagle_bin.py.
Run from any directory; writes the schematic, symbol library and library table.
"""
from pathlib import Path
import json
import math
import re
import uuid
import xml.etree.ElementTree as ET

ROOT = Path(__file__).resolve().parents[1]
SOURCE = ROOT / 'reference/pacemaker-eagle6.sch'
SCH = ET.parse(SOURCE).getroot().find('drawing/schematic')
SHEET = SCH.find('sheets/sheet')
assert len(SCH.findall('sheets/sheet')) == 1
LIBS = {l.get('name'): l for l in SCH.findall('libraries/library')}
PARTS = {p.get('name'): p for p in SCH.findall('parts/part')}
NS = uuid.UUID('7a6fa0c5-cc33-41fe-8f7a-a6be3d06aa7d')
def uid(key): return str(uuid.uuid5(NS, key))
def q(s): return json.dumps(str(s), ensure_ascii=False)
def n(v): return f'{float(v):.6f}'.rstrip('0').rstrip('.') or '0'
def f(e, k, default=0): return float(e.get(k, default))
def xy(e, suffix=''): return f(e, 'x'+suffix), f(e, 'y'+suffix)
def pt(p): return ' '.join(n(v) for v in p)
def world(p): return (round(p[0]+30.48,6), round(236.22-p[1],6))
def rotation(e):
    r=e.get('rot','R0')
    return float(re.search(r'R([\d.]+)',r)[1]), 'M' in r
def transform(p, e):
    a,m=rotation(e); a=math.radians(a)
    x,y=p
    if m: x=-x
    return (round(x*math.cos(a)-y*math.sin(a),6), round(x*math.sin(a)+y*math.cos(a),6))
def placed(p,e):
    x,y=transform(p,e)
    return world((x+f(e,'x'),y+f(e,'y')))
def effects(size=1.27, hide=False, justify=''):
    return f'(effects (font (size {n(size)} {n(size)})){" (justify "+justify+")" if justify else ""}{" (hide yes)" if hide else ""})'
def stroke(w=.1524): return f'(stroke (width {n(w)}) (type default))'
def prop(name,value,p=(0,0),a=0,hide=False,size=1.27,justify=''):
    return f'(property {q(name)} {q(value)} (at {pt(p)} {n(a)}) {effects(size,hide,justify)})'
def arc_points(e):
    p1,p2=xy(e,'1'),xy(e,'2'); theta=math.radians(f(e,'curve'))
    if not theta: return [p1,p2]
    dx,dy=p2[0]-p1[0],p2[1]-p1[1]
    cx=(p1[0]+p2[0])/2-dy/(2*math.tan(theta/2))
    cy=(p1[1]+p2[1])/2+dx/(2*math.tan(theta/2))
    a=math.atan2(p1[1]-cy,p1[0]-cx); radius=math.hypot(p1[0]-cx,p1[1]-cy)
    return [p1,(cx+radius*math.cos(a+theta/2),cy+radius*math.sin(a+theta/2)),p2]
def graphic(e):
    tag=e.tag; w=f(e,'width',.1524)
    if tag=='wire':
        ps=arc_points(e)
        if len(ps)==3:
            return f'(arc (start {pt(ps[0])}) (mid {pt(ps[1])}) (end {pt(ps[2])}) {stroke(w)} (fill (type none)))'
        return f'(polyline (pts (xy {pt(ps[0])}) (xy {pt(ps[1])})) {stroke(w)} (fill (type none)))'
    if tag=='circle':
        return f'(circle (center {pt(xy(e))}) (radius {n(f(e,"radius"))}) {stroke(w)} (fill (type none)))'
    if tag=='rectangle':
        assert not e.get('rot')
        return f'(rectangle (start {pt(xy(e,"1"))}) (end {pt(xy(e,"2"))}) {stroke(0)} (fill (type outline)))'
    if tag=='polygon':
        vs=e.findall('vertex'); assert not any(f(v,'curve') for v in vs)
        ps=[xy(v) for v in vs]; ps.append(ps[0])
        return f'(polyline (pts {" ".join("(xy "+pt(p)+")" for p in ps)}) {stroke(w)} (fill (type outline)))'
    if tag=='text':
        if (e.text or '').startswith('>'): return ''
        a,m=rotation(e); assert not m
        return f'(text {q(e.text or "")} (at {pt(xy(e))} {n(a)}) {effects(f(e,"size"),justify="left bottom")})'
    if tag=='pin': return ''
    raise ValueError(f'Unsupported graphic: {ET.tostring(e)}')

def part_info(p):
    l=LIBS[p.get('library')]
    ds=next(d for d in l.findall('devicesets/deviceset') if d.get('name')==p.get('deviceset'))
    dv=next(d for d in ds.findall('devices/device') if d.get('name','')==p.get('device',''))
    gates=ds.findall('gates/gate')
    symbols={g.get('name'):next(s for s in l.findall('symbols/symbol') if s.get('name')==g.get('symbol')) for g in gates}
    connects={(c.get('gate'),c.get('pin')):c.get('pad').split() for c in dv.findall('connects/connect')}
    return ds,dv,gates,symbols,connects

INFO={name:part_info(p) for name,p in PARTS.items()}
SUPPLY={name for name,p in PARTS.items() if p.get('library')=='supply2'}
REF={name:(f'#PWR{i:03}' if name in SUPPLY else name if name[-1].isdigit() else name+'1') for i,name in enumerate(PARTS,1)}
assert len(set(REF.values()))==len(REF)
NET_NAMES={'PE':'GND','V+':'+12V','V-':'-12V'}
PIN_TYPES={'nc':'no_connect','in':'input','out':'output','io':'bidirectional','oc':'open_collector','pwr':'power_in','power_out':'power_out','pas':'passive','hiz':'tri_state','sup':'power_in'}
PIN_LENGTH={'point':0,'short':2.54,'middle':5.08,'long':7.62}
SYMBOLS={}; PART_LIB={}
for name,p in PARTS.items():
    ds,dv,gates,syms,connects=INFO[name]
    key=(p.get('library'),p.get('deviceset'),p.get('device',''))
    libname=re.sub(r'[^A-Za-z0-9_+-]','_', '__'.join(key))
    PART_LIB[name]=libname
    if libname in SYMBOLS: continue
    body=[]
    for unit,g in enumerate(gates,1):
        gn=g.get('name'); sy=syms[gn]
        elems=[graphic(e) for e in sy if e.tag!='pin']
        for pin in sy.findall('pin'):
            pn=pin.get('name'); pads=connects.get((gn,pn),['1'] if name in SUPPLY else [])
            assert pads, (name,gn,pn)
            angle,_=rotation(pin)
            direction=pin.get('direction','io')
            # LM339 outputs are open collector; the Eagle library incorrectly calls them 'out'.
            if p.get('deviceset')=='COMPARATOR/QUAD' and pn=='OUT': direction='oc'
            if p.get('deviceset')=='78XX': direction='power_out' if pn=='OUT' else 'pwr'
            if p.get('deviceset') in ('1/8"JACK/MONO/SWITCHED','SWITCH/DPDT/ON-ON-ON'): direction='pas'
            if p.get('deviceset') in ('7400','7414') and pn in ('A','B','Y'): direction='out' if pn=='Y' else 'in'
            if p.get('deviceset')=='555':
                direction={'GND':'pwr','VCC':'pwr','OUT':'out','DISCHG':'oc'}.get(pn,'in')
            vis=pin.get('visible','both')
            shape={'none':'line','dot':'inverted','clk':'clock','dotclk':'inverted_clock'}.get(pin.get('function','none'))
            assert shape
            for pad in pads:
                elems.append(f'(pin {PIN_TYPES[direction]} {shape} (at {pt(xy(pin))} {n(angle)}) (length {n(PIN_LENGTH[pin.get("length","long")])}) (name {q(pn)} {effects(1.016,vis in ("off","pad"))}) (number {q(pad)} {effects(1.016,vis in ("off","pin"))}))')
        body.append(f'(symbol {q(libname+"_"+str(unit)+"_1")} '+ '\n'.join(elems)+')')
    allpins=[pin for sy in syms.values() for pin in sy.findall('pin')]
    hide_names=all(pin.get('visible','both') in ('off','pad') for pin in allpins)
    hide_numbers=all(pin.get('visible','both') in ('off','pin') for pin in allpins)
    visibility=f'(pin_names (offset 1.016){" (hide yes)" if hide_names else ""})'+('(pin_numbers (hide yes))' if hide_numbers else '')
    SYMBOLS[libname]=f'(symbol {q(libname)} {"(power)" if name in SUPPLY else ""} {visibility} (in_bom {"no" if name in SUPPLY else "yes"}) (on_board {"no" if name in SUPPLY else "yes"})\n'+prop('Reference','#PWR' if name in SUPPLY else ds.get('prefix','J'),hide=name in SUPPLY)+'\n'+prop('Value',ds.get('name'),hide=True)+'\n'+'\n'.join(body)+')'

items=[]; PIN_POS={}; INST={}
for inst in SHEET.findall('instances/instance'):
    name,gn=inst.get('part'),inst.get('gate'); p=PARTS[name]
    ds,dv,gates,syms,connects=INFO[name]
    unit=next(i for i,g in enumerate(gates,1) if g.get('name')==gn)
    sy=syms[gn]; angle,mirror=rotation(inst); pos=world(xy(inst)); libname=PART_LIB[name]
    # KiCad's mirror-y reflects the local x axis; rotation is applied after reflection.
    mir='(mirror y)' if mirror else ''
    value=p.get('value',ds.get('name')+p.get('device',''))
    if name in SUPPLY: value=NET_NAMES.get(ds.get('name'),ds.get('name'))
    fields=[]
    for field,token,val in [('Reference','>NAME',REF[name]),('Value','>VALUE',value)]:
        marker=next((e for e in sy.findall('text') if e.text in ([token,'>PART'] if field=='Reference' else [token])),None)
        override=next((e for e in inst.findall('attribute') if e.get('name')==('NAME' if field=='Reference' else 'VALUE')),None)
        if override is not None:
            fp=world(xy(override)); fa,_=rotation(override); size=f(override,'size',1.27)
        elif marker is not None:
            fp=placed(xy(marker),inst); ma,_=rotation(marker); fa=(angle-ma if mirror else angle+ma)%360; size=f(marker,'size',1.27)
        else: fp=pos; fa=0; size=1.27
        # Upright fields centered vertically on Eagle's baseline-height midpoint.
        fa=fa%180
        fp=(fp[0]+(.5*size if fa==90 else 0),fp[1]-(.5*size if fa==0 else 0))
        hidden=(name in SUPPLY and field=='Reference') or marker is None or not val
        justify='left'
        dsname=ds.get('name')
        if dsname in ('RESISTOR','CAPACITOR','CAPACITOR-POL','DIODE'):
            center=placed((0,-1.27) if dsname.startswith('CAPACITOR') else (0,0),inst)
            vertical=(angle%180==0) if dsname.startswith('CAPACITOR') else (angle%180==90)
            if vertical:
                fp=(center[0]+3.048+len(val)*.4,center[1]+(-1.27 if field=='Reference' else 1.27)); justify=''
            else:
                fp=(center[0],center[1]+(-2.794 if field=='Reference' else 2.794)); justify=''
            fa=0; size=1.016 if field=='Value' and len(val)>7 else 1.27
        elif dsname=='POT' and gn=='G$1':
            fp=(pos[0]+(6.35 if mirror else -6.35),pos[1]+(-1.27 if field=='Reference' else 1.27))
            fa=0; size=1.27; justify=''
        elif dsname in ('7400','7414') and gn not in ('G$5','G$7'):
            fp=(pos[0],pos[1]+(-5.588 if field=='Reference' else 5.588))
            fa=0; size=1.27; justify=''
        elif dsname.startswith('JMP/') or dsname=='1/8"JACK/MONO/SWITCHED':
            corners=[placed(xy(w,k),inst) for w in sy.findall('wire') for k in ('1','2')]
            cx=(min(v[0] for v in corners)+max(v[0] for v in corners))/2
            if dsname=='1/8"JACK/MONO/SWITCHED': cx=placed((2.54,0),inst)[0]
            fp=(cx,min(v[1] for v in corners)-2.032) if field=='Reference' else (cx,max(v[1] for v in corners)+2.54)
            fa=0; size=1.27; justify=''
        # KiCad stores field orientation relative to its parent symbol.
        # Mirroring also reverses horizontal justification.
        if name in ('R8','R9','R10','R30','R34'):
            fp=(pos[0]+3.81,pos[1]+(-1.27 if field=='Reference' else 1.27)); size=1.016
        if name in SUPPLY and dsname=='+5V' and abs(pos[0]-96.52)<.001 and pos[1]>160 and field=='Value':
            fp=(pos[0]+5.08,pos[1]); fa=0; size=1.27; justify=''
        if mirror and justify in ('left','right'): justify={'left':'right','right':'left'}[justify]
        fields.append(prop(field,val,fp,(fa+angle)%180,hidden,min(size,1.524),justify=justify))
    fields += [prop('Footprint','',pos,hide=True),prop('Datasheet','',pos,hide=True),prop('Eagle_Package',dv.get('package',''),pos,hide=True),prop('Eagle_Reference',name,pos,hide=True)]
    pininst=[]
    for pin in sy.findall('pin'):
        pn=pin.get('name'); PIN_POS[(name,gn,pn)]=placed(xy(pin),inst)
        for pad in connects.get((gn,pn),['1'] if name in SUPPLY else []):
            pininst.append(f'(pin {q(pad)} (uuid {uid("pin:"+name+":"+gn+":"+pad)}))')
    items.append(f'(symbol (lib_id {q("pacemaker:"+libname)}) (at {pt(pos)} {n(angle)}) (unit {unit}) {mir} (in_bom {"no" if name in SUPPLY else "yes"}) (on_board {"no" if name in SUPPLY else "yes"}) (dnp no) (uuid {uid("instance:"+name+":"+gn)})\n'+ '\n'.join(fields+pininst)+f'\n(instances (project "pacemaker" (path "/{NS}" (reference {q(REF[name])}) (unit {unit})))))')
    INST[(name,gn)]=inst

connected=set(); wirecount=0; junctions=set()
for net in SHEET.findall('nets/net'):
    netname=NET_NAMES.get(net.get('name'),net.get('name'))
    for si,seg in enumerate(net.findall('segment')):
        anchors=[]
        for pr in seg.findall('pinref'):
            key=(pr.get('part'),pr.get('gate'),pr.get('pin'))
            assert key in PIN_POS,key
            anchors.append(PIN_POS[key]); connected.add(key)
        for w in seg.findall('wire'):
            assert not w.get('curve')
            a,b=world(xy(w,'1')),world(xy(w,'2')); anchors.append(a)
            items.append(f'(wire (pts (xy {pt(a)}) (xy {pt(b)})) {stroke(0)} (uuid {uid("wire:"+str(wirecount))}))'); wirecount+=1
        for j in seg.findall('junction'):
            jp=world(xy(j))
            if jp in junctions: continue
            junctions.add(jp)
            items.append(f'(junction (at {pt(jp)}) (diameter 0) (color 0 0 0 0) (uuid {uid("junction:"+pt(jp))}))')
        assert anchors,(netname,si)
        # The only multi-segment nets are supplies, joined by native power symbols.
        # Ordinary nets use KiCad's automatic names; validation compares memberships.
        assert len(net.findall('segment'))==1 or net.get('name') in ('PE','+5V','V+','V-')

# Explicitly mark unused contacts, including pot mounting tabs, as in the source.
for key,pos in PIN_POS.items():
    if key not in connected:
        items.append(f'(no_connect (at {pt(pos)}) (uuid {uid("nc:"+":".join(key))}))')
for i,e in enumerate(SHEET.find('plain')):
    assert e.tag=='text'
    items.append(f'(text {q(e.text)} (at 45 {270+i*7} 0) {effects(3.5,justify="left bottom")} (uuid {uid("plain:"+str(i))}))')

# J0 supplies the external rails. These flags describe that source for KiCad ERC.
flagname='PWR_FLAG'
flag_graphic='(polyline (pts (xy 0 0) (xy 0 1.27) (xy -1.27 1.905) (xy 0 2.54) (xy 1.27 1.905) (xy 0 1.27)) (stroke (width 0.1524) (type default)) (fill (type none)))'
flag_pin='(pin power_out line (at 0 0 90) (length 0) (name "pwr" (effects (font (size 1.27 1.27)))) (number "1" (effects (font (size 1.27 1.27)))))'
SYMBOLS[flagname]='(symbol "PWR_FLAG" (power) (pin_numbers (hide yes)) (pin_names (offset 0) (hide yes)) (in_bom no) (on_board no) '+prop('Reference','#FLG',hide=True)+prop('Value','PWR_FLAG',hide=True)+'(symbol "PWR_FLAG_1_1" '+flag_graphic+flag_pin+'))'

items.append(f'(text "External power via J0" (at 365.76 210.82 0) {effects(1.27,justify="left")} (uuid {uid("power-note")}))')
for i,rail in enumerate(('+12V','GND','-12V'),1):
    pos=(375.92,215.9+i*10.16); ref=f'#FLG0{i}'
    items.append(f'(symbol (lib_id "pacemaker:PWR_FLAG") (at {pt(pos)} 0) (unit 1) (in_bom no) (on_board no) (dnp no) (uuid {uid(ref)}) '+prop('Reference',ref,pos,hide=True)+prop('Value','PWR_FLAG',pos,hide=True)+f'(pin "1" (uuid {uid(ref+":pin")})) (instances (project "pacemaker" (path "/{NS}" (reference {q(ref)}) (unit 1)))))')
    items.append(f'(global_label {q(rail)} (shape input) (at {pt(pos)} 180) {effects(1.27,justify="right")} (uuid {uid("flaglabel:"+rail)}))')

embedded=[]
for name,s in SYMBOLS.items():
    embedded.append(s.replace('(symbol '+q(name), '(symbol '+q('pacemaker:'+name),1))
out=f'(kicad_sch (version 20250114) (generator "eeschema") (generator_version "9.0") (uuid {NS}) (paper "A3")\n(title_block (title "x0x-heart pacemaker") (date "2014-02-24") (rev "KiCad redraw") (company "Open Music Labs") (comment 1 "Converted from the original Eagle schematic; original circuit and pin mapping preserved."))\n(lib_symbols\n'+ '\n'.join(embedded)+')\n'+ '\n'.join(items)+f'\n(sheet_instances (path "/" (page "1"))) (embedded_fonts no))\n'
if __name__ == '__main__':
    (ROOT/'pacemaker.kicad_sch').write_text(out)
    (ROOT/'pacemaker.kicad_sym').write_text('(kicad_symbol_lib (version 20241209) (generator "kicad_symbol_editor")\n'+'\n'.join(SYMBOLS.values())+'\n)\n')
    (ROOT/'sym-lib-table').write_text('(sym_lib_table (version 7) (lib (name "pacemaker")(type "KiCad")(uri "${KIPRJMOD}/pacemaker.kicad_sym")(options "")(descr "Original Open Music Labs pacemaker symbols")))\n')
    print(f'Wrote {len(PARTS)-len(SUPPLY)} components, {len(SUPPLY)} supply symbols, {len(INST)} instances, {wirecount} wires, {len(SYMBOLS)} embedded library symbols.')
