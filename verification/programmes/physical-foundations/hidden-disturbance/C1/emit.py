"""Writes Models.lean: the exact tables of worlds.py as lists of outcomes (every law here is even over its possible outcomes)."""
import itertools as I, sys
import worlds as M
bit=lambda v:0 if v==1 else 1
def mask(d):
    assert len(set(d.values()))==1, 'law not even over its support'
    return sorted(sum(bit(v)<<h for h,v in enumerate(o)) for o in d)
def table(w,name):
    st=w.states(); ix={s:i for i,s in enumerate(st)}
    S=[mask(w.single(s,q)) for s in st for q in I.product('XYZ',repeat=3)]
    Fu=[mask(w.full(s,p,q)) for s in st for p in M.PAIRS for q in 'XYZ']
    sh=lambda L,c:', '.join('['+', '.join(str(x).replace(' ','') for x in L[i:i+c])+']' for i in range(0,len(L),c))
    T=[ix[w.turn(s,0)] for s in st]; R0=[ix[w.read(0,s)] for s in st]; R1=[ix[w.read(1,s)] for s in st]
    return f"def {name} : Table := ⟨{len(st)}, Nat.succ_pos _, {T}, {R0}, {R1},\n  [{sh(S,27)}],\n  [{sh(Fu,9)}]⟩\n"
RULES={'start':('Start W 0','T.start (by decide +kernel)'),'sum':('SumRule W 0','T.sumRule (by decide +kernel)'),'silent':('Silent W 0','T.silent (by decide +kernel)'),
 'product':('Product W S 0','T.product _ (by decide +kernel)'),'gentle pair':('GentlePair W 0','T.gentlePair (by decide +kernel)'),'gentle overlap':('GentleOverlap W 0','T.gentleOverlap (by decide +kernel)'),
 'repeatable':('Repeatable W 0','T.repeatable (by decide +kernel)'),'turn':('Turn W .one 0','T.turn (by decide +kernel)')}
WORLDS=[('quantum',None),('fresh','gentle overlap'),('noProduct','product'),('noTurn','turn'),('noStart','start'),('noSum','sum'),('noPair','gentle pair'),('noRepeat','repeatable'),('noSilent','silent')]
KEY=dict(zip(['quantum','noProduct','noTurn','noStart','noSum','noPair','noRepeat','noSilent','fresh'],M.ws))
def fails(k,miss,have,sg):   # the missing rule must fail, by the main theorem
    f=lambda r:'h' if r==miss else '(%s_ok%s)'%(k,''.join('.2' for _ in have[:have.index(r)])+('.1' if r!=have[-1] else ''))
    order=['start','sum','silent','product','gentle pair','gentle overlap','repeatable','turn']
    st=RULES[miss][0].replace('S ',sg+' ') if miss=='product' else RULES[miss][0]
    import re
    st=re.sub(r'\bW\b',k+'.world',st)
    return f"theorem {k}_fails : ¬ {st} := fun h =>\n  absurd (triangle_odd (σ := {sg}) (by decide) {' '.join(f(r) for r in order)}) (by decide)\n"
def thm(k,miss):
    w=KEY[k]; sg='(fun p => match p with | .p12 => %d | .p13 => %d | .p23 => %d)'%tuple(w.sg[p] for p in M.PAIRS)
    have=[r for r in RULES if r!=miss]
    f=lambda s:s.replace('W',k+'.world').replace('S ',sg+' ') if s.startswith('Product') else s.replace(' W ',f' {k}.world ')
    st=' ∧ '.join(f(RULES[r][0]) for r in have)
    pr=', '.join(RULES[r][1].replace('T.',k+'.') for r in have)
    doc=f'/-- **{w.name}**: every rule holds exactly; triangle −1. -/' if miss is None else f'/-- **{w.name}**: triangle +1, every rule but "{miss}" holds exactly. -/'
    return f"{doc}\ntheorem {k}_ok : {st} :=\n  ⟨{pr}⟩\n"+(fails(k,miss,have,sg) if miss else '')
if __name__=='__main__':
    ks=sys.argv[1:] or [k for k,_ in WORLDS]
    print('import ModelsHead\n/-! Tables and checks written by `emit.py`; see `ModelsHead.lean`. -/\nset_option maxRecDepth 100000\nnamespace Three')
    for k,m in WORLDS:
        if k in ks: print(table(KEY[k],k)+thm(k,m))
    print('end Three'); [print(f'#print axioms Three.{k}_ok'+(f'\n#print axioms Three.{k}_fails' if m else '')) for k,m in WORLDS if k in ks]
