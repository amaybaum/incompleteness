def G(l,r):
    T={(0,0):0,(0,1):1,(0,2):0,(0,3):3,(1,1):2,(1,2):1,(1,3):0,(2,2):0,(2,3):1,(3,3):2}
    return T[(min(l,r),max(l,r))]
n=40
def step(p,c):
    e=[0]+c+[0]
    return c,[(G(e[i],e[i+2])+4-p[i])%4 for i in range(n)]
bodies=[('A',[0,1]),('B',[0,2]),('Ao',[1,2]),('Bo',[1,3])]  # adjacent / one apart; even / odd start
print('''import Mathlib.Tactic.DeriveFintype
/-! Law 354: x' (n) = G (x (n-1)) (x (n+1)) - x_before (n) mod 4.  One carrier passes a two-cell body.
Window of 40 sites, outside 0; everything stays at least 8 sites away from the window edge, so this is the motion on the infinite line. -/
def G : Nat -> Nat -> Nat
  | 0, 0 => 0 | 0, 1 => 1 | 0, 2 => 0 | 0, 3 => 3 | 1, 0 => 1 | 1, 1 => 2 | 1, 2 => 1 | 1, 3 => 0
  | 2, 0 => 0 | 2, 1 => 1 | 2, 2 => 0 | 2, 3 => 1 | 3, 0 => 3 | 3, 1 => 0 | 3, 2 => 1 | 3, 3 => 2 | _, _ => 0
def upd : Nat -> List Nat -> List Nat -> List Nat
  | l, c :: r :: cs, p :: ps => (G l r + 4 - p) % 4 :: upd c (r :: cs) ps
  | l, [_], p :: _ => [(G l 0 + 4 - p) % 4]
  | _, _, _ => []
def step (s : List Nat × List Nat) : List Nat × List Nat := (s.2, upd 0 s.2 s.1)
def run : Nat -> List Nat × List Nat -> List Nat × List Nat
  | 0, s => s | t + 1, s => run t (step s)
/-- write value `v` at the listed places -/
def put (l : List (Nat × Nat)) : List Nat := (List.range 40).map fun i => ((l.find? fun q => q.1 == i).map Prod.snd).getD 0
''')
th=[]
O=18
for name,sup in bodies:
    def conf(sup,O,carr):
        p=[];c=[]
        for s in sup: (p if s&1 else c).append((O+s,2))
        for x,v in carr: c.append((x,v)); p.append((x-1,v))
        return p,c
    for v in (1,3):
        P,C=conf(sup,O,[(O-4,v)])
        p=[0]*n;c=[0]*n
        for x,y in P:p[x]=y
        for x,y in C:c[x]=y
        for _ in range(12): p,c=step(p,c)
        P2=[(i,x) for i,x in enumerate(p) if x]; C2=[(i,x) for i,x in enumerate(c) if x]
        th.append(f'run 12 (put {P}, put {C}) = (put {P2}, put {C2})')
        print('--',name,'in',v,'->',P2,C2)
print('theorem one_pass :\n    '+' ∧\n    '.join('('+t+')' for t in th)+' := by\n  decide +kernel')
print('theorem rest : ∀ b ∈ [[0,1],[0,2],[1,2],[1,3]], run 2 (put ((b.filter (· % 2 == 1)).map fun s => (18+s,2)), put ((b.filter (· % 2 == 0)).map fun s => (18+s,2))) =\n    (put ((b.filter (· % 2 == 1)).map fun s => (18+s,2)), put ((b.filter (· % 2 == 0)).map fun s => (18+s,2))) := by\n  decide +kernel')
print('#print axioms one_pass\n#print axioms rest')
