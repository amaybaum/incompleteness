from glib import *
import itertools
H=26;N=53
def run(rest,gl,T,every=None):
    a=np.zeros((N,)*3,np.int32);b=a.copy()
    for (d,o,s) in gl: put(glider(-1,d,o,s),a,H);put(glider(0,d,o,s),b,H)
    for c,v in rest.items(): (a if sum(c)&1 else b)[tuple(i+H for i in c)]+=v
    a0,b0=a.copy(),b.copy(); st=Sim(0,a,b,0)
    for t in range(1,T+1):
        st.to(t)
        if np.count_nonzero(st.b)>60: return 'melt',t
        for sg in(1,-1):
            if np.array_equal(st.a,sg*a0) and np.array_equal(st.b,sg*b0): return 'period',t,sg
    return 'none',T
if __name__=='__main__':
    for D in range(8,22):
        for v in (1,-1):
            for s2 in (1,-1):
                # mirror at 0 value v; other at -D
                r=run({(0,0,0):v,(-D,-D,-D):s2},[((1,1,1),(-7,-7,-7),1)],420)
                if r[0]!='melt' : print(D,v,s2,r)
