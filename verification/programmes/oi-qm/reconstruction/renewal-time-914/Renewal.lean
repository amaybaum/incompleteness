import Std

/-!
# What two launch edges cannot conceal

Use 32 units per phase turn and 16 units per folded rail. A center is
the fold of a possible phase advance, before knowing the selected edge.
The proof uses no probability law for the second phase. See LAW and
RESULT for the observation boundary and physical bridge.
-/

namespace Renewal
open Std Lean.Grind

variable {K : Type} [CommRing K] [LE K] [LT K] [LawfulOrderLT K]
    [IsLinearOrder K] [OrderedRing K]

/-- The periods of the clock. In the application these are 32 times
the integers. Stating the spacing separately also permits other units. -/
structure Clock (K : Type) [CommRing K] [LE K] where
  period : K → Prop
  zero : period 0
  sub : ∀ {x y}, period x → period y → period (x-y)
  spaced : ∀ {x y}, period x → period y → x = y ∨ x + 32 ≤ y ∨ y + 32 ≤ x

variable {L : Clock K}

def Fold (L : Clock K) (t y : K) : Prop :=
  0 ≤ y ∧ y ≤ 16 ∧ ∃ m, L.period m ∧ (t = m+y ∨ t = m-y)

/-- No wrap, negative direction or tie at a turning point can improve
the distance to a period beyond that of the chosen representative. -/
theorem nearest {t y k : K} (h : Fold L t y) (hk : L.period k) :
    y ≤ t-k ∨ y ≤ k-t := by
  obtain ⟨_, _, m, hm, side⟩ := h
  have sep := L.spaced hm hk
  grind

omit [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
theorem addPeriod {p q : K} (hp : L.period p) (hq : L.period q) :
    L.period (p+q) := by
  have := L.sub hp (L.sub L.zero hq)
  have e : p-(0-q) = p+q := by grind
  exact e ▸ this

/-- An observation near zero confines the next folded position about
the folded advance even if one response goes through a fold. -/
theorem band {s r t u adv y err E : K}
    (a : Fold L s r) (b : Fold L t u) (center : Fold L adv y)
    (align : L.period (t-s-adv-err)) (lo : -E ≤ err) (hi : err ≤ E) :
    u ≤ y + r + E ∧ y ≤ u + r + E := by
  obtain ⟨_, _, m, hm, ha⟩ := a
  obtain ⟨ulo, uhi, m', hm', hb⟩ := b
  obtain ⟨ylo, yhi, n, hn, hc⟩ := center
  have j := nearest (show Fold L t u from by exact ⟨ulo, uhi, m', hm', hb⟩)
    (addPeriod (addPeriod align hm) hn)
  have k := nearest (show Fold L adv y from by exact ⟨ylo, yhi, n, hn, hc⟩)
    (L.sub (L.sub hm' hm) align)
  grind

def Miss (i c : K) : Prop := c + 2 < i ∨ i + 1 + 2 < c

/-- The three candidate gaps are strictly more than four units apart.
At least one survives both bands. The physical rule may use *any*
clear adjacent pair, in particular the leftmost one. -/
theorem grid (c₀ c₁ : K) :
    (Miss 1 c₀ ∧ Miss 1 c₁) ∨ (Miss 7 c₀ ∧ Miss 7 c₁) ∨
    (Miss 13 c₀ ∧ Miss 13 c₁) := by
  unfold Miss
  grind

/-- An enabled attempt at a scaled target x. r is the earlier folded
position, E bounds the rotor error, η bounds the comparison offset.
The budget is precisely the enlarged half-width of the physical band. -/
def Sample (L : Clock K) (adv x : K) (hit : Prop) : Prop :=
  ∃ s r t u err E off η : K,
    Fold L s r ∧ Fold L t u ∧ L.period (t-s-adv-err) ∧
    -E ≤ err ∧ err ≤ E ∧ -η ≤ off ∧ off ≤ η ∧
    r + E + η ≤ 2 ∧ (hit ↔ u ≤ x + off)

/-- The two trials may have different bounded timing and sensing errors.
Even the sign of the first phase need not be shared. -/
theorem noChange {a c i : K} {p q : Prop} (center : Fold L a c)
    (clear : Miss i c) (left : Sample L a i p)
    (right : Sample L a (i+1) q) : p ↔ q := by
  obtain ⟨s,r,t,u,err,e,o,y,f,g,h,_,_,_,_,_,_⟩ := left
  obtain ⟨s',r',t',u',err',e',o',y',f',g',h',_,_,_,_,_,_⟩ := right
  have l := band (err := err) (E := e) f g center h (by assumption) (by assumption)
  have m := band (err := err') (E := e') f' g' center h' (by assumption) (by assumption)
  unfold Miss at clear
  grind

/-- On a common good row, either a required enable was absent or both
tests use the same release. No restriction on how often each is chosen. -/
def Coupled (L : Clock K) (a b i : K) (p q : Prop) : Prop :=
  (¬p ∧ ¬q) ∨
  (Sample L a i p ∧ Sample L a (i+1) q) ∨
  (Sample L b i p ∧ Sample L b (i+1) q)

theorem row {a b c₀ c₁ i : K} {p q : Prop}
    (fa : Fold L a c₀) (fb : Fold L b c₁)
    (m₀ : Miss i c₀) (m₁ : Miss i c₁)
    (h : Coupled L a b i p q) : p ↔ q := by
  rcases h with none | x | y
  · exact iff_of_false none.1 none.2
  · exact noChange fa m₀ x.1 x.2
  · exact noChange fb m₁ y.1 y.2

variable {Ω : Type}

/-- A graph of integration on just the functions in its domain.
No normalization or integration of arbitrary sets is presumed. -/
structure Weigh (Ω K : Type) [CommRing K] [LE K] where
  eval : (Ω → K) → K → Prop
  add : ∀ {f g x y}, eval f x → eval g y → eval (fun w => f w + g w) (x+y)
  mono : ∀ {f g x y}, eval f x → eval g y → (∀ w, f w ≤ g w) → x ≤ y

open Classical in
noncomputable def flag (p : Ω → Prop) (w : Ω) : K :=
  if p w then 1 else 0

/-- One-sided transport suffices. Reverse the order of the events for
the opposite direction. err is the exceptional mass, not a conditioning. -/
theorem transport (μ : Weigh Ω K) {p q bad : Ω → Prop} {x y err : K}
    (px : μ.eval (flag p) x) (qy : μ.eval (flag q) y)
    (debit : μ.eval (flag bad) err) (cover : ∀ w, ¬bad w → (p w ↔ q w)) :
    y ≤ x + err := by
  apply μ.mono qy (μ.add px debit)
  intro w
  have h := cover w
  unfold flag
  split <;> split <;> split <;> grind

/-- The endpoint mixture has signed slope g per 16 grid units. -/
def EndpointError (mix x base g e : K) : Prop :=
  16*(mix-base-e) ≤ x*g ∧ x*g ≤ 16*(mix-base+e)

def Gap (p q l r g d e : K) : Prop :=
  g ≤ 32*(p-l) + 16*d + 32*e ∨ g ≤ 32*(r-q) + 16*d + 32*e

theorem separation {p q l r i base g d e : K}
    (upper : q ≤ p+d) (ml : EndpointError l i base g e)
    (mr : EndpointError r (i+1) base g e) :
    Gap p q l r g d e := by
  unfold EndpointError at ml mr
  unfold Gap
  grind

/-- Raw probabilities of forward-gate records under the two source laws.
No division by the weight of an earlier indication, a routed branch
or the selected edge. Applies also to a grid chosen by a fixed rule. -/
theorem rawBound {a b c₀ c₁ i : K} {u v l r base g d e : K}
    (fa : Fold L a c₀) (fb : Fold L b c₁) (m₀ : Miss i c₀) (m₁ : Miss i c₁)
    (μ : Weigh Ω K) {p q bad : Ω → Prop}
    (pu : μ.eval (flag p) u) (qv : μ.eval (flag q) v) (debit : μ.eval (flag bad) d)
    (wire : ∀ w, ¬bad w → Coupled L a b i (p w) (q w))
    (ml : EndpointError l i base g e) (mr : EndpointError r (i+1) base g e) :
    Gap u v l r g d e := by
  have cover := fun w hw => row fa fb m₀ m₁ (wire w hw)
  exact separation (transport μ pu qv debit cover) ml mr

/-- A fixed program for all the probes. Only the hypotheses of the
chosen test need to hold. The correct pre-count quantifier is an
index from the centers *before* providing the probability data. -/
theorem twoEdges {a b c₀ c₁ : K} (fa : Fold L a c₀) (fb : Fold L b c₁) :
    ∃ i : K, (i = 1 ∨ i = 7 ∨ i = 13) ∧ Miss i c₀ ∧ Miss i c₁ ∧
      ∀ (Ω : Type) (μ : Weigh Ω K) (p q bad : Ω → Prop) (u v l r base g d e : K),
      μ.eval (flag p) u → μ.eval (flag q) v → μ.eval (flag bad) d →
      (∀ w, ¬bad w → Coupled L a b i (p w) (q w)) →
      EndpointError l i base g e → EndpointError r (i+1) base g e →
      Gap u v l r g d e := by
  have h : ∃ i : K, (i = 1 ∨ i = 7 ∨ i = 13) ∧ Miss i c₀ ∧ Miss i c₁ := by
    rcases grid c₀ c₁ with x | y | z
    · exact ⟨1, .inl rfl, x⟩
    · exact ⟨7, .inr (.inl rfl), y⟩
    · exact ⟨13, .inr (.inr rfl), z⟩
  obtain ⟨i, j, m₀, m₁⟩ := h
  refine ⟨i, j, m₀, m₁, ?_⟩
  intro Ω μ p q bad u v l r base g d e pu qv debit wire ml mr
  exact rawBound fa fb m₀ m₁ μ pu qv debit wire ml mr

/-- A segment at 5/16 is the first available one on the integer pair.
Only two brackets for the common rate are needed. Centers are given
by 32 times the distance to 91 and 92 turns respectively. -/
theorem integerPair {w : K} (lower : 141421 < 100000*w)
    (upper : 100000*w < 141422)
    (p : L.period 2912) (q : L.period 2944) :
    let l := 2912-2048*w
    let r := 2944-2080*w
    Fold L (2048*w) l ∧ Fold L (2080*w) r ∧
    Miss 5 l ∧ Miss 5 r ∧ (∀ i, 1 ≤ i → i ≤ 4 → ¬Miss i r) := by
  dsimp only
  refine ⟨⟨?_, ?_, 2912, p, .inr ?_⟩, ⟨?_, ?_, 2944, q, .inr ?_⟩, ?_, ?_, ?_⟩
  all_goals grind [Miss]

/-- The alternate releases leave the very first segment clear.
The extra bounds locate the two centers on opposite sides of the
half-rail timing flag, even after adding the full two-unit band. -/
theorem quarterPair {w : K} (lower : 141421 < 100000*w)
    (upper : 100000*w < 141422)
    (p : L.period 2912) (q : L.period 2944) :
    let l := 2912-2056*w
    let r := 2944-2072*w
    Fold L (2056*w) l ∧ Fold L (2072*w) r ∧
    Miss 1 l ∧ Miss 1 r ∧ 4 < l ∧ l < 6 ∧ 11 < r ∧ r < 14 := by
  dsimp only
  refine ⟨⟨?_, ?_, 2912, p, .inr ?_⟩, ⟨?_, ?_, 2944, q, .inr ?_⟩, ?_, ?_, ?_⟩
  all_goals grind [Miss]

/-- Exact arithmetic for the stated service floor and exception limits.
The comparison is on raw event masses. -/
theorem margin {u v l r g d e : K} (service : 1 ≤ 100*g)
    (faults : 25000*d ≤ 1) (endpoint : 25000*e ≤ 1)
    (h : Gap u v l r g d e) :
    101 ≤ 400000*(u-l) ∨ 101 ≤ 400000*(r-v) := by
  unfold Gap at h
  grind

end Renewal

#print axioms Renewal.nearest
#print axioms Renewal.addPeriod
#print axioms Renewal.band
#print axioms Renewal.grid
#print axioms Renewal.noChange
#print axioms Renewal.row
#print axioms Renewal.transport
#print axioms Renewal.separation
#print axioms Renewal.rawBound
#print axioms Renewal.twoEdges

#print axioms Renewal.integerPair
#print axioms Renewal.quarterPair
#print axioms Renewal.margin
