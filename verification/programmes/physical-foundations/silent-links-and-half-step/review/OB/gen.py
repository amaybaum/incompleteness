import re,io,contextlib
src=open('check.py').read().split("for e, name in")[0]
exec(src)
def tabs(e,sX,sZ):
    S=states(e); ix={s:i for i,s in enumerate(S)}
    C=Nn=Fd=Hh=0
    for i,s in enumerate(S):
        for q in Q0:
            for a in (0,1):
                k=(i*16+4*q[0]+q[1])*2+a
                c=ch(s,q)[a]; C|=c<<(2*k)
                Nn|=(ix[nxt(e,s,q,a)] if c else i)<<(6*k)
        for j,t in enumerate(S): Fd|=fid(s,t)<<(3*(60*i+j))
    im={1:(2,sX),2:(1,sZ),3:(3,0)}
    # act on tests with sign from the rule: p=(l,m): image sign via product of single images
    def img(q,a):
        l,sg=im[q[0]] if q[0] else (0,0); r=(l,q[1])
        if q[0] and q[1]: sg^= (e&pauli((q[0],0),(0,q[1])))^(e&pauli((l,0),(0,q[1])))
        return (r,a^sg)
    for i,s in enumerate(S): Hh|=ix[frozenset(img(q,a) for q,a in s)]<<(6*i)
    return C,Nn,Fd,Hh
def defs(n,e,sX,sZ):
    C,N,Fd,H=tabs(e,sX,sZ)
    return f"def {n} : Tab := ⟨{hex(C)}, {hex(N)}, {hex(Fd)}, {hex(H)}⟩\n"
L='''import Capacity
/-! OB: the hypotheses can be met together.  Two finite worlds with 60 preparations of two carriers (pure preparations: two compatible answers known):
`pauli` (product rule of the Pauli matrices) has capacity 4 for tests of every length AND a half-step; `toy` has capacity 4 and the silent mirror.
Tables made by gen.py; everything used about them is decided by the kernel. -/
namespace OB
open HD
structure Tab where (C N F H : Nat)
/-- twice the chance of answer a -/
def Tab.c (T : Tab) (s q a : Nat) : Nat := (T.C >>> (2 * ((s * 16 + q) * 2 + a))) % 4
def Tab.n (T : Tab) (s q a : Nat) : Nat := (T.N >>> (6 * ((s * 16 + q) * 2 + a))) % 64
/-- four times the overlap -/
def Tab.f (T : Tab) (s t : Nat) : Nat := (T.F >>> (3 * (60 * s + t))) % 8
def Tab.h (T : Tab) (s : Nat) : Nat := (T.H >>> (6 * s)) % 64
def omN (p q : Nat) : Bool := om2 (Fin.ofNat 4 (p / 4), Fin.ofNat 4 (p % 4)) (Fin.ofNat 4 (q / 4), Fin.ofNat 4 (q % 4))
def al (n : Nat) (f : Nat → Bool) : Bool := (List.range n).all f
theorem al_spec {n f} (h : al n f = true) : ∀ i < n, f i = true := fun i hi => List.all_eq_true.mp h i (List.mem_range.mpr hi)
def Tab.g1 (T : Tab) : Bool := al 60 fun s => al 16 fun q => (T.c s q 0 + T.c s q 1 == 2) && al 2 fun a => decide (T.n s q a < 60) && (T.c s q a == 0 || T.c (T.n s q a) q (1 - a) == 0)
def Tab.g2 (T : Tab) : Bool := al 60 fun s => al 16 fun p => al 2 fun a => T.c s p a == 0 || al 16 fun q => al 2 fun b =>
  if omN p q then T.c (T.n s p a) q b != 0 else T.c (T.n s p a) q b == 0 || (T.c s q b != 0 && T.c (T.n s q b) p a != 0 && T.n (T.n s p a) q b == T.n (T.n s q b) p a)
def Tab.w (T : Tab) (s t q a : Nat) : Nat := if T.c s q a = 0 then 0 else T.c t q a * T.f (T.n s q a) (T.n t q a)
def Tab.g3 (T : Tab) : Bool := al 60 fun s => al 60 fun t => al 16 fun q => decide (2 * T.f s t ≤ T.w s t q 0 + T.w s t q 1)
def Tab.g4 (T : Tab) : Bool := al 60 fun s => ((List.range 60).map (T.f s)).sum == 60 && al 60 fun t => decide (T.f s t ≤ 4)
def Tab.g5 (T : Tab) (sX sZ : Bool) : Bool := al 60 fun s => decide (T.h s < 60) && (al 2 fun a =>
    (T.c s 4 (1 - a) != 0 || T.c (T.h s) 8 (if sX then a else 1 - a) == 0) && (T.c s 8 (1 - a) != 0 || T.c (T.h s) 4 (if sZ then a else 1 - a) == 0) &&
    (T.c s 12 (1 - a) != 0 || T.c (T.h s) 12 (1 - a) == 0)) &&
  al 4 fun q => al 2 fun b => T.c (T.h s) q b == 0 || q == 0 || (T.c s q b != 0 && T.n (T.h s) q b == T.h (T.n s q b))
'''
L+=defs('pauli',1,0,1)+defs('toy',0,0,0)
L+='''
theorem pauli_ok : (pauli.g1 && pauli.g2 && pauli.g3 && pauli.g4 && pauli.g5 false true) = true := by decide +kernel
theorem toy_ok : (toy.g1 && toy.g2 && toy.g3 && toy.g4 && toy.g5 false false) = true := by decide +kernel
def b2 (a : Bool) : Nat := if a then 1 else 0
def ix (q : Fin 4 × Fin 4) : Nat := 4 * q.1.val + q.2.val
theorem ix_lt (q) : ix q < 16 := by unfold ix; omega
theorem b2_lt (a) : b2 a < 2 := by cases a <;> decide
theorem om_ix : ∀ p q, omN (ix p) (ix q) = om2 p q := by decide +kernel
variable (T : Tab) (h1 : T.g1 = true) (h2 : T.g2 = true)
include h1 in
theorem g1s (s : Fin 60) (q : Fin 4 × Fin 4) : T.c s (ix q) 0 + T.c s (ix q) 1 = 2 ∧ ∀ a, T.n s (ix q) (b2 a) < 60 ∧ (T.c s (ix q) (b2 a) = 0 ∨ T.c (T.n s (ix q) (b2 a)) (ix q) (1 - b2 a) = 0) := by
  have h := al_spec (al_spec h1 s s.2) _ (ix_lt q)
  simp only [Bool.and_eq_true, beq_iff_eq] at h
  refine ⟨h.1, fun a => ?_⟩
  have := al_spec h.2 _ (b2_lt a)
  simpa only [Bool.and_eq_true, decide_eq_true_eq, Bool.or_eq_true, beq_iff_eq] using this
def nx (s : Fin 60) (q : Fin 4 × Fin 4) (a : Bool) : Fin 60 := ⟨T.n s (ix q) (b2 a), ((g1s T h1 s q).2 a).1⟩
include h2 in
theorem g2s (s : Fin 60) (p q : Fin 4 × Fin 4) (a b : Bool) (h : T.c s (ix p) (b2 a) ≠ 0) :
    if om2 p q then T.c (nx T h1 s p a) (ix q) (b2 b) ≠ 0 else T.c (nx T h1 s p a) (ix q) (b2 b) = 0 ∨
      (T.c s (ix q) (b2 b) ≠ 0 ∧ T.c (nx T h1 s q b) (ix p) (b2 a) ≠ 0 ∧ nx T h1 (nx T h1 s p a) q b = nx T h1 (nx T h1 s q b) p a) := by
  have k := al_spec (al_spec (al_spec h2 s s.2) _ (ix_lt p)) _ (b2_lt a)
  simp only [Bool.or_eq_true, beq_iff_eq, h, false_or] at k
  have k := al_spec (al_spec k _ (ix_lt q)) _ (b2_lt b)
  rw [om_ix] at k
  cases o : om2 p q <;> simp only [o, if_true, if_false, Bool.false_eq_true, bne_iff_ne, Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq] at k ⊢
  · rcases k with k | ⟨⟨k1, k2⟩, k3⟩
    · exact .inl k
    · exact .inr ⟨k1, k2, Fin.ext k3⟩
  · exact k
/-- the world of a table -/
def W : World (Fin 4 × Fin 4) om2 where
  P := Fin 60
  poss s q a := T.c s (ix q) (b2 a) ≠ 0
  next := nx T h1
  ans s q := by
    have := (g1s T h1 s q).1
    by_cases h : T.c s (ix q) 0 = 0
    · exact ⟨true, by show T.c s (ix q) 1 ≠ 0; omega⟩
    · exact ⟨false, h⟩
  rep s q a b h k := by
    have := ((g1s T h1 s q).2 a).2.resolve_left h
    by_contra ne
    have e : b2 b = 1 - b2 a := by cases a <;> cases b <;> simp_all [b2]
    rw [e] at k; exact k this
  opn s p q a b o h := by have := g2s T h1 h2 s p q a b h; rw [o] at this; exact this
  comm s p q a b o h k := by
    have := g2s T h1 h2 s p q a b h; rw [o] at this
    exact this.resolve_left k
/-- mean of φ(record) -/
def mean : List (Fin 4 × Fin 4) → (List Bool → ℚ) → Fin 60 → ℚ
  | [], φ, _ => φ []
  | q :: qs, φ, s => (T.c s (ix q) 0 * mean qs (fun r => φ (false :: r)) (nx T h1 s q false) + T.c s (ix q) 1 * mean qs (fun r => φ (true :: r)) (nx T h1 s q true)) / 2
theorem mean_nonneg : ∀ qs φ s, (∀ r, 0 ≤ φ r) → 0 ≤ mean T h1 qs φ s
  | [], φ, s, h => h _
  | q :: qs, φ, s, h => by
    have a := mean_nonneg qs (fun r => φ (false :: r)) (nx T h1 s q false) (fun _ => h _)
    have b := mean_nonneg qs (fun r => φ (true :: r)) (nx T h1 s q true) (fun _ => h _)
    simp only [mean]; positivity
theorem mean_le : ∀ qs φ s, (∀ r, φ r ≤ 1) → mean T h1 qs φ s ≤ 1
  | [], φ, s, h => h _
  | q :: qs, φ, s, h => by
    have a := mean_le qs (fun r => φ (false :: r)) (nx T h1 s q false) (fun _ => h _)
    have b := mean_le qs (fun r => φ (true :: r)) (nx T h1 s q true) (fun _ => h _)
    have e : (T.c s (ix q) 0 : ℚ) + T.c s (ix q) 1 = 2 := by exact_mod_cast (g1s T h1 s q).1
    simp only [mean]
    have := mul_le_mul_of_nonneg_left a (Nat.cast_nonneg (α := ℚ) (T.c s (ix q) 0)); have := mul_le_mul_of_nonneg_left b (Nat.cast_nonneg (α := ℚ) (T.c s (ix q) 1))
    linarith
theorem mean_sum {I : Type} (S : Finset I) : ∀ qs (φ : I → List Bool → ℚ) s, mean T h1 qs (fun r => ∑ i ∈ S, φ i r) s = ∑ i ∈ S, mean T h1 qs (φ i) s
  | [], φ, s => rfl
  | q :: qs, φ, s => by
    simp only [mean]
    rw [mean_sum S qs (fun i r => φ i (false :: r)), mean_sum S qs (fun i r => φ i (true :: r)), Finset.mul_sum, Finset.mul_sum, ← Finset.sum_add_distrib, Finset.sum_div]
/-- a record that is certain from s has at least the overlap as chance from t -/
theorem overlap (h3 : T.g3 = true) (h4 : T.g4 = true) : ∀ qs φ (s t : Fin 60), (∀ r, 0 ≤ φ r) → (∀ r, Run (W T h1 h2) s qs r → φ r = 1) →
    (T.f s t : ℚ) / 4 ≤ mean T h1 qs φ t
  | [], φ, s, t, _, h => by
    have k := al_spec h4 s s.2
    simp only [Bool.and_eq_true] at k
    have k := of_decide_eq_true (al_spec k.2 t t.2)
    have : (T.f s t : ℚ) ≤ 4 := by exact_mod_cast k
    simp only [mean]; rw [h [] trivial]; linarith
  | q :: qs, φ, s, t, h0, h => by
    have st := of_decide_eq_true (al_spec (al_spec (al_spec h3 s s.2) t t.2) _ (ix_lt q))
    have part : ∀ a : Bool, (T.w s t (ix q) (b2 a) : ℚ) / 4 ≤ T.c t (ix q) (b2 a) * mean T h1 qs (fun r => φ (a :: r)) (nx T h1 t q a) := by
      intro a
      have nn := mean_nonneg T h1 qs (fun r => φ (a :: r)) (nx T h1 t q a) (fun _ => h0 _)
      unfold Tab.w; split
      · simp only [Nat.cast_zero, zero_div]; positivity
      · rename_i c
        have := overlap h3 h4 qs (fun r => φ (a :: r)) (nx T h1 s q a) (nx T h1 t q a) (fun _ => h0 _) (fun r hr => h _ ⟨c, hr⟩)
        have := mul_le_mul_of_nonneg_left this (Nat.cast_nonneg (α := ℚ) (T.c t (ix q) (b2 a)))
        change (T.c t (ix q) (b2 a) : ℚ) * ((T.f (T.n s (ix q) (b2 a)) (T.n t (ix q) (b2 a)) : ℚ) / 4) ≤ _ at this
        push_cast; linarith
    have p0 := part false; have p1 := part true
    have st' : (2 * T.f s t : ℚ) ≤ T.w s t (ix q) 0 + T.w s t (ix q) 1 := by exact_mod_cast st
    simp only [mean, b2, Bool.false_eq_true, if_false, if_true] at p0 p1 ⊢; linarith
theorem sum60 (h4 : T.g4 = true) (s : Fin 60) : ∑ t : Fin 60, T.f s t = 60 := by
  have k := al_spec h4 s s.2
  simp only [Bool.and_eq_true, beq_iff_eq] at k
  rw [Fin.sum_univ_eq_sum_range (fun t => T.f s t) 60]; exact k.1
/-- **Capacity 4 for tests of every length.** -/
theorem cap4 (h3 : T.g3 = true) (h4 : T.g4 = true) : Cap (W T h1 h2) 4 := by
  classical
  intro qs I _ F told
  let φ : I → List Bool → ℚ := fun i r => if Run (W T h1 h2) (F i) qs r then 1 else 0
  have p0 : ∀ i r, 0 ≤ φ i r := fun i r => by simp only [φ]; split <;> norm_num
  have big : ∀ i, (15 : ℚ) ≤ ∑ t, mean T h1 qs (φ i) t := by
    intro i
    have e : ∑ t : Fin 60, T.f (F i).val t = 60 := sum60 T h4 (F i)
    have e' : ∑ t : Fin 60, (T.f (F i).val t : ℚ) / 4 = 15 := by
      rw [← Finset.sum_div, ← Nat.cast_sum, e]; norm_num
    rw [← e']
    exact Finset.sum_le_sum fun t _ => overlap T h1 h2 h3 h4 qs (φ i) (F i) t (p0 i) fun r hr => by simp [φ, hr]
  have small : ∀ t, ∑ i, mean T h1 qs (φ i) t ≤ 1 := by
    intro t; rw [← mean_sum]
    refine mean_le T h1 qs _ t fun r => ?_
    by_cases h : ∃ i, Run (W T h1 h2) (F i) qs r
    · obtain ⟨i, hi⟩ := h
      rw [Finset.sum_eq_single i (fun j _ hj => by simp only [φ]; rw [if_neg]; exact fun k => hj (told _ _ _ k hi)) (by simp)]
      simp [φ, hi]
    · push Not at h; simp [φ, h]
  have t : (Fintype.card I * 15 : ℚ) ≤ 60 := by
    calc (Fintype.card I * 15 : ℚ) = ∑ _i : I, (15 : ℚ) := by simp
      _ ≤ ∑ i, ∑ t, mean T h1 qs (φ i) t := Finset.sum_le_sum fun i _ => big i
      _ = ∑ t, ∑ i, mean T h1 qs (φ i) t := Finset.sum_comm
      _ ≤ ∑ _t : Fin 60, (1 : ℚ) := Finset.sum_le_sum fun t _ => small t
      _ = 60 := by simp
  have : Fintype.card I * 15 ≤ 60 := by exact_mod_cast t
  omega
/-- the act of the table -/
theorem exchange (sX sZ : Bool) (h5 : T.g5 sX sZ = true) : ∃ H, Exchange (W T h1 h2) Prod.mk H sX sZ := by
  have lt : ∀ s : Fin 60, T.h s < 60 := fun s => by
    have := al_spec h5 s s.2; simp only [Bool.and_eq_true] at this; exact of_decide_eq_true this.1.1
  have one : ∀ s : Fin 60, ∀ a : Bool, _ := fun s a => by
    have := al_spec h5 s s.2; simp only [Bool.and_eq_true] at this; exact al_spec this.1.2 _ (b2_lt a)
  have two : ∀ s : Fin 60, ∀ q : Fin 4, ∀ b : Bool, _ := fun s q b => by
    have := al_spec h5 s s.2; simp only [Bool.and_eq_true] at this; exact al_spec (al_spec this.2 _ q.2) _ (b2_lt b)
  -- certain = the other answer has chance 0
  have sure : ∀ (s : Fin 60) q a, Sure (W T h1 h2) s q a ↔ T.c s (ix q) (1 - b2 a) = 0 := by
    intro s q a
    have e : 1 - b2 a = b2 (!a) := by cases a <;> rfl
    rw [e]; constructor
    · intro h; by_contra k; have := h (!a) k; cases a <;> simp at this
    · intro h b hb; by_contra ne
      have : b = !a := by cases a <;> cases b <;> simp_all
      subst this; exact hb h
  refine ⟨fun s : Fin 60 => (⟨T.h s, lt s⟩ : Fin 60), ?_, ?_, ?_, ?_⟩
  · intro (s : Fin 60) a h; replace h := (sure s _ a).1 h; refine (sure ⟨T.h s, lt s⟩ _ _).2 ?_
    have := one s a; simp only [Bool.and_eq_true, Bool.or_eq_true, bne_iff_ne, beq_iff_eq, decide_eq_true_eq] at this
    have := this.1.1.resolve_left (fun k => k h)
    cases a <;> cases sX <;> exact this
  · intro (s : Fin 60) a h; replace h := (sure s _ a).1 h; refine (sure ⟨T.h s, lt s⟩ _ _).2 ?_
    have := one s a; simp only [Bool.and_eq_true, Bool.or_eq_true, bne_iff_ne, beq_iff_eq, decide_eq_true_eq] at this
    have := this.1.2.resolve_left (fun k => k h)
    cases a <;> cases sZ <;> exact this
  · intro (s : Fin 60) a h; replace h := (sure s _ a).1 h; refine (sure ⟨T.h s, lt s⟩ _ _).2 ?_
    have := one s a; simp only [Bool.and_eq_true, Bool.or_eq_true, bne_iff_ne, beq_iff_eq, decide_eq_true_eq] at this
    exact this.2.resolve_left (fun k => k h)
  · intro (s : Fin 60) q b hq hb
    have := two s q b; simp only [Bool.and_eq_true, Bool.or_eq_true, bne_iff_ne, beq_iff_eq] at this
    have i0 : ix ((0 : Fin 4), q) = q.val := by simp [ix]
    have hb' : T.c (T.h s) q (b2 b) ≠ 0 := by have := hb; simpa [W, i0] using this
    have k := (this.resolve_left (fun h => h.elim hb' (fun h => hq (Fin.ext h))))
    refine ⟨by simpa [W, i0] using k.1, Fin.ext ?_⟩
    show T.n (T.h s) (ix (0, q)) (b2 b) = T.h (T.n s (ix (0, q)) (b2 b))
    rw [i0]; exact k.2
/-- **The hypotheses of `capacity_and_half_step` can be met together**, and without the half-step the sign-free world meets the rest. -/
theorem together : ∃ W : World (Fin 4 × Fin 4) om2, Nonempty W.P ∧ Cap W 4 ∧ ∃ H, Exchange W Prod.mk H false true := by
  have h := pauli_ok; simp only [Bool.and_eq_true] at h
  exact ⟨W pauli h.1.1.1.1 h.1.1.1.2, ⟨(0 : Fin 60)⟩, cap4 _ _ _ h.1.1.2 h.1.2, exchange _ _ _ _ _ h.2⟩
theorem together_toy : ∃ W : World (Fin 4 × Fin 4) om2, Nonempty W.P ∧ Cap W 4 ∧ (∃ H, Exchange W Prod.mk H false false) ∧ ∀ H sX sZ, Exchange W Prod.mk H sX sZ → sX = sZ := by
  have h := toy_ok; simp only [Bool.and_eq_true] at h
  have ne : Nonempty (W toy h.1.1.1.1 h.1.1.1.2).P := ⟨(0 : Fin 60)⟩
  obtain ⟨H0, e0⟩ := exchange toy h.1.1.1.1 h.1.1.1.2 _ _ h.2
  have c := cap4 toy h.1.1.1.1 h.1.1.1.2 h.1.1.2 h.1.2
  refine ⟨_, ne, c, ⟨H0, e0⟩, fun H sX sZ e => ?_⟩
  obtain ⟨K, L⟩ := capacity_lines c
  have a := exchange_reads_square pairIn2 L e0
  have b := exchange_reads_square pairIn2 L e
  rw [a] at b; revert b; cases sX <;> cases sZ <;> decide
#print axioms together
#print axioms together_toy
end OB
'''
open('Together.lean','w').write(L)
