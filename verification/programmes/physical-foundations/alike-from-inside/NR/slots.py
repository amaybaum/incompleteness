"""Second family: body = list x (3 bits). Carrier = pointer p and slot s (3 bits), ready: p=0.
Reading along k: p'=p+x_k, x'=s+p'w, s'=x+pw (w=111).  Copy d->n: p_n+=p_d, s_d+=s_n (the note's slot, unknown and even, kicks the device).
All own contents, one-to-one; the same reading twice undoes itself on ready devices. Which sums of the START do pointers show?"""
import sys
def world(nd,nn,cols=True):
    n=nd+nn; X=[0,1,2]; P=lambda c:3+4*c; S=lambda c,i:4+4*c+i
    gates=[]
    for d in range(nd):
        for k in range(3):
            m={P(d):1<<P(d)|1<<k}
            for i in range(3): m[i]=(1<<S(d,i))^(1<<P(d))^(1<<k); m[S(d,i)]=(1<<i)^(1<<P(d))
            gates.append((f"read{[0,60,120][k]}(d{d})",m))
    for a in range(n):
        for b in range(n):
            if a!=b:
                m={P(b):1<<P(b)|1<<P(a)}
                for i in range(3): m[S(a,i)]=1<<S(a,i)|1<<S(b,i)
                gates.append((f"copy({'d' if a<nd else 'n'}{a}->{'d' if b<nd else 'n'}{b})",m))
    return gates,3+4*n
def apply(m,F):
    r=F
    for b in m:
        if F>>b&1: r^=1<<b
    for b in m:
        if F>>b&1: r^=m[b]
    return r
def mean0(F,nd,nn):
    """sum needs an unknown even bit of a note, or a slot sum without average -> shows nothing"""
    for c in range(nd,nd+nn):
        if F>>(4+4*c)&7: return True
    return False
def run(nd,nn,name):
    G,_=world(nd,nn); par={1<<(3+4*c):None for c in range(nd+nn)}; lev=list(par); bad=[]
    while lev:
        nx=[]
        for F in lev:
            for g,m in G:
                x=apply(m,F)
                if x not in par:
                    par[x]=(F,g); nx.append(x)
                    if (x&7) in(3,5,6) and not mean0(x,nd,nn): bad.append(x)
        lev=nx
    print(name,"sums shown:",len(par),"dangerous:",len(bad))
    if bad:
        F=bad[0]; w=[]; f=F
        while par[f]: f,g=par[f]; w.append(g)
        print("   shows x:",bin(F&7)[2:].zfill(3),"carriers (p,slot bits):",[bin(F>>(3+4*c)&15)[2:].zfill(4)[::-1] for c in range(nd+nn)],"after",w,"pointer",bin(f))
for nd,nn in((1,0),(1,1),(2,0),(2,1),(1,2)): run(nd,nn,f"{nd} devices {nn} notes:")
