import Mathlib
/-!
A finite moving pattern ("glider") of the rounded cubic rule on Z^3, and a verified sparse simulator.
Rule in displacements about a flat background: d_{t+1}(r) = R(sum of the six neighbours of d_t) - d_{t-1}(r), R(m)=floor((m+1)/3).
-/
namespace G3
abbrev P := Int × Int × Int
def R (m : Int) : Int := (m + 1) / 3
def nb (r : P) : List P :=
  [(r.1+1,r.2.1,r.2.2),(r.1-1,r.2.1,r.2.2),(r.1,r.2.1+1,r.2.2),(r.1,r.2.1-1,r.2.2),(r.1,r.2.1,r.2.2+1),(r.1,r.2.1,r.2.2-1)]
/-- sum of a field over the six neighbours -/
def nsum (d : P → Int) (r : P) : Int := ((nb r).map d).sum
/-- d is a solution of the displacement rule on all of Z^3 at all integer times -/
def Solves (d : Int → P → Int) : Prop := ∀ t r, d (t+1) r = R (nsum (d t) r) - d (t-1) r

/-- a finite configuration as a list of (cell, value) -/
abbrev Cfg := List (P × Int)
def val : Cfg → P → Int
  | [], _ => 0
  | (p,v) :: L, r => (if p = r then v else 0) + val L r

theorem val_zero : ∀ (L : Cfg) (r : P), r ∉ L.map Prod.fst → val L r = 0
  | [], _, _ => rfl
  | (p,v) :: L, r, h => by
    simp only [List.map_cons, List.mem_cons, not_or] at h
    simp only [val, if_neg (fun e : p = r => h.1 e.symm), val_zero L r h.2, add_zero]

theorem nb_symm {r s : P} (h : s ∈ nb r) : r ∈ nb s := by
  simp only [nb, List.mem_cons, List.not_mem_nil, or_false] at h ⊢
  rcases h with h | h | h | h | h | h <;> subst h <;> simp

def cand (A B C : Cfg) : List P := A.map Prod.fst ++ (C.map Prod.fst ++ (B.map Prod.fst).flatMap nb)
/-- the finite check that C follows (A,B) -/
def okStep (A B C : Cfg) : Bool := (cand A B C).all fun r => val C r == R (nsum (val B) r) - val A r

/-- the finite check is enough for the whole infinite lattice -/
theorem step_sound (A B C : Cfg) (h : okStep A B C = true) (r : P) :
    val C r = R (nsum (val B) r) - val A r := by
  by_cases hr : r ∈ cand A B C
  · have := List.all_eq_true.mp h r hr
    simpa using this
  · simp only [cand, List.mem_append, not_or, List.mem_flatMap, not_exists, not_and] at hr
    have hz : ∀ s ∈ nb r, val B s = 0 := by
      intro s hs
      apply val_zero
      intro hm
      exact hr.2.2 s hm (nb_symm hs)
    have h0 : nsum (val B) r = 0 := by
      unfold nsum
      apply List.sum_eq_zero
      intro x hx
      obtain ⟨s, hs, rfl⟩ := List.mem_map.mp hx
      exact hz s hs
    rw [val_zero A r hr.1, val_zero C r hr.2.1, h0]
    rfl

/-- the glider during its five ticks -/
def g : Nat → Cfg
  | 0 => [((0,0,-1),1),((0,-1,0),1),((-1,0,0),1)]
  | 1 => [((0,0,0),2)]
  | 2 => [((0,0,1),1),((0,1,0),1),((1,0,0),1)]
  | 3 => [((1,1,0),1),((1,0,1),1),((0,1,1),1),((0,0,0),-1)]
  | _ => [((1,1,1),1),((1,0,0),-1),((0,1,0),-1),((0,0,1),-1)]

def shift (r : P) (k : Int) : P := (r.1 - k, r.2.1 - k, r.2.2 - k)
/-- the glider at every time: after five ticks it has moved by (1,1,1) and changed sign -/
def G (t : Int) (r : P) : Int := (if (t/5) % 2 = 0 then 1 else -1) * val (g (t % 5).toNat) (shift r (t/5))

theorem nsum_shift (d : P → Int) (r : P) (k : Int) : nsum (fun s => d (shift s k)) r = nsum d (shift r k) := by
  simp only [nsum, nb, shift, List.map_cons, List.map_nil]
  congr 1 <;> ring_nf
theorem nsum_mul (d : P → Int) (r : P) (s : Int) : nsum (fun x => s * d x) r = s * nsum d r := by
  simp only [nsum, nb, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]; ring
theorem R_neg (m : Int) : R (-m) = -R m := by unfold R; omega

/-- one period, written with the first and last slices moved -/
def gm1 : Cfg := [((0,0,0),-1),((0,-1,-1),1),((-1,0,-1),1),((-1,-1,0),1)]
def g5 : Cfg := [((1,1,0),-1),((1,0,1),-1),((0,1,1),-1)]
theorem ok0 : okStep gm1 (g 0) (g 1) = true := by decide
theorem ok1 : okStep (g 0) (g 1) (g 2) = true := by decide
theorem ok2 : okStep (g 1) (g 2) (g 3) = true := by decide
theorem ok3 : okStep (g 2) (g 3) (g 4) = true := by decide
theorem ok4 : okStep (g 3) (g 4) g5 = true := by decide
theorem gm1_eq (r : P) : val gm1 r = - val (g 4) (shift r (-1)) := by
  obtain ⟨x,y,z⟩ := r
  simp only [gm1, g, val, shift, Prod.mk.injEq]
  split_ifs <;> omega
theorem g5_eq (r : P) : val g5 r = - val (g 0) (shift r 1) := by
  obtain ⟨x,y,z⟩ := r
  simp only [g5, g, val, shift, Prod.mk.injEq]
  split_ifs <;> omega

theorem shift_shift (r : P) (j k : Int) : shift (shift r j) k = shift r (j+k) := by
  simp only [shift, Prod.mk.injEq]; refine ⟨?_, ?_, ?_⟩ <;> ring

/-- **The glider solves the rule on all of Z^3 at all times.** -/
theorem glider_solves : Solves G := by
  intro t r
  obtain ⟨k, m, hm, rfl⟩ : ∃ k m : Int, (0 ≤ m ∧ m < 5) ∧ t = 5*k + m :=
    ⟨t/5, t%5, by omega, by omega⟩
  have key : ∀ (s : Int) (A B C : Cfg), (s = 1 ∨ s = -1) → okStep A B C = true → ∀ u,
      s * val C u = R (s * nsum (val B) u) - s * val A u := by
    intro s A B C hs h u
    have := step_sound A B C h u
    rcases hs with rfl | rfl
    · simp [this]
    · rw [neg_one_mul, neg_one_mul, neg_one_mul, R_neg, this]; ring
  have hs : ∀ k : Int, (if k % 2 = 0 then (1:Int) else -1) = 1 ∨ (if k % 2 = 0 then (1:Int) else -1) = -1 := by
    intro k; split_ifs <;> simp
  have hflip : ∀ k : Int, (if (k+1) % 2 = 0 then (1:Int) else -1) = - (if k % 2 = 0 then (1:Int) else -1) := by
    intro k; split_ifs <;> omega
  have hflip' : ∀ k : Int, (if (k-1) % 2 = 0 then (1:Int) else -1) = - (if k % 2 = 0 then (1:Int) else -1) := by
    intro k; split_ifs <;> omega
  have hG : ∀ (j n : Int), 0 ≤ n → n < 5 → ∀ u, G (5*j+n) u = (if j % 2 = 0 then 1 else -1) * val (g n.toNat) (shift u j) := by
    intro j n h0 h5 u
    unfold G
    rw [show (5*j+n)/5 = j by omega, show (5*j+n)%5 = n by omega]
  have hN : ∀ (j n : Int), 0 ≤ n → n < 5 → nsum (G (5*j+n)) r = (if j % 2 = 0 then 1 else -1) * nsum (val (g n.toNat)) (shift r j) := by
    intro j n h0 h5
    rw [show G (5*j+n) = fun u => (if j % 2 = 0 then 1 else -1) * val (g n.toNat) (shift u j) from funext (hG j n h0 h5),
      nsum_mul, nsum_shift]
  have hm' : m = 0 ∨ m = 1 ∨ m = 2 ∨ m = 3 ∨ m = 4 := by omega
  rcases hm' with rfl | rfl | rfl | rfl | rfl
  · rw [hN k 0 (by omega) (by omega), show 5*k+0+1 = 5*k+1 by ring, hG k 1 (by omega) (by omega),
      show 5*k+0-1 = 5*(k-1)+4 by ring, hG (k-1) 4 (by omega) (by omega), hflip']
    have := key _ _ _ _ (hs k) ok0 (shift r k)
    rw [gm1_eq, shift_shift] at this
    simpa [sub_eq_add_neg] using this
  · rw [hN k 1 (by omega) (by omega), show 5*k+1+1 = 5*k+2 by ring, hG k 2 (by omega) (by omega),
      show 5*k+1-1 = 5*k+0 by ring, hG k 0 (by omega) (by omega)]
    exact key _ _ _ _ (hs k) ok1 (shift r k)
  · rw [hN k 2 (by omega) (by omega), show 5*k+2+1 = 5*k+3 by ring, hG k 3 (by omega) (by omega),
      show 5*k+2-1 = 5*k+1 by ring, hG k 1 (by omega) (by omega)]
    exact key _ _ _ _ (hs k) ok2 (shift r k)
  · rw [hN k 3 (by omega) (by omega), show 5*k+3+1 = 5*k+4 by ring, hG k 4 (by omega) (by omega),
      show 5*k+3-1 = 5*k+2 by ring, hG k 2 (by omega) (by omega)]
    exact key _ _ _ _ (hs k) ok3 (shift r k)
  · rw [hN k 4 (by omega) (by omega), show 5*k+4+1 = 5*(k+1)+0 by ring, hG (k+1) 0 (by omega) (by omega),
      show 5*k+4-1 = 5*k+3 by ring, hG k 3 (by omega) (by omega), hflip]
    have := key _ _ _ _ (hs k) ok4 (shift r k)
    rw [g5_eq, shift_shift] at this
    simpa using this

theorem glider_moves (t : Int) (r : P) : G (t+5) r = - G t (shift r 1) := by
  unfold G
  rw [show (t+5)/5 = t/5+1 by omega, show (t+5)%5 = t%5 by omega, shift_shift, add_comm 1 (t/5)]
  split_ifs <;> first | omega | ring

theorem g_bound (n : Nat) (u : P) : -2 ≤ val (g n) u ∧ val (g n) u ≤ 2 := by
  obtain ⟨x,y,z⟩ := u
  rcases n with _ | _ | _ | _ | n <;> simp only [g, val, Prod.mk.injEq] <;> split_ifs <;> omega
theorem G_bound (t : Int) (r : P) : -2 ≤ G t r ∧ G t r ≤ 2 := by
  have := g_bound (t%5).toNat (shift r (t/5))
  unfold G; split_ifs <;> omega

/-- **Raw rule.** For every alphabet q and level c with 2 ≤ c ≤ q-3 (so q ≥ 5), any displacement solution within ±2
gives a solution of X_{t+1} = (R(sum X_t) - X_{t-1}) mod q with values in 0..q-1. -/
theorem raw (d : Int → P → Int) (hd : Solves d) (hb : ∀ t r, -2 ≤ d t r ∧ d t r ≤ 2) (q c : Int) (h1 : 2 ≤ c) (h2 : c + 3 ≤ q) :
    ∀ t r, c + d (t+1) r = (R (nsum (fun s => c + d t s) r) - (c + d (t-1) r)) % q := by
  intro t r
  have h := hd t r
  have hs : nsum (fun s => c + d t s) r = 6*c + nsum (d t) r := by
    simp only [nsum, nb, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]; ring
  have hR : R (6*c + nsum (d t) r) = 2*c + R (nsum (d t) r) := by unfold R; omega
  have e : R (nsum (fun s => c + d t s) r) - (c + d (t-1) r) = c + d (t+1) r := by rw [hs, hR, h]; ring
  rw [e, Int.emod_eq_of_lt] <;> have := hb (t+1) r <;> omega

theorem glider_raw (q c : Int) (h1 : 2 ≤ c) (h2 : c + 3 ≤ q) :
    ∀ t r, c + G (t+1) r = (R (nsum (fun s => c + G t s) r) - (c + G (t-1) r)) % q :=
  raw G glider_solves G_bound q c h1 h2

/-! ## A finite device that repairs itself -/
def c (x y z v : Int) : P × Int := ((x,y,z),v)
set_option maxHeartbeats 4000000
/-- the device: slices -1,0,1,...,94 (then it repeats) -/
def devL : List Cfg := [
  [c (-3) (-3) (-2) 1,c (-3) (-2) (-3) 1,c (-2) (-3) (-3) 1,c (-2) (-2) (-2) (-1),c (-1) 2 3 (-1)],
  [c (-5) (-5) (-5) 1,c (-3) (-2) (-2) 1,c (-2) (-3) (-2) 1,c (-2) (-2) (-3) 1,c 0 0 3 (-1),c 5 5 5 (-1)],
  [c (-2) (-2) (-2) 2,c (-1) 2 3 1],
  [c (-5) (-5) (-5) (-1),c (-2) (-2) (-1) 1,c (-2) (-1) (-2) 1,c (-1) (-2) (-2) 1,c 0 0 3 1,c 5 5 5 1],
  [c (-2) (-2) (-2) (-1),c (-2) (-1) (-1) 1,c (-1) (-2) (-1) 1,c (-1) (-1) (-2) 1,c (-1) 2 3 (-1)],
  [c (-5) (-5) (-5) 1,c (-2) (-2) (-1) (-1),c (-2) (-1) (-2) (-1),c (-1) (-2) (-2) (-1),c (-1) (-1) (-1) 1,c 0 0 3 (-1),c 5 5 5 (-1)],
  [c (-2) (-1) (-1) (-1),c (-1) (-2) (-1) (-1),c (-1) (-1) (-2) (-1),c (-1) 2 3 1],
  [c (-5) (-5) (-5) (-1),c (-1) (-1) (-1) (-2),c 0 0 3 1,c 5 5 5 1],
  [c (-1) (-1) 0 (-1),c (-1) 0 (-1) (-1),c (-1) 2 3 (-1),c 0 (-1) (-1) (-1)],
  [c (-5) (-5) (-5) 1,c (-1) (-1) (-1) 1,c (-1) 0 0 (-1),c 0 (-1) 0 (-1),c 0 0 (-1) (-1),c 0 0 3 (-1),c 5 5 5 (-1)],
  [c (-1) (-1) 0 1,c (-1) 0 (-1) 1,c (-1) 2 3 1,c 0 (-1) (-1) 1,c 0 0 0 (-1)],
  [c (-5) (-5) (-5) (-1),c (-1) 0 0 1,c 0 (-1) 0 1,c 0 0 (-1) 1,c 0 0 3 1,c 5 5 5 1],
  [c (-1) 2 3 (-1),c 0 0 0 2],
  [c (-5) (-5) (-5) 1,c 0 0 1 1,c 0 0 3 (-1),c 0 1 0 1,c 1 0 0 1,c 5 5 5 (-1)],
  [c (-1) 2 3 1,c 0 0 0 (-1),c 0 1 1 1,c 1 0 1 1,c 1 1 0 1],
  [c (-5) (-5) (-5) (-1),c 0 0 1 (-1),c 0 0 3 1,c 0 1 0 (-1),c 1 0 0 (-1),c 1 1 1 1,c 5 5 5 1],
  [c (-1) 2 3 (-1),c 0 1 1 (-1),c 1 0 1 (-1),c 1 1 0 (-1)],
  [c (-5) (-5) (-5) 1,c 0 0 3 (-1),c 1 1 1 (-2),c 5 5 5 (-1)],
  [c (-1) 2 3 1,c 1 1 2 (-1),c 1 2 1 (-1),c 2 1 1 (-1)],
  [c (-5) (-5) (-5) (-1),c 0 0 3 1,c 1 1 1 1,c 1 2 2 (-1),c 2 1 2 (-1),c 2 2 1 (-1),c 5 5 5 1],
  [c (-1) 2 3 (-1),c 1 1 2 1,c 1 2 1 1,c 2 1 1 1,c 2 2 2 (-1)],
  [c (-5) (-5) (-5) 1,c 0 0 3 (-1),c 1 2 2 1,c 2 1 2 1,c 2 2 1 1,c 5 5 5 (-1)],
  [c (-1) 2 3 1,c 2 2 2 2],
  [c (-5) (-5) (-5) (-1),c 0 0 3 1,c 2 2 3 1,c 2 3 2 1,c 3 2 2 1,c 5 5 5 1],
  [c (-1) 2 3 (-1),c 2 2 2 (-1),c 2 3 3 1,c 3 2 3 1,c 3 3 2 1],
  [c (-5) (-5) (-5) 1,c 0 0 3 (-1),c 2 2 3 (-1),c 2 3 2 (-1),c 3 2 2 (-1),c 3 3 3 1,c 5 5 5 (-1)],
  [c (-1) 2 3 1,c 2 3 3 (-1),c 3 2 3 (-1),c 3 3 2 (-1)],
  [c (-5) (-5) (-5) (-1),c 0 0 3 1,c 3 3 3 (-2),c 5 5 5 1],
  [c (-1) 2 3 (-1),c 3 3 4 (-1),c 3 4 3 (-1),c 4 3 3 (-1)],
  [c (-5) (-5) (-5) 1,c 0 0 3 (-1),c 3 3 3 1,c 3 4 4 (-1),c 4 3 4 (-1),c 4 4 3 (-1),c 5 5 5 (-1)],
  [c (-1) 2 3 1,c 3 3 4 1,c 3 4 3 1,c 4 3 3 1,c 4 4 4 (-1)],
  [c (-5) (-5) (-5) (-1),c 0 0 3 1,c 3 4 4 1,c 4 3 4 1,c 4 4 3 1,c 5 5 5 1],
  [c (-1) 2 3 (-1),c 4 4 4 2],
  [c (-5) (-5) (-5) 1,c 0 0 3 (-1),c 4 4 5 1,c 4 5 4 1,c 5 4 4 1,c 5 5 5 (-1)],
  [c (-1) 2 3 1,c 4 4 4 (-1)],
  [c (-5) (-5) (-5) (-1),c 0 0 3 1,c 4 4 5 (-1),c 4 5 4 (-1),c 5 4 4 (-1),c 5 5 5 1],
  [c (-1) 2 3 (-1)],
  [c (-5) (-5) (-5) 1,c 0 0 3 (-1),c 4 4 5 1,c 4 5 4 1,c 5 4 4 1,c 5 5 5 (-1)],
  [c (-1) 2 3 1,c 4 4 4 1],
  [c (-5) (-5) (-5) (-1),c 0 0 3 1,c 4 4 5 (-1),c 4 5 4 (-1),c 5 4 4 (-1),c 5 5 5 1],
  [c (-1) 2 3 (-1),c 4 4 4 (-2)],
  [c (-5) (-5) (-5) 1,c 0 0 3 (-1),c 3 4 4 (-1),c 4 3 4 (-1),c 4 4 3 (-1),c 5 5 5 (-1)],
  [c (-1) 2 3 1,c 3 3 4 (-1),c 3 4 3 (-1),c 4 3 3 (-1),c 4 4 4 1],
  [c (-5) (-5) (-5) (-1),c 0 0 3 1,c 3 3 3 (-1),c 3 4 4 1,c 4 3 4 1,c 4 4 3 1,c 5 5 5 1],
  [c (-1) 2 3 (-1),c 3 3 4 1,c 3 4 3 1,c 4 3 3 1],
  [c (-5) (-5) (-5) 1,c 0 0 3 (-1),c 3 3 3 2,c 5 5 5 (-1)],
  [c (-1) 2 3 1,c 2 3 3 1,c 3 2 3 1,c 3 3 2 1],
  [c (-5) (-5) (-5) (-1),c 0 0 3 1,c 2 2 3 1,c 2 3 2 1,c 3 2 2 1,c 3 3 3 (-1),c 5 5 5 1],
  [c (-1) 2 3 (-1),c 2 2 2 1,c 2 3 3 (-1),c 3 2 3 (-1),c 3 3 2 (-1)],
  [c (-5) (-5) (-5) 1,c 0 0 3 (-1),c 2 2 3 (-1),c 2 3 2 (-1),c 3 2 2 (-1),c 5 5 5 (-1)],
  [c (-1) 2 3 1,c 2 2 2 (-2)],
  [c (-5) (-5) (-5) (-1),c 0 0 3 1,c 1 2 2 (-1),c 2 1 2 (-1),c 2 2 1 (-1),c 5 5 5 1],
  [c (-1) 2 3 (-1),c 1 1 2 (-1),c 1 2 1 (-1),c 2 1 1 (-1),c 2 2 2 1],
  [c (-5) (-5) (-5) 1,c 0 0 3 (-1),c 1 1 1 (-1),c 1 2 2 1,c 2 1 2 1,c 2 2 1 1,c 5 5 5 (-1)],
  [c (-1) 2 3 1,c 1 1 2 1,c 1 2 1 1,c 2 1 1 1],
  [c (-5) (-5) (-5) (-1),c 0 0 3 1,c 1 1 1 2,c 5 5 5 1],
  [c (-1) 2 3 (-1),c 0 1 1 1,c 1 0 1 1,c 1 1 0 1],
  [c (-5) (-5) (-5) 1,c 0 0 1 1,c 0 0 3 (-1),c 0 1 0 1,c 1 0 0 1,c 1 1 1 (-1),c 5 5 5 (-1)],
  [c (-1) 2 3 1,c 0 0 0 1,c 0 1 1 (-1),c 1 0 1 (-1),c 1 1 0 (-1)],
  [c (-5) (-5) (-5) (-1),c 0 0 1 (-1),c 0 0 3 1,c 0 1 0 (-1),c 1 0 0 (-1),c 5 5 5 1],
  [c (-1) 2 3 (-1),c 0 0 0 (-2)],
  [c (-5) (-5) (-5) 1,c (-1) 0 0 (-1),c 0 (-1) 0 (-1),c 0 0 (-1) (-1),c 0 0 3 (-1),c 5 5 5 (-1)],
  [c (-1) (-1) 0 (-1),c (-1) 0 (-1) (-1),c (-1) 2 3 1,c 0 (-1) (-1) (-1),c 0 0 0 1],
  [c (-5) (-5) (-5) (-1),c (-1) (-1) (-1) (-1),c (-1) 0 0 1,c 0 (-1) 0 1,c 0 0 (-1) 1,c 0 0 3 1,c 5 5 5 1],
  [c (-1) (-1) 0 1,c (-1) 0 (-1) 1,c (-1) 2 3 (-1),c 0 (-1) (-1) 1],
  [c (-5) (-5) (-5) 1,c (-1) (-1) (-1) 2,c 0 0 3 (-1),c 5 5 5 (-1)],
  [c (-2) (-1) (-1) 1,c (-1) (-2) (-1) 1,c (-1) (-1) (-2) 1,c (-1) 2 3 1],
  [c (-5) (-5) (-5) (-1),c (-2) (-2) (-1) 1,c (-2) (-1) (-2) 1,c (-1) (-2) (-2) 1,c (-1) (-1) (-1) (-1),c 0 0 3 1,c 5 5 5 1],
  [c (-2) (-2) (-2) 1,c (-2) (-1) (-1) (-1),c (-1) (-2) (-1) (-1),c (-1) (-1) (-2) (-1),c (-1) 2 3 (-1)],
  [c (-5) (-5) (-5) 1,c (-2) (-2) (-1) (-1),c (-2) (-1) (-2) (-1),c (-1) (-2) (-2) (-1),c 0 0 3 (-1),c 5 5 5 (-1)],
  [c (-2) (-2) (-2) (-2),c (-1) 2 3 1],
  [c (-5) (-5) (-5) (-1),c (-3) (-2) (-2) (-1),c (-2) (-3) (-2) (-1),c (-2) (-2) (-3) (-1),c 0 0 3 1,c 5 5 5 1],
  [c (-3) (-3) (-2) (-1),c (-3) (-2) (-3) (-1),c (-2) (-3) (-3) (-1),c (-2) (-2) (-2) 1,c (-1) 2 3 (-1)],
  [c (-5) (-5) (-5) 1,c (-3) (-3) (-3) (-1),c (-3) (-2) (-2) 1,c (-2) (-3) (-2) 1,c (-2) (-2) (-3) 1,c 0 0 3 (-1),c 5 5 5 (-1)],
  [c (-3) (-3) (-2) 1,c (-3) (-2) (-3) 1,c (-2) (-3) (-3) 1,c (-1) 2 3 1],
  [c (-5) (-5) (-5) (-1),c (-3) (-3) (-3) 2,c 0 0 3 1,c 5 5 5 1],
  [c (-4) (-3) (-3) 1,c (-3) (-4) (-3) 1,c (-3) (-3) (-4) 1,c (-1) 2 3 (-1)],
  [c (-5) (-5) (-5) 1,c (-4) (-4) (-3) 1,c (-4) (-3) (-4) 1,c (-3) (-4) (-4) 1,c (-3) (-3) (-3) (-1),c 0 0 3 (-1),c 5 5 5 (-1)],
  [c (-4) (-4) (-4) 1,c (-4) (-3) (-3) (-1),c (-3) (-4) (-3) (-1),c (-3) (-3) (-4) (-1),c (-1) 2 3 1],
  [c (-5) (-5) (-5) (-1),c (-4) (-4) (-3) (-1),c (-4) (-3) (-4) (-1),c (-3) (-4) (-4) (-1),c 0 0 3 1,c 5 5 5 1],
  [c (-4) (-4) (-4) (-2),c (-1) 2 3 (-1)],
  [c (-5) (-5) (-5) 1,c (-5) (-4) (-4) (-1),c (-4) (-5) (-4) (-1),c (-4) (-4) (-5) (-1),c 0 0 3 (-1),c 5 5 5 (-1)],
  [c (-4) (-4) (-4) 1,c (-1) 2 3 1],
  [c (-5) (-5) (-5) (-1),c (-5) (-4) (-4) 1,c (-4) (-5) (-4) 1,c (-4) (-4) (-5) 1,c 0 0 3 1,c 5 5 5 1],
  [c (-1) 2 3 (-1)],
  [c (-5) (-5) (-5) 1,c (-5) (-4) (-4) (-1),c (-4) (-5) (-4) (-1),c (-4) (-4) (-5) (-1),c 0 0 3 (-1),c 5 5 5 (-1)],
  [c (-4) (-4) (-4) (-1),c (-1) 2 3 1],
  [c (-5) (-5) (-5) (-1),c (-5) (-4) (-4) 1,c (-4) (-5) (-4) 1,c (-4) (-4) (-5) 1,c 0 0 3 1,c 5 5 5 1],
  [c (-4) (-4) (-4) 2,c (-1) 2 3 (-1)],
  [c (-5) (-5) (-5) 1,c (-4) (-4) (-3) 1,c (-4) (-3) (-4) 1,c (-3) (-4) (-4) 1,c 0 0 3 (-1),c 5 5 5 (-1)],
  [c (-4) (-4) (-4) (-1),c (-4) (-3) (-3) 1,c (-3) (-4) (-3) 1,c (-3) (-3) (-4) 1,c (-1) 2 3 1],
  [c (-5) (-5) (-5) (-1),c (-4) (-4) (-3) (-1),c (-4) (-3) (-4) (-1),c (-3) (-4) (-4) (-1),c (-3) (-3) (-3) 1,c 0 0 3 1,c 5 5 5 1],
  [c (-4) (-3) (-3) (-1),c (-3) (-4) (-3) (-1),c (-3) (-3) (-4) (-1),c (-1) 2 3 (-1)],
  [c (-5) (-5) (-5) 1,c (-3) (-3) (-3) (-2),c 0 0 3 (-1),c 5 5 5 (-1)],
  [c (-3) (-3) (-2) (-1),c (-3) (-2) (-3) (-1),c (-2) (-3) (-3) (-1),c (-1) 2 3 1],
  [c (-5) (-5) (-5) (-1),c (-3) (-3) (-3) 1,c (-3) (-2) (-2) (-1),c (-2) (-3) (-2) (-1),c (-2) (-2) (-3) (-1),c 0 0 3 1,c 5 5 5 1]]
/-- the run with the wrong cell: slices -1..48 -/
def errL : List Cfg := [
  [c (-3) (-3) (-2) 1,c (-3) (-2) (-3) 1,c (-2) (-3) (-3) 1,c (-2) (-2) (-2) (-1),c (-1) 2 3 (-1)],
  [c 0 1 2 1,c (-5) (-5) (-5) 1,c (-3) (-2) (-2) 1,c (-2) (-3) (-2) 1,c (-2) (-2) (-3) 1,c 0 0 3 (-1),c 5 5 5 (-1)],
  [c (-2) (-2) (-2) 2,c (-1) 2 3 1],
  [c (-5) (-5) (-5) (-1),c (-2) (-2) (-1) 1,c (-2) (-1) (-2) 1,c (-1) (-2) (-2) 1,c 0 0 3 1,c 0 1 2 (-1),c 5 5 5 1],
  [c (-2) (-2) (-2) (-1),c (-2) (-1) (-1) 1,c (-1) (-2) (-1) 1,c (-1) (-1) (-2) 1,c (-1) 2 3 (-1)],
  [c (-5) (-5) (-5) 1,c (-2) (-2) (-1) (-1),c (-2) (-1) (-2) (-1),c (-1) (-2) (-2) (-1),c (-1) (-1) (-1) 1,c 0 0 3 (-1),c 0 1 2 1,c 5 5 5 (-1)],
  [c (-2) (-1) (-1) (-1),c (-1) (-2) (-1) (-1),c (-1) (-1) (-2) (-1),c (-1) 2 3 1],
  [c (-5) (-5) (-5) (-1),c (-1) (-1) (-1) (-2),c 0 0 3 1,c 0 1 2 (-1),c 5 5 5 1],
  [c (-1) (-1) 0 (-1),c (-1) 0 (-1) (-1),c (-1) 2 3 (-1),c 0 (-1) (-1) (-1)],
  [c (-5) (-5) (-5) 1,c (-1) (-1) (-1) 1,c (-1) 0 0 (-1),c 0 (-1) 0 (-1),c 0 0 (-1) (-1),c 0 0 3 (-1),c 0 1 2 1,c 5 5 5 (-1)],
  [c (-1) (-1) 0 1,c (-1) 0 (-1) 1,c (-1) 2 3 1,c 0 (-1) (-1) 1,c 0 0 0 (-1)],
  [c (-5) (-5) (-5) (-1),c (-1) 0 0 1,c 0 (-1) 0 1,c 0 0 (-1) 1,c 0 0 3 1,c 0 1 2 (-1),c 5 5 5 1],
  [c (-1) 2 3 (-1),c 0 0 0 2],
  [c (-5) (-5) (-5) 1,c 0 0 1 1,c 0 0 3 (-1),c 0 1 0 1,c 0 1 2 1,c 1 0 0 1,c 5 5 5 (-1)],
  [c (-1) 2 3 1,c 0 0 0 (-1),c 0 1 1 1,c 1 0 1 1,c 1 1 0 1],
  [c (-5) (-5) (-5) (-1),c 0 0 1 (-1),c 0 0 3 1,c 0 1 0 (-1),c 0 1 2 (-1),c 1 0 0 (-1),c 1 1 1 1,c 5 5 5 1],
  [c (-1) 2 3 (-1),c 0 1 1 (-2),c 1 0 1 (-1),c 1 1 0 (-1)],
  [c (-5) (-5) (-5) 1,c (-1) 1 1 (-1),c 0 0 3 (-1),c 0 2 1 (-1),c 1 1 1 (-2),c 5 5 5 (-1)],
  [c (-1) 2 1 (-1),c (-1) 2 3 1,c 0 1 1 1,c 1 1 2 (-1),c 1 2 1 (-1),c 2 1 1 (-1)],
  [c (-5) (-5) (-5) (-1),c (-1) 1 1 1,c 0 0 3 1,c 0 2 1 1,c 1 1 1 1,c 1 2 2 (-1),c 2 1 2 (-1),c 2 2 1 (-1),c 5 5 5 1],
  [c (-1) 2 1 2,c (-1) 2 3 (-1),c 1 1 2 1,c 1 2 1 1,c 2 1 1 1,c 2 2 2 (-1)],
  [c (-5) (-5) (-5) 1,c (-2) 2 1 1,c (-1) 2 0 1,c (-1) 3 1 1,c 0 0 3 (-1),c 1 2 2 1,c 2 1 2 1,c 2 2 1 1,c 5 5 5 (-1)],
  [c (-2) 2 0 1,c (-2) 3 1 1,c (-1) 2 1 (-1),c (-1) 2 3 1,c (-1) 3 0 1,c 2 2 2 2],
  [c (-5) (-5) (-5) (-1),c (-2) 2 1 (-1),c (-2) 3 0 1,c (-1) 2 0 (-1),c (-1) 3 1 (-1),c 0 0 3 1,c 2 2 3 1,c 2 3 2 1,c 3 2 2 1,c 5 5 5 1],
  [c (-2) 2 0 (-1),c (-2) 3 1 (-1),c (-1) 2 3 (-1),c (-1) 3 0 (-1),c 2 2 2 (-1),c 2 3 3 1,c 3 2 3 1,c 3 3 2 1],
  [c (-5) (-5) (-5) 1,c (-2) 3 0 (-2),c 0 0 3 (-1),c 2 2 3 (-1),c 2 3 2 (-1),c 3 2 2 (-1),c 3 3 3 1,c 5 5 5 (-1)],
  [c (-3) 3 0 (-1),c (-2) 3 (-1) (-1),c (-2) 4 0 (-1),c (-1) 2 3 1,c 2 3 3 (-1),c 3 2 3 (-1),c 3 3 2 (-1)],
  [c (-5) (-5) (-5) (-1),c (-3) 3 (-1) (-1),c (-3) 4 0 (-1),c (-2) 3 0 1,c (-2) 4 (-1) (-1),c 0 0 3 1,c 3 3 3 (-2),c 5 5 5 1],
  [c (-3) 3 0 1,c (-3) 4 (-1) (-1),c (-2) 3 (-1) 1,c (-2) 4 0 1,c (-1) 2 3 (-1),c 3 3 4 (-1),c 3 4 3 (-1),c 4 3 3 (-1)],
  [c (-5) (-5) (-5) 1,c (-3) 3 (-1) 1,c (-3) 4 0 1,c (-2) 4 (-1) 1,c 0 0 3 (-1),c 3 3 3 1,c 3 4 4 (-1),c 4 3 4 (-1),c 4 4 3 (-1),c 5 5 5 (-1)],
  [c (-3) 4 (-1) 2,c (-1) 2 3 1,c 3 3 4 1,c 3 4 3 1,c 4 3 3 1,c 4 4 4 (-1)],
  [c (-5) (-5) (-5) (-1),c (-4) 4 (-1) 1,c (-3) 4 (-2) 1,c (-3) 5 (-1) 1,c 0 0 3 1,c 3 4 4 1,c 4 3 4 1,c 4 4 3 1,c 5 5 5 1],
  [c (-4) 4 (-2) 1,c (-4) 5 (-1) 1,c (-3) 4 (-1) (-1),c (-3) 5 (-2) 1,c (-1) 2 3 (-1),c 4 4 4 2],
  [c (-5) (-5) (-5) 1,c (-4) 4 (-1) (-1),c (-4) 5 (-2) 1,c (-3) 4 (-2) (-1),c (-3) 5 (-1) (-1),c 0 0 3 (-1),c 4 4 5 1,c 4 5 4 1,c 5 4 4 1,c 5 5 5 (-1)],
  [c (-4) 4 (-2) (-1),c (-4) 5 (-1) (-1),c (-3) 5 (-2) (-1),c (-1) 2 3 1,c 4 4 4 (-1)],
  [c (-5) (-5) (-5) (-1),c (-4) 5 (-2) (-2),c 0 0 3 1,c 4 4 5 (-1),c 4 5 4 (-1),c 5 4 4 (-1),c 5 5 5 1],
  [c (-5) 5 (-2) (-1),c (-4) 5 (-3) (-1),c (-4) 6 (-2) (-1),c (-1) 2 3 (-1)],
  [c (-5) (-5) (-5) 1,c (-5) 5 (-3) (-1),c (-5) 6 (-2) (-1),c (-4) 5 (-2) 1,c (-4) 6 (-3) (-1),c 0 0 3 (-1),c 4 4 5 1,c 4 5 4 1,c 5 4 4 1,c 5 5 5 (-1)],
  [c (-5) 5 (-2) 1,c (-5) 6 (-3) (-1),c (-4) 5 (-3) 1,c (-4) 6 (-2) 1,c (-1) 2 3 1,c 4 4 4 1],
  [c (-5) (-5) (-5) (-1),c (-5) 5 (-3) 1,c (-5) 6 (-2) 1,c (-4) 6 (-3) 1,c 0 0 3 1,c 4 4 5 (-1),c 4 5 4 (-1),c 5 4 4 (-1),c 5 5 5 1],
  [c (-5) 6 (-3) 2,c (-1) 2 3 (-1),c 4 4 4 (-2)],
  [c (-6) 6 (-3) 1,c (-5) (-5) (-5) 1,c (-5) 6 (-4) 1,c (-5) 7 (-3) 1,c 0 0 3 (-1),c 3 4 4 (-1),c 4 3 4 (-1),c 4 4 3 (-1),c 5 5 5 (-1)],
  [c (-6) 6 (-4) 1,c (-6) 7 (-3) 1,c (-5) 6 (-3) (-1),c (-5) 7 (-4) 1,c (-1) 2 3 1,c 3 3 4 (-1),c 3 4 3 (-1),c 4 3 3 (-1),c 4 4 4 1],
  [c (-6) 6 (-3) (-1),c (-6) 7 (-4) 1,c (-5) (-5) (-5) (-1),c (-5) 6 (-4) (-1),c (-5) 7 (-3) (-1),c 0 0 3 1,c 3 3 3 (-1),c 3 4 4 1,c 4 3 4 1,c 4 4 3 1,c 5 5 5 1],
  [c (-6) 6 (-4) (-1),c (-6) 7 (-3) (-1),c (-5) 7 (-4) (-1),c (-1) 2 3 (-1),c 3 3 4 1,c 3 4 3 1,c 4 3 3 1],
  [c (-6) 7 (-4) (-2),c (-5) (-5) (-5) 1,c 0 0 3 (-1),c 3 3 3 2,c 5 5 5 (-1)],
  [c (-7) 7 (-4) (-1),c (-6) 7 (-5) (-1),c (-6) 8 (-4) (-1),c (-1) 2 3 1,c 2 3 3 1,c 3 2 3 1,c 3 3 2 1],
  [c (-7) 7 (-5) (-1),c (-7) 8 (-4) (-1),c (-6) 7 (-4) 1,c (-6) 8 (-5) (-1),c (-5) (-5) (-5) (-1),c 0 0 3 1,c 2 2 3 1,c 2 3 2 1,c 3 2 2 1,c 3 3 3 (-1),c 5 5 5 1],
  [c (-7) 7 (-4) 1,c (-7) 8 (-5) (-1),c (-6) 7 (-5) 1,c (-6) 8 (-4) 1,c (-1) 2 3 (-1),c 2 2 2 1,c 2 3 3 (-1),c 3 2 3 (-1),c 3 3 2 (-1)],
  [c (-7) 7 (-5) 1,c (-7) 8 (-4) 1,c (-6) 8 (-5) 1,c (-5) (-5) (-5) 1,c 0 0 3 (-1),c 2 2 3 (-1),c 2 3 2 (-1),c 3 2 2 (-1),c 5 5 5 (-1)],
  [c (-1) 2 3 1,c 2 2 2 (-2),c (-7) 8 (-5) 2],
  [c (-5) (-5) (-5) (-1),c 0 0 3 1,c 1 2 2 (-1),c 2 1 2 (-1),c 2 2 1 (-1),c 5 5 5 1,c (-8) 8 (-5) 1,c (-7) 8 (-6) 1,c (-7) 9 (-5) 1]]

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

theorem join50 : er 50 = dv 50 ++ [c (-7) 8 (-5) 2] := by decide +kernel
theorem join51 : er 51 = dv 51 ++ [c (-8) 8 (-5) 1,c (-7) 8 (-6) 1,c (-7) 9 (-5) 1] := by decide +kernel
theorem out50 (r : P) : val ([c (-7) 8 (-5) 2] : Cfg) r = out 50 r := by
  obtain ⟨x,y,z⟩ := r
  have e : out 50 (x,y,z) = 1 * val (g 1) (shift (1 - x, y, 3 - z) 8) := rfl
  rw [e]
  simp only [c, g, val, shift, Prod.mk.injEq]
  split_ifs <;> omega
theorem out51 (r : P) : val ([c (-8) 8 (-5) 1,c (-7) 8 (-6) 1,c (-7) 9 (-5) 1] : Cfg) r = out 51 r := by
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
    (h0 : ∀ r, X 0 r = val (dv 0) r) (h1 : ∀ r, X 1 r = val (dv 1) r + if ((0,1,2) : P) = r then (1) else 0) :
    ∀ n, 50 ≤ n → ∀ r, X n r = val (dv n) r + out n r := by
  have low : ∀ n, n + 1 ≤ 51 → (∀ r, X n r = val (er n) r) ∧ (∀ r, X (n+1) r = val (er (n+1)) r) := by
    intro n
    induction n with
    | zero =>
      intro _
      refine ⟨fun r => ?_, fun r => ?_⟩
      · rw [h0, show er 0 = dv 0 by decide +kernel]
      · rw [h1, show val (er 1) r = val (((0,1,2),(1)) :: dv 1) r from ?_]
        · simp only [val]; ring
        · exact by rw [show er 1 = ((0,1,2),(1)) :: dv 1 by decide +kernel]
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
    (h0 : ∀ r, X 0 r = val (dv 0) r) (h1 : ∀ r, X 1 r = val (dv 1) r + if ((0,1,2) : P) = r then (1) else 0)
    (n : Nat) (hn : 50 ≤ n) (r : P) (hr : r.2.1 ≤ 7) : X n r = val (dv n) r := by
  rw [self_repair X hX h0 h1 n hn r, out_far n hn r hr, add_zero]
end G3
#print axioms G3.glider_raw
#print axioms G3.device
#print axioms G3.self_repair
#print axioms G3.self_repair_near
