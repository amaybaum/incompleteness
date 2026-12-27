/-! X: three finite statements. Core only. -/

/-- Link. sg = entropy per unit area, K = 8 pi G/c^2, k = surface gravity (positive whole numbers here).
Given the area count along an energy step (b*dE = sg*dA), the slope b has the wanted value
(b*k = K*sg) exactly if the step obeys the first law (k*dA = K*dE). -/
theorem slope_iff_first_law (b dE dA sg K k : Int) (hsg : sg ≠ 0) (hE : dE ≠ 0)
    (count : b * dE = sg * dA) : b * k = K * sg ↔ k * dA = K * dE := by
  have key : sg * (k * dA) = (b * k) * dE := by
    calc sg * (k * dA) = k * (sg * dA) := by ac_rfl
      _ = k * (b * dE) := by rw [count]
      _ = (b * k) * dE := by ac_rfl
  constructor
  · intro h
    apply Int.eq_of_mul_eq_mul_left hsg
    rw [key, h]; ac_rfl
  · intro h
    apply Int.eq_of_mul_eq_mul_right hE
    rw [← key, h]; ac_rfl

/-- One constant C for a family (k R*dA R = C*dE R, C unknown) is the same as b*k = C*sg for all R:
universality needs the first law up to its constant, no lapse. -/
theorem universal_iff (b dE dA k : Nat → Int) (sg C : Int) (hsg : sg ≠ 0) (hE : ∀ R, dE R ≠ 0)
    (count : ∀ R, b R * dE R = sg * dA R) :
    (∀ R, b R * k R = C * sg) ↔ (∀ R, k R * dA R = C * dE R) :=
  ⟨fun h R => (slope_iff_first_law _ _ _ _ _ _ hsg (hE R) (count R)).mp (h R),
   fun h R => (slope_iff_first_law _ _ _ _ _ _ hsg (hE R) (count R)).mpr (h R)⟩

theorem sublen {α : Type} [DecidableEq α] : ∀ (S T : List α), S.Nodup → (∀ x ∈ S, x ∈ T) → S.length ≤ T.length := by
  intro S
  induction S with
  | nil => intro T _ _; simp
  | cons a S ih =>
    intro T hn h
    have hn' := List.nodup_cons.mp hn
    have ha := h a (by simp)
    have := ih (T.erase a) hn'.2 (by
      intro x hx
      have hne : x ≠ a := fun e => hn'.1 (e ▸ hx)
      exact (List.mem_erase_of_ne hne).mpr (h x (by simp [hx])))
    rw [List.length_erase_of_mem ha] at this
    have := List.length_pos_of_mem ha
    simp only [List.length_cons]; omega

theorem amgm (r c E : Nat) (h : 2 * (r + c) ≤ E) : 16 * (r * c) ≤ E * E := by
  have h1 : (2 * (r + c)) * (2 * (r + c)) ≤ E * E := Nat.mul_le_mul h h
  have h2 : 4 * (r * c) ≤ (r + c) * (r + c) := by
    rcases Nat.le_total r c with hh | hh <;>
    · obtain ⟨t, rfl⟩ := Nat.exists_eq_add_of_le hh
      simp only [Nat.mul_add, Nat.add_mul, Nat.mul_comm t]
      have := Nat.zero_le (t * t)
      omega
  have h3 : (2 * (r + c)) * (2 * (r + c)) = 4 * ((r + c) * (r + c)) := by
    rw [Nat.mul_mul_mul_comm]
  omega

/-- Droplet, upper half: a patch S lying in rows Rw and columns Cl, with at least two walls per
occupied row and column (2(#rows+#cols) ≤ E), has at most E^2/16 cells. -/
theorem patch_area (S : List (Nat × Nat)) (Rw Cl : List Nat) (E : Nat) (hn : S.Nodup)
    (h : ∀ p ∈ S, p.1 ∈ Rw ∧ p.2 ∈ Cl) (hE : 2 * (Rw.length + Cl.length) ≤ E) :
    16 * S.length ≤ E * E := by
  have h1 : S.length ≤ (Rw.flatMap (fun a => Cl.map (Prod.mk a))).length :=
    sublen S _ hn (fun p hp => List.mem_flatMap.mpr ⟨p.1, (h p hp).1, List.mem_map.mpr ⟨p.2, (h p hp).2, rfl⟩⟩)
  have h2 : (Rw.flatMap (fun a => Cl.map (Prod.mk a))).length = Rw.length * Cl.length := by
    simp [List.length_flatMap, List.map_const', List.sum_replicate_nat]
  rw [h2] at h1
  exact Nat.le_trans (Nat.mul_le_mul_left 16 h1) (amgm _ _ _ hE)

/-- Silence although the energy READS the interior: if every interior state d leaves the same number g
of boundary states at energy E, the interior is a pure factor. -/
theorem silent {B D : Type} (H : B → D → Nat) (Bs : List B) (E g : Nat) : ∀ Ds : List D,
    (∀ d ∈ Ds, Bs.countP (fun b => H b d == E) = g) →
    (Ds.map (fun d => Bs.countP (fun b => H b d == E))).sum = Ds.length * g := by
  intro Ds
  induction Ds with
  | nil => simp
  | cons d Ds ih =>
    intro h
    simp only [List.map_cons, List.sum_cons, List.length_cons]
    rw [h d (by simp), ih (fun x hx => h x (by simp [hx])), Nat.succ_mul, Nat.add_comm]

/-- Example: energy (b xor d) really depends on d, count doesn't. Control: energy b*d is not silent. -/
def cnt (H : Bool → Bool → Nat) (d : Bool) (E : Nat) := [false, true].countP (fun b => H b d == E)
theorem ex_silent : (∀ d, cnt (fun b d => (b ^^ d).toNat) d 1 = 1) ∧
    (true ^^ true).toNat ≠ (true ^^ false).toNat ∧
    cnt (fun b d => (b && d).toNat) true 1 ≠ cnt (fun b d => (b && d).toNat) false 1 := by decide

#print axioms slope_iff_first_law
#print axioms universal_iff
#print axioms patch_area
#print axioms silent
#print axioms ex_silent
