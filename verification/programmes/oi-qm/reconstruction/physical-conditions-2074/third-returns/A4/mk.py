src=open('a4.py').read().split("def test(")[0].split("# ---- 1.")
exec(src[0]+"# ---- Pauli"+src[1].split("# ---- Pauli")[1].split("# ---- 2.")[0]+"# ---- 3."+src[1].split("# ---- 3.")[1])
names=[]
for (i,j) in pairs:
    for u,v in [('y','x'),('y','p'),('x','y'),('p','y')]: names.append((i,j,u,v))
def gens6(sig):
    out=[]
    for n,(i,j,u,v) in enumerate(names):
        g=['1']*3;g[i]=u;g[j]=v;g=''.join(g);k=3-i-j;b=sig[n//2];f={}
        for t in S36:
            a=ad(g,t); f[t]=(1,t) if a is None else (a[0]*(b if t[k]=='y' else 1),a[1])
        out.append(f)
    return out
def find(sig):
    G=gens6(sig); st=vec([('x',1)]*3); Q=[(st,())]; labs=list(product(loc,repeat=3))
    for V,w in Q:
        for l,e in zip(labs,effs):
            if sum(e.get(t,0)*x for t,x in V.items())<0: return w,l
        if len(w)<4:
            for n,f in enumerate(G):
                U={}
                for t,x in V.items(): U[f[t][1]]=U.get(f[t][1],0)+f[t][0]*x
                Q.append(({o:x for o,x in U.items() if x},w+(n,)))
code={'1':0,'x':1,'p':2,'y':3}; rows=[]
for sig in product((1,-1),repeat=6):
    if sig==(1,)*6: continue
    w,l=find(sig); cnt=globals().get('cnt',0)+1
    steps=", ".join("(%d,%d,%d,%d,%s)"%(names[n][0],names[n][1],code[names[n][2]],code[names[n][3]],"true" if sig[n//2]<0 else "false") for n in w)
    eff=", ".join("(%d,%d)"%(code[c],s) for c,s in l); rows.append("  ([%s], [%s])"%(steps,eff))
open('A4.lean','w').write('''/- three cells; letters 0=1, 1=x, 2=p, 3=y. A quarter-turn pair law on cells (i,j) with generator letters (u,v); flag = wrong sign on the numbers Y shared with the third cell -/
def m (a b : Nat) : Nat × Nat :=
  if a = 0 then (0,b) else if b = 0 then (0,a) else if a = b then (0,0)
  else if (a,b) = (1,3) then (1,2) else if (a,b) = (3,2) then (1,1) else if (a,b) = (2,1) then (1,3)
  else if (a,b) = (3,1) then (3,2) else if (a,b) = (2,3) then (3,1) else (3,3)
abbrev P := Nat × Nat × Nat
def g3 (t : P) (i : Nat) : Nat := if i = 0 then t.1 else if i = 1 then t.2.1 else t.2.2
def str (i j u v : Nat) : P := let f := fun n => if n = i then u else if n = j then v else 0; (f 0, f 1, f 2)
def law (i j u v : Nat) (bad : Bool) (t : P) : Int × P :=
  let s := str i j u v
  let a := m s.1 t.1; let b := m s.2.1 t.2.1; let c := m s.2.2 t.2.2
  let k := (a.1+b.1+c.1) % 4
  if k % 2 = 0 then (1,t) else
    let o : P := (a.2,b.2,c.2)
    ((if k = 1 then 1 else -1) * (if bad && g3 t (3-i-j) == 3 then (-1:Int) else 1), o)
def run (w : List (Nat × Nat × Nat × Nat × Bool)) (t : P) : Int × P :=
  w.foldl (fun q s => let r := law s.1 s.2.1 s.2.2.1 s.2.2.2.1 s.2.2.2.2 q.2; (q.1*r.1, r.2)) (1,t)
def xs : List P := [(0,0,0),(1,0,0),(0,1,0),(0,0,1),(1,1,0),(1,0,1),(0,1,1),(1,1,1)]
def eff (e : List (Nat × Int)) (t : P) : Int :=
  ((e.zip [t.1,t.2.1,t.2.2]).map (fun q => if q.2 = 0 then 1 else if q.2 = q.1.1 then q.1.2 else 0)).foldl (·*·) 1
/-- 8 × probability of the product reading e after the laws w on the product state x=+1 on every cell -/
def prob8 (w : List (Nat × Nat × Nat × Nat × Bool)) (e : List (Nat × Int)) : Int :=
  xs.foldl (fun a t => let r := run w t; a + r.1 * eff e r.2) 0
def witnesses : List (List (Nat × Nat × Nat × Nat × Bool) × List (Nat × Int)) := [
'''+",\n".join(rows)+''']
set_option maxRecDepth 100000
/-- each of the 63 non-quantum sign choices gives a negative probability -/
theorem wrong_signs_fail : witnesses.length = 63 ∧ ∀ q ∈ witnesses, prob8 q.1 q.2 < 0 := by decide
/-- the same words with the quantum signs are harmless -/
theorem quantum_ok : ∀ q ∈ witnesses, 0 ≤ prob8 (q.1.map (fun s => (s.1,s.2.1,s.2.2.1,s.2.2.2.1,false))) q.2 := by decide
#print axioms wrong_signs_fail
#print axioms quantum_ok
''')

print('sign choices with a negative probability found:',cnt,'of 63')
