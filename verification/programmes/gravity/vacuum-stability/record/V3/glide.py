"""SAT search for finite moving patterns d_{t+p}(r+v)=s*d_t(r) of the unwrapped rounded rule (|d|<=A) in the flat background.
usage: glide.py p vx vy vz s A X Y Z sym tl   ; X,Y,Z = box of the pattern; sym: none | c4 (centre axis z, all of D4 about axis) | line (control: period (1,-1,0) with sign -1)"""
import sys, subprocess, itertools, os
CAD='cadical'
def solve(p,v,s,A,box,sym='none',tl=60,name=None,extra=None):
    X,Y,Z=box; var={}; n=[0]; cl=[]
    def new(): n[0]+=1; return n[0]
    def canon(t,x,y,z):
        """-> (key,sign) or None if zero"""
        sg=1
        # bring t into 0..p-1
        while t>=p: t-=p; x-=v[0];y-=v[1];z-=v[2]; sg*=s
        while t<0: t+=p; x+=v[0];y+=v[1];z+=v[2]; sg*=s
        # moving window: offset round-down of v*t/p
        ox,oy,oz=(v[0]*t)//p,(v[1]*t)//p,(v[2]*t)//p
        if (x+y+z+t)%2: return None
        if sym=='line':
            sg*=(-1)**(y%2); x+=y; y=0          # d(x,y)=(-1)^y D(x+y)
            if not(0<=x<X): return None
        else:
            if sym in('c4','c4a'):
                x,y=abs(x),abs(y)
                if x<y: x,y=y,x
                if not x<X: return None
            else:
                if not(0<=x-ox<X and 0<=y-oy<Y): return None
        if not(0<=z-oz<Z): return None
        return (t,x,y,z),sg
    def U(t,x,y,z):
        """unary list u[k] <-> d>=k+1-A, k=0..2A-1"""
        c=canon(t,x,y,z)
        if c is None: return None
        k,sg=c
        if k not in var:
            u=[new() for _ in range(2*A)]
            for i in range(2*A-1): cl.append([-u[i+1],u[i]])
            var[k]=u
        u=var[k]
        return u if sg==1 else [-u[2*A-1-i] for i in range(2*A)]
    def add(a,b):
        if a is None: return b
        if b is None: return a
        la,lb=len(a),len(b); o=[new() for _ in range(la+lb)]
        for i in range(la+1):
            for j in range(lb+1):
                if i+j: cl.append(([-a[i-1]] if i else [])+([-b[j-1]] if j else [])+[o[i+j-1]])
                if i+j<la+lb: cl.append(([a[i]] if i<la else [])+([b[j]] if j<lb else [])+[-o[i+j]])
        return o
    done=set()
    if sym=='line': rng=itertools.product(range(-1,X+1),[0],range(-1-abs(v[2]),Z+abs(v[2])+2))
    elif sym in('c4','c4a'): rng=((x,y,z) for x in range(X+1) for y in range(x+1) for z in range(-2,Z+abs(v[2])+2))
    else: rng=itertools.product(range(-2,X+abs(v[0])+2),range(-2,Y+abs(v[1])+2),range(-2,Z+abs(v[2])+2))
    for (x,y,z) in rng:
        for t in range(p):
            if (x+y+z+t+1)%2: continue
            N,O=U(t+1,x,y,z),U(t-1,x,y,z)
            nb=[U(t,x+a,y+b,z+c) for a,b,c in((1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1))]
            if N is None and O is None and all(u is None for u in nb): continue
            S=None
            nb=[u for u in nb if u is not None]
            q=nb[:]
            while len(q)>1:
                q.sort(key=len); a=q.pop(0); b=q.pop(0); q.append(add(a,b))
            S=q[0] if q else None; h=len(S)//2 if S else 0
            def ge(L,k):   # literal for value>=k (offset half len), True/False
                if L is None: return k<=0
                H=len(L)//2; i=k+H-1
                return True if i<0 else False if i>=len(L) else L[i]
            aN=[0] if N is None else range(-A,A+1); aO=[0] if O is None else range(-A,A+1)
            for a in aN:
                for b in aO:
                    # N>=a & O>=b -> S>=3(a+b)-1 ;  N<=a & O<=b -> S<=3(a+b)+1
                    for up in(1,0):
                        c=[];ok=False
                        for L,k in((N,a),(O,b)):
                            g=ge(L,k) if up else ge(L,k+1)
                            if up:
                                if g is False: ok=True
                                elif g is not True: c.append(-g)
                            else:
                                if g is True: ok=True
                                elif g is not False: c.append(g)
                        g=ge(S,3*(a+b)-1) if up else ge(S,3*(a+b)+2)
                        if up:
                            if g is True: ok=True
                            elif g is not False: c.append(g)
                        else:
                            if g is False: ok=True
                            elif g is not True: c.append(-g)
                        if not ok: cl.append(c)
    nz=[]
    for k,u in var.items(): nz+=[u[A],-u[A-1]]
    cl.append(nz)
    if extra: extra(var,cl,A)
    f=name or '/dev/shm/g%d.cnf'%os.getpid()
    with open(f,'w') as h:
        h.write('p cnf %d %d\n'%(n[0],len(cl))); h.write('\n'.join(' '.join(map(str,c))+' 0' for c in cl)+'\n')
    r=subprocess.run([CAD,'-q','-t',str(tl),f],capture_output=True,text=True); os.remove(f)
    st={10:'SAT',20:'UNSAT'}.get(r.returncode,'TIMEOUT'); sol=None
    if st=='SAT':
        T=set(int(w) for l in r.stdout.splitlines() if l.startswith('v') for w in l[1:].split())
        sol={k:sum(w in T for w in u)-A for k,u in var.items()}; sol={k:w for k,w in sol.items() if w}
    return st,sol,(n[0],len(cl))
if __name__=='__main__':
    a=sys.argv; p=int(a[1]);v=tuple(map(int,a[2:5]));s=int(a[5]);A=int(a[6]);box=tuple(map(int,a[7:10]));sym=a[10];tl=int(a[11])
    import time;t0=time.time();st,sol,sz=solve(p,v,s,A,box,sym,tl)
    print(a[1:],st,sz,'%.1fs'%(time.time()-t0)); 
    if sol: print(sorted(sol.items())[:60])
