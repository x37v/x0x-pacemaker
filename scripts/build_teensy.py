#!/usr/bin/env python3
"""Generate the three-sheet Teensy revision. Overwrites schematic/library files.

The original converter provides untouched source geometry and pin mappings.
Removed conversion circuitry is replaced with named nets to a controller sheet.
"""
import math
import json
import convert_schematic as b
from kicad_sexp import parse,dump,child,children,value,property_value

ROOT=b.ROOT
FOOTPRINTS=json.loads((ROOT/'footprint-plan.json').read_text()) if (ROOT/'footprint-plan.json').exists() else {}
q,n,pt,uid,effects,prop,stroke=b.q,b.n,b.pt,b.uid,b.effects,b.prop,b.stroke
REMOVE={'U2','U3','C1','C2','C4','C8','C13'}|{f'R{i}' for i in list(range(1,19))+list(range(35,43))}|{f'D{i}' for i in range(1,5)}
NET_RENAME={'V+':'+V_IN','V-':'-V_IN','PE':'GND','N$32':'PWM_ENV_5V','N$33':'PWM_CUTOFF_5V','N$34':'PWM_ACCENT_5V','N$35':'PWM_DECAY_5V','N$44':'CV_ENV','N$43':'CV_ACCENT','N$42':'CV_CUTOFF','N$41':'CV_DECAY'}
JACKS={name for name,part in b.PARTS.items() if 'JACK' in part.get('deviceset','')}
REPLACE=REMOVE|JACKS|{'J0'}
NET_RENAME.update({'N$66':'GATE_IN','N$68':'ACCENT_GATE','N$70':'SLIDE_GATE','N$84':'PITCH_CV','N$36':'VCF_AUDIO_IN','N$59':'VCF_AUDIO_OUT','N$60':'VCA_AUDIO_OUT'})
LIBS=dict(b.SYMBOLS)
PINS={}
MECHANICAL_VALUES={'ACCENT1': 'Header 1x3', 'CUTOFF1': 'Header 1x3', 'DECAY1': 'Header 1x3', 'ENVMOD1': 'Header 1x3', 'RES1': 'Header 1x3', 'RES2': 'Header 1x3', 'TUNE1': 'Header 1x3', 'VOL1': 'Header 1x3', 'J3': 'Header 1x3', 'J6': 'Header 1x3', 'J1': 'Header 1x6', 'J2': 'Header 1x6', 'J7': 'Header 1x2', 'J8': 'Header 1x2', 'J20': 'Ground mount (provisional)', 'J22': 'Ground mount (provisional)', 'J23': 'Ground mount (provisional)', 'S1': 'ON-ON-ON', 'S2': 'ON-ON-ON'}
seq=0

def label(items,name,pos,angle=0):
    global seq
    seq+=1
    items.append(f'(global_label {q(name)} (shape bidirectional) (at {pt(pos)} {angle}) {effects(1.016,justify="left" if angle==0 else "right")} (uuid {uid("newlabel:"+str(seq))}))')
def wire(items,a,c):
    global seq
    if a==c:return
    seq+=1
    items.append(f'(wire (pts (xy {pt(a)}) (xy {pt(c)})) {stroke(0)} (uuid {uid("newwire:"+str(seq))}))')
def note(items,text,x,y,size=1.27):
    global seq
    seq+=1
    items.append(f'(text {q(text)} (at {n(x)} {n(y)} 0) {effects(size,justify="left")} (uuid {uid("note:"+str(seq))}))')
def nc(items,pos,key):
    items.append(f'(no_connect (at {pt(pos)}) (uuid {uid("newnc:"+key)}))')
def junction(items,pos):
    global seq
    seq+=1
    items.append(f'(junction (at {pt(pos)}) (diameter 0) (color 0 0 0 0) (uuid {uid("newjunction:"+str(seq))}))')
def pin(num,name,x,y,angle,kind='passive',length=2.54):
    return f'(pin {kind} line (at {x} {y} {angle}) (length {length}) (name {q(name)} {effects(1.016)}) (number {q(num)} {effects(1.016)}))'
def poly(points):return '(polyline (pts '+' '.join('(xy '+pt(p)+')' for p in points)+f') {stroke(.254)} (fill (type none)))'
def rectangle(x1,y1,x2,y2):return f'(rectangle (start {x1} {y1}) (end {x2} {y2}) {stroke(.254)} (fill (type background)))'
def lib(name,units,hide=False):
    prefix={'R':'R','ShortR':'R','Link':'JP','Expansion4':'J','Expansion6':'J','SignalDiode':'D','C':'C','C_POL':'C','C_POL_REV':'C','Schottky':'D','Banana':'J','SW_SPDT':'S','MTA156_4':'J','Ferrite':'FB'}.get(name,'U')
    LIBS[name]=f'(symbol {q(name)} (pin_names (offset 1.016){" (hide yes)" if hide else ""}) (in_bom yes) (on_board yes) '+prop('Reference',prefix,hide=True)+prop('Value',name,hide=True)+' '.join(f'(symbol {q(name+"_"+str(i)+"_1")} {s})' for i,s in enumerate(units,1))+')'

def place(items,name,ref,val,x,y,unit=1,angle=0,path=None,fields=None):
    pos=x,y
    fields=fields or ((x,y-5.08),(x,y+5.08))
    node=parse(LIBS[name]); pinlist=[]; positions={}
    for section in children(node,'symbol'):
        u=int(value(section[1]).rsplit('_',2)[1])
        if u not in (0,unit):continue
        for p in children(section,'pin'):
            number=value(child(p,'number')[1]); at=child(p,'at'); px,py=map(float,at[1:3]); a=math.radians(angle)
            positions[number]=(round(x+px*math.cos(a)-py*math.sin(a),6),round(y-px*math.sin(a)-py*math.cos(a),6))
            pinlist.append(f'(pin {q(number)} (uuid {uid(ref+":"+str(unit)+":"+number)}))')
    properties=prop('Reference',ref,fields[0],angle%180,size=1.016)+prop('Value',val,fields[1],angle%180,size=1.016)+prop('Footprint','',pos,hide=True)+prop('Datasheet','',pos,hide=True)
    items.append(f'(symbol (lib_id {q("pacemaker:"+name)}) (at {x} {y} {angle}) (unit {unit}) (in_bom yes) (on_board yes) (dnp no) (uuid {uid("newinstance:"+ref+":"+str(unit))}) {properties} '+''.join(pinlist)+f'(instances (project "pacemaker" (path "/{b.NS}{"/"+path if path else ""}" (reference {q(ref)}) (unit {unit})))))')
    PINS.setdefault(ref,{}).update(positions)
    return positions

# Shared primitive symbols; pin numbers follow the named device data sheets.
lib('R',[rectangle(-2.54,1.016,2.54,-1.016)+pin('1','',-5.08,0,0)+pin('2','',5.08,0,180)],True)
lib('C',[poly([(-.762,-2.54),(-.762,2.54)])+poly([(.762,-2.54),(.762,2.54)])+pin('1','',-5.08,0,0,length=4.318)+pin('2','',5.08,0,180,length=4.318)],True)
for name,side in [('C_POL',1),('C_POL_REV',-1)]:
    lib(name,[poly([(-.762,-2.54),(-.762,2.54)])+poly([(.762,-2.54),(.762,2.54)])+poly([(side*2,-2),(side*4,-2)])+poly([(side*3,-3),(side*3,-1)])+pin('1','',-5.08,0,0,length=4.318)+pin('2','',5.08,0,180,length=4.318)],True)
lib('Schottky',[poly([(-1.27,0),(1.27,1.905),(1.27,-1.905),(-1.27,0)])+poly([(-2.032,1.905),(-1.27,1.905),(-1.27,-1.905),(-.508,-1.905)])+pin('1','K',-5.08,0,0,length=3.81)+pin('2','A',5.08,0,180,length=3.81)],True)
lib('ShortR',[rectangle(-1.27,.635,1.27,-.635)+pin('1','',-2.54,0,0,length=1.27)+pin('2','',2.54,0,180,length=1.27)],True)
for count in (4,6):
    half=count*2.54
    lib(f'Expansion{count}',[rectangle(-5.08,half,5.08,-half)+''.join(
        pin(str(i+1),'',10.16,round(half-2.54-i*5.08,2),180,length=5.08) for i in range(count))],True)
lib('Link',[rectangle(-2.54,1.27,2.54,-1.27)+pin('1','',-5.08,0,0)+pin('2','',5.08,0,180)],True)
lib('SignalDiode',[poly([(-1.27,0),(1.27,1.905),(1.27,-1.905),(-1.27,0)])+poly([(-1.27,1.905),(-1.27,-1.905)])+pin('1','K',-5.08,0,0,length=3.81)+pin('2','A',5.08,0,180,length=3.81)],True)
lib('Ferrite',[rectangle(-2.54,1.27,2.54,-1.27)+poly([(-1.27,-1.27),(1.27,1.27)])+pin('1','',-5.08,0,0)+pin('2','',5.08,0,180)],True)
lib('MTA156_4',[rectangle(-5.08,10.16,5.08,-10.16)+''.join(pin(str(i+1),name,10.16,7.62-i*5.08,180,length=5.08) for i,name in enumerate(['+V','0V','0V','-V']))])
# One conductive terminal per socket: no sleeve or switching contact.
lib('Banana',[f'(circle (center 0 0) (radius 1.778) {stroke(.508)} (fill (type none)))'+pin('1','',7.62,0,180,length=5.842)],True)
lib('SW_SPDT',[poly([(5.08,0),(2.54,0),(-4.318,4.826)])+
    f'(circle (center -5.08 5.08) (radius .762) {stroke(.254)} (fill (type none)))'+
    f'(circle (center -5.08 -5.08) (radius .762) {stroke(.254)} (fill (type none)))'+
    pin('1','CV',-10.16,5.08,0,length=5.08)+pin('2','COM',10.16,0,180,length=5.08)+
    pin('3','FULL',-10.16,-5.08,0,length=5.08)])
ops=[]
for out,inv,non in [('1','2','3'),('7','6','5'),('8','9','10'),('14','13','12')]:
    ops.append(poly([(-5.08,5.08),(-5.08,-5.08),(5.08,0),(-5.08,5.08)])+pin(non,'+',-10.16,2.54,0,length=5.08)+pin(inv,'-',-10.16,-2.54,0,length=5.08)+pin(out,'OUT',10.16,0,180,'output',5.08))
ops.append(rectangle(-5.08,5.08,5.08,-5.08)+pin('4','VDD',0,10.16,270,'power_in',5.08)+pin('11','VSS',0,-10.16,90,'power_in',5.08))
lib('MCP6004',ops)
buff=[]
for oe,inp,out in [('1','2','3'),('4','5','6'),('10','9','8'),('13','12','11')]:
    buff.append(poly([(-5.08,5.08),(-5.08,-5.08),(5.08,0),(-5.08,5.08)])+pin(inp,'A',-10.16,0,0,'input',5.08)+pin(out,'Y',10.16,0,180,'tri_state',5.08)+pin(oe,'~{OE}',0,-10.16,90,'input',7.62))
buff.append(rectangle(-5.08,5.08,5.08,-5.08)+pin('14','VCC',0,10.16,270,'power_in',5.08)+pin('7','GND',0,-10.16,90,'power_in',5.08))
lib('74AHCT125',buff)
# Header-position numbering, clockwise from top-left GND viewed USB-up.
left=['GND','0','1','2/PWM','3/PWM','4/PWM','5/PWM','6','7','8','9','10','11','12']
right=['VIN','GND','3V3','23/A9','22/A8','21/A7','20/A6','19/A5','18/A4','17/A3','16/A2','15/A1','14/A0','13']
teensy=rectangle(-17.78,38.1,17.78,-38.1)
for i,name in enumerate(left):teensy+=pin(str(i+1),name,-22.86,33.02-i*5.08,0,'power_in' if name=='GND' else 'output' if '/PWM' in name else 'bidirectional',5.08)
for i,name in enumerate(right):teensy+=pin(str(28-i),name,22.86,33.02-i*5.08,180,'power_in' if name in ('VIN','GND') else 'power_out' if name=='3V3' else 'input' if name in ('14/A0','15/A1','16/A2','17/A3') else 'bidirectional',5.08)
lib('Teensy_4_0_Header28',[teensy])

# Remove obsolete components, their private power symbols, and affected wiring.
removed_supply=set(); segments=[]
for net in b.SHEET.findall('nets/net'):
    for segment in net.findall('segment'):
        prs=segment.findall('pinref'); affected=any(p.get('part') in REPLACE for p in prs)
        if affected:removed_supply.update(p.get('part') for p in prs if p.get('part') in b.SUPPLY)
        segments.append((net.get('name'),segment,affected))
removed_ref={b.REF[r] for r in REPLACE|removed_supply}
removed_pos={p for key,p in b.PIN_POS.items() if key[0] in REPLACE|removed_supply}
root=[]
for s in b.items:
    node=parse(s); kind=node[0]
    if kind in ('wire','junction','text'):continue
    if kind=='symbol' and property_value(node,'Reference') in removed_ref:continue
    if kind=='no_connect' and tuple(map(float,child(node,'at')[1:3])) in removed_pos:continue
    if kind=='global_label':
        # Original external power flags are retained but relabeled.
        node[1]=q({'+12V':'+V_IN','-12V':'-V_IN'}.get(value(node[1]),value(node[1])))
    if kind=='symbol':
        for p in children(node,'property'):
            if value(p[1])=='Value':
                p[2]=q({'+12V':'+V_IN','-12V':'-V_IN'}.get(value(p[2]),value(p[2])))
                if property_value(node,'Reference') in MECHANICAL_VALUES:p[2]=q(MECHANICAL_VALUES[property_value(node,'Reference')])
                if property_value(node,'Reference')=='U6':p[2]=q('L7805CV + heatsink')
                if property_value(node,'Reference') in ('C10','C12'):p[2]=q('100uF/35V')
    root.append(dump(node))
for name,segment,affected in segments:
    # Keep signal wires into retained circuitry, landing on the new socket's
    # terminal at the exact old tip position. Only obsolete sleeve/normal
    # wiring and the replaced CV converter wiring need reconstruction.
    prs=segment.findall('pinref')
    preserve_signal=name not in ('PE','+5V','V+','V-') and any(p.get('part') in JACKS for p in prs) and any(p.get('part') not in REPLACE|b.SUPPLY for p in prs)
    if name=='N$10':
        wire(root,(149.86,30.48),(152.4,30.48))
        wire(root,(152.4,30.48),(154.94,30.48))
        continue
    if name=='N$16':
        # The original drawing has only 5.08 mm between the two wiper pins.
        place(root,'ShortR','R72','100k',213.36,30.48,fields=((213.36,29.04),(213.36,31.92)))
        continue
    if name=='N$15':
        wire(root,(180.34,33.02),(182.88,33.02))
        wire(root,(182.88,33.02),(182.88,38.1))
        label(root,'DH',(182.88,38.1),180)
        wire(root,(190.5,38.1),(190.5,40.64))
        label(root,'DP',(190.5,40.64),180)
        continue
    if preserve_signal:
        for w in segment.findall('wire'):wire(root,b.world(b.xy(w,'1')),b.world(b.xy(w,'2')))
        for j in segment.findall('junction'):junction(root,b.world(b.xy(j)))
        continue
    if affected:
        net=NET_RENAME.get(name,name)
        for pr in segment.findall('pinref'):
            key=pr.get('part'),pr.get('gate'),pr.get('pin')
            if key[0] in REPLACE|b.SUPPLY:continue
            pos=b.PIN_POS[key]
            # Extend away from the body using the original pin orientation.
            sy=b.INFO[key[0]][3][key[1]]
            original_pin=next(p for p in sy.findall('pin') if p.get('name')==key[2])
            a=math.radians(b.rotation(original_pin)[0])
            dx,dy=b.transform((math.cos(a),math.sin(a)),b.INST[key[:2]])
            end=(round(pos[0]-5.08*dx,6),round(pos[1]+5.08*dy,6))
            wire(root,pos,end);label(root,net,end,180 if dx>0 else 0)
    else:
        for w in segment.findall('wire'):
            start,end=b.world(b.xy(w,'1')),b.world(b.xy(w,'2'))
            if name=='N$5' and end==(284.48,68.58):
                wire(root,start,(284.48,60.96))
                start=(284.48,60.96)
            wire(root,start,end)
        for j in segment.findall('junction'):junction(root,b.world(b.xy(j)))

# New hierarchical controller sheet. Signal labels are global across sheets.
SHEET_ID=uid('controller-sheet'); CHILD_ID=uid('controller-root')
root.append(f'(sheet (at 83.82 63.5) (size 66.04 27.94) (stroke (width .254) (type default)) (fill (color 0 0 0 0)) (uuid {SHEET_ID}) '+prop('Sheetname','Teensy CV controller',(83.82,62.23),size=1.27,justify='left')+prop('Sheetfile','controller.kicad_sch',(83.82,92.71),size=1.27,justify='left')+f'(instances (project "pacemaker" (path "/{b.NS}" (page "2")))))')
note(root,'TEENSY 4.0 REVISION\n4 CV inputs -> ADC -> hardware PWM\nPitch CV stays external and direct.',45.72,108,1.524)
note(root,'BANANA INPUTS: defined idle levels; no switched jacks.',45.72,118.11)
note(root,'SUPPLY: bipolar +/-12 V OR +/-15 V\nJ0 MTA-156: 1 = positive; 2/3 = GND; 4 = negative\nSame BOM for both supplies. No range switch.',262,207)
note(root,'U6: LINEAR 5 V REGULATOR, HEATSINK REQUIRED\nAt +15 V / 200 mA: about 2 W plus quiescent loss.\nKeep Teensy/PWM supply loops away from audio.',165,259)
note(root,'Original circuit: guest / Open Music Labs, 2014-02-24\nTeensy revision: external pitch; no DAC. Prototype schematic.',45,280,1.27)
note(root,'External power via J0',365.76,210.82)

# Panel sockets reuse original references, now with a single physical terminal.
jack_net={
    'ENVMOD_CV':'CV_ENV','CUTOFF_CV':'CV_CUTOFF',
    'ACCENT_CV':'CV_ACCENT_EXT','DECAY_CV':'CV_DECAY_EXT',
    'GATE_IN':'GATE_IN','ACCENT_IN':'ACCENT_GATE','SLIDE_IN':'SLIDE_GATE',
    'CV_IN':'PITCH_CV','VCF_IN':'VCF_AUDIO_IN',
    'VCF_OUT':'VCF_AUDIO_OUT','VCA_OUT':'VCA_AUDIO_OUT'}
for name,net in jack_net.items():
    oldtip=b.PIN_POS[(name,'G$1','5')]
    output=name in ('VCF_OUT','VCA_OUT')
    x=oldtip[0]+(7.62 if output else -7.62);y=oldtip[1]
    ps=place(root,'Banana',b.REF[name],'4mm banana',x,y,angle=180 if output else 0)
    if name in ('ENVMOD_CV','CUTOFF_CV','ACCENT_CV','DECAY_CV'):
        end=(oldtip[0]+5.08,y)
        wire(root,ps['1'],end);label(root,net,end)
    elif name in ('GATE_IN','ACCENT_IN','SLIDE_IN','CV_IN'):
        # The preserved original wire continues rightward from the tip.
        tap=(oldtip[0]+2.54,y);end=(tap[0],y+(7.62 if name=='CV_IN' else -7.62))
        wire(root,tap,end);junction(root,tap);label(root,net,end)

# Resistors replace the absent grounded switch contacts. R43 already biases gate.
for ref,val,net,x in [('R65','100k','ACCENT_GATE',60.96),
                     ('R66','100k','SLIDE_GATE',101.6),
                     ('R67','1M','PITCH_CV',142.24)]:
    ps=place(root,'R',ref,val,x,134.62,angle=90,fields=((x+8.89,133.35),(x+8.89,135.89)))
    top=(x,127);bottom=(x,142.24)
    wire(root,ps['2'],top);label(root,net,top)
    wire(root,ps['1'],bottom);label(root,'GND',bottom)

# Manual source selection preserves the original +5 V normals without
# pulling the patched source toward +5 V. Use break-before-make ON-ON switches.
for ch,ref,pull,y in [('ACCENT','S3','R68',182.88),('DECAY','S4','R69',233.68)]:
    sw=place(root,'SW_SPDT',ref,'CV / FULL (BBM)',91.44,y+2.54,
             fields=((91.44,y-7.62),(91.44,y+12.7)))
    for number,net in [('1','CV_'+ch+'_EXT'),('2','CV_'+ch),('3','+5V')]:
        pos=sw[number];end=(pos[0]+(5.08 if number=='2' else -2.54),pos[1])
        wire(root,pos,end);label(root,net,end,0 if number=='2' else 180)
    ps=place(root,'R',pull,'1M',63.5,y+15.24,angle=90,
             fields=((72.39,y+13.97),(72.39,y+16.51)))
    label(root,'CV_'+ch+'_EXT',ps['2']);label(root,'GND',ps['1'])
note(root,'S3/S4: CV = external input; FULL = original +5 V default.\nUse non-shorting (break-before-make) SPDT ON-ON switches.\nCV mode unpatched = 0 V; FULL isolates the banana socket.',45.72,263.525,1.016)

# Add local regulator bypass caps below the existing power stage.
for ref,val,x,rail in [('C18','330nF/50V',294.64,'+V_IN'),('C19','100nF/25V',330.2,'+5V')]:
    ps=place(root,'C',ref,val,x,246.38,angle=90,fields=((x+8.89,245.11),(x+8.89,247.65)))
    label(root,rail,ps['2']);label(root,'GND',ps['1'])

# Dedicated power-entry sheet, replacing the old Eurorack connector.
POWER_ID=uid('power-sheet'); POWER_ROOT=uid('power-root')
root.append(f'(sheet (at 345.44 50.8) (size 55.88 20.32) (stroke (width .254) (type default)) (fill (color 0 0 0 0)) (uuid {POWER_ID}) '+prop('Sheetname','MTA power and options',(345.44,49.53),size=1.27,justify='left')+prop('Sheetfile','power.kicad_sch',(345.44,72.39),size=1.27,justify='left')+f'(instances (project "pacemaker" (path "/{b.NS}" (page "3")))))')
power=[]
ps=place(power,'MTA156_4','J0','MTA-156 / 640445-4',45.72,63.5,path=POWER_ID,
         fields=((45.72,48.26),(45.72,78.74)))
for number,net in [('1','+V_RAW'),('2','GND'),('3','GND'),('4','-V_RAW')]:
    end=(ps[number][0]+10.16,ps[number][1]);wire(power,ps[number],end);label(power,net,end)
for ref,raw,filtered,y in [('FB1','+V_RAW','+V_IN',48.26),('FB2','-V_RAW','-V_IN',111.76)]:
    ps=place(power,'Ferrite',ref,'28C0236-0JW-10',119.38,y,path=POWER_ID)
    label(power,raw,ps['1'],180);label(power,filtered,ps['2'])
    idx=0 if ref=='FB1' else 1
    cap=place(power,'C',f'C{32+idx}','100nF/50V',170.18,y+15.24,angle=90,path=POWER_ID,
              fields=((182.88,y+13.97),(182.88,y+16.51)))
    label(power,filtered,cap['2']);label(power,'GND',cap['1'])
    # Series RC reservoir damps the bead/ceramic resonance; verify on hardware.
    rr=place(power,'R',f'R{70+idx}','2.2R',226.06,y, path=POWER_ID)
    label(power,filtered,rr['1'],180)
    cc=place(power,'C_POL_REV' if idx else 'C_POL',f'C{34+idx}','47uF/35V',246.38,y+15.24,angle=90,path=POWER_ID,
             fields=((259.08,y+13.97),(259.08,y+16.51)))
    wire(power,rr['2'],(246.38,y));wire(power,(246.38,y),cc['2']);label(power,'GND',cc['1'])
    # All new C symbols use 2 = rail-side. For negative reservoir mark the
    # ground terminal positive explicitly; footprints implement that mapping.
    note(power,'+ at GND (pin 1)' if idx else '+ at rail (pin 2)',271.78,y+24.13,1.016)
note(power,'POWER ENTRY | MTA-156 | +/-12 V OR +/-15 V',25.4,22.86,2.032)
note(power,'Pin 1 / triangle end = POSITIVE; pins 2/3 = 0 V; pin 4 = NEGATIVE.\nBoth ground contacts connect directly to the ground network.\nConnector is on the REAR of the PCB; view and cable polarity must match.',25.4,165.1,1.524)
note(power,'FB1/FB2: through-hole ferrite, 5 A rating, 10 milliohm maximum DCR.\nR70/C34 and R71/C35: damping branches; values are prototype starting points.\nBeads may be replaced by wire links for noise comparison. No bead in ground.\nKeep regulator bypass capacitors at U6. Verify filter ringing and load transients.',25.4,195.58,1.27)

# Assembly options on sheet 3. Only the tune resistor is inline on sheet 1.
wire(root,(152.4,30.48),(152.4,29.21))
junction(root,(152.4,30.48))
label(root,'AW',(152.4,29.21))
label(root,'RA',(91.44,38.1),180)
label(root,'RES_W',(284.48,60.96),180)
label(root,'VCF_MIX',(284.48,83.82),180)
note(power,'INTERFACE OPTIONS  /  See MODIFICATIONS.md',190.5,165.1,1.8)
for ref,val,x,y,left_net,right_net in [
    ('R73','499k',222.25,186.69,'DP','DH'),
    ('JP1','Short = stock',222.25,207.01,'DP','DH'),
    ('R74','180k',222.25,232.41,'RES_W','VCF_MIX'),
    ('R75','100k',316.23,207.01,'RA',None)]:
    pp=place(power,'Link' if ref=='JP1' else 'R',ref,val,x,y,path=POWER_ID)
    label(power,left_net,pp['1'],180)
    if right_net:label(power,right_net,pp['2'])
diode=place(power,'SignalDiode','D13','1N4148',367.03,207.01,path=POWER_ID)
boost=place(power,'Link','JP2','Short = boost',341.63,207.01,path=POWER_ID)
wire(power,pp['2'],boost['1'])
wire(power,boost['2'],diode['1'])
label(power,'AW',diode['2'])
note(power,'DP = decay pot, DH = decay header. Open JP1 for extended decay.\nR74 in parallel with R30 changes the VCF output mix. Omit for stock.',190.5,252.73)
note(power,'OPTIONAL ACCENT BOOST (DNP)\nAW = accent wiper, RA = RES2 pin 3.\nFit D13 and R75, then close JP2 to enable.',307.34,184.15)
ctrl=[]
def p(name,ref,val,x,y,**kwargs):return place(ctrl,name,ref,val,x,y,path=SHEET_ID,**kwargs)
def connect_net(name,pos,dx=0,dy=0,angle=None):
    if angle is None: angle=180 if dx<0 else 0
    end=round(pos[0]+dx,6),round(pos[1]+dy,6)
    wire(ctrl,pos,end);label(ctrl,name,end,angle)
def r(ref,val,x,y,vertical=False):return p('R',ref,val,x,y,angle=90 if vertical else 0,fields=((x+8.89,y-1.27),(x+8.89,y+1.27)) if vertical else None)
def c(ref,val,x,y):return p('C_POL' if ref=='C30' else 'C',ref,val,x,y,angle=90,fields=((x+8.89,y-1.27),(x+8.89,y+1.27)))

note(ctrl,'FOUR BUFFERED CV INPUTS | 0..5 V -> 0..3 V',20.32,17.78,1.778)
channels=['ENV','CUTOFF','ACCENT','DECAY']
for i,ch in enumerate(channels):
    y=40.64+i*53.34
    a=r(f'R{44+i*4}','100k 0.1%',43.18,y)
    connect_net('CV_'+ch,a['1'],-7.62)
    node=(63.5,y);wire(ctrl,a['2'],node)
    sh=r(f'R{45+i*4}','150k 0.1%',63.5,y+15.24,True)
    wire(ctrl,node,sh['2']);connect_net('GND',sh['1'],0,2.54)
    cap=c(f'C{20+i*2}','1nF C0G',86.36,y+15.24)
    wire(ctrl,node,(86.36,y));wire(ctrl,(86.36,y),cap['2']);connect_net('GND',cap['1'],0,2.54)
    # BAT41 in DO-35: pin 1 cathode, pin 2 anode.
    hi=p('Schottky',f'D{5+i*2}','BAT41',104.14,y-12.7,angle=270,fields=((115.57,y-13.97),(115.57,y-11.43)))
    lo=p('Schottky',f'D{6+i*2}','BAT41',104.14,y+15.24,angle=270,fields=((115.57,y+13.97),(115.57,y+16.51)))
    connect_net('+3V3',hi['1'],0,-2.54)
    wire(ctrl,hi['2'],(104.14,y));wire(ctrl,(104.14,y),lo['1'])
    connect_net('GND',lo['2'],0,2.54)
    wire(ctrl,(86.36,y),(104.14,y));junction(ctrl,(104.14,y))
    connect_net('SENSE_'+ch,(86.36,y),0,-5.08,180)
    op=p('MCP6004','U8','MCP6004',147.32,y+2.54,unit=i+1,fields=((147.32,y-5.08),(147.32,y+10.16)))
    non,inv,out=[('3','2','1'),('5','6','7'),('10','9','8'),('12','13','14')][i]
    wire(ctrl,(104.14,y),op[non])
    feedback=(162.56,y+17.78)
    wire(ctrl,op[out],(162.56,y+2.54));wire(ctrl,(162.56,y+2.54),feedback)
    wire(ctrl,feedback,(132.08,feedback[1]));wire(ctrl,(132.08,feedback[1]),(132.08,op[inv][1]));wire(ctrl,(132.08,op[inv][1]),op[inv])
    ser=r(f'R{46+i*4}','100R',175.26,y+2.54);wire(ctrl,(162.56,y+2.54),ser['1'])
    adc=(190.5,y+2.54);wire(ctrl,ser['2'],adc);label(ctrl,'ADC_'+ch,adc)
    ac=c(f'C{21+i*2}','1nF C0G',190.5,y+15.24);wire(ctrl,adc,ac['2']);connect_net('GND',ac['1'],0,2.54)
    for point in (node,(86.36,y),(162.56,y+2.54),adc):junction(ctrl,point)

# Teensy header symbol and 5-V line drivers, on the right of this A3 sheet.
note(ctrl,'TEENSY 4.0 | INTERNAL ADC + HARDWARE PWM',233.68,17.78,1.778)
t=p('Teensy_4_0_Header28','U7','Teensy 4.0',274.32,71.12,fields=((274.32,30.48),(274.32,111.76)))
used={'1':'GND','27':'GND','28':'+5V','26':'+3V3','16':'ADC_ENV','17':'ADC_CUTOFF','18':'ADC_ACCENT','19':'ADC_DECAY','4':'PWM_ENV_3V3','5':'PWM_CUTOFF_3V3','6':'PWM_ACCENT_3V3','7':'PWM_DECAY_3V3'}
def expansion(sheet,path,ref,value,nets):
    pins=place(sheet,f'Expansion{len(nets)}',ref,value,350.52,66.04,path=path,
               fields=((350.52,45.72),(350.52,86.36)))
    for i,net in enumerate(nets,1):
        start=pins[str(i)]
        end=(round(start[0]+5.08,2),start[1])
        wire(sheet,start,end)
        label(sheet,net,end)
expansion(power,POWER_ID,'J24','PWR OUT',['+V_IN','GND','+5V','-V_IN'])
gpio=[f'EXP_GPIO{i}' for i in (12,11,10,9)]
used.update({str(14-i):net for i,net in enumerate(gpio)})
expansion(ctrl,SHEET_ID,'J25','GPIO 3V3',gpio+['+3V3','GND'])
for num,pos in t.items():
    if num in used:connect_net(used[num],pos,-5.08 if int(num)<=14 else 5.08,0,180 if int(num)<=14 else 0)
    else:nc(ctrl,pos,'U7:'+num)
note(ctrl,'U7 pin numbers = 28 header positions, NOT GPIO IDs.\nUSB-up: left top-to-bottom 1..14; right bottom-to-top 15..28.\nUnderside pads unused. Match physical header numbering.',233.68,121.92,1.016)
note(ctrl,'CUT THE TEENSY VUSB-VIN LINK BEFORE CONNECTING USB.\nExternal +5 V supplies VIN; USB is for data/programming.\nDo not power this assembly through USB.',233.68,134.62,1.27)
for i,ch in enumerate(channels):
    y=157.48+i*22.86
    bf=p('74AHCT125','U9','74AHCT125',317.5,y,unit=i+1,fields=((317.5,y-6.35),(317.5,y+6.35)))
    inp,out,oe=[('2','3','1'),('5','6','4'),('9','8','10'),('12','11','13')][i]
    connect_net('PWM_'+ch+'_3V3',bf[inp],-7.62)
    connect_net('GND',bf[oe],0,2.54)
    sr=r(f'R{60+i}','100R',342.9,y);wire(ctrl,bf[out],sr['1']);connect_net('PWM_'+ch+'_5V',sr['2'],5.08,0,0)
    pd=r(f'R{47+i*4}','100k',264.16,y)
    connect_net('PWM_'+ch+'_3V3',pd['1'],-2.54);connect_net('GND',pd['2'],2.54)
note(ctrl,'AHCT inputs accept 3.3 V; outputs are 5 V.\nPulldowns hold raw PWM low during MCU reset.\nExisting U5 accent/decay gating remains on sheet 1.',233.68,251.46,1.016)

# Supply units and capacitors, in the lower-left margin.
for name,ref,val,x,rail,top,bottom in [('MCP6004','U8','MCP6004',35.56,'+3V3','4','11'),('74AHCT125','U9','74AHCT125',99.06,'+5V','14','7')]:
    ps=p(name,ref,val,x,251.46,unit=5,fields=((x+11.43,250.19),(x+11.43,252.73)))
    connect_net(rail,ps[top],0,-2.54);connect_net('GND',ps[bottom],0,2.54)
for ref,val,x,rail in [('C28','100nF',68.58,'+3V3'),('C29','100nF',132.08,'+5V'),('C30','10uF/10V',170.18,'+5V'),('C31','1uF/10V',208.28,'+3V3')]:
    ps=c(ref,val,x,251.46);connect_net(rail,ps['2'],0,-7.62);connect_net('GND',ps['1'],0,7.62)
# A bleed load keeps small clamp-injection currents from raising an unloaded rail.
bleed=r('R64','1k',205.74,274.32);connect_net('+3V3',bleed['1'],-2.54);connect_net('GND',bleed['2'],2.54)
note(ctrl,'ADC scale = 0.6 x CV; divider load 250k; pole ~2.65 kHz.\nFirmware: calibrate 0.5..4.5 V to 0..100% duty to emulate original.\nStart with 100 kHz PWM on GPIO 2,3,4,5; verify carrier bleed on hardware.\nClamp currents are limited by 100k; verify powered/unpowered overrange on bench.',20.32,279.4,1.016)

def write_sheet(path,items,uuid,page,title):
    if FOOTPRINTS:
        assigned=[]
        for item in items:
            node=parse(item)
            if node[0]=='symbol':
                ref=property_value(node,'Reference')
                if ref in ('R75','D13','JP2','J24','J25'):child(node,'dnp')[1]='yes'
                if ref in FOOTPRINTS:
                    for field in children(node,'property'):
                        if value(field[1])=='Footprint':field[2]=q(FOOTPRINTS[ref]['footprint'])
            assigned.append(dump(node))
        items=assigned
    embeds=[s.replace('(symbol '+q(name),'(symbol '+q('pacemaker:'+name),1) for name,s in LIBS.items()]
    content=f'(kicad_sch (version 20250114) (generator "eeschema") (generator_version "9.0") (uuid {uuid}) (paper "A3") (title_block (title {q(title)}) (date "2026-12-19") (rev "T4 banana proto") (company "Based on Open Music Labs pacemaker") (comment 1 "Bipolar +/-12 V or +/-15 V; banana sockets; linear +5 V supply.")) (lib_symbols '+ '\n'.join(embeds)+')\n'+'\n'.join(items)+f'\n(sheet_instances (path "/" (page {q(page)}))) (embedded_fonts no))\n'
    (ROOT/path).write_text('\n'.join(line.rstrip() for line in content.splitlines())+'\n')
write_sheet('pacemaker.kicad_sch',root,str(b.NS),'1','Pacemaker - analog paths and interfaces')
write_sheet('controller.kicad_sch',ctrl,CHILD_ID,'2','Pacemaker - Teensy CV to PWM controller')
write_sheet('power.kicad_sch',power,POWER_ROOT,'3','Pacemaker - filtered MTA power and options')
(ROOT/'pacemaker.kicad_sym').write_text('(kicad_symbol_lib (version 20241209) (generator "kicad_symbol_editor")\n'+'\n'.join(LIBS.values())+')\n')
print('Generated three sheets: analog, Teensy controller, and filtered MTA power and options.')
