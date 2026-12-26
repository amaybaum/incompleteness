/-
LA1_SurfaceReads. What a surface can tell about the energy inside, at one time.
Model A (link flux): sites V, a finite list L of directed links, integer content K on each link, energy of a site
= net content leaving it. Model B (second order): the constraint of A1's control law,
  energy(x,y) = K(x+1,y) + K(x-1,y) - K(x,y+2) - K(x,y-2).   Q is any finite region (list of sites without repeats).
 flux            energy in Q = sum over links of K * (1 if it leaves Q, -1 if it enters Q, 0 otherwise)
 surface_reads   two states with equal contents on the links crossing the surface have equal energy inside
 link_bound      contents at most F in size  =>  |energy in Q| <= F * (number of crossing links)
 volume_bound    if moreover every site of Q carries at least e0:  size(Q) * e0 <= F * (crossing links)
 cube_limit      for a cube (n^3 sites, 6 n^2 crossing links):  n * e0 <= 6 F.  So no energy density at all scales.
 unbounded       without the bound F one single link carries any energy (hypothesis needed)
 centre_not_read model A alone: same crossing contents, energy >= 0, same energy, different centre
 moments_read    model B: total energy AND both components of the first moment are read on the shell, at one time
 moment_bound    model B: contents at most F  =>  |weighted energy| <= F * sum of the shell weights
Does NOT say: that OI's law has such a constraint, that a law with bounded K, energy >= 0 and scattering keeps it
(that is A1's calculation), or how K is prepared at the start. "Read" means "is a function of"; no observer is modelled.
-/
set_option linter.unusedSectionVars false
namespace LA1
def S {α : Type} : List α → (α → Int) → Int
  | [], _ => 0
  | a :: l, f => f a + S l f
variable {α β V : Type}
theorem S_congr {l : List α} {f g : α → Int} (h : ∀ a ∈ l, f a = g a) : S l f = S l g := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    simp only [S]; rw [h a (by simp), ih (fun b hb => h b (by simp [hb]))]
theorem S_zero (l : List α) : S l (fun _ => 0) = 0 := by
  induction l with | nil => rfl | cons a l ih => simp only [S, ih]; rfl
theorem S_add (l : List α) (f g : α → Int) : S l (fun a => f a + g a) = S l f + S l g := by
  induction l with | nil => rfl | cons a l ih => simp only [S, ih]; omega
theorem S_mul (l : List α) (c : Int) (f : α → Int) : S l (fun a => c * f a) = c * S l f := by
  induction l with | nil => simp [S] | cons a l ih => simp only [S, ih, Int.mul_add]
theorem S_swap (l : List α) (m : List β) (f : α → β → Int) :
    S l (fun a => S m (f a)) = S m (fun b => S l (fun a => f a b)) := by
  induction l with
  | nil => simp only [S, S_zero]
  | cons a l ih => simp only [S, ih, S_add]
theorem S_le {l : List α} {f g : α → Int} (h : ∀ a ∈ l, f a ≤ g a) : S l f ≤ S l g := by
  induction l with
  | nil => simp [S]
  | cons a l ih =>
    simp only [S]; have := h a (by simp); have := ih (fun b hb => h b (by simp [hb])); omega
theorem S_abs (l : List α) (f : α → Int) : (S l f).natAbs ≤ S l (fun a => (f a).natAbs) := by
  induction l with | nil => simp [S] | cons a l ih => simp only [S]; omega
variable [DecidableEq V]
/-- 1 inside the region, 0 outside -/
def ind (Q : List V) (v : V) : Int := if v ∈ Q then 1 else 0
theorem pick {Q : List V} (hQ : Q.Nodup) (F : V → Int) (w : V) :
    S Q (fun v => F v * (if v = w then 1 else 0)) = F w * ind Q w := by
  induction Q with
  | nil => simp [S, ind]
  | cons a l ih =>
    have ⟨ha, hl⟩ := List.nodup_cons.1 hQ
    simp only [S]; rw [ih hl]
    by_cases h : a = w
    · subst h; simp [ind, ha]
    · have h' : ¬ w = a := fun e => h e.symm
      simp [ind, h, h']
/-- a finite linear constraint: energy at v = sum over registers u of A v u * K u -/
def en (U : List β) (A : V → β → Int) (K : β → Int) (v : V) : Int := S U (fun u => A v u * K u)
theorem weighted (Q : List V) (U : List β) (A : V → β → Int) (K : β → Int) (f : V → Int) :
    S Q (fun v => f v * en U A K v) = S U (fun u => K u * S Q (fun v => f v * A v u)) := by
  simp only [en, ← S_mul]
  rw [S_swap]
  exact S_congr fun u _ => S_congr fun v _ => by rw [Int.mul_comm (K u), Int.mul_assoc]

/-! ### Model A: energy = net flux of the link contents -/
structure Net (V : Type) (β : Type) where
  L : List β
  src : β → V
  tgt : β → V
def Net.A (N : Net V β) (v : V) (l : β) : Int := (if v = N.src l then 1 else 0) - (if v = N.tgt l then 1 else 0)
/-- energy of a site: contents leaving minus contents arriving -/
def Net.energy (N : Net V β) (K : β → Int) (v : V) : Int := en N.L N.A K v
def Net.cross (N : Net V β) (Q : List V) (l : β) : Int := ind Q (N.src l) - ind Q (N.tgt l)
/-- the links with exactly one end in Q -/
def Net.boundary (N : Net V β) (Q : List V) : List β := N.L.filter fun l => N.cross Q l ≠ 0
theorem col (N : Net V β) {Q : List V} (hQ : Q.Nodup) (l : β) :
    S Q (fun v => 1 * N.A v l) = N.cross Q l := by
  have h1 := pick hQ (fun _ => 1) (N.src l)
  have h2 := pick hQ (fun _ => -1) (N.tgt l)
  have := S_add Q (fun v => 1 * (if v = N.src l then 1 else 0)) (fun v => -1 * (if v = N.tgt l then 1 else 0))
  rw [h1, h2] at this
  simp only [Net.cross]
  rw [show (fun v => 1 * N.A v l) = fun v => 1 * (if v = N.src l then 1 else 0) + -1 * (if v = N.tgt l then 1 else 0) by
    funext v; simp only [Net.A]; omega, this]; omega
theorem flux (N : Net V β) (K : β → Int) {Q : List V} (hQ : Q.Nodup) :
    S Q (N.energy K) = S N.L (fun l => K l * N.cross Q l) := by
  have := weighted Q N.L N.A K (fun _ => 1)
  simp only [col N hQ] at this
  rw [← this]; exact S_congr fun v _ => (Int.one_mul _).symm
theorem surface_reads (N : Net V β) (K K' : β → Int) {Q : List V} (hQ : Q.Nodup)
    (h : ∀ l ∈ N.boundary Q, K l = K' l) : S Q (N.energy K) = S Q (N.energy K') := by
  rw [flux N K hQ, flux N K' hQ]
  refine S_congr fun l hl => ?_
  by_cases c : N.cross Q l = 0
  · simp [c]
  · rw [h l (List.mem_filter.2 ⟨hl, by simpa using c⟩)]
theorem S_filter (l : List β) (p : β → Prop) [DecidablePred p] (F : Int) :
    S l (fun a => if p a then F else 0) = F * (l.filter fun a => p a).length := by
  induction l with
  | nil => simp [S]
  | cons a l ih => by_cases h : p a <;> simp [S, ih, h, Int.mul_add] <;> omega
theorem link_bound (N : Net V β) (K : β → Int) {Q : List V} (hQ : Q.Nodup) (F : Nat)
    (h : ∀ l ∈ N.L, (K l).natAbs ≤ F) : (S Q (N.energy K)).natAbs ≤ F * (N.boundary Q).length := by
  have a := S_abs N.L (fun l => K l * N.cross Q l)
  have b : S N.L (fun l => ((K l * N.cross Q l).natAbs : Int)) ≤ S N.L (fun l => if N.cross Q l ≠ 0 then (F:Int) else 0) := by
    refine S_le fun l hl => ?_
    by_cases c : N.cross Q l = 0
    · simp [c]
    · have k := h l hl
      have m : (N.cross Q l).natAbs ≤ 1 := by simp only [Net.cross, ind]; split <;> split <;> omega
      have := Nat.mul_le_mul k m
      simp only [ne_eq, c, not_false_eq_true, ite_true, Int.natAbs_mul]; omega
  rw [S_filter] at b
  rw [flux N K hQ]; exact Int.ofNat_le.1 (by simpa [Net.boundary] using Int.le_trans a b)
theorem volume_bound (N : Net V β) (K : β → Int) {Q : List V} (hQ : Q.Nodup) (F e0 : Nat)
    (h : ∀ l ∈ N.L, (K l).natAbs ≤ F) (he : ∀ v ∈ Q, (e0:Int) ≤ N.energy K v) :
    Q.length * e0 ≤ F * (N.boundary Q).length := by
  have a := link_bound N K hQ F h
  have b : S Q (fun _ => (e0:Int)) ≤ S Q (N.energy K) := S_le he
  have c : S Q (fun _ => (e0:Int)) = Q.length * e0 := by
    clear a b h he hQ; induction Q with
    | nil => simp [S]
    | cons a l ih => simp only [S, ih, List.length_cons]; simp [Int.add_mul]; omega
  have : ((Q.length * e0 : Nat) : Int) ≤ (F * (N.boundary Q).length : Nat) := by
    rw [c] at b; push_cast; push_cast at a; omega
  exact Int.ofNat_le.1 this
theorem cube_limit (N : Net V β) (K : β → Int) {Q : List V} (hQ : Q.Nodup) (F e0 n : Nat) (hn : 0 < n)
    (hs : Q.length = n^3) (hb : (N.boundary Q).length = 6*n^2)
    (h : ∀ l ∈ N.L, (K l).natAbs ≤ F) (he : ∀ v ∈ Q, (e0:Int) ≤ N.energy K v) : n * e0 ≤ 6 * F := by
  have v := volume_bound N K hQ F e0 h he
  rw [hs, hb] at v
  have p : 0 < n^2 := Nat.pow_pos hn
  refine Nat.le_of_mul_le_mul_left ?_ p
  calc n^2 * (n*e0) = n^3 * e0 := by rw [← Nat.mul_assoc]; rfl
    _ ≤ F * (6*n^2) := v
    _ = n^2 * (6*F) := by simp only [Nat.mul_comm, Nat.mul_left_comm]

/-! Non-vacuity and needed hypotheses -/
/-- the cubic lattice around the 2-cube: 8 sites, links starting at or next to it in the 3 directions -/
def cubeNet : Net (Int × Int × Int) ((Int × Int × Int) × Nat) where
  L := ([-1,0,1].flatMap fun x => [-1,0,1].flatMap fun y => [-1,0,1].flatMap fun z => [((x,y,z),0),((x,y,z),1),((x,y,z),2)])
  src l := l.1
  tgt l := if l.2 = 0 then (l.1.1+1, l.1.2) else if l.2 = 1 then (l.1.1, l.1.2.1+1, l.1.2.2) else (l.1.1, l.1.2.1, l.1.2.2+1)
def cube2 : List (Int × Int × Int) := [0,1].flatMap fun x => [0,1].flatMap fun y => [0,1].map fun z => (x,y,z)
/-- the counts 8 = 2^3 and 24 = 6*2^2 used by cube_limit are right for n = 2 -/
theorem cube2_counts : cube2.Nodup ∧ cube2.length = 2^3 ∧ (cubeNet.boundary cube2).length = 6*2^2 := by decide
set_option maxRecDepth 4000 in
/-- and the bound is attained there: outward content 1 on every crossing link, energy 3 = 6*1/2 at every site -/
theorem cube2_sharp : ∀ v ∈ cube2, cubeNet.energy (fun l => cubeNet.cross cube2 l) v = 3 := by decide
/-- two sites 0 (inside) and 1 (outside), one link -/
def one : Net Nat Unit := ⟨[()], fun _ => 0, fun _ => 1⟩
/-- without a bound on the contents one link carries any energy -/
theorem unbounded (e : Int) : S [0] (one.energy fun _ => e) = e ∧ (one.boundary [0]).length = 1 := by
  refine ⟨?_, by decide⟩
  simp [S, Net.energy, en, one, Net.A]
/-- sites 0, 1 inside, 2 outside; links 0->1, 1->2 -/
def chain : Net Nat (Nat × Nat) := ⟨[(0,1),(1,2)], Prod.fst, Prod.snd⟩
/-- the flux constraint alone does not show the centre: K = (1,1) puts one unit at 0, K' = (0,1) puts it at 1 -/
theorem centre_not_read : ∃ K K' : Nat × Nat → Int,
    (∀ l ∈ chain.boundary [0,1], K l = K' l) ∧ (∀ v ∈ ([0,1] : List Nat), 0 ≤ chain.energy K v ∧ 0 ≤ chain.energy K' v) ∧
    S [0,1] (chain.energy K) = S [0,1] (chain.energy K') ∧
    S [0,1] (fun v : Nat => (v:Int) * chain.energy K v) ≠ S [0,1] (fun v : Nat => (v:Int) * chain.energy K' v) :=
  ⟨fun _ => 1, fun l => if l = (1,2) then 1 else 0, by decide, by decide, by decide, by decide⟩

/-! ### Model B: second-order constraint of A1's control law -/
abbrev P := Int × Int
/-- does the register at u enter the energy of v, and with which sign -/
def B (v u : P) : Int :=
  (if v = (u.1-1, u.2) then 1 else 0) + (if v = (u.1+1, u.2) then 1 else 0)
  - (if v = (u.1, u.2-2) then 1 else 0) - (if v = (u.1, u.2+2) then 1 else 0)
/-- energy by the constraint -/
def enB (K : P → Int) (v : P) : Int := K (v.1+1, v.2) + K (v.1-1, v.2) - K (v.1, v.2+2) - K (v.1, v.2-2)
/-- the finite form used in the proofs is the printed constraint, if U holds the registers that Q uses -/
theorem enB_eq {U : List P} (hU : U.Nodup) (K : P → Int) (v : P)
    (h : (v.1+1, v.2) ∈ U ∧ (v.1-1, v.2) ∈ U ∧ (v.1, v.2+2) ∈ U ∧ (v.1, v.2-2) ∈ U) : en U B K v = enB K v := by
  have r : ∀ (w : P) (s : Int) , w ∈ U → S U (fun u => s * (K u * (if u = w then 1 else 0))) = s * K w := by
    intro w s hw; rw [S_mul, pick hU]; simp [ind, hw]
  have e : (fun u => B v u * K u) = fun u => (1 * (K u * (if u = (v.1+1, v.2) then 1 else 0)) + 1 * (K u * (if u = (v.1-1, v.2) then 1 else 0)))
      + ((-1) * (K u * (if u = (v.1, v.2+2) then 1 else 0)) + (-1) * (K u * (if u = (v.1, v.2-2) then 1 else 0))) := by
    funext u; obtain ⟨a, b⟩ := v; obtain ⟨c, d⟩ := u
    have q1 : ((a,b):P) = (c-1,d) ↔ ((c,d):P) = (a+1,b) := by simp only [Prod.mk.injEq]; omega
    have q2 : ((a,b):P) = (c+1,d) ↔ ((c,d):P) = (a-1,b) := by simp only [Prod.mk.injEq]; omega
    have q3 : ((a,b):P) = (c,d-2) ↔ ((c,d):P) = (a,b+2) := by simp only [Prod.mk.injEq]; omega
    have q4 : ((a,b):P) = (c,d+2) ↔ ((c,d):P) = (a,b-2) := by simp only [Prod.mk.injEq]; omega
    simp only [B, q1, q2, q3, q4]; grind
  simp only [en, e, S_add]
  rw [r _ _ h.1, r _ _ h.2.1, r _ _ h.2.2.1, r _ _ h.2.2.2]; simp only [enB]; omega
/-- weight with which the register at u enters the f-weighted energy of Q -/
def g (Q : List P) (f : P → Int) (u : P) : Int :=
  f (u.1-1, u.2) * ind Q (u.1-1, u.2) + f (u.1+1, u.2) * ind Q (u.1+1, u.2)
  - f (u.1, u.2-2) * ind Q (u.1, u.2-2) - f (u.1, u.2+2) * ind Q (u.1, u.2+2)
/-- u belongs to the shell: of its four partners some lie in Q and some do not -/
def shell (Q : List P) (u : P) : Prop :=
  ¬ ((u.1-1, u.2) ∈ Q ∧ (u.1+1, u.2) ∈ Q ∧ (u.1, u.2-2) ∈ Q ∧ (u.1, u.2+2) ∈ Q) ∧
  ¬ ((u.1-1, u.2) ∉ Q ∧ (u.1+1, u.2) ∉ Q ∧ (u.1, u.2-2) ∉ Q ∧ (u.1, u.2+2) ∉ Q)
theorem colB {Q : List P} (hQ : Q.Nodup) (f : P → Int) (u : P) : S Q (fun v => f v * B v u) = g Q f u := by
  have e : (fun v => f v * B v u) = fun v => (f v * (if v = (u.1-1, u.2) then 1 else 0) + f v * (if v = (u.1+1, u.2) then 1 else 0))
      + ((-1) * (f v * (if v = (u.1, u.2-2) then 1 else 0)) + (-1) * (f v * (if v = (u.1, u.2+2) then 1 else 0))) := by
    funext v; simp only [B]; grind
  rw [e]; simp only [S_add, S_mul, pick hQ]; simp only [g]; omega
/-- a weight that the constraint does not see in the interior: constant, x, y (and any combination) -/
def Flat (f : P → Int) : Prop := ∀ u : P, f (u.1-1, u.2) + f (u.1+1, u.2) = f (u.1, u.2-2) + f (u.1, u.2+2)
theorem flat_affine (a b c : Int) : Flat (fun p => a + b * p.1 + c * p.2) := by intro u; simp only; grind
theorem g_zero {Q : List P} {f : P → Int} (hf : Flat f) (u : P) (h : ¬ shell Q u) : g Q f u = 0 := by
  have := hf u
  simp only [shell] at h
  simp only [g, ind]
  by_cases a : (u.1-1, u.2) ∈ Q ∧ (u.1+1, u.2) ∈ Q ∧ (u.1, u.2-2) ∈ Q ∧ (u.1, u.2+2) ∈ Q
  · simp [a]; omega
  · by_cases b : (u.1-1, u.2) ∉ Q ∧ (u.1+1, u.2) ∉ Q ∧ (u.1, u.2-2) ∉ Q ∧ (u.1, u.2+2) ∉ Q
    · simp [b]
    · exact absurd ⟨a, b⟩ h
/-- U holds every register that the sites of Q use -/
def Covers (U Q : List P) : Prop :=
  ∀ v ∈ Q, (v.1+1, v.2) ∈ U ∧ (v.1-1, v.2) ∈ U ∧ (v.1, v.2+2) ∈ U ∧ (v.1, v.2-2) ∈ U
theorem shell_form {U Q : List P} (hU : U.Nodup) (hQ : Q.Nodup) (hc : Covers U Q) (K f : P → Int) :
    S Q (fun v => f v * enB K v) = S U (fun u => K u * g Q f u) := by
  have := weighted Q U B K f
  simp only [colB hQ] at this
  rw [← this]; exact S_congr fun v hv => by rw [enB_eq hU K v (hc v hv)]
/-- same shell now => same total energy and same first moment inside now, whatever the rest is -/
theorem moments_read {U Q : List P} (hU : U.Nodup) (hQ : Q.Nodup) (hc : Covers U Q) (K K' : P → Int)
    (h : ∀ u, shell Q u → K u = K' u) (a b c : Int) :
    S Q (fun v => (a + b * v.1 + c * v.2) * enB K v) = S Q (fun v => (a + b * v.1 + c * v.2) * enB K' v) := by
  have k1 := shell_form hU hQ hc K (fun p => a + b * p.1 + c * p.2)
  have k2 := shell_form hU hQ hc K' (fun p => a + b * p.1 + c * p.2)
  rw [k1, k2]
  refine S_congr fun u _ => ?_
  by_cases s : shell Q u
  · rw [h u s]
  · rw [g_zero (flat_affine a b c) u s]; simp
theorem moment_bound {U Q : List P} (hU : U.Nodup) (hQ : Q.Nodup) (hc : Covers U Q) (K f : P → Int) (F : Nat)
    (h : ∀ u ∈ U, (K u).natAbs ≤ F) :
    ((S Q (fun v => f v * enB K v)).natAbs : Int) ≤ F * S U (fun u => (g Q f u).natAbs) := by
  rw [shell_form hU hQ hc K f, ← S_mul]
  refine Int.le_trans (S_abs _ _) (S_le fun u hu => ?_)
  rw [Int.natAbs_mul]; push_cast
  exact Int.mul_le_mul_of_nonneg_right (by have := h u hu; omega) (by omega)
/-- a weight that is not flat (x^2) is not read: K and K' agree on the shell of Q, the x^2-moments differ -/
def Q5 : List P := [-2,-1,0,1,2].flatMap fun x => [-2,-1,0,1,2].map fun y => (x,y)
theorem second_moment_not_read : ¬ shell Q5 (0,0) ∧
    S Q5 (fun v => v.1^2 * enB (fun u => if u = (0,0) then 1 else 0) v) ≠ S Q5 (fun v => v.1^2 * enB (fun _ => 0) v) := by
  refine ⟨?_, by decide⟩
  simp only [shell]; decide
end LA1
#print axioms LA1.flux
#print axioms LA1.surface_reads
#print axioms LA1.link_bound
#print axioms LA1.volume_bound
#print axioms LA1.cube_limit
#print axioms LA1.cube2_counts
#print axioms LA1.cube2_sharp
#print axioms LA1.unbounded
#print axioms LA1.centre_not_read
#print axioms LA1.enB_eq
#print axioms LA1.moments_read
#print axioms LA1.moment_bound
#print axioms LA1.second_moment_not_read
