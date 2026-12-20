"""Place component values on the Pacemaker silk. Run after reference placement."""
import re
import pcbnew as k


def mm(point):
    return tuple(k.ToMM(v) for v in point)


def vec(x,y):
    return k.VECTOR2I(k.FromMM(x),k.FromMM(y))


def legend(fp,short=None):
    # Display the real value where possible. Compact labels must leave the BOM intact.
    if short and short!=fp.GetValue():
        fp.SetField('Silk',short)
        text=fp.GetField('Silk')
    else:
        text=fp.Value()
    text.SetLayer(fp.Reference().GetLayer())
    text.SetMirrored(fp.Reference().IsMirrored())
    text.SetVisible(True)
    return text


def center(field,x,y,angle,width=.8,height=.8):
    field.SetTextAngleDegrees(angle)
    field.SetTextSize(vec(width,height))
    field.SetTextThickness(k.FromMM(.13))
    field.SetPosition(vec(x,y))
    # Center the actual ink, including the small baseline offset in KiCad's font.
    mid=field.GetEffectiveTextShape().BBox().GetCenter()
    field.SetPosition(vec(x,y)+(vec(x,y)-mid))


def stack(fp,x,y,angle,short=None,width=.8,pitch=1.17):
    dx,dy=(pitch/2,0) if angle==90 else (0,pitch/2)
    center(fp.Reference(),x-dx,y-dy,angle)
    center(legend(fp,short),x+dx,y+dy,angle,width)


def inline(fp,x,y,angle,short,width=.68):
    ref,val=fp.Reference(),legend(fp,short)
    center(ref,x,y,angle,width)
    center(val,x,y,angle,width)
    def length(t):
        bb=t.GetEffectiveTextShape().BBox()
        return k.ToMM(bb.GetWidth() if angle==0 else bb.GetHeight())
    gap=.46
    a,b=(length(val)+gap)/2,(length(ref)+gap)/2
    # Bottom-side labels are read from the rear.
    dx,dy=(1,0) if angle==0 else (0,-1)
    center(ref,x+dx*a,y+dy*a,angle,width)
    center(val,x-dx*b,y-dy*b,angle,width)


def add_values(fps):
    for r,fp in fps.items():
        x,y=mm(fp.Reference().GetPosition())
        angle=int(fp.GetOrientationDegrees())%180
        value=fp.GetValue()
        if re.fullmatch(r'R\d+',r):
            stack(fp,x,y,angle,'DNP' if fp.IsDNP() else None,.69 if '%' in value else .8)
        elif re.fullmatch(r'C\d+',r):
            short=value.split('/')[0].split()[0].removesuffix('F')
            if short=='.1u':short='100n'
            if 'Radial' in str(fp.GetFPID().GetLibItemName()):
                x += {'C10':-.95,'C34':.95}.get(r,0)
                inline(fp,x,y,90 if r=='C7' else round(fp.Reference().GetTextAngleDegrees()),short)
            else:
                stack(fp,x,y,angle,short,.68 if len(short)>3 else .77)
        elif re.fullmatch(r'D\d+',r):
            # Center between the band and the opposite end of the body.
            a,b=[mm(fp.FindPadByNumber(pin).GetPosition()) for pin in ('1','2')]
            cx,cy=[p+.555*(q-p) for p,q in zip(a,b)]
            stack(fp,cx,cy,angle,'DNP' if fp.IsDNP() else None,.61,1.14)
        elif r.startswith('VR'):
            stack(fp,x,y,0,pitch=1.65)
        elif r in ('U1','U4','U5','U8','U9'):
            stack(fp,x,y,90,pitch=1.7)
        elif r in ('J24','J25'):
            power=r=='J24'
            labels=('+V','G','+5','-V') if power else ('12','11','10','9','3V3','G')
            if power:
                center(fp.Reference(),52,173.56,90)
            else:
                center(fp.Reference(),91.37,181.63,90,.67)
            for i,label in enumerate(labels,1):
                px,py=mm(fp.FindPadByNumber(str(i)).GetPosition())
                key=f'Pin{i}'
                fp.SetField(key,label)
                field=fp.GetField(key)
                field.SetLayer(k.B_SilkS)
                field.SetMirrored(True)
                field.SetVisible(True)
                center(field,px-2.55 if power else px,py if power else py+2.17,0,.61)
        elif r=='JP2':
            inline(fp,x+1,y,0,'BOOST',.65)
        elif r=='U7':
            stack(fp,x,y,0,pitch=1.8)
        elif r=='U6':
            inline(fp,x,y,0,'L7805CV',.78)
        elif r in ('S1','S2','S3','S4'):
            x,y=mm(fp.GetPosition())
            stack(fp,x,y-5.3,0,'SPDT BBM' if r in ('S3','S4') else None,pitch=1.35)
        elif r in ('FB1','FB2'):
            stack(fp,x,y,0,'28C0236',.64)
    place_banana_refs(fps)


def place_banana_refs(fps):
    """Keep the whole label on the board, outside the opening and clear of all pads."""
    def bounds(box):
        return tuple(k.ToMM(i) for i in (box.GetX(),box.GetY(),box.GetRight(),box.GetBottom()))
    obstacles=[bounds(t.GetEffectiveTextShape().BBox()) for t in next(iter(fps.values())).GetBoard().GetDrawings()
               if isinstance(t,k.PCB_TEXT)]
    for f in fps.values():
        obstacles.extend(bounds(p.GetBoundingBox()) for p in f.Pads())
        for t in list(f.GetFields())+list(f.GraphicalItems()):
            if isinstance(t,k.PCB_TEXT) and t.IsVisible() and t.GetLayer() in (k.B_SilkS,k.B_Fab):
                obstacles.append(bounds(t.GetEffectiveTextShape().BBox()))
            if t.GetLayer()==k.F_SilkS and (not isinstance(t,k.PCB_TEXT) or t.IsVisible()) and f.GetValue()!='4mm banana':
                obstacles.append(bounds(t.GetBoundingBox()))
    for f in fps.values():
        if f.GetValue()!='4mm banana':
            continue
        x,y=mm(f.GetPosition())
        w,h=(4.4,3.4) if int(f.GetOrientationDegrees())%180 else (3.4,4.4)
        obstacles.append((x-w,y-h,x+w,y+h))
        # Prefer the same side as the banana wire pad.
        _,py=mm(next(iter(f.Pads())).GetPosition())
        direction=1 if py>=y else -1
        t=f.Reference()
        candidates=[(0,9.1*direction,0),(0,-(h+1.25)*direction,0),
                        (-w-1.2,0,90),(w+1.2,0,90),(0,h+1.25,0),
                        (0,-h-1.25,0),(0,10.6*direction,0)]
        for offset in (1,-1,2,-2,3,-3):
            candidates.extend([(offset,9.1*direction,0),(-w-1.2,offset,90),
                               (w+1.2,offset,90),(offset,-(h+2.3)*direction,0)])
        for extra in range(19):
            for offset in (0,.5,-.5,1,-1,1.5,-1.5,2,-2,2.5,-2.5,3,-3,3.5,-3.5,4,-4):
                for sign in (1,-1):
                    candidates.append((sign*(w+1+extra*.25),offset,90))
                    candidates.append((offset,sign*(h+1+extra*.25),0))
        for dx,dy,a in candidates:
            center(t,x+dx,y+dy,a,.72)
            l,top,r,bot=bounds(t.GetEffectiveTextShape().BBox())
            if l<50.5 or top<40.5 or r>151.1 or bot>184.28:
                continue
            if not any(l<right+.22 and r>left-.22 and top<bottom+.22 and bot>upper-.22
                       for left,upper,right,bottom in obstacles):
                obstacles.append((l,top,r,bot))
                break
        else:
            raise ValueError('No clear label position for '+f.GetReference())
