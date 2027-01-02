import Std

/- Worlds encode whole runs, possibly including future choices.
   E is a retained record, X the target, Z an added transcript. -/
namespace Observer

variable {W R V T U : Type} (e : W → R) (x : W → V) (z : W → T)

/-- All old (record, target) pairs still occur on the preparation. -/
def Covers (p : W → Prop) : Prop :=
  ∀ b, ∃ c, p c ∧ e c = e b ∧ x c = x b

/-- On preparation p, appending z does not exclude any possible x. -/
def Preserves (p : W → Prop) : Prop :=
  ∀ a b, p a → p b → e a = e b →
    ∃ c, p c ∧ e c = e a ∧ z c = z a ∧ x c = x b

/-- Keep everything outside b's (record, target) class, and just b inside. -/
def Pin (b : W) (w : W) : Prop :=
  e w = e b → x w = x b → w = b

def Rigid : Prop :=
  ∀ a b, e a = e b → x a ≠ x b → z a = z b

theorem pinCovers (b : W) : Covers e x (Pin e x b) := by
  intro w
  by_cases h : e w = e b ∧ x w = x b
  · exact ⟨b, fun _ _ => rfl, h.1.symm, h.2.symm⟩
  · exact ⟨w, fun he hx => False.elim (h ⟨he, hx⟩), rfl, rfl⟩

theorem pinRigid (h : ∀ b, Preserves e x z (Pin e x b)) :
    Rigid e x z := by
  intro a b he hx
  obtain ⟨c, hc, hce, hcz, hcx⟩ :=
    h b a b (fun _ h' => False.elim (hx h')) (fun _ _ => rfl) he
  exact hcz.symm.trans (congrArg z (hc (hce.trans he) hcx))

theorem rigidSuffices (h : Rigid e x z) (p : W → Prop) :
    Preserves e x z p := by
  intro a b ha hb he
  by_cases hx : x a = x b
  · exact ⟨a, ha, rfl, rfl, hx⟩
  · exact ⟨b, hb, he.symm, (h a b he hx).symm, rfl⟩

theorem robustness :
    (∀ p, Covers e x p → Preserves e x z p) ↔
    (∀ b, Preserves e x z (Pin e x b)) := by
  constructor
  · exact fun h b => h _ (pinCovers e x b)
  · exact fun h p _ => rigidSuffices e x z (pinRigid e x z h) p

/-- On ambiguous record classes the transcript must be constant. -/
theorem constantOnAmbiguous (h : Rigid e x z) (a b d : W)
    (hab : e a = e b) (had : e a = e d) (hxd : x a ≠ x d) :
    z a = z b := by
  by_cases hx : x a = x b
  · have hbd := h b d (hab.symm.trans had) (fun k => hxd (hx.trans k))
    exact (h a d had hxd).trans hbd.symm
  · exact h a b hab hx

/-- A fixed preparation allows sequential guarantees when the earlier record is retained. -/
theorem sequential (u : W → U) (p : W → Prop) :
    Preserves e x (fun w => (z w, u w)) p ↔
    Preserves e x z p ∧ Preserves (fun w => (e w, z w)) x u p := by
  constructor
  · intro h
    constructor
    · intro a b ha hb he
      obtain ⟨c, hc, ce, cz, cx⟩ := h a b ha hb he
      exact ⟨c, hc, ce, congrArg Prod.fst cz, cx⟩
    · intro a b ha hb he
      obtain ⟨c, hc, ce, cz, cx⟩ := h a b ha hb (congrArg Prod.fst he)
      exact ⟨c, hc, Prod.ext ce (congrArg Prod.fst cz), congrArg Prod.snd cz, cx⟩
  · rintro ⟨hz, hu⟩ a b ha hb he
    obtain ⟨c, hc, ce, cz, cx⟩ := hz a b ha hb he
    obtain ⟨d, hd, de, du, dx⟩ := hu a c ha hc (Prod.ext ce.symm cz.symm)
    exact ⟨d, hd, congrArg Prod.fst de, Prod.ext (congrArg Prod.snd de) du, dx.trans cx⟩

#print axioms robustness
#print axioms pinRigid
#print axioms rigidSuffices
#print axioms constantOnAmbiguous
#print axioms sequential
end Observer

namespace Observer
/-- If the transcript and a hidden device label identify the target, preserving
    all target possibilities needs at least as many labels as possible targets.
    The type I can index any distinct target list on the old record. -/
theorem labelBudget {W R V T S I : Type} (e : W → R) (x : W → V) (z : W → T)
    (p : W → Prop) (s : W → S) (a : W) (ha : p a)
    (h : Preserves e x z p) (b : I → W) (hp : ∀ i, p (b i))
    (he : ∀ i, e a = e (b i)) (hx : Function.Injective (fun i => x (b i)))
    (sep : ∀ c d, p c → p d → e c = e d → z c = z d → s c = s d → x c = x d) :
    ∃ f : I → S, Function.Injective f := by
  have existsRun := fun i => h a (b i) ha (hp i) (he i)
  let c := fun i => Classical.choose (existsRun i)
  have spec : ∀ i, p (c i) ∧ e (c i) = e a ∧ z (c i) = z a ∧ x (c i) = x (b i) :=
    fun i => Classical.choose_spec (existsRun i)
  refine ⟨fun i => s (c i), ?_⟩
  intro i j hij
  obtain ⟨pi, ei, zi, xi⟩ := spec i
  obtain ⟨pj, ej, zj, xj⟩ := spec j
  have q := sep (c i) (c j) pi pj (ei.trans ej.symm) (zi.trans zj.symm) hij
  exact hx (xi.symm.trans (q.trans xj))

#print axioms labelBudget
end Observer
