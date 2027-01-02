from field import *
def f(H): return 1 if H is None else bad(H,25)>0
def ev(TT,walls,up=True):
    global T
    import field as F
    F.T=TT if up else (lambda h:0)
    return f(F.field(walls,[],lambda h:0,range(-20,30),90) if up else F.field([],walls,TT,range(-20,30),90))
if __name__=='__main__':
    for up in(True,False):
        for s1,s2 in itertools.product((1,2),(1,2)):
            for h0 in range(-3,4):
                for e in range(-3,4):
                    TT=(lambda h: s1*h if h<=h0 else s2*(h-h0)+s1*h0+e) if up else (lambda h: -(s1*h) if h<=h0 else -(s2*(h-h0)+s1*h0+e))
                    if up: F=TT
                    if not any(ev(TT,[k],up) for k in range(3)): print('up' if up else 'dn',s1,s2,h0,e,[TT(h) for h in range(-4,5)])
