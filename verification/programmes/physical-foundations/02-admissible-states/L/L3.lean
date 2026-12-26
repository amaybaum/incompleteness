/-! L3. Charge as net outflow; energy floor (A6 / P7). -/
universe u
def tot {V : Type u} (B : List V) (f : V → Int) : Int := (B.map f).sum
@[simp] theorem tot_nil {V : Type u} (f : V → Int) : tot [] f = 0 := rfl
@[simp] theorem tot_cons {V : Type u} (a : V) (B : List V) (f : V → Int) : tot (a :: B) f = f a + tot B f := by simp [tot]
theorem tot_add {V : Type u} (B : List V) (f g : V → Int) : tot B (fun v => f v + g v) = tot B f + tot B g := by
  induction B with
  | nil => rfl
  | cons a t ih => simp only [tot_cons, ih]; omega
theorem tot_zero {V : Type u} (B : List V) : tot B (fun _ => 0) = 0 := by
  induction B with
  | nil => rfl
  | cons a t ih => simpa using ih
theorem tot_congr {V : Type u} (B : List V) (f g : V → Int) (h : ∀ v ∈ B, f v = g v) : tot B f = tot B g := by
  induction B with
  | nil => rfl
  | cons a t ih => rw [tot_cons, tot_cons, h a (by simp), ih (fun v hv => h v (by simp [hv]))]
theorem tot_le {V : Type u} (B : List V) (f g : V → Int) (h : ∀ v ∈ B, f v ≤ g v) : tot B f ≤ tot B g := by
  induction B with
  | nil => simp
  | cons a t ih =>
    have := h a (by simp); have := ih (fun v hv => h v (by simp [hv])); simp only [tot_cons]; omega
theorem tot_point {V : Type u} [DecidableEq V] (x : V) (k : Int) (B : List V) (nd : B.Nodup) :
    tot B (fun v => if x = v then k else 0) = if x ∈ B then k else 0 := by
  induction B with
  | nil => simp
  | cons a t ih =>
    have n := List.nodup_cons.mp nd
    rw [tot_cons, ih n.2]
    by_cases h : x = a
    · subst h; simp [n.1]
    · simp [h]

variable {V L : Type u} [DecidableEq V]
/-- net outflow at v of the link field h; D = a finite list of links (on an infinite net: any list holding all links touching the region) -/
def charge (src tgt : L → V) (h : L → Int) (D : List L) (v : V) : Int :=
  tot D (fun l => (if src l = v then h l else 0) - (if tgt l = v then h l else 0))
/-- outflow through the surface of B: links leaving B count +, links entering count -, inner links don't appear -/
def flux (src tgt : L → V) (h : L → Int) (D : List L) (B : List V) : Int :=
  tot D (fun l => if src l ∈ B ∧ tgt l ∉ B then h l else if src l ∉ B ∧ tgt l ∈ B then - h l else 0)

theorem charge_eq_flux (src tgt : L → V) (h : L → Int) (D : List L) (B : List V) (nd : B.Nodup) :
    tot B (charge src tgt h D) = flux src tgt h D B := by
  induction D with
  | nil => exact tot_zero B
  | cons l D ih =>
    have e : tot B (charge src tgt h (l :: D)) =
        tot B (fun v => ((if src l = v then h l else 0) + (if tgt l = v then - h l else 0)) + charge src tgt h D v) :=
      tot_congr _ _ _ (fun v _ => by simp only [charge, tot_cons]; split <;> split <;> omega)
    rw [e, tot_add, tot_add, tot_point _ _ _ nd, tot_point _ _ _ nd, ih]
    simp only [flux, tot_cons]
    by_cases a : src l ∈ B <;> by_cases b : tgt l ∈ B <;> simp [a, b] <;> omega

/-- energy floor: |outflow| ≤ energy inside, in every state, for any cellwise energy ≥ |charge| -/
theorem energy_floor (src tgt : L → V) (h : L → Int) (D : List L) (B : List V) (nd : B.Nodup) (e : V → Int)
    (dom : ∀ v ∈ B, ((charge src tgt h D v).natAbs : Int) ≤ e v) :
    ((flux src tgt h D B).natAbs : Int) ≤ tot B e := by
  rw [← charge_eq_flux src tgt h D B nd]
  have a := tot_le B (charge src tgt h D) e (fun v hv => by have := dom v hv; omega)
  have b := tot_le B (fun v => charge src tgt h D v + charge src tgt h D v) (fun v => charge src tgt h D v + e v)
    (fun v hv => by have := dom v hv; omega)
  have c := tot_le B (fun _ => 0) (fun v => charge src tgt h D v + e v) (fun v hv => by have := dom v hv; omega)
  rw [tot_zero, tot_add] at c
  omega

/-- the swap step of law P: E_link gains q(tgt) - q(src). The charges at the two ends are exchanged, no other place changes. -/
theorem hop_swaps (src tgt : L → V) (h : L → Int) [DecidableEq L] (D : List L) (nd : D.Nodup) (k : L) (hk : k ∈ D)
    (ne : src k ≠ tgt k) :
    let q := charge src tgt h D
    let h' : L → Int := fun l => h l + (if k = l then q (tgt k) - q (src k) else 0)
    charge src tgt h' D (src k) = q (tgt k) ∧ charge src tgt h' D (tgt k) = q (src k) ∧
      ∀ v, v ≠ src k → v ≠ tgt k → charge src tgt h' D v = q v := by
  intro q h'
  have gen : ∀ v, charge src tgt h' D v = q v +
      ((if src k = v then q (tgt k) - q (src k) else 0) - (if tgt k = v then q (tgt k) - q (src k) else 0)) := by
    intro v
    have p := tot_point k ((if src k = v then q (tgt k) - q (src k) else 0) - (if tgt k = v then q (tgt k) - q (src k) else 0)) D nd
    rw [if_pos hk] at p
    rw [← p]
    show _ = tot D _ + _
    rw [← tot_add]
    apply tot_congr
    intro l _
    simp only [h']
    by_cases hl : k = l
    · subst hl; simp only [if_true]; split <;> split <;> omega
    · simp only [hl, if_false]; split <;> split <;> omega
  refine ⟨?_, ?_, fun v a b => ?_⟩
  · rw [gen]; simp [Ne.symm ne]; omega
  · rw [gen]; simp [ne]; omega
  · rw [gen]; simp [Ne.symm a, Ne.symm b]
/-- closed net: every link has both ends in B; then the total charge is 0, in every state -/
theorem closed_neutral (src tgt : L → V) (h : L → Int) (D : List L) (B : List V) (nd : B.Nodup)
    (closed : ∀ l ∈ D, src l ∈ B ∧ tgt l ∈ B) : tot B (charge src tgt h D) = 0 := by
  rw [charge_eq_flux src tgt h D B nd, flux, tot_congr D _ (fun _ => 0) (fun l hl => by simp [closed l hl]), tot_zero]
/-- hence no law whatever can reach 'outflow = q' on a closed net while the content total Σq is not 0 -/
theorem charged_never_restored (src tgt : L → V) (h : L → Int) (D : List L) (B : List V) (nd : B.Nodup)
    (closed : ∀ l ∈ D, src l ∈ B ∧ tgt l ∈ B) (q : V → Int) (net : tot B q ≠ 0) :
    ¬ ∀ v ∈ B, charge src tgt h D v = q v := fun e => net (by rw [← tot_congr B _ q e]; exact closed_neutral src tgt h D B nd closed)
#print axioms charged_never_restored
#print axioms charge_eq_flux
#print axioms energy_floor
#print axioms hop_swaps
