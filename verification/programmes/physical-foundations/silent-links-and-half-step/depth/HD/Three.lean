import Selection
import Capacity
/-!
Three carriers with at most 8 preparations told apart by one test, and a half-step on ONE carrier: the product rule is the Pauli rule.
Compile Selection.lean (record #2149, depth CO) and Capacity.lean first.  Uses `two_sign_rules` of the earlier record (Selection.lean).  Question p < 64: bits 0,1,2 = X part, bits 3,4,5 = Z part; 0 = nothing asked.
-/
namespace HD
def om3 (p q : Fin 64) : Bool := omega p.val q.val
def fnd (f : Nat → Bool) : Nat := ((List.range 64).find? f).getD 0
/-- the four helpers for the line p, q -/
def helpers (p q : Nat) : Nat × Nat × Nat × Nat :=
  let d := fnd fun d => !omega p d && !omega q d && d != 0 && d != p && d != q && d != (p ^^^ q)
  (d, fnd fun u => omega u p && !omega u q, fnd fun u => omega u q && !omega u p, fnd fun u => omega u d && !omega u p && !omega u q)
def good (p q : Nat) : Bool :=
  let h := helpers p q; let d := h.1; let u := h.2.1; let v := h.2.2.1; let e := h.2.2.2; let r := p ^^^ q
  decide (d < 64) && decide (u < 64) && decide (v < 64) && decide (e < 64) && decide (r < 64) &&
  !omega p q && !omega p r && !omega q r && !omega q p && !omega r p && !omega r q && !omega p p && !omega q q && !omega r r &&
  !omega p d && !omega q d && !omega r d && !omega d p && !omega d q && !omega d r && !omega d d &&
  omega u p && !omega u q && omega u r && !omega v p && omega v q && omega v r && omega e d && !omega e p && !omega e q && !omega e r
theorem all_good : (List.range 64).all (fun p => (List.range 64).all (fun q => p == 0 || q == 0 || p == q || omega p q || good p q)) = true := by
  decide +kernel
theorem cnt_xor : ∀ a < 8, ∀ b < 8, (cnt (a ^^^ b)) % 2 = (cnt a + cnt b) % 2 := by decide
theorem par {A B a b c d : Nat} (h1 : A % 2 = (a + c) % 2) (h2 : B % 2 = (b + d) % 2) :
    ((A + B) % 2 == 1) = (((a + b) % 2 == 1) ^^ ((c + d) % 2 == 1)) := by
  have e : (A + B) % 2 = ((a + b) % 2 + (c + d) % 2) % 2 := by omega
  rw [e]
  rcases Nat.mod_two_eq_zero_or_one (a + b) with h | h <;> rcases Nat.mod_two_eq_zero_or_one (c + d) with k | k <;> rw [h, k] <;> rfl
theorem omega_add (p q r : Nat) (_hr : r < 64) : omega (p ^^^ q) r = (omega p r ^^ omega q r) := by
  have h7 : ∀ x y : Nat, (x &&& 7) &&& y < 8 := fun x y => lt_of_le_of_lt (Nat.and_le_left.trans Nat.and_le_right) (by norm_num)
  have h8 : ∀ x y : Nat, y &&& (x &&& 7) < 8 := fun x y => lt_of_le_of_lt (Nat.and_le_right.trans Nat.and_le_right) (by norm_num)
  have e1 := cnt_xor _ (h7 p (r >>> 3)) _ (h7 q (r >>> 3))
  have e2 := cnt_xor _ (h8 r (p >>> 3)) _ (h8 r (q >>> 3))
  unfold omega
  rw [Nat.shiftRight_xor_distrib, Nat.and_xor_distrib_right, Nat.and_xor_distrib_right, Nat.and_xor_distrib_right]
  exact par e1 e2
theorem omega_symm : ∀ p < 64, ∀ q < 64, omega p q = omega q p := by decide +kernel
theorem omega_self : ∀ p < 64, omega p p = false := by decide +kernel

variable {W : World (Fin 64) om3}
/-- questions that go together can all be made certain -/
theorem set_all (s : W.P) : ∀ l : List (Fin 64), (∀ p ∈ l, ∀ q ∈ l, om3 p q = false) → ∃ t, ∀ q ∈ l, ∃ a, Sure W t q a
  | [], _ => ⟨s, by simp⟩
  | p :: l, h => by
    obtain ⟨t, ht⟩ := set_all s l (fun p hp q hq => h p (by simp [hp]) q (by simp [hq]))
    obtain ⟨a, ha⟩ := W.ans t p
    refine ⟨W.next t p a, fun q hq => ?_⟩
    rcases List.mem_cons.mp hq with rfl | hq
    · exact ⟨a, sure_next ha⟩
    · obtain ⟨b, hb⟩ := ht q hq; exact ⟨b, gentle (h p (by simp) q (by simp [hq])) ha hb⟩
/-- the constant of the line p, q, p+q, read off from any preparation in which all three are certain -/
def Odd (W : World (Fin 64) om3) (p q : Nat) : Prop := ∃ (hp : p < 64) (hq : q < 64) (hr : p ^^^ q < 64), omega p q = false ∧
  ∃ s a b c, Sure W s ⟨p, hp⟩ a ∧ Sure W s ⟨q, hq⟩ b ∧ Sure W s ⟨p ^^^ q, hr⟩ c ∧ (a ^^ b ^^ c) = true
open Classical in
noncomputable def con (W : World (Fin 64) om3) (p q : Nat) : Bool := decide (Odd W p q)
theorem fixed3 (cap : Cap W 8) (triv : ∀ s, Sure W s 0 false) {p q : Nat} (hp : p < 64) (hq : q < 64) (hr : p ^^^ q < 64) (o : omega p q = false) :
    Fixed W ⟨p, hp⟩ ⟨q, hq⟩ ⟨p ^^^ q, hr⟩ (con W p q) := by
  classical
  have ex : ∃ K, Fixed W ⟨p, hp⟩ ⟨q, hq⟩ ⟨p ^^^ q, hr⟩ K := by
    by_cases p0 : p = 0
    · subst p0; refine ⟨false, fun s a b c h1 h2 h3 => ?_⟩
      have := h1.uniq (triv s); have e := h2.uniq (b := c) (by simpa using h3); subst this e; simp
    by_cases q0 : q = 0
    · subst q0; refine ⟨false, fun s a b c h1 h2 h3 => ?_⟩
      have := h2.uniq (triv s); have e := h1.uniq (b := c) (by simpa using h3); subst this e; simp
    by_cases pq : p = q
    · subst pq; refine ⟨false, fun s a b c h1 h2 h3 => ?_⟩
      have := h1.uniq h2; have e := h3.uniq (b := false) (by simpa using triv s); subst this e; simp
    have g := List.all_eq_true.mp (List.all_eq_true.mp all_good p (List.mem_range.mpr hp)) q (List.mem_range.mpr hq)
    simp only [o, Bool.or_false, Bool.false_or, good, Bool.and_eq_true, decide_eq_true_eq, Bool.not_eq_true',
      beq_eq_false_iff_ne.mpr p0, beq_eq_false_iff_ne.mpr q0, beq_eq_false_iff_ne.mpr pq] at g
    generalize (helpers p q).1 = d at g; generalize (helpers p q).2.1 = u at g; generalize (helpers p q).2.2.1 = v at g
    generalize (helpers p q).2.2.2 = e at g
    obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨gd, gu⟩, gv⟩, ge⟩, gr⟩, a1⟩, a2⟩, a3⟩, a4⟩, a5⟩, a6⟩, a7⟩, a8⟩, a9⟩, b1⟩, b2⟩, b3⟩, b4⟩, b5⟩, b6⟩, b7⟩, c1⟩, c2⟩, c3⟩, c4⟩, c5⟩, c6⟩, d1⟩, d2⟩, d3⟩, d4⟩ := g
    exact third_fixed (m := 1) cap ⟨p, hp⟩ ⟨q, hq⟩ ⟨p ^^^ q, hr⟩ ⟨u, gu⟩ ⟨v, gv⟩ (fun _ => ⟨d, gd⟩) (fun _ => ⟨e, ge⟩) o a2 a3 a4 a5 a6 a7 a8 a9
      (fun _ => ⟨b1, b2, b3, b4, b5, b6⟩) (fun _ _ => b7) c1 c2 c3 c4 c5 c6 (fun _ => d1) (fun i j h => absurd (Subsingleton.elim i j) h)
      (fun _ => d2) (fun _ => d3) (fun _ => d4)
  obtain ⟨K, hK⟩ := ex
  intro s a b c h1 h2 h3
  rw [hK s a b c h1 h2 h3]
  cases K
  · symm; unfold con; rw [decide_eq_false_iff_not]
    rintro ⟨_, _, _, _, s', a', b', c', k1, k2, k3, k4⟩
    have := hK _ _ _ _ k1 k2 k3; rw [this] at k4; exact absurd k4 (by decide)
  · symm; unfold con; rw [decide_eq_true_eq]
    exact ⟨hp, hq, hr, o, s, a, b, c, h1, h2, h3, hK s a b c h1 h2 h3⟩
/-- the constants form a product rule in the sense of the earlier record -/
theorem con_consistent [Nonempty W.P] (cap : Cap W 8) (triv : ∀ s, Sure W s 0 false) : Consistent (con W) := by
  classical
  have xl : ∀ {p q : Nat}, p < 64 → q < 64 → p ^^^ q < 64 := fun h1 h2 => Nat.xor_lt_two_pow (n := 6) h1 h2
  have sw : ∀ p q, Odd W p q → Odd W q p := by
    rintro p q ⟨hp, hq, hr, o, s, a, b, c, h1, h2, h3, h⟩
    refine ⟨hq, hp, xl hq hp, by rw [omega_symm _ hq _ hp]; exact o, s, b, a, c, h2, h1, ?_, ?_⟩
    · have e : (⟨q ^^^ p, xl hq hp⟩ : Fin 64) = ⟨p ^^^ q, hr⟩ := Fin.ext (Nat.xor_comm _ _)
      rw [e]; exact h3
    · rw [← h]; cases a <;> cases b <;> rfl
  have ln : ∀ p q, Odd W p q → Odd W p (p ^^^ q) := by
    rintro p q ⟨hp, hq, hr, o, s, a, b, c, h1, h2, h3, h⟩
    have x : p ^^^ (p ^^^ q) = q := by rw [← Nat.xor_assoc, Nat.xor_self, Nat.zero_xor]
    refine ⟨hp, hr, by rw [x]; exact hq, ?_, s, a, c, b, h1, h3, ?_, ?_⟩
    · rw [omega_symm _ hp _ hr, omega_add _ _ _ hp, omega_self _ hp, omega_symm _ hq _ hp, o]; rfl
    · have e : (⟨p ^^^ (p ^^^ q), by rw [x]; exact hq⟩ : Fin 64) = ⟨q, hq⟩ := Fin.ext x
      rw [e]; exact h2
    · rw [← h]; cases a <;> cases b <;> cases c <;> rfl
  obtain ⟨s0⟩ := ‹Nonempty W.P›
  -- value of con from a preparation
  have val : ∀ p q (hp : p < 64) (hq : q < 64), omega p q = false → ∀ s a b c, Sure W s ⟨p, hp⟩ a → Sure W s ⟨q, hq⟩ b →
      Sure W s ⟨p ^^^ q, xl hp hq⟩ c → con W p q = (a ^^ b ^^ c) := fun p q hp hq o s a b c h1 h2 h3 =>
    (fixed3 cap triv hp hq (xl hp hq) o s a b c h1 h2 h3).symm
  refine ⟨fun p q => ?_, fun p q => ?_, fun p => ?_, fun p => ?_, fun p q r hp hq hr o1 o2 o3 => ?_⟩
  · unfold con; exact decide_eq_decide.mpr ⟨sw p q, sw q p⟩
  · unfold con; refine decide_eq_decide.mpr ⟨ln p q, fun h => ?_⟩
    have := ln _ _ h; rwa [← Nat.xor_assoc, Nat.xor_self, Nat.zero_xor] at this
  · unfold con; rw [decide_eq_false_iff_not]; rintro ⟨hp, _, hr, _, s, a, b, c, h1, h2, h3, h⟩
    have e1 := h1.uniq h2
    have e : (⟨p ^^^ p, hr⟩ : Fin 64) = 0 := Fin.ext (Nat.xor_self p)
    rw [e] at h3; have e2 := h3.uniq (triv s); subst e1 e2; simp at h
  · unfold con; rw [decide_eq_false_iff_not]; rintro ⟨hp, h0, hr, _, s, a, b, c, h1, h2, h3, h⟩
    have e1 := h2.uniq (triv s)
    have e : (⟨p ^^^ 0, hr⟩ : Fin 64) = ⟨p, hp⟩ := Fin.ext (Nat.xor_zero p)
    rw [e] at h3; have e2 := h1.uniq h3; subst e1 e2; simp at h
  · have hpq := xl hp hq; have hqr := xl hq hr; have hpqr := xl hpq hr
    have sy := fun {x y : Nat} (hx : x < 64) (hy : y < 64) (h : omega x y = false) => (omega_symm y hy x hx).trans h
    have ad := fun {x y z : Nat} (hz : z < 64) (h : omega x z = false) (k : omega y z = false) =>
      show omega (x ^^^ y) z = false by rw [omega_add _ _ _ hz, h, k]; rfl
    have pp := omega_self p hp; have qq := omega_self q hq; have rr := omega_self r hr
    have qp := sy hp hq o1; have rp := sy hp hr o2; have rq := sy hq hr o3
    -- everything is a sum of p, q, r
    have key : ∀ x ∈ [p, q, r, p ^^^ q, q ^^^ r, (p ^^^ q) ^^^ r], ∀ (z : Nat), z < 64 → omega p z = false → omega q z = false → omega r z = false → omega x z = false := by
      intro x hx z hz k1 k2 k3
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
      rcases hx with rfl | rfl | rfl | rfl | rfl | rfl
      exacts [k1, k2, k3, ad hz k1 k2, ad hz k2 k3, ad hz (ad hz k1 k2) k3]
    let L : List (Fin 64) := [⟨p, hp⟩, ⟨q, hq⟩, ⟨r, hr⟩, ⟨p ^^^ q, hpq⟩, ⟨q ^^^ r, hqr⟩, ⟨(p ^^^ q) ^^^ r, hpqr⟩]
    have mL : ∀ x ∈ L, x.val ∈ [p, q, r, p ^^^ q, q ^^^ r, (p ^^^ q) ^^^ r] := by
      intro x hx; simp only [L, List.mem_cons, List.not_mem_nil, or_false] at hx
      rcases hx with rfl | rfl | rfl | rfl | rfl | rfl <;> simp
    have cL : ∀ x ∈ L, ∀ y ∈ L, om3 x y = false := by
      intro x hx y hy
      have one : ∀ z, z < 64 → omega p z = false → omega q z = false → omega r z = false → omega z y.val = false := fun z hz k1 k2 k3 =>
        sy y.isLt hz (key _ (mL y hy) z hz k1 k2 k3)
      exact key _ (mL x hx) _ y.isLt (one p hp pp qp rp) (one q hq o1 qq rq) (one r hr o2 o3 rr)
    obtain ⟨t, ht⟩ := set_all s0 L cL
    obtain ⟨a, A⟩ := ht ⟨p, hp⟩ (by simp [L])
    obtain ⟨b, B⟩ := ht ⟨q, hq⟩ (by simp [L])
    obtain ⟨c, C⟩ := ht ⟨r, hr⟩ (by simp [L])
    obtain ⟨d, D⟩ := ht ⟨p ^^^ q, hpq⟩ (by simp [L])
    obtain ⟨e, E⟩ := ht ⟨q ^^^ r, hqr⟩ (by simp [L])
    obtain ⟨f, F⟩ := ht ⟨(p ^^^ q) ^^^ r, hpqr⟩ (by simp [L])
    have F' : Sure W t ⟨p ^^^ (q ^^^ r), xl hp hqr⟩ f := by
      have e : (⟨p ^^^ (q ^^^ r), xl hp hqr⟩ : Fin 64) = ⟨(p ^^^ q) ^^^ r, hpqr⟩ := Fin.ext (Nat.xor_assoc _ _ _).symm
      rw [e]; exact F
    rw [val p q hp hq o1 t _ _ _ A B D, val (p ^^^ q) r hpq hr (ad hr o2 o3) t _ _ _ D C F, val q r hq hr o3 t _ _ _ B C E,
      val p (q ^^^ r) hp hqr (sy hqr hp (ad hp qp rp)) t _ _ _ A E F']
    cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> rfl
/-- letters on carriers 1 and 2: 0 = nothing, 1 = X, 2 = Z, 3 = Y -/
def emb : Fin 4 → Fin 4 → Fin 64 := fun a b => ![![0, 2, 16, 18], ![1, 3, 17, 19], ![8, 10, 24, 26], ![9, 11, 25, 27]] a b
theorem emb_pair : PairIn om3 emb := by unfold PairIn; decide +kernel
/-- **Three carriers.**  At most 8 preparations told apart by one test, and an exchange of X and Z on carrier 1 alone which keeps Y and turns
an odd number of the two answers: then the product rule of all 63 questions is the Pauli rule, up to renaming answers. -/
theorem three_carriers_pauli [Nonempty W.P] (cap : Cap W 8) (triv : ∀ s, Sure W s 0 false) {H sX sZ} (h : Exchange W emb H sX sZ) :
    ∃ f : Nat → Bool, ∀ p q, p < 64 → q < 64 → p ≠ 0 → q ≠ 0 → p ≠ q → omega p q = false →
      con W p q = ((f p ^^ f q ^^ f (p ^^^ q)) ^^ ((sX ^^ sZ) && beta p q)) := by
  obtain ⟨f, e, R⟩ := two_sign_rules (con_consistent cap triv)
  have L : Lines W emb ![con W 1 2, con W 8 16, con W 1 16, con W 8 2, con W 3 24, con W 10 17] :=
    ⟨fixed3 cap triv (by decide) (by decide) (by decide) (by decide), fixed3 cap triv (by decide) (by decide) (by decide) (by decide),
     fixed3 cap triv (by decide) (by decide) (by decide) (by decide), fixed3 cap triv (by decide) (by decide) (by decide) (by decide),
     fixed3 cap triv (p := 3) (q := 24) (by decide) (by decide) (by decide) (by decide),
     fixed3 cap triv (p := 10) (q := 17) (by decide) (by decide) (by decide) (by decide),
     ⟨_, fixed3 cap triv (p := 9) (q := 18) (by decide) (by decide) (by decide) (by decide)⟩⟩
  have sq := exchange_reads_square emb_pair L h
  have ee : e = (sX ^^ sZ) := by
    rw [← sq]
    simp only [Matrix.cons_val]
    rw [R 1 2 (by decide) (by decide) (by decide) (by decide) (by decide) (by decide), R 8 16 (by decide) (by decide) (by decide) (by decide) (by decide) (by decide),
      R 1 16 (by decide) (by decide) (by decide) (by decide) (by decide) (by decide), R 8 2 (by decide) (by decide) (by decide) (by decide) (by decide) (by decide),
      R 3 24 (by decide) (by decide) (by decide) (by decide) (by decide) (by decide), R 10 17 (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)]
    simp only [show beta 1 2 = false from by decide, show beta 8 16 = false from by decide, show beta 1 16 = false from by decide,
      show beta 8 2 = false from by decide, show beta 3 24 = true from by decide, show beta 10 17 = false from by decide,
      show (1:Nat) ^^^ 2 = 3 from rfl, show (8:Nat) ^^^ 16 = 24 from rfl, show (1:Nat) ^^^ 16 = 17 from rfl, show (8:Nat) ^^^ 2 = 10 from rfl,
      show (3:Nat) ^^^ 24 = 27 from rfl, show (10:Nat) ^^^ 17 = 27 from rfl]
    clear R sq L h
    generalize f 1 = a1; generalize f 2 = a2; generalize f 3 = a3; generalize f 8 = a4; generalize f 10 = a5
    generalize f 16 = a6; generalize f 17 = a7; generalize f 24 = a8; generalize f 27 = a9
    revert a1 a2 a3 a4 a5 a6 a7 a8 a9 e; decide
  subst ee; exact ⟨f, R⟩
/-- a certain triple answer makes the sum of the three single answers certain -/
theorem tri (cap : Cap W 8) (triv : ∀ s, Sure W s 0 false) {p q r : Nat} (hp : p < 64) (hq : q < 64) (hr : r < 64) (hpq : p ^^^ q < 64)
    (hs : p ^^^ q ^^^ r < 64) (o : ∀ x ∈ [p, q, r, p ^^^ q, p ^^^ q ^^^ r], ∀ y ∈ [p, q, r, p ^^^ q, p ^^^ q ^^^ r], omega x y = false)
    {g : W.P} {v} (h : Sure W g ⟨p ^^^ q ^^^ r, hs⟩ v) (c a b : Bool) (hrun : Run W g [⟨r, hr⟩, ⟨p, hp⟩, ⟨q, hq⟩] [c, a, b]) :
    (a ^^ b ^^ c) = (v ^^ con W p q ^^ con W (p ^^^ q) r) := by
  obtain ⟨h1, h2, h3, -⟩ := hrun
  have oo : ∀ x ∈ [p, q, r, p ^^^ q, p ^^^ q ^^^ r], ∀ y ∈ [p, q, r, p ^^^ q, p ^^^ q ^^^ r], ∀ (hx : x < 64) (hy : y < 64), om3 ⟨x, hx⟩ ⟨y, hy⟩ = false :=
    fun x mx y my _ _ => o x mx y my
  have m1 : p ∈ [p, q, r, p ^^^ q, p ^^^ q ^^^ r] := by simp
  have m2 : q ∈ [p, q, r, p ^^^ q, p ^^^ q ^^^ r] := by simp
  have m3 : r ∈ [p, q, r, p ^^^ q, p ^^^ q ^^^ r] := by simp
  have m4 : p ^^^ q ∈ [p, q, r, p ^^^ q, p ^^^ q ^^^ r] := by simp
  have m5 : p ^^^ q ^^^ r ∈ [p, q, r, p ^^^ q, p ^^^ q ^^^ r] := by simp
  obtain ⟨d, h4⟩ := W.ans (W.next (W.next (W.next g ⟨r, hr⟩ c) ⟨p, hp⟩ a) ⟨q, hq⟩ b) ⟨p ^^^ q, hpq⟩
  have sr := gentle (oo _ m4 _ m3 hpq hr) h4 (gentle (oo _ m2 _ m3 hq hr) h3 (gentle (oo _ m1 _ m3 hp hr) h2 (sure_next h1)))
  have sp := gentle (oo _ m4 _ m1 hpq hp) h4 (gentle (oo _ m2 _ m1 hq hp) h3 (sure_next h2))
  have sq := gentle (oo _ m4 _ m2 hpq hq) h4 (sure_next h3)
  have ss := gentle (oo _ m4 _ m5 hpq hs) h4 (gentle (oo _ m2 _ m5 hq hs) h3 (gentle (oo _ m1 _ m5 hp hs) h2 (gentle (oo _ m3 _ m5 hr hs) h1 h)))
  have e1 := fixed3 cap triv hp hq hpq (o _ m1 _ m2) _ _ _ _ sp sq (sure_next h4)
  have e2 := fixed3 cap triv hpq hr hs (o _ m4 _ m3) _ _ _ _ (sure_next h4) sr ss
  rw [← e1, ← e2]; cases a <;> cases b <;> cases c <;> cases d <;> cases v <;> rfl
/-- questions on carrier 3 alone -/
def third : Fin 4 → Fin 64 := ![0, 4, 32, 36]
/-- **Capacity 8, a half-step on ONE carrier, and own answers of three parted carriers are impossible together.**
`own`: in every preparation there is a hidden course of events in which each carrier's answer (`out carrier letter`, letters 1 = X, 2 = Z)
depends on its OWN question only, and which gives records that can come, whatever the three questions are. -/
theorem no_own_answers [Nonempty W.P] (cap : Cap W 8) (triv : ∀ s, Sure W s 0 false) {H sX sZ} (h : Exchange W emb H sX sZ) (half : (sX ^^ sZ) = true)
    (own : ∀ g : W.P, ∃ out : Fin 3 → Fin 4 → Bool, ∀ p q u, p ∈ [1, 2] → q ∈ [1, 2] → u ∈ [1, 2] →
      Run W g [third u, emb p 0, emb 0 q] [out 2 u, out 0 p, out 1 q]) : False := by
  have L : Lines W emb ![con W 1 2, con W 8 16, con W 1 16, con W 8 2, con W 3 24, con W 10 17] :=
    ⟨fixed3 cap triv (by decide) (by decide) (by decide) (by decide), fixed3 cap triv (by decide) (by decide) (by decide) (by decide),
     fixed3 cap triv (by decide) (by decide) (by decide) (by decide), fixed3 cap triv (by decide) (by decide) (by decide) (by decide),
     fixed3 cap triv (p := 3) (q := 24) (by decide) (by decide) (by decide) (by decide),
     fixed3 cap triv (p := 10) (q := 17) (by decide) (by decide) (by decide) (by decide),
     ⟨_, fixed3 cap triv (p := 9) (q := 18) (by decide) (by decide) (by decide) (by decide)⟩⟩
  obtain ⟨s0⟩ := ‹Nonempty W.P›
  obtain ⟨g, hg⟩ := set_all s0 [49, 42, 28] (by decide)
  obtain ⟨a, A⟩ := hg 49 (by decide)
  obtain ⟨b, B⟩ := hg 42 (by decide)
  obtain ⟨c, C⟩ := hg 28 (by decide)
  obtain ⟨out, ho⟩ := own g
  exact parted_contradiction emb_pair L ((exchange_reads_square emb_pair L h).trans half) third (by unfold third emb; decide +kernel) g _ _ _
    (tri cap triv (p := 1) (q := 16) (r := 32) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) A)
    (tri cap triv (p := 8) (q := 2) (r := 32) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) B)
    (tri cap triv (p := 8) (q := 16) (r := 4) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) C)
    () (fun n _ l => out n l) (fun p q u h1 h2 h3 => ho p q u h1 h2 h3)
#print axioms three_carriers_pauli
#print axioms no_own_answers
end HD
