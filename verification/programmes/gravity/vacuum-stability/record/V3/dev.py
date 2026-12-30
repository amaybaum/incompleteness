from glib import *
def rr(n): return (1,0,-1,0)[n%4]
MOT=[((0,3,4),1),((1,1,4),-1)]; ERR=((1,2,3),1)      # primed coordinates, main diagonal = track
def blink(c,v,t):   # value at motif time t of a cell given by (cell,v): odd cells have v at t=0, even cells at t=-1
    return v*rr(t) if sum(c)%2 else v*rr(t+1)
def place(cs,D,t): 
    return {tuple(i+D for i in c):(-1)**(D%2)*blink(c,v,t-5*(D-1)) for c,v in cs if blink(c,v,t-5*(D-1))}
def state(D,s2,mot,H,N,glid=True):
    a=np.zeros((N,)*3,np.int32);b=a.copy(); off=D//2; o=(-7+off,)*3
    if glid: put(glider(-1,org=o),a,H);put(glider(0,org=o),b,H)
    def m(c,v): (a if sum(c)%2 else b)[tuple(i+H+off for i in c)]+=v
    if D: m((0,0,0),-1); m((-D,)*3,s2)
    for cs,Dl in mot:
        for c,v in place(cs,Dl,-1).items(): a[tuple(i+H+off for i in c)]+=v
        for c,v in place(cs,Dl,0).items(): b[tuple(i+H+off for i in c)]+=v
    return a,b
if __name__=='__main__':
    H=24;N=49
    for D in range(10,26,2):
        s2=1 if (D//2)%2 else -1; P=10*D-4
        for Dl in range(-D-1,3):
            a,b=state(D,s2,[(MOT,Dl)],H,N); st=Sim(0,a,b,0); st.to(P)
            ok=np.array_equal(a,st.a) and np.array_equal(b,st.b)
            if ok: 
                a2,b2=state(D,s2,[(MOT+[ERR],Dl)],H,N); s2_=Sim(0,a2,b2,0); s2_.to(P)
                d=np.argwhere((s2_.a!=a)|(s2_.b!=b))-H
                print('D',D,'shift',Dl,'compatible; with error:',len(d), (d.min(0),d.max(0)) if len(d) else '')
