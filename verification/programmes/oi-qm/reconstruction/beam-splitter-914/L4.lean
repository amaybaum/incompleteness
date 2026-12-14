import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# A physical exchange of leads after two sign edges

Columns are 00, 10, 01, 11 at the raw edge cut. Each index selects a
wiring and a hardware counter. Both phases use the same service rows.
The test assumes no extra constraints coupling the two phase tables.
-/

noncomputable section
namespace SignLeads

set_option autoImplicit false

structure Four where
  blank : ℝ
  plus : ℝ
  minus : ℝ
  both : ℝ

def mass (x : Four) := x.blank + x.plus + x.minus + x.both
def sign (x : Four) := x.plus - x.minus
def service (q x : Four) :=
  q.blank * x.blank + q.plus * x.plus + q.minus * x.minus + q.both * x.both
def crossed (q : Four) : Four := ⟨q.blank, q.minus, q.plus, q.both⟩

/-- This reduction needs the same service after permuting the two inputs. -/
theorem exchange (q x : Four) :
    service q x - service (crossed q) x = (q.plus - q.minus) * sign x := by
  unfold service crossed sign
  ring

def shift (x d : Four) (t : ℝ) : Four :=
  ⟨x.blank + t * d.blank, x.plus + t * d.plus,
   x.minus + t * d.minus, x.both + t * d.both⟩

def allowed (x : Four) :=
  0 ≤ x.blank ∧ 0 ≤ x.plus ∧ 0 ≤ x.minus ∧ 0 ≤ x.both

def inward (x d : Four) :=
  (x.blank = 0 → 0 ≤ d.blank) ∧ (x.plus = 0 → 0 ≤ d.plus) ∧
  (x.minus = 0 → 0 ≤ d.minus) ∧ (x.both = 0 → 0 ≤ d.both)

variable {I : Type}

structure Fits (Q : I → Four) (b : I → ℝ) (x : Four) : Prop where
  nonneg : allowed x
  total : mass x = 1
  reads : ∀ i, service (Q i) x = b i

structure Silent (Q : I → Four) (x d : Four) : Prop where
  boundary : inward x d
  total : mass d = 0
  reads : ∀ i, service (Q i) d = 0

private theorem room {a z : ℝ} (ha : 0 ≤ a) (hz : a = 0 → 0 ≤ z) :
    ∃ u : ℝ, 0 < u ∧ ∀ t, 0 < t → t ≤ u → 0 ≤ a + t * z := by
  by_cases h : 0 ≤ z
  · exact ⟨1, one_pos, fun _ ht _ => add_nonneg ha (mul_nonneg ht.le h)⟩
  have pa : 0 < a := lt_of_le_of_ne ha (fun e => h (hz e.symm))
  have nz : 0 < -z := neg_pos.mpr (lt_of_not_ge h)
  refine ⟨a / -z, div_pos pa nz, ?_⟩
  intro t _ tu
  linarith only [(le_div_iff₀ nz).mp tu]

private theorem step {x d : Four} (h : allowed x) (hd : inward x d) :
    ∃ t : ℝ, 0 < t ∧ allowed (shift x d t) := by
  obtain ⟨n, p, m, b⟩ := h
  obtain ⟨dn, dp, dm, db⟩ := hd
  obtain ⟨u, pu, ru⟩ := room n dn
  obtain ⟨v, pv, rv⟩ := room p dp
  obtain ⟨w, pw, rw'⟩ := room m dm
  obtain ⟨z, pz, rz⟩ := room b db
  let t := min (min u v) (min w z)
  have pt : 0 < t := lt_min (lt_min pu pv) (lt_min pw pz)
  have l : t ≤ min u v := min_le_left _ _
  have r : t ≤ min w z := min_le_right _ _
  exact ⟨t, pt, ru t pt (l.trans (min_le_left _ _)), rv t pt (l.trans (min_le_right _ _)),
    rw' t pt (r.trans (min_le_left _ _)), rz t pt (r.trans (min_le_right _ _))⟩

private theorem linear (q x d : Four) (t : ℝ) :
    service q (shift x d t) = service q x + t * service q d ∧
    mass (shift x d t) = mass x + t * mass d ∧
    sign (shift x d t) = sign x + t * sign d := by
  simp only [service, shift, mass, sign]
  exact ⟨by ring, by ring, by ring⟩

variable {Q : I → Four} {b c : I → ℝ} {x y : Four}

/-- A test from any one feasible table. A zero cell can acquire mass. -/
theorem onePhase (hx : Fits Q b x) :
    (∀ z, Fits Q b z → sign z = sign x) ↔ (∀ d, Silent Q x d → sign d = 0) := by
  constructor
  · intro fixed d hd
    obtain ⟨t, ht, ok⟩ := step hx.nonneg hd.boundary
    have hs : Fits Q b (shift x d t) := by
      refine ⟨ok, ?_, ?_⟩
      · rw [(linear x x d t).2.1, hx.total, hd.total, mul_zero, add_zero]
      · intro i
        rw [(linear (Q i) x d t).1, hx.reads, hd.reads, mul_zero, add_zero]
    have h := fixed _ hs
    rw [(linear x x d t).2.2] at h
    exact (mul_eq_zero.mp (show t * sign d = 0 by linarith only [h])).resolve_left ht.ne'
  · intro test z hz
    have hd : Silent Q x (shift z x (-1)) := by
      constructor
      · obtain ⟨n, p, m, b'⟩ := hz.nonneg
        simp only [inward, shift]
        exact ⟨fun e => by rw [e, mul_zero, add_zero]; exact n,
          fun e => by rw [e, mul_zero, add_zero]; exact p,
          fun e => by rw [e, mul_zero, add_zero]; exact m,
          fun e => by rw [e, mul_zero, add_zero]; exact b'⟩
      · rw [(linear z z x (-1)).2.1, hz.total, hx.total]
        ring
      · intro i
        rw [(linear (Q i) z x (-1)).1, hz.reads, hx.reads]
        ring
    have h := test _ hd
    rw [(linear z z x (-1)).2.2] at h
    linarith only [h]

/-- The phase change is fixed exactly when no admissible invisible direction
at either phase changes the singleton difference. -/
theorem identifies (hx : Fits Q b x) (hy : Fits Q c y) :
    (∀ u v, Fits Q b u → Fits Q c v → sign v - sign u = sign y - sign x) ↔
    (∀ d, Silent Q x d → sign d = 0) ∧ (∀ d, Silent Q y d → sign d = 0) := by
  rw [← onePhase hx, ← onePhase hy]
  constructor
  · intro h
    exact ⟨fun u hu => by linarith only [h u y hu hy],
      fun v hv => by linarith only [h x v hx hv]⟩
  · rintro ⟨h, k⟩ u v hu hv
    rw [h u hu, k v hv]

#print axioms exchange
#print axioms room
#print axioms step
#print axioms linear
#print axioms onePhase
#print axioms identifies

end SignLeads
end
