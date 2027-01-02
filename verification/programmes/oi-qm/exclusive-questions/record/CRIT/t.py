# toy: two ordinary digits x,p, a selector s, one blank b (known 0). Law (one reversible step): b += x if s=0 else p
import itertools
S=list(itertools.product((0,1),repeat=2))
def facts(outs,law):   # start = set of (s,b) values that are possible
    res={}
    cells=range(3 if law=="toy" else 4)
    st={}
    for x,p in S:
        l=[]
        for o in outs:
            if law=="toy":
                s,b=o; l.append(((x,p),s,b^(p if s else x)))
            else:
                s,b,b2=o; l.append(((x,p),s,b^(p if s else x),b2^(x if s else p)))
        st[x,p]=l
    out={}
    for name,k in (("x",lambda r:r[0]),("p",lambda r:r[1]),("pair",lambda r:r)):
        ok=False
        for m in range(1,2**len(cells)-1):
            A=[c for c in cells if m>>c&1];B=[c for c in cells if not m>>c&1]
            good=True
            for Reg in (A,B):
                d={}
                for r in S:
                    for z in st[r]: d.setdefault(tuple(z[c] for c in Reg),set()).add(k(r))
                good&=all(len(v)==1 for v in d.values())
            ok|=good
        out[name]=ok
    return out
allo=list(itertools.product((0,1),repeat=2))
ans={}
for n in range(1,5):
    for outs in itertools.combinations(allo,n): ans[outs]=facts(outs,"toy")
print("toy, every possible set of outside starts (blank known or not):",{k:sum(a[k] for a in ans.values()) for k in("x","p","pair")},"of",len(ans))
print("control, a second blank:",facts([(0,0,0)],"two"))
