"""World "careful links" (idea: CX).  Even links as in "fresh links", but an arrow along Z stays; if one body of the read pair has such an arrow,
the other body (and its partner, if linked) is read in Z instead.  Own program; exact.  Checks all rules on several starts, then writes Careful.lean."""
import sys, itertools as I
from fractions import Fraction as F
import worlds as M
PR=((0,1),(1,2)); UP=(0,0,1)
def read(k,w):
    p=PR[k]; r={}
    for (ar,lk,n,m),v in w:
        a=dict(ar); sure=[b for b in p if b in a and a[b][2]]; note=lambda z:(z,m) if k==0 else (n,z)
        if not sure:
            if lk and set(lk[:2])==set(p): M.add(r,(ar,lk)+note(lk[2][2][2]),v)       # link along the axes: ZZ is settled, nothing changes
            else:
                for c,x in M.f_cmp(frozenset({((ar,lk,n,m),F(1))}),p,k): M.add(r,c,v*x)
        elif len(sure)==2: M.add(r,(ar,lk)+note(a[p[0]][2]*a[p[1]][2]),v)
        else:
            o=p[0]+p[1]-sure[0]
            for z in M.PM:
                b=dict(a); b[o]=(0,0,z)
                if lk: c=lk[0]+lk[1]-o; b[c]=(0,0,z*lk[2][2][2])
                M.add(r,(tuple(sorted(b.items())),None)+note(z*a[sure[0]][2]),v/2)
    return frozenset(r.items())
begin=lambda s:frozenset({(tuple((i,(1,0,0) if c=='X' else UP) for i,c in enumerate(s)),None,1,1):F(1)}.items())
class Many(M.W):
    """all preparations reached from several starts; the first one is the start of the interface"""
    def states(s):
        seen=[begin(x) for x in s.starts]
        for w in seen:
            for v in (s.turn(w,0),s.read(0,w),s.read(1,w)):
                if v not in seen: seen.append(v)
        return seen
def world(starts):
    w=Many('careful links',begin(starts[0]),M.f_turn,read,M.f_single,M.full_from_singles(M.f_single,M.EVEN),M.EVEN); w.starts=starts; return w
def alone(w):
    """Z answers of the read pair, each alone and both together, before and after"""
    for s in w.states():
        for k,p in enumerate(PR):
            g=lambda d:M.marg(d,lambda o:(o[p[0]],o[p[1]]))
            if g(w.single(s,'ZZZ'))!=g(w.single(w.read(k,s),'ZZZ')): return False
    return True
if __name__=='__main__':
    if sys.argv[1:]==['count']:
        for st in (['XXX'],['XZX'],['XXX','XZX'],['XXX','ZXX','XZX','XXZ','XZZ']): print(st,len(world(st).states()))
        a,b=world(['XXX']),[w for w in M.ws if w.name=='fresh links'][0]
        print('from XXX the same preparations as fresh links:',set(a.states())==set(b.states()),all(a.read(k,s)==b.read(k,s) for s in b.states() for k in (0,1)))
    else:
        w=world(['XXX','ZXX','XZX','XXZ','XZZ']); n,R=w.check()
        print(f"careful links, five starts: preparations {n}, triangle +1, fails: {', '.join(k for k in R if not R[k])}; Z answers of the read pair, alone and together, unchanged: {alone(w)}",file=sys.stderr)
        import emit
        w=world(['XXX','XZX']); emit.KEY['careful']=w
        print('import ModelsHead\n/-! World "careful links", written by `careful.py`.  Idea: CX.  Preparation 0: X sure on all; preparation 1: bodies 1 and 3 sure in X, body 2 in Z. -/\nset_option maxRecDepth 100000\nnamespace Three')
        print('''/-- GENTLE, single answers of the read pair. Reading ZZ of a pair leaves its two Z answers as they were, each alone and both multiplied. Nothing is said about the third body or the notes. -/
def GentleAlone (W : World Rat) (e : Rat) : Prop := ∀ w k q s t,
  Near ((W.single (W.read k w) (ask (of k) .Z q)).avg fun x => x.all (!k && s) (if k then s else t) (k && t) false false) ((W.single w (ask (of k) .Z q)).avg fun x => x.all (!k && s) (if k then s else t) (k && t) false false) e
theorem Table.gentleAlone (T : Table) (h : ∀ w k q s t, same (T.sm (T.rd k w) (ask (of k) .Z q)) (smask (!k && s) (if k then s else t) (k && t) false false) (T.sm w (ask (of k) .Z q)) (smask (!k && s) (if k then s else t) (k && t) false false) = true) :
    GentleAlone T.world 0 := fun w k q s t => Table.ss (fun o => sdec_all o _ _ _ _ _) (fun o => sdec_all o _ _ _ _ _) (h w k q s t)''')
        print(emit.table(w,'careful')+emit.thm('careful','gentle overlap'))
        print('''/-- it is gentle to the single Z answers of the read pair -/
theorem careful_alone : GentleAlone careful.world 0 := careful.gentleAlone (by decide +kernel)
/-- and this isn't empty: some preparation has Z of body 2 sure -/
theorem careful_sharp : ∃ w : careful.world.Prep, Sure (careful.world.single w (.Z, .Z, .Z)) (fun x => sg x.a2) 0 :=
  ⟨(⟨1, by decide⟩ : Fin careful.n), sure_of (m := careful.sm ⟨1, by decide⟩ (.Z, .Z, .Z)) (d := sdec) (h := by simpa using runs_ne _) (by decide +kernel)⟩
end Three''')
        for t in ('ok','fails','alone','sharp'): print('#print axioms Three.careful_'+t)
