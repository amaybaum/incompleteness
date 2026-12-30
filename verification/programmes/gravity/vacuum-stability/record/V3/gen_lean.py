from gen import *
O=orbit(a,b,96); E=orbit(ae,be,60)
nn=lambda i:str(i) if i>=0 else '(%d)'%i
fmt=lambda d:'['+','.join('c '+' '.join(map(nn,(*c,v))) for c,v in sorted(d.items()))+']'
def ap(n): # er n = dev n ++ glider part
    g={c:v for c,v in E[n].items() if c not in O[n]}; assert all(E[n][c]==v for c,v in O[n].items()); return g
errc=(0,1,2); ev=E[1].get(errc,0)-O[1].get(errc,0); print('err value on slice 1:',ev, 'max',max(abs(v) for o in O+E for v in o.values()))
s="def c (x y z v : Int) : P × Int := ((x,y,z),v)\nset_option maxHeartbeats 4000000\n/-- the device: slices -1,0,1,...,94 (then it repeats) -/\ndef devL : List Cfg := [\n"+',\n'.join('  '+fmt(O[n]) for n in range(96))+']\n'
s+="/-- the run with the wrong cell: slices -1..48 -/\ndef errL : List Cfg := [\n"+',\n'.join('  '+fmt(E[n]) for n in range(52))+']\n'
head=open('Glider.lean').read().split('end G3')[0]
body=r'''
/-! ## A finite device that repairs itself -/
/--DATA--/
def dv (n : Nat) : Cfg := devL.getD (n % 96) []
def er (n : Nat) : Cfg := errL.getD n []

theorem dev_ok : ∀ n : Fin 96, okStep (dv n) (dv (n+1)) (dv (n+2)) = true := by decide +kernel
theorem err_ok : ∀ n : Fin 50, okStep (er n) (er (n+1)) (er (n+2)) = true := by decide +kernel

theorem dv_periodic (n : Nat) : dv (n + 96) = dv n := by simp [dv]

/-- the device is an exact solution on Z^3 with period 96 -/
theorem device (n : Nat) (r : P) : val (dv (n+2)) r = R (nsum (val (dv (n+1))) r) - val (dv n) r := by
  have h := dev_ok ⟨n % 96, Nat.mod_lt _ (by norm_num)⟩
  have e0 : dv (n % 96) = dv n := by simp [dv]
  have e1 : dv (n % 96 + 1) = dv (n+1) := by simp [dv, Nat.add_mod]
  have e2 : dv (n % 96 + 2) = dv (n+2) := by simp [dv, Nat.add_mod]
  simp only [e0, e1, e2] at h
  exact step_sound _ _ _ h r

/-- the outgoing glider, direction (-1,1,-1); n counts slices from -1 -/
def out (n : Nat) (r : P) : Int := G ((n:Int) - 9) (1 - r.1, r.2.1, 3 - r.2.2)

theorem out_step (n : Nat) (r : P) : out (n+2) r = R (nsum (out (n+1)) r) - out n r := by
  have h := glider_solves ((n:Int) - 8) (1 - r.1, r.2.1, 3 - r.2.2)
  have e : nsum (out (n+1)) r = nsum (G ((n:Int) - 8)) (1 - r.1, r.2.1, 3 - r.2.2) := by
    simp only [nsum, nb, out, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
    push_cast
    rw [show (n:Int) + 1 - 9 = n - 8 by ring, show 1 - (r.1+1) = 1 - r.1 - 1 by ring, show 1 - (r.1-1) = 1 - r.1 + 1 by ring,
      show 3 - (r.2.2+1) = 3 - r.2.2 - 1 by ring, show 3 - (r.2.2-1) = 3 - r.2.2 + 1 by ring]
    ring
  rw [e]
  unfold out
  push_cast
  rw [show (n:Int) + 2 - 9 = n - 8 + 1 by ring, show (n:Int) - 9 = n - 8 - 1 by ring]
  exact h

theorem val_append : ∀ (A B : Cfg) (r : P), val (A ++ B) r = val A r + val B r
  | [], B, r => by simp [val]
  | (p,v) :: A, B, r => by simp only [List.cons_append, val, val_append A B r]; ring

/-- the glider never comes back below y = its step number -/
theorem out_far (n : Nat) (hn : 50 ≤ n) (r : P) (hr : r.2.1 ≤ 7) : out n r = 0 := by
  have hk : 8 ≤ ((n:Int) - 9) / 5 := by omega
  have hm : ((n:Int) - 9) / 5 = 8 → 1 ≤ (((n:Int) - 9) % 5) := by omega
  obtain ⟨x,y,z⟩ := r
  simp only at hr
  unfold out G
  generalize hq : ((n:Int) - 9) / 5 = k at *
  have h5 : 0 ≤ ((n:Int) - 9) % 5 ∧ ((n:Int) - 9) % 5 < 5 := by omega
  generalize ((n:Int) - 9) % 5 = m at *
  have : (m.toNat = 0 ∧ m = 0) ∨ (m.toNat = 1 ∧ m = 1) ∨ (m.toNat = 2 ∧ m = 2) ∨ (m.toNat = 3 ∧ m = 3) ∨ (m.toNat = 4 ∧ m = 4) := by omega
  have hz : val (g m.toNat) (shift (1 - x, y, 3 - z) k) = 0 := by
    rcases this with ⟨e1, e2⟩ | ⟨e1, e2⟩ | ⟨e1, e2⟩ | ⟨e1, e2⟩ | ⟨e1, e2⟩ <;> rw [e1] <;>
    · simp only [g, val, shift, Prod.mk.injEq]
      split_ifs <;> omega
  rw [hz, mul_zero]

def inBox (L : Cfg) : Bool := L.all fun p => decide (p.1.2.1 ≤ 5)
theorem dev_box : ∀ n : Fin 96, inBox (dv n) = true := by decide +kernel
theorem dev_far (n : Nat) (r : P) (hr : 6 ≤ r.2.1) : val (dv n) r = 0 := by
  have h := dev_box ⟨n % 96, Nat.mod_lt _ (by norm_num)⟩
  have e0 : dv (n % 96) = dv n := by simp [dv]
  simp only [e0] at h
  apply val_zero
  intro hm
  obtain ⟨p, hp, rfl⟩ := List.mem_map.mp hm
  have := List.all_eq_true.mp h p hp
  simp only [decide_eq_true_eq] at this
  omega

theorem join50 : er 50 = dv 50 ++ /--J50--/ := by decide +kernel
theorem join51 : er 51 = dv 51 ++ /--J51--/ := by decide +kernel
theorem out50 (r : P) : val (/--J50--/ : Cfg) r = out 50 r := by
  obtain ⟨x,y,z⟩ := r
  have e : out 50 (x,y,z) = 1 * val (g 1) (shift (1 - x, y, 3 - z) 8) := rfl
  rw [e]
  simp only [c, g, val, shift, Prod.mk.injEq]
  split_ifs <;> omega
theorem out51 (r : P) : val (/--J51--/ : Cfg) r = out 51 r := by
  obtain ⟨x,y,z⟩ := r
  have e : out 51 (x,y,z) = 1 * val (g 2) (shift (1 - x, y, 3 - z) 8) := rfl
  rw [e]
  simp only [c, g, val, shift, Prod.mk.injEq]
  split_ifs <;> omega

/-- device plus outgoing glider is again a solution once they are apart -/
theorem apart (n : Nat) (hn : 50 ≤ n) (r : P) :
    val (dv (n+2)) r + out (n+2) r = R (nsum (fun s => val (dv (n+1)) s + out (n+1) s) r) - (val (dv n) r + out n r) := by
  have hs : nsum (fun s => val (dv (n+1)) s + out (n+1) s) r = nsum (val (dv (n+1))) r + nsum (out (n+1)) r := by
    simp only [nsum, nb, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]; ring
  have h1 := device n r
  have h2 := out_step n r
  rw [hs]
  rcases le_or_gt r.2.1 6 with h | h
  · have z1 : nsum (out (n+1)) r = 0 := by
      simp only [nsum, nb, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
      rw [out_far, out_far, out_far, out_far, out_far, out_far] <;> first | omega | (simp only; omega) | simp
    have z0 := out_far n hn r (by omega)
    have z2 := out_far (n+2) (by omega) r (by omega)
    rw [z1, z0, z2, h1]; ring_nf
  · have z1 : nsum (val (dv (n+1))) r = 0 := by
      simp only [nsum, nb, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
      rw [dev_far, dev_far, dev_far, dev_far, dev_far, dev_far] <;> first | omega | (simp only; omega) | simp
    have z0 := dev_far n r (by omega)
    have z2 := dev_far (n+2) r (by omega)
    rw [z1, z0, z2, h2]; ring_nf

/-- **Self-repair.** Let X be any solution of the rule on Z^3 whose first two slices are the device, except that the single cell
(0,1,2) is wrong by one unit on the newer slice. Then from slice 50 on (49 ticks later), for ever, X is the undisturbed device
plus one glider that moves away. In particular every cell with y ≤ 7 is again exactly on its own orbit. -/
theorem self_repair (X : Nat → P → Int) (hX : ∀ n r, X (n+2) r = R (nsum (X (n+1)) r) - X n r)
    (h0 : ∀ r, X 0 r = val (dv 0) r) (h1 : ∀ r, X 1 r = val (dv 1) r + if ((0,1,2) : P) = r then /--EV--/ else 0) :
    ∀ n, 50 ≤ n → ∀ r, X n r = val (dv n) r + out n r := by
  have low : ∀ n, n + 1 ≤ 51 → (∀ r, X n r = val (er n) r) ∧ (∀ r, X (n+1) r = val (er (n+1)) r) := by
    intro n
    induction n with
    | zero =>
      intro _
      refine ⟨fun r => ?_, fun r => ?_⟩
      · rw [h0, show er 0 = dv 0 by decide +kernel]
      · rw [h1, show val (er 1) r = val (((0,1,2),/--EV--/) :: dv 1) r from ?_]
        · simp only [val]; ring
        · exact /--E1--/
    | succ n ih =>
      intro hn
      obtain ⟨a, b⟩ := ih (by omega)
      refine ⟨b, fun r => ?_⟩
      have h := step_sound _ _ _ (err_ok ⟨n, by omega⟩) r
      simp only at h
      rw [hX, a, show nsum (X (n+1)) r = nsum (val (er (n+1))) r by rw [show X (n+1) = val (er (n+1)) from funext b]]
      exact h.symm
  have two : ∀ n, 50 ≤ n → (∀ r, X n r = val (dv n) r + out n r) ∧ (∀ r, X (n+1) r = val (dv (n+1)) r + out (n+1) r) := by
    intro n hn
    induction n, hn using Nat.le_induction with
    | base =>
      obtain ⟨a, b⟩ := low 50 (by omega)
      refine ⟨fun r => ?_, fun r => ?_⟩
      · rw [a, join50, val_append, out50]
      · rw [b, join51, val_append, out51]
    | succ n hn ih =>
      refine ⟨ih.2, fun r => ?_⟩
      rw [hX, ih.1, show X (n+1) = fun s => val (dv (n+1)) s + out (n+1) s from funext ih.2]
      exact (apart n hn r).symm
  exact fun n hn => (two n hn).1

theorem self_repair_near (X : Nat → P → Int) (hX : ∀ n r, X (n+2) r = R (nsum (X (n+1)) r) - X n r)
    (h0 : ∀ r, X 0 r = val (dv 0) r) (h1 : ∀ r, X 1 r = val (dv 1) r + if ((0,1,2) : P) = r then /--EV--/ else 0)
    (n : Nat) (hn : 50 ≤ n) (r : P) (hr : r.2.1 ≤ 7) : X n r = val (dv n) r := by
  rw [self_repair X hX h0 h1 n hn r, out_far n hn r hr, add_zero]
end G3
#print axioms G3.glider_raw
#print axioms G3.device
#print axioms G3.self_repair
#print axioms G3.self_repair_near
'''
e1=dict(E[1]); 
# order er 1 as error cell first then dev 1
L1='[((0,1,2),%d)] ++ dv 1'%ev
s=s.replace('  '+fmt(E[1])+',\n','  '+fmt({errc:ev})[:-1]+','+fmt(O[1])[1:]+',\n') if fmt(E[1])!=fmt(O[1]) else s
# slices 50,51: device part first
for n in (50,51): s=s.replace('  '+fmt(E[n]),'  '+fmt(O[n])[:-1]+','+fmt(ap(n))[1:])
body=body.replace('/--DATA--/',s).replace('/--J50--/',fmt(ap(50))).replace('/--J51--/',fmt(ap(51))).replace('/--EV--/','('+str(ev)+')').replace('/--E1--/','by rw [show er 1 = ((0,1,2),(%d)) :: dv 1 by decide +kernel]'%ev)
open('Repair.lean','w').write(head+body)
