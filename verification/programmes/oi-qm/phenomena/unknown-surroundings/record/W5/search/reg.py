import random,sys
from field import lamp
TUs={'U1':lambda h:2*h if h<=1 else h+1,'U2':lambda h:2*h if h<=0 else h+1}
TDs={'A':lambda h: -h if h<=1 else -(2*h-1),'B':lambda h: -h if h<=1 else -(2*h-2)}
INF=10**6
def reps(cu,cd,TU,TD,t,z):
    """all (i,j,h) with z=h-i+j and (t-T h,t-T' h) in rectangle (i,j); flag: in a crossing square"""
    o=[]
    C=[-INF]+cu+[INF];D=[-INF]+cd+[INF]
    for i in range(len(cu)+1):
        for j in range(len(cd)+1):
            h=z+i-j;x=t-TU(h)-3*j;y=t-TD(h)-3*i
            if C[i]<=x<C[i+1] and D[j]<=y<D[j+1]:
                sq=(i<len(cu) and x>=C[i+1]-0 ) 
                # square (k,l): rep as (k+1,l) with y>=d_l+3k <=> y-3(k+1)>=d_l-3 ; x<c_k+3l+3
                s1= i>0 and x<C[i]+3 and y>=D[j+1]-3
                s2= j>0 and y<D[j]+3 and x>=C[i+1]-3
                o.append((i,j,h,int(lamp(t,h)),s1 or s2))
    return o
if __name__=='__main__':
    from collections import Counter
    for un in TUs:
      for dn in TDs:
        TU,TD=TUs[un],TDs[dn]
        ct=Counter()
        for (cu,cd) in (([0],[0]),([0],[3]),([0],[9]),([0],[-6]),([9],[-15]),([0,3,6],[0,3,6]),([0,6],[3,12])):
            # true evolution from an early time computed by region formula (unique there far from crossing?)
            for t in range(-15,25):
                for z in range(-30,31):
                    r=reps(cu,cd,TU,TD,t,z); ct[(len(r),tuple(sorted(set(v[3] for v in r))),tuple(sorted(v[4] for v in r)))]+=1
        print(un,dn,dict(ct))
