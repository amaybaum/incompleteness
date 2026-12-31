"""Sequential use of ONE gate: all words, one half-world; firing ticks; faults."""
from gate import *
import sys
def fires(L,per,first):
    n,W=stream(L,per,first); ev={}
    T=first+3*per*L+40
    for t in range(T):
        W=mstep(*W); v=W[1].get((0,0,0),0)
        if v: ev[t+2]=v          # W[1] is now slice t+2
    return n,W,ev
up=lambda col:(lambda r:r[:2]==col and r[2]>12)
if __name__=="__main__":
  for L,pers in((8,range(3,13)),(10,(3,4,6))):
      for per in pers:
          n,W,ev=fires(L,per,20); ok=[tells(W,up(q),n,lambda i:i) for q in((0,1),(0,-1),(1,0))]
          near=sum(1 for s in(0,1) for r in W[s] if abs(r[2])<=12); cols={r[:2] for s in(0,1) for r in W[s]}
          # predicted: use j fires at m_j+1+2*(number of earlier ones), iff a_j=1
          pred={}
          idx=np.arange(n); a=[(idx>>j)&1 for j in range(L)]; good=True; tot=np.zeros(n,int); seen=np.zeros(n,int)
          for t,v in ev.items(): seen+=arr(v,n)
          for j in range(L):
              tick=20+j*per+1+2*sum((a[i] for i in range(j) if (j-i)*per%2==0),np.zeros(n,int))
              f=np.zeros(n,bool)
              for t,v in ev.items(): f|=(tick==t)&(arr(v,n)==1)
              good&=bool((f==(a[j]==1)).all())
          good&=bool((seen==sum(a)).all())
          print('uses',L,'period',per,'words',n,'told by clone, clone, original',ok,'marks left within 12:',near,'columns',len(cols),'firing law',good,flush=True)
  