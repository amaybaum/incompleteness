"""New combinations, stock, reuse and the information retained after feedback."""
from itertools import product
from pathlib import Path
import json
import sys
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'control'))
from selector import O, a,b,c,plus,times,inc,advance,stock,g,h1,P

bits=(0,1)
cases=list(product(bits,repeat=3))
def moving(h,word,bar,port=False):
    u=stock(h)
    ans=[]
    for t in range(2*len(word)+3):
        v=u[t]=advance(u[t-2],u[t-1])
        if t%2:continue
        k=t//2
        if k>=2:
            ans.append(v.get((0,0,2*k-4),0))
        if k<len(word):
            x,y,_=word[k]
            inc(v,(-2,0,2*k),-x)
            inc(v,(0,-2,2*k),-y)
        if 1<=k<=len(word):
            inc(v,plus((0,0,2*k-2),(g,h1)[word[k-1][2]]),1)
            if k>1 and bar[k-2]:
                inc(v,(1,0,2*k-3),1)
            if port and k==1:
                inc(v,P,-1)
    return ans
def installed(h,u,v,force):
    x,y,j=u
    X,Y,J=v
    old={(0,0,-4):2,times(2,a):x,times(2,b):y,
         times(2,(g,h1)[j]):-3,
         (2,0,2):-X,(0,2,2):-Y,(1,1,2):1,
         ((3,1,2),(1,3,2))[J]:4}
    # First launcher includes both marks 2a+b+c and a+2b+c.
    old[plus(plus(a,h1),a)]=-1
    old[plus(plus(b,g),b)]=-1
    cur={c:h,(1,0,-2):-1,(0,1,-2):-1}
    for t in range(7):
        old,cur=cur,advance(old,cur)
        if t==4:
            assert cur.get(O,0)==u[j]
            if force is not None:cur[O]=force
        if t==5:
            assert [cur.get(p,0) for p in ((-1,0,2),(1,0,2),(0,-1,2),
                     (0,1,2),(0,0,1),(0,0,3))]==[0,(1-J)*X,0,J*Y,u[j] if force is None else force,0]
    return cur.get((0,0,2),0)
def main():
    counts=[0,0,0]
    for h,q,r in product(bits,cases,cases):
        for k,f in enumerate((None,0,1)):
            assert installed(h,q,r,f)==(q[q[2]] if f is None else f)*r[r[2]]
            counts[k]+=1
    extra=0
    for h,q in product(bits,cases):
        assert moving(h,[q],[],True)==[h*q[q[2]]]
        extra+=1
    trials=0
    for h,word,bar in product(bits,product(cases,repeat=3), product(bits,repeat=2)):
        expected=[]
        val=1
        for i,q in enumerate(word):
            if i and bar[i-1]:val=1
            val*=q[q[2]]
            expected.append(val)
        assert moving(h,word,bar)==expected
        trials+=1
    print(json.dumps(dict(mixed=trials,closed=counts,extra_port=extra),sort_keys=True))
if __name__=='__main__':
    main()
