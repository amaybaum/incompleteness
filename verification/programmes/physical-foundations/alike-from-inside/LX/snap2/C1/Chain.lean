import Three
import Helper
/-! THE CHAIN: from contacts with a travelling helper to the rules of `Three.lean`.  Core Lean.
A *bench* holds preparations V of three bodies and one helper, runs counted but not normalised. As in `Helper.lean`, preparations are equal if no later plan tells them apart; `true` is "−".
Every comparison is made by bringing a fresh helper, two contacts, and reading the helper. A full comparison is three of them in a row: XX, then YY, then ZZ. -/
set_option linter.unusedSectionVars false
namespace Chain
open Lean.Grind Three
attribute [local instance] Semiring.natCast Ring.intCast
variable {V R : Type} [Add V] [CommRing R] [LE R] [LT R] [Std.LawfulOrderLT R] [Std.IsLinearOrder R] [OrderedRing R]

def flip : Ax → Bool | .Y => true | _ => false
structure Bench (N : V → R) where
  /-- single question A to body b, runs sorted by the answer -/
  S : Body → Ax → Bool → V → V
  /-- the helper, asked in its first letter, in its second letter -/
  H : Bool → V → V
  HX : Bool → V → V
  /-- contact of the helper with body b for letter A -/
  K : Body → Ax → V → V
  /-- half turn of body b about letter A; quarter turn of body 1 about Z -/
  T : Body → Ax → V → V
  Q : V → V
  /-- drop the old helper, bring a new one that is surely "+" -/
  fresh : V → V
  -- counting: nothing negative, runs of two preparations add up, every question has one of two answers
  pos : ∀ v, 0 ≤ N v
  nAdd : ∀ u v, N (u + v) = N u + N v
  sAdd : ∀ b A a u v, S b A a (u + v) = S b A a u + S b A a v
  hAdd : ∀ c u v, H c (u + v) = H c u + H c v
  kAdd : ∀ b A u v, K b A (u + v) = K b A u + K b A v
  fAdd : ∀ u v, fresh (u + v) = fresh u + fresh v
  totS : ∀ b A v, N (S b A true v) + N (S b A false v) = N v
  totH : ∀ v, N (H true v) + N (H false v) = N v
  totX : ∀ v, N (HX true v) + N (HX false v) = N v
  -- P1: acts on separate things show no order
  ss : ∀ b b', b ≠ b' → ∀ A A' a a' v, S b A a (S b' A' a' v) = S b' A' a' (S b A a v)
  sh : ∀ b A a c v, S b A a (H c v) = H c (S b A a v)
  sx : ∀ b A a c v, S b A a (HX c v) = HX c (S b A a v)
  sk : ∀ b b', b ≠ b' → ∀ A A' a v, S b A a (K b' A' v) = K b' A' (S b A a v)
  st : ∀ b b', b ≠ b' → ∀ A A' a v, S b A a (T b' A' v) = T b' A' (S b A a v)
  sf : ∀ b A a v, S b A a (fresh v) = fresh (S b A a v)
  sq : ∀ b, .one ≠ b → ∀ A a v, S b A a (Q v) = Q (S b A a v)
  xt : ∀ b A e v, HX e (T b A v) = T b A (HX e v)
  -- a fresh helper
  freshSure : ∀ v, N (H true (fresh v)) = 0
  freshTot : ∀ v, N (fresh v) = N v
  /-- contact law, first face, one law for each letter: a helper surely c is then c·(answer), and the answer's counts stay. Asked for every helper that is surely c, one just used included. -/
  face1 : ∀ b A v c, N (H (!c) v) = 0 → ∀ a c', N (S b A a (H c' (K b A v))) = if c' = (c ^^ a) then N (S b A a v) else 0
  /-- second face: the helper's second letter is spared; settled in it, the helper does nothing or half-turns the body about A -/
  xk : ∀ b A e v, HX e (K b A v) = K b A (HX e v)
  nothing : ∀ b A v, K b A (HX false v) = HX false v
  half : ∀ b A v, K b A (HX true v) = T b A (HX true v)
  /-- a half turn about A reverses the other two letters -/
  turned : ∀ b A B, B ≠ A → ∀ a v, N (S b B a (T b A v)) = N (S b B (!a) v)
  /-- the quarter turn, for body 1 alone: X answers as Y did, Y as minus X, Z as Z -/
  quarter : ∀ A a v, N (S .one A a (Q v)) = N (S .one (back A).1 (a ^^ flip A) v)

variable {N : V → R} (B : Bench N)
def i1 : Pair → Body | .p12 => .one | .p13 => .one | .p23 => .two
def i2 : Pair → Body | .p12 => .two | .p13 => .three | .p23 => .three
def i3 : Pair → Body | .p12 => .three | .p13 => .two | .p23 => .one
theorem n12 (p) : i1 p ≠ i2 p := by cases p <;> decide
theorem n31 (p) : i3 p ≠ i1 p := by cases p <;> decide
theorem n32 (p) : i3 p ≠ i2 p := by cases p <;> decide
def kit (p : Pair) (A : Ax) : Helper.Kit N where
  S1 := B.S (i1 p) A
  S2 := B.S (i2 p) A
  H := B.H
  K1 := B.K (i1 p) A
  K2 := B.K (i2 p) A
  pos := B.pos
  tot := B.totH
  tot1 := B.totS _ _
  tot2 := B.totS _ _
  s1s2 := fun _ _ _ => B.ss _ _ (n12 p) ..
  s1h := fun _ _ _ => B.sh ..
  s2h := fun _ _ _ => B.sh ..
  s1k2 := fun _ _ => B.sk _ _ (n12 p) ..
  s2k1 := fun _ _ => B.sk _ _ (n12 p).symm ..
  law1 := B.face1 _ _
  law2 := B.face1 _ _
/-- the comparison of letter A on pair p, answer c -/
def G (p : Pair) (A : Ax) (c : Bool) (v : V) : V := (kit B p A).cmp c (B.fresh v)
theorem sg3 (p A c q a v) : B.S (i3 p) q a (G B p A c v) = G B p A c (B.S (i3 p) q a v) := by
  simp only [G, Helper.Kit.cmp, kit]; rw [B.sh, B.sk _ _ (n32 p), B.sk _ _ (n31 p), B.sf]
theorem gAdd (p A c u v) : G B p A c (u + v) = G B p A c u + G B p A c v := by
  simp only [G, Helper.Kit.cmp, kit, B.fAdd, B.kAdd, B.hAdd]
/-- counts of two answers of the pair -/
def two (p : Pair) (A : Ax) (a b : Bool) (v : V) : R := N (B.S (i1 p) A a (B.S (i2 p) A b v))
theorem two_fresh (p A a b v) : two B p A a b (B.fresh v) = two B p A a b v := by unfold two; rw [B.sf, B.sf, B.freshTot]
theorem both (p A a b c v) : two B p A a b (G B p A c v) = if c = (a ^^ b) then two B p A a b v else 0 := by
  have h := Helper.both_parts (kit B p A) (B.fresh v) (B.freshSure v) a b c
  rw [← two_fresh B p A a b v]; exact h
theorem two_tot (p A v) : two B p A true true v + two B p A true false v + two B p A false true v + two B p A false false v = N v := by
  have a := B.totS (i1 p) A v; have b := B.totS (i2 p) A (B.S (i1 p) A true v); have c := B.totS (i2 p) A (B.S (i1 p) A false v)
  unfold two; simp only [B.ss _ _ (n12 p)]; grind
/-- average of the product of the two answers, times the number of runs -/
def E (p : Pair) (A : Ax) (v : V) : R := two B p A true true v + two B p A false false v - two B p A true false v - two B p A false true v
theorem g_tot (p A v) : N (G B p A true v) + N (G B p A false v) = N v := by
  rw [← two_tot B p A v, ← two_tot B p A (G B p A true v), ← two_tot B p A (G B p A false v)]; simp only [both]; simp; grind
theorem g_sum (p A v) : N (G B p A false v) - N (G B p A true v) = E B p A v := by
  rw [← two_tot B p A (G B p A true v), ← two_tot B p A (G B p A false v)]; simp only [both, E]; simp; grind
theorem g_sorted (p A c v) : E B p A (G B p A c v) = (if c then -1 else 1) * N (G B p A c v) := by
  rw [← two_tot B p A (G B p A c v)]; simp only [both, E]; cases c <;> simp <;> grind
/-- second face: a comparison of A disturbs no count of the product in another letter -/
theorem g_fit (p A C v) (h : C ≠ A) : E B p C (G B p A true v) + E B p C (G B p A false v) = E B p C v := by
  have key (a b) : two B p C a b (G B p A true v) + two B p C a b (G B p A false v)
      = N (B.HX true (B.S (i1 p) C (!a) (B.S (i2 p) C (!b) (B.fresh v)))) + N (B.HX false (B.S (i1 p) C a (B.S (i2 p) C b (B.fresh v)))) := by
    have hf : B.K (i2 p) A (B.K (i1 p) A (B.HX false (B.fresh v))) = B.HX false (B.fresh v) := by rw [B.nothing, B.nothing]
    have ht : B.K (i2 p) A (B.K (i1 p) A (B.HX true (B.fresh v))) = B.T (i2 p) A (B.T (i1 p) A (B.HX true (B.fresh v))) := by rw [B.half, ← B.xt, B.half]
    have tt (w) : N (B.S (i1 p) C a (B.S (i2 p) C b (B.T (i2 p) A (B.T (i1 p) A w)))) = N (B.S (i1 p) C (!a) (B.S (i2 p) C (!b) w)) := by
      rw [B.ss _ _ (n12 p), B.st _ _ (n12 p), B.turned _ _ _ h, B.ss _ _ (n12 p).symm, B.st _ _ (n12 p).symm, B.turned _ _ _ h]
    simp only [two, G, Helper.Kit.cmp, kit]
    rw [B.sh, B.sh, B.sh, B.sh, B.totH, ← B.totX]
    simp only [← B.sx, B.xk]
    rw [hf, ht, tt]
  have f (a b) : two B p C a b v = N (B.HX true (B.S (i1 p) C a (B.S (i2 p) C b (B.fresh v)))) + N (B.HX false (B.S (i1 p) C a (B.S (i2 p) C b (B.fresh v)))) := by
    rw [B.totX, ← two_fresh]; rfl
  have k1 := key true true; have k2 := key false false; have k3 := key true false; have k4 := key false true
  simp only [Bool.not_true, Bool.not_false] at k1 k2 k3 k4
  simp only [E]; rw [f true true, f false false, f true false, f false true]; grind
theorem g_gentle (p A C v) : E B p C (G B p A true v) + E B p C (G B p A false v) = E B p C v := by
  by_cases h : C = A
  · subst h; simp only [E, both]; simp; grind
  · exact g_fit B p A C v h

/-! ### Three comparisons in a row -/
def F (p : Pair) (x y z : Bool) (v : V) : R := N (G B p .Z z (G B p .Y y (G B p .X x v)))
/-- what a full comparison shows about nothing, or about letter A -/
def Phi (p : Pair) : Option Ax → V → R | none, v => N v | some A, v => E B p A v
def cmp3 (c : Option Ax) (x y z : Bool) : Int := match c with | none => 1 | some .X => sg x | some .Y => sg y | some .Z => sg z
theorem full_shows (p c v) (k : R) (w : Bool → Bool → Bool → R) (hw : ∀ x y z, w x y z = k * ((cmp3 c x y z : Int) : R)) :
    (w true true true * F B p true true true v + w true true false * F B p true true false v + w true false true * F B p true false true v + w true false false * F B p true false false v
    + w false true true * F B p false true true v + w false true false * F B p false true false v + w false false true * F B p false false true v + w false false false * F B p false false false v)
    = k * Phi B p c v := by
  have z1 (x y) := g_tot B p .Z (G B p .Y y (G B p .X x v)); have z2 (x y) := g_sum B p .Z (G B p .Y y (G B p .X x v))
  have y1 (x) := g_tot B p .Y (G B p .X x v); have y2 (x) := g_sum B p .Y (G B p .X x v)
  have y3 (x) := g_gentle B p .Y .Z (G B p .X x v)
  have x1 := g_tot B p .X v; have x2 := g_sum B p .X v; have x3 := g_gentle B p .X .Y v; have x4 := g_gentle B p .X .Z v
  have a1 := z1 true true; have a2 := z1 true false; have a3 := z1 false true; have a4 := z1 false false
  have b1 := z2 true true; have b2 := z2 true false; have b3 := z2 false true; have b4 := z2 false false
  have c1 := y1 true; have c2 := y1 false; have d1 := y2 true; have d2 := y2 false; have e1 := y3 true; have e2 := y3 false
  simp only [hw]; unfold F
  rcases c with _ | _ | _ | _ <;> simp only [cmp3, sg, Phi, Ring.intCast_one, Ring.intCast_neg_one] <;> grind

theorem phi_add (p c u v) : Phi B p c (u + v) = Phi B p c u + Phi B p c v := by
  rcases c with _ | A
  · exact B.nAdd u v
  · simp only [Phi, E, two, B.sAdd, B.nAdd]; grind
theorem phi_gentle (p c v) : Phi B p c (G B p .Z true v) + Phi B p c (G B p .Z false v) = Phi B p c v := by
  rcases c with _ | A
  · exact g_tot B p .Z v
  · exact g_gentle B p .Z A v
/-- a question to the third body, answer not used, isn't seen on the pair -/
theorem phi_third (p c q v) : Phi B p c (B.S (i3 p) q true v) + Phi B p c (B.S (i3 p) q false v) = Phi B p c v := by
  rcases c with _ | A
  · exact B.totS ..
  · have h (a b) : two B p A a b (B.S (i3 p) q true v) + two B p A a b (B.S (i3 p) q false v) = two B p A a b v := by
      unfold two; rw [B.ss _ _ (n32 p).symm, B.ss _ _ (n31 p).symm, B.ss _ _ (n32 p).symm, B.ss _ _ (n31 p).symm, B.totS]
    have h1 := h true true; have h2 := h true false; have h3 := h false true; have h4 := h false false
    simp only [Phi, E]; grind

/-! ### Sums over answers -/
def b2 (g : Bool → R) : R := g true + g false
omit [LE R] [LT R] [Std.LawfulOrderLT R] [Std.IsLinearOrder R] [OrderedRing R] in
theorem b2_add (g h : Bool → R) : b2 (fun x => g x + h x) = b2 g + b2 h := by unfold b2; grind
omit [LE R] [LT R] [Std.LawfulOrderLT R] [Std.IsLinearOrder R] [OrderedRing R] in
theorem b2_congr {g h : Bool → R} (e : ∀ x, g x = h x) : b2 g = b2 h := by unfold b2; rw [e, e]
theorem b2_mono {g h : Bool → R} (e : ∀ x, g x ≤ h x) : b2 g ≤ b2 h := by unfold b2; have := e true; have := e false; grind
omit [LE R] [LT R] [Std.LawfulOrderLT R] [Std.IsLinearOrder R] [OrderedRing R] in
/-- equal if the two halves together are equal -/
theorem b2_both {g h : Bool → R} (e : g true + g false = h true + h false) : b2 g = b2 h := e
theorem cast_mono {a b : Int} (h : a ≤ b) : (a : R) ≤ (b : R) := by
  have := OrderedRing.nonneg_intCast_of_nonneg (R := R) (b - a) (by omega)
  rw [Ring.intCast_sub] at this; grind

/-! ### The world of `Three.lean` made from the bench -/
/-- runs sorted by the two notes, all together one -/
def P (_ : Bench N) := {w : Bool → Bool → V // b2 (fun n => b2 fun m => N (w n m)) = 1}
def one3 (q : Ax × Ax × Ax) (a1 a2 a3 : Bool) (v : V) : R := N (B.S .one q.1 a1 (B.S .two q.2.1 a2 (B.S .three q.2.2 a3 v)))
theorem one3_tot (q v) : b2 (fun a3 => b2 fun a1 => b2 fun a2 => one3 B q a1 a2 a3 v) = N v := by
  have h (a1 a3) := B.totS .two q.2.1 (B.S .one q.1 a1 (B.S .three q.2.2 a3 v))
  have h1 := h true true; have h2 := h true false; have h3 := h false true; have h4 := h false false
  have k1 := B.totS .one q.1 (B.S .three q.2.2 true v); have k2 := B.totS .one q.1 (B.S .three q.2.2 false v); have l := B.totS .three q.2.2 v
  simp only [b2, one3, B.ss .one .two (by decide)]; grind
def single (w : P B) (q : Ax × Ax × Ax) : Law R Singles where
  avg f := b2 fun n => b2 fun m => b2 fun a3 => b2 fun a1 => b2 fun a2 => ((f ⟨a1, a2, a3, n, m⟩ : Int) : R) * one3 B q a1 a2 a3 (w.1 n m)
  one := by simp only [Ring.intCast_one, Semiring.one_mul, one3_tot]; exact w.2
  add f g := by simp only [Ring.intCast_add, Semiring.right_distrib, b2_add]
  mono f g h := b2_mono fun _ => b2_mono fun _ => b2_mono fun _ => b2_mono fun _ => b2_mono fun _ => OrderedRing.mul_le_mul_of_nonneg_right (cast_mono (h _)) (B.pos _)
theorem F_tot (p v) : b2 (fun x => b2 fun y => b2 fun z => F B p x y z v) = N v := by
  have h := full_shows B p none v 1 (fun _ _ _ => 1) (fun _ _ _ => by simp only [cmp3, Ring.intCast_one]; grind)
  simp only [b2]; simp only [Phi] at h; grind
def full (w : P B) (p : Pair) (q : Ax) : Law R Full where
  avg f := b2 fun n => b2 fun m => b2 fun a => b2 fun x => b2 fun y => b2 fun z => ((f ⟨x, y, z, a, n, m⟩ : Int) : R) * F B p x y z (B.S (i3 p) q a (w.1 n m))
  one := by
    simp only [Ring.intCast_one, Semiring.one_mul, F_tot]; refine Eq.trans ?_ w.2
    exact b2_congr fun _ => b2_congr fun _ => B.totS ..
  add f g := by simp only [Ring.intCast_add, Semiring.right_distrib, b2_add]
  mono f g h := b2_mono fun _ => b2_mono fun _ => b2_mono fun _ => b2_mono fun _ => b2_mono fun _ => b2_mono fun _ => OrderedRing.mul_le_mul_of_nonneg_right (cast_mono (h _)) (B.pos _)
/-- reading ZZ of a pair: both parts of the old note are joined, the new answer is the note -/
def rd (k : Bool) (w : P B) : P B := match k with
  | false => ⟨fun n m => G B .p12 .Z n (w.1 true m + w.1 false m), by
      refine Eq.trans ?_ w.2; refine b2_both ?_; simp only [← b2_add]; exact b2_congr fun m => by rw [g_tot, B.nAdd]⟩
  | true => ⟨fun n m => G B .p23 .Z m (w.1 n true + w.1 n false), by
      refine Eq.trans ?_ w.2; exact b2_congr fun n => b2_both (by rw [g_tot, B.nAdd])⟩
theorem qTot (v) : N (B.Q v) = N v := by
  rw [← B.totS .one .Z (B.Q v), B.quarter, B.quarter]; simpa [back, flip] using B.totS .one .Z v
def tn (b : Body) (w : P B) : P B := match b with
  | .one => ⟨fun n m => B.Q (w.1 n m), by simp only [qTot]; exact w.2⟩
  | _ => w
/-- the world: `s` is the preparation to begin with. Only body 1 is ever turned. -/
def world (s : P B) : World R := { Prep := P B, start := s, turn := tn B, read := rd B, single := single B, full := full B }

variable (s : P B)
theorem single_def (w : (world B s).Prep) (q f) : ((world B s).single w q).avg f
    = b2 fun n => b2 fun m => b2 fun a3 => b2 fun a1 => b2 fun a2 => ((f ⟨a1, a2, a3, n, m⟩ : Int) : R) * one3 B q a1 a2 a3 (w.1 n m) := rfl
theorem full_def (w : (world B s).Prep) (p q f) : ((world B s).full w p q).avg f
    = b2 fun n => b2 fun m => b2 fun a => b2 fun x => b2 fun y => b2 fun z => ((f ⟨x, y, z, a, n, m⟩ : Int) : R) * F B p x y z (B.S (i3 p) q a (w.1 n m)) := rfl
def kap (t i j a n m : Bool) : R := ((use t a * (use i n * use j m) : Int) : R)
theorem full_avg (w : (world B s).Prep) (p q c t i j) : ((world B s).full w p q).avg (fun x => x.prod c t i j)
    = b2 fun n => b2 fun m => b2 fun a => kap (R := R) t i j a n m * Phi B p c (B.S (i3 p) q a (w.1 n m)) := by
  rw [full_def]
  refine b2_congr fun n => b2_congr fun m => b2_congr fun a => ?_
  have h := full_shows B p c (B.S (i3 p) q a (w.1 n m)) (kap t i j a n m) (fun x y z => (((⟨x, y, z, a, n, m⟩ : Full).prod c t i j : Int) : R))
    (fun x y z => by rcases c with _ | _ | _ | _ <;> simp only [Full.prod, Full.cmp, cmp3, kap, Ring.intCast_mul, Ring.intCast_one] <;> grind)
  rw [← h]; simp only [b2]; grind
theorem single_avg (w : (world B s).Prep) (p A q t i j) : ((world B s).single w (ask p A q)).avg (fun x => x.prod p true t i j)
    = b2 fun n => b2 fun m => b2 fun a => kap (R := R) t i j a n m * Phi B p (some A) (B.S (i3 p) q a (w.1 n m)) := by
  rw [single_def]
  refine b2_congr fun n => b2_congr fun m => ?_
  have c23 := B.ss .two .three (by decide); have c12 := B.ss .one .two (by decide); have c13 := B.ss .one .three (by decide)
  rcases p with _ | _ | _
  · simp only [b2, ask, one3, Phi, E, two, i1, i2, i3, Singles.prod, Singles.pair, Singles.rest, kap, Ring.intCast_mul, ite_true, sg, Ring.intCast_one, Ring.intCast_neg_one]; grind
  · simp only [b2, ask, one3, Phi, E, two, i1, i2, i3, Singles.prod, Singles.pair, Singles.rest, kap, Ring.intCast_mul, ite_true, sg, Ring.intCast_one, Ring.intCast_neg_one, c23]; grind
  · simp only [b2, ask, one3, Phi, E, two, i1, i2, i3, Singles.prod, Singles.pair, Singles.rest, kap, Ring.intCast_mul, ite_true, sg, Ring.intCast_one, Ring.intCast_neg_one, c12, c13]; grind

theorem near_of_eq {a b : R} (h : a = b) : Near a b 0 := by subst h; exact ⟨by grind, by grind⟩
theorem w_sumRule : SumRule (world B s) 0 := fun w p A q t i j => near_of_eq <| (full_avg B s w p q (some A) t i j).trans (single_avg B s w p A q t i j).symm
theorem w_silent : Silent (world B s) 0 := fun w p c q q' i j => near_of_eq <| by
  refine (full_avg B s w p q c false i j).trans (Eq.trans ?_ (full_avg B s w p q' c false i j).symm)
  refine b2_congr fun n => b2_congr fun m => ?_
  have e (a) : kap (R := R) false i j a n m = kap false i j true n m := rfl
  simp only [b2, e]; rw [← Semiring.left_distrib, ← Semiring.left_distrib, phi_third, phi_third]
theorem gentle_step (p c q a u v) : Phi B p c (B.S (i3 p) q a (G B p .Z true (u + v))) + Phi B p c (B.S (i3 p) q a (G B p .Z false (u + v)))
    = Phi B p c (B.S (i3 p) q a u) + Phi B p c (B.S (i3 p) q a v) := by rw [sg3, sg3, phi_gentle, B.sAdd, phi_add]
theorem w_gentlePair : GentlePair (world B s) 0 := fun w k c q t j => near_of_eq <| by
  refine (full_avg B s (rd B k w) (of k) q c t _ _).trans (Eq.trans ?_ (full_avg B s w (of k) q c t _ _).symm)
  cases k
  · change b2 (R := R) _ = b2 (R := R) _
    refine b2_both ?_; simp only [← b2_add]
    refine b2_congr fun m => b2_congr fun a => ?_
    have h := gentle_step B .p12 c q a (w.1 true m) (w.1 false m)
    simp only [rd, of, kap, use]; simp; grind
  · change b2 (R := R) _ = b2 (R := R) _
    refine b2_congr fun n => b2_both ?_; simp only [← b2_add]
    refine b2_congr fun a => ?_
    have h := gentle_step B .p23 c q a (w.1 n true) (w.1 n false)
    simp only [rd, of, kap, use]; simp; grind
/-- Z answers of the read pair beside one answer of the third body, count by count -/
theorem overlap_step (p q a b c u v) : two B p .Z a b (B.S (i3 p) q c (G B p .Z true (u + v))) + two B p .Z a b (B.S (i3 p) q c (G B p .Z false (u + v)))
    = two B p .Z a b (B.S (i3 p) q c u) + two B p .Z a b (B.S (i3 p) q c v) := by
  rw [sg3, sg3, both, both, B.sAdd]; simp only [two, B.sAdd, B.nAdd]; cases a <;> cases b <;> simp <;> grind
theorem w_gentleOverlap : GentleOverlap (world B s) 0 := fun w k q t1 t2 t3 j => near_of_eq <| by
  cases k
  · rw [single_def, single_def]
    refine b2_both ?_; simp only [← b2_add]
    refine b2_congr fun m => b2_congr fun a3 => b2_congr fun a1 => b2_congr fun a2 => ?_
    have h := overlap_step B .p12 q a1 a2 a3 (w.1 true m) (w.1 false m)
    simp only [two, i1, i2, i3] at h
    simp only [world, rd, of, ask, one3, Singles.all, use]; simp; grind
  · rw [single_def, single_def]
    refine b2_congr fun n => b2_both ?_; simp only [← b2_add]
    refine b2_congr fun a3 => b2_congr fun a1 => b2_congr fun a2 => ?_
    have h := overlap_step B .p23 q a2 a3 a1 (w.1 n true) (w.1 n false)
    simp only [two, i1, i2, i3, B.ss .three .one (by decide), B.ss .two .one (by decide)] at h
    simp only [world, rd, of, ask, one3, Singles.all, use]; simp; grind
theorem repeat_step (p q c u v) : Phi B p (some .Z) (B.S (i3 p) q true (G B p .Z c (u + v))) + Phi B p (some .Z) (B.S (i3 p) q false (G B p .Z c (u + v)))
    = (if c then -1 else 1) * N (G B p .Z c (u + v)) := by rw [phi_third]; exact g_sorted ..
theorem sure1 {Ω : Type} {L : Law R Ω} {f : Ω → Int} (e : L.avg f = 1) : Sure L f 0 := by unfold Sure; rw [e]; grind
theorem twice (x : R) : -1 * -1 * x = x := by grind
theorem twice1 (x : R) : 1 * 1 * x = x := by grind
theorem w_repeatable : Repeatable (world B s) 0 := fun w k q => by
  have pm : PM fun x : Full => sg (if k then x.m else x.n) * sg x.zz := fun x => by cases x; rename_i a b c d e f; revert k a b c d e f; decide
  have e : ((world B s).full (rd B k w) (of k) q).avg (fun x => sg (if k then x.m else x.n) * sg x.zz) = 1 := by
    have h := full_avg B s (rd B k w) (of k) q (some .Z) false (!k) k
    have c : (fun x : Full => x.prod (some .Z) false (!k) k) = fun x => sg (if k then x.m else x.n) * sg x.zz := by
      funext x; cases k <;> simp [Full.prod, Full.cmp, use] <;> grind
    rw [c] at h; refine h.trans (Eq.trans ?_ (rd B k w).2)
    cases k
    · change b2 (R := R) _ = b2 (R := R) _
      refine b2_congr fun n => b2_congr fun m => ?_
      have h := repeat_step B .p12 q n (w.1 true m) (w.1 false m)
      have k1 (a) : kap (R := R) false true false a n m = if n then -1 else 1 := by cases n <;> simp [kap, use, sg, Ring.intCast_one, Ring.intCast_neg_one]
      simp only [rd, of, b2, Bool.not_false, k1]; rw [← Semiring.left_distrib, h, ← Semiring.mul_assoc]; cases n <;> simp <;> first | exact twice1 _ | exact twice _
    · change b2 (R := R) _ = b2 (R := R) _
      refine b2_congr fun n => b2_congr fun m => ?_
      have h := repeat_step B .p23 q m (w.1 n true) (w.1 n false)
      have k1 (a) : kap (R := R) false false true a n m = if m then -1 else 1 := by cases m <;> simp [kap, use, sg, Ring.intCast_one, Ring.intCast_neg_one]
      simp only [rd, of, b2, Bool.not_true, k1]; rw [← Semiring.left_distrib, h, ← Semiring.mul_assoc]; cases m <;> simp <;> first | exact twice1 _ | exact twice _
  exact sure1 e
theorem turn_step (q : Ax × Ax × Ax) (t1 t2 t3 i j n m a3 : Bool) (v : V) :
    (b2 fun a1 => b2 fun a2 => (((⟨a1, a2, a3, n, m⟩ : Singles).all t1 t2 t3 i j : Int) : R) * one3 B q a1 a2 a3 (B.Q v))
    = b2 fun a1 => b2 fun a2 => ((sign .one q t1 t2 t3 * (⟨a1, a2, a3, n, m⟩ : Singles).all t1 t2 t3 i j : Int) : R) * one3 B (old .one q) a1 a2 a3 v := by
  have h (a1 a2) : one3 B q a1 a2 a3 (B.Q v) = one3 B (old .one q) (a1 ^^ flip q.1) a2 a3 v := by
    unfold one3; rw [B.sq _ (by decide), B.sq _ (by decide), B.quarter]; rfl
  simp only [h]
  generalize one3 B (old .one q) = g
  obtain ⟨A, q2, q3⟩ := q
  cases A <;> cases t1 <;> simp only [b2, sign, back, flip, Singles.all, use, sg, Ring.intCast_mul, Ring.intCast_neg, Ring.intCast_one, Bool.xor_false, Bool.xor_true, Bool.not_true, Bool.not_false, ite_true, Bool.false_eq_true, ite_false] <;> grind
theorem w_turn : Turn (world B s) .one 0 := fun w q t1 t2 t3 i j => near_of_eq <| by
  refine (single_def B s _ q _).trans (Eq.trans ?_ (single_def B s w (old .one q) _).symm)
  exact b2_congr fun n => b2_congr fun m => b2_congr fun a3 => turn_step B q t1 t2 t3 i j n m a3 (w.1 n m)

/-- **The chain.** Three bodies and helpers whose separate acts show no order, whose contacts obey the two-faced law for X, Y and Z, and whose body 1 has a quarter turn.
Begin with X sure on all three bodies. If every full comparison of a pair shows a constant product, the three signs multiply to −1. The other rules of `triangle_odd` are theorems here, not assumptions. -/
theorem bench_odd {σ : Pair → Int} (pm : ∀ p, σ p = 1 ∨ σ p = -1) (start : ∀ b n m, N (B.S b .X true (s.1 n m)) = 0)
    (product : ∀ p v x y z, σ p * (sg x * (sg y * sg z)) = -1 → F B p x y z v = 0) : σ .p12 * σ .p13 * σ .p23 = -1 := by
  have z (b : Body) (A a v) (h : N v = 0) : N (B.S b A a v) = 0 := by
    have t := B.totS b A v; have p := B.pos (B.S b A true v); have q := B.pos (B.S b A false v); cases a <;> grind
  refine triangle_odd (W := world B s) pm ?_ (w_sumRule B s) (w_silent B s) ?_ (w_gentlePair B s) (w_gentleOverlap B s) (w_repeatable B s) (w_turn B s)
  · intro b
    have e : ((world B s).single s (.X, .X, .X)).avg (fun x => sg (x.ans b)) = 1 := by
      refine ((single_def B s s _ _).trans ?_).trans ((world B s).single s (.X, .X, .X)).one
      refine Eq.trans ?_ (single_def B s s _ _).symm
      refine b2_congr fun n => b2_congr fun m => b2_congr fun a3 => b2_congr fun a1 => b2_congr fun a2 => ?_
      have k := start b n m
      cases b
      · cases a1
        · rfl
        · have k' : one3 B (.X, .X, .X) true a2 a3 (s.1 n m) = 0 := by
            simp only [one3, B.ss .one .two (by decide), B.ss .one .three (by decide)]; exact z _ _ _ _ (z _ _ _ _ k)
          simp only [k']; grind
      · cases a2
        · rfl
        · have k' : one3 B (.X, .X, .X) a1 true a3 (s.1 n m) = 0 := by
            simp only [one3, B.ss .two .three (by decide)]; exact z _ _ _ _ (z _ _ _ _ k)
          simp only [k']; grind
      · cases a3
        · rfl
        · have k' : one3 B (.X, .X, .X) a1 a2 true (s.1 n m) = 0 := z _ _ _ _ (z _ _ _ _ k)
          simp only [k']; grind
    exact sure1 e
  · intro w p q
    have e : ((world B s).full w p q).avg (fun x => σ p * (sg x.xx * (sg x.yy * sg x.zz))) = 1 := by
      refine Eq.trans ?_ ((world B s).full w p q).one
      rw [full_def, full_def]
      refine b2_congr fun n => b2_congr fun m => b2_congr fun a => b2_congr fun x => b2_congr fun y => b2_congr fun z => ?_
      have h : σ p * (sg x * (sg y * sg z)) = 1 ∨ σ p * (sg x * (sg y * sg z)) = -1 := by
        rcases pm p with h | h <;> rw [h] <;> cases x <;> cases y <;> cases z <;> decide
      rcases h with h | h
      · show ((σ p * (sg x * (sg y * sg z)) : Int) : R) * _ = ((1 : Int) : R) * _; rw [h]
      · simp only [product _ _ _ _ _ h]; grind
    exact sure1 e
#print axioms bench_odd
end Chain
