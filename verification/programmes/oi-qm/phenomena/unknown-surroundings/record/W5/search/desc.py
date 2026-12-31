import random
T=lambda h:2*h if h<=1 else h+1
Td=lambda h:-h if h<=1 else 1-2*h
INF=10**7
def lamp(t,h): return h==0 or (h>0 and (h-t)%3==0) or (h<0 and (h+t-1)%3==0)
def descr(c,d,t,z,cone=True):
    """all descriptors of cell (t,z): (type,h,i,j,lit); c,d lists of clocks"""
    C=[-INF]+c+[INF];D=[-INF]+d+[INF];o=[]
    for i in range(len(c)+1):
        for j in range(len(d)+1):
            for s in(0,1):
                h=z-s+i-j;x=t-T(h)-3*j;y=t-Td(h)-3*i
                if not(C[i]<=x<C[i+1] and D[j]<=y<D[j+1]): continue
                if cone and not(t+h>=1+3*i and h<=t-3*j): continue
                if s==0: o.append(('M',h,i,j,lamp(t,h)));continue
                up=i>0 and x-C[i]<T(h+1)-T(h); dn=j<len(d) and D[j+1]-y<=Td(h)-Td(h+1) and (not cone or h<=t-3*j-3)
                cr=i>0 and x-C[i]<3 and j<len(d) and D[j+1]-y<=3 
                de=x-C[i]
                if cr and (up or dn): o.append(('C',h,i,j,h==1 or de==(2 if h<=0 else 1)))
                elif up: o.append(('U',h,i,j,lamp(t,h)))
                elif dn: o.append(('D',h,i,j,lamp(t,h)))
    return o
def raw(up,dn,Tm,L):
    o={z:0 for z in range(-L,L+1)};n=dict(o)
    o[0]=1;n[0]=n[1]=1
    for z in up:o[-z]^=1;n[1-z]^=1
    for z in dn:o[z]^=1;n[z-1]^=1
    H=[o,n]
    for t in range(Tm):
        o,n=H[-2:];H.append({z:o[z]^(n.get(z-1,0)+n.get(z+1,0)>n[z]) for z in n})
    return H
clk=lambda up:[(3*z-3)//2-3*k for k,z in enumerate(up)]
def cld(dn,e):return [3*z//2-3*l+e for l,z in enumerate(dn)]
