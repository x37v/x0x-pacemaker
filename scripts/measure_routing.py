#!/usr/bin/env python3
"""Measure the PCB geometry with KiCad's bundled Python. No noise prediction."""
from collections import Counter
from itertools import product
from pathlib import Path
import json
import math
import sys
import pcbnew as k

ROOT = Path(__file__).resolve().parents[1]
board = k.LoadBoard(str(Path(sys.argv[1]) if len(sys.argv)>1 else ROOT/'pacemaker.kicad_pcb'))
segments = [t for t in board.GetTracks() if not isinstance(t,k.PCB_VIA)]
assert not any(isinstance(t,k.PCB_ARC) for t in segments), 'Arc geometry is unsupported'

def distance(ref,pin,cap):
    def position(part,number):
        return tuple(board.FindFootprintByReference(part).FindPadByNumber(number).GetPosition())
    return round(math.dist(position(ref,pin),position(cap,'2'))/1e6,2)

def side(a,b,c):
    return (b.x-a.x)*(c.y-a.y)-(b.y-a.y)*(c.x-a.x)

def compare(drivers,inputs):
    crossings=0
    longest=0
    pair=None
    for t,u in product(segments,repeat=2):
        if not t.GetNetname().startswith(drivers) or not u.GetNetname().startswith(inputs):
            continue
        a,b=t.GetStart(),t.GetEnd()
        c,d=u.GetStart(),u.GetEnd()
        if t.GetLayer()!=u.GetLayer() and side(a,b,c)*side(a,b,d)<0 and side(c,d,a)*side(c,d,b)<0:
            crossings+=1
        # Conservative plan-view screen on both layers. Count only parallel
        # individual straight segments, ignoring bends and shared endpoints.
        length=t.GetLength()
        if not length or side(a,b,c)!=side(a,b,d) or abs(side(a,b,c))>length*2e6:
            continue
        def projection(p):
            return ((p.x-a.x)*(b.x-a.x)+(p.y-a.y)*(b.y-a.y))/length
        lo,hi=sorted([projection(c),projection(d)])
        overlap=min(length,hi)-max(0,lo)
        if overlap>longest:
            longest=overlap
            pair=[t.GetNetname(),u.GetNetname()]
    return dict(strict_crossings=crossings,longest_parallel_segment_within_2mm=round(longest/1e6,2),pair=pair)

lengths=Counter()
for t in segments:
    lengths[t.GetNetname()]+=t.GetLength()/1e6
pwm=('PWM_','Net-(U9')
sensitive=('ADC_','SENSE_','PITCH_CV')
# Include both the original and renamed VCF mixer nets.
audio=('Net-(C5-','Net-(C6-','Net-(C7-','Net-(C16-','Net-(C17-','Net-(R19-',
       'Net-(R22-','Net-(R23-','Net-(R24-','Net-(R27-','Net-(R30-','Net-(R34-',
       'Net-(U1','Net-(S1-','Net-(S2-','VCF_MIX','RES_W','Net-(VR2','Net-(VR3')
print(json.dumps(dict(
    track_segments=len(segments),vias=len(list(board.GetTracks()))-len(segments),
    track_length_mm=round(sum(lengths.values()),2),
    segments_per_layer=Counter(k.LayerName(t.GetLayer()) for t in segments),
    ground_zones=len(list(board.Zones())),
    adc_capacitor_to_pin_mm={f'C{21+2*i}':distance('U7',str(16+i),f'C{21+2*i}') for i in range(4)},
    net_copper_mm={n:round(v,2) for n,v in sorted(lengths.items()) if n.startswith(pwm+sensitive+('EXP_GPIO','Net-(R27-','Net-(R24-'))},
    gpio_vs_audio_and_cv=compare(("EXP_GPIO",),audio+sensitive+("Net-(U8",)),
    pwm_vs_adc_sense_pitch=compare(pwm,sensitive),
    pwm_including_U5_vs_audio=compare(pwm+('Net-(U5',),audio),
    pwm_including_U5_vs_adc_sense_pitch_buffers=compare(pwm+('Net-(U5',),sensitive+('Net-(U8',))
),indent=2))
