import Native
/- Reader check (R5): is the outstanding `Data` of Native.lean constructible for every Common? -/
namespace NativeAccess
open OIBridge.Cells OIBridge.Cells.World OIBridge.Cells.World.Exact
open Four Module
noncomputable section
variable {W : World} {Z : W.Labels} (H : Common W Z)

/-- response of a fixed contact, as a linear map of the input cell -/
def jl (c : Setting H) (ef : Question W × Question W) : W.V →ₗ[ℝ] ℝ :=
  W.val (W.joint ef.1 ef.2) ∘ₗ c.2.g.toLinearMap ∘ₗ (W.prod (s := W.cell) (t := W.cell)).flip c.2.r

theorem out_mem (c : Setting H) (s : Input W) : output H c s ∈ W.Ω _ :=
  (c.2.g_mem _).2 (W.prod_mem s.2 c.2.r_sharp.1)

theorem split_a (c : Setting H) : c.2.g (W.prod c.1.1 c.2.r) = W.prod c.1.1 (U c.2.g c.1.1 c.2.r) :=
  U_split c.2.g_mem H.unlinked c.1.2 (fun x hx h => H.X.yes_only c.1.2 _
    (W.condR_one_mem ((c.2.g_mem x).2 hx)) (by
      rw [c.2.keeps x hx]; exact (congrArg _ h).trans (H.X.yes c.1.2))) _

theorem split_b (c : Setting H) : c.2.g (W.prod (H.X.opp c.1.1) c.2.r) =
    W.prod (H.X.opp c.1.1) (U c.2.g (H.X.opp c.1.1) c.2.r) :=
  U_split c.2.g_mem H.unlinked (H.X.opp_sharp c.1.2) (fun x hx h => H.X.no_only c.1.2 _
    (W.condR_one_mem ((c.2.g_mem x).2 hx)) (by
      rw [c.2.keeps x hx]; exact (congrArg _ h).trans (H.X.no c.1.2))) _

theorem val_prod (e f : Question W) (x y : W.V) :
    W.val (W.joint e f) (W.prod x y) = W.val e x * W.val f y := by
  rw [W.val_joint, W.condR_prod, map_smul, smul_eq_mul, mul_comm]

theorem compl_val (e : Question W) {x : W.V} (hx : x ∈ W.K) : W.val (W.compl e) x = 1 - W.val e x := by
  rw [W.val_compl, LinearMap.sub_apply, W.Ω_unit hx]

theorem q1 (c : Setting H) : W.val c.2.f (U c.2.g c.1.1 c.2.r) = 1 := c.2.rec_yes
theorem q0 (c : Setting H) : W.val c.2.f (U c.2.g (H.X.opp c.1.1) c.2.r) = 0 := c.2.rec_no

theorem um (c : Setting H) : U c.2.g c.1.1 c.2.r ∈ W.K := U_mem c.2.g_mem c.1.2.1 c.2.r_sharp.1
theorem vm (c : Setting H) : U c.2.g (H.X.opp c.1.1) c.2.r ∈ W.K :=
  U_mem c.2.g_mem (H.X.opp_sharp c.1.2).1 c.2.r_sharp.1

include H in
/-- a reading with a certain yes somewhere and a certain no somewhere has each at one state only -/
theorem pin (f : Question W) {u v : W.V} (hu : u ∈ W.K) (hv : v ∈ W.K) (h1 : W.val f u = 1)
    (h0 : W.val f v = 0) {y : W.V} (hy : y ∈ W.K) :
    (W.val f y = 1 → y = u) ∧ (W.val f y = 0 → y = v) := by
  have pos : ∀ (r : Question W) {s : W.V}, s ∈ W.K → W.val r s = 1 → 0 < W.val r H.X.c := by
    intro r s hs h
    refine lt_of_le_of_ne (W.val_nonneg r (c_mem (X := H.X))) fun e => ?_
    have := eq_zero_of_c (X := H.X) (φ := W.val r) (fun x hx => W.val_nonneg r hx) e.symm hs
    linarith
  constructor
  · intro h
    refine zero_unique (X := H.X) (φ := W.val (W.compl f)) (fun x hx => W.val_nonneg _ hx)
      (pos _ hv (by rw [compl_val f hv, h0]; norm_num)) hy hu ?_ ?_
    · rw [compl_val f hy, h]; norm_num
    · rw [compl_val f hu, h1]; norm_num
  · intro h
    exact zero_unique (X := H.X) (φ := W.val f) (fun x hx => W.val_nonneg _ hx) (pos _ hu h1) hy hv h h0

include H in
theorem chordL (s : Input W) (a0 : W.V) (h0 : W.Sharp a0) : ∃ x y : Input W, ∃ w : ℝ, W.Sharp x.1 ∧ W.Sharp y.1 ∧
    ∀ φ : W.V →ₗ[ℝ] ℝ, φ s.1 = w * φ x.1 + (1 - w) * φ y.1 := by
  by_cases h : s.1 = H.X.c
  · refine ⟨⟨a0, h0.1⟩, ⟨H.X.opp a0, (H.X.opp_sharp h0).1⟩, 1/2, h0, H.X.opp_sharp h0, fun φ => ?_⟩
    simp only [h, Exact.opp, map_sub, map_smul, smul_eq_mul]; ring
  · have hne : s.1 - H.X.c ∈ W.V0 := by
      rw [LinearMap.mem_ker, map_sub, W.Ω_unit s.2, H.X.u_c, sub_self]
    obtain ⟨b, hb, t, -, -, e⟩ := H.X.B_ray ⟨s.1 - H.X.c, hne⟩
      (by change H.X.c + (s.1 - H.X.c) ∈ W.K; simpa using s.2) (by
        intro hh; exact h (sub_eq_zero.1 (congrArg Subtype.val hh)))
    have e' : s.1 = H.X.c + t • (b : W.V) := by
      have := congrArg Subtype.val e
      simp only [Submodule.coe_smul] at this
      rw [← this]; abel
    have hb' : W.Sharp (H.X.c + (b : W.V)) := hb
    refine ⟨⟨_, hb'.1⟩, ⟨_, (H.X.opp_sharp hb').1⟩, (1 + t)/2, hb', H.X.opp_sharp hb', fun φ => ?_⟩
    rw [e']
    simp only [map_add, map_sub, map_smul, smul_eq_mul]; ring

def er (c : Setting H) : W.V →ₗ[ℝ] ℝ :=
  jl H c (H.X.e c.1.1, W.compl c.2.f) + jl H c (W.compl (H.X.e c.1.1), c.2.f)

theorem jl_a (c : Setting H) (t : Question W × Question W) :
    jl H c t c.1.1 = W.val t.1 c.1.1 * W.val t.2 (U c.2.g c.1.1 c.2.r) := by
  change W.val _ (c.2.g (W.prod c.1.1 c.2.r)) = _
  rw [split_a, val_prod]
theorem jl_b (c : Setting H) (t : Question W × Question W) :
    jl H c t (H.X.opp c.1.1) = W.val t.1 (H.X.opp c.1.1) * W.val t.2 (U c.2.g (H.X.opp c.1.1) c.2.r) := by
  change W.val _ (c.2.g (W.prod (H.X.opp c.1.1) c.2.r)) = _
  rw [split_b, val_prod]
theorem er_a (c : Setting H) : er H c c.1.1 = 0 := by
  rw [er, LinearMap.add_apply, jl_a, jl_a, compl_val _ (um H c), compl_val _ c.1.2.1, q1, H.X.yes c.1.2]; ring
theorem er_b (c : Setting H) : er H c (H.X.opp c.1.1) = 0 := by
  have h : W.val (H.X.e c.1.1) (H.X.opp c.1.1) = 0 := H.X.no c.1.2
  rw [er, LinearMap.add_apply, jl_b, jl_b, compl_val _ (vm H c), compl_val _ (H.X.opp_sharp c.1.2).1, q0, h]; ring

def model : Model ℝ (Input W) (Question W) (Setting H) where
  sharp x := W.Sharp x.1
  read e s := W.val e s.1
  ask x := H.X.e x.1
  a c := ⟨c.1.1, c.1.2.1⟩
  b c := ⟨H.X.opp c.1.1, (H.X.opp_sharp c.1.2).1⟩
  u c := ⟨_, um H c⟩
  v c := ⟨_, vm H c⟩
  pointer c := c.2.f
  j c t s := jl H c t s.1
  err c s := er H c s.1
  bounds e s := ⟨W.val_nonneg e s.2, W.val_le_one e s.2⟩
  exposed c := c.1.2
  pOne c := H.X.yes c.1.2
  pZero c := H.X.no c.1.2
  qOne c := q1 H c
  qZero c := q0 H c
  pin1 c x y h1 h2 := ⟨Subtype.ext (H.X.yes_only c.1.2 _ x.2 h1),
    Subtype.ext ((pin H c.2.f (um H c) (vm H c) (q1 H c) (q0 H c) y.2).1 h2)⟩
  pin0 c x y h1 h2 := ⟨Subtype.ext (H.X.no_only c.1.2 _ x.2 h1),
    Subtype.ext ((pin H c.2.f (um H c) (vm H c) (q1 H c) (q0 H c) y.2).2 h2)⟩
  yes c t := jl_a H c t
  no c t := jl_b H c t
  good c s := add_nonneg (W.val_nonneg _ (out_mem H c s)) (W.val_nonneg _ (out_mem H c s))
  first c := er_a H c
  second c := er_b H c
  opposite c s := ⟨⟨H.X.opp s.1, opp_mem s.2⟩, by
    simp only [← map_add]; congr 1; simp only [Exact.opp]; abel⟩
  chord c s := by
    obtain ⟨x, y, w, hx, hy, h⟩ := chordL H s c.1.1 c.1.2
    exact ⟨x, y, w, hx, hy, h _, fun t => h _⟩

def test : ResponseHull.Test (model H) W.P where
  sep x := x ∈ sep W
  prod x y := W.prod x.1 y.1
  mix w x y := w • x + (1 - w) • y
  val t x := jointAt t x
  product t x y := val_prod t.1 t.2 x.1 y.1
  linear t w x y := by simp only [jointAt, map_add, map_smul, smul_eq_mul]
  available x y := subset_convexHull ℝ _ ⟨_, x.2, _, y.2, rfl⟩
  combine w x y h0 h1 hx hy := convex_convexHull ℝ _ hx hy h0 (by linarith) (by ring)
  least Q hp hm x hx := by
    refine convexHull_min (t := {x | Q x}) ?_ ?_ hx
    · rintro _ ⟨p, hp', q, hq, rfl⟩; exact hp ⟨p, hp'⟩ ⟨q, hq⟩
    · intro x hx y hy a b ha hb hab
      obtain rfl : b = 1 - a := by linarith
      exact hm a x y ha (by linarith) hx hy
  unit := W.one _
  certain x := by change W.val (W.one _) x.1 = 1; rw [W.val_one, W.Ω_unit x.2]
  flip := W.compl
  complement e x := compl_val e x.2
  retained c x := by
    change W.val (W.joint (H.X.e c.1.1) (W.one W.cell)) (c.2.g (W.prod x.1 c.2.r)) = W.val (H.X.e c.1.1) x.1
    rw [W.val_joint, c.2.keeps _ (W.prod_mem x.2 c.2.r_sharp.1), W.condR_prod, W.val_one,
      W.Ω_unit c.2.r_sharp.1, one_smul]
  errors c x := rfl

theorem shape (h : finrank ℝ W.V0 = 2) : ∃ u v, Plane (model H) u v := by
  let b := finBasisOfFinrankEq ℝ W.V0 h
  let u (i : Fin 2) (s : Input W) : ℝ := b.repr (H.X.dir s.1) i
  have key (φ : W.V →ₗ[ℝ] ℝ) : Span2 (u 0) (u 1) fun s : Input W => φ s.1 := by
    refine ⟨φ (b 0), φ (b 1), φ H.X.c, fun s => ?_⟩
    have e1 : s.1 = ((H.X.dir s.1 : W.V0) : W.V) + H.X.c := by
      rw [Exact.dir_coe, W.Ω_unit s.2, one_smul]; abel
    have e2 := congrArg Subtype.val (b.sum_repr (H.X.dir s.1))
    rw [Fin.sum_univ_two] at e2
    simp only [Submodule.coe_add, Submodule.coe_smul] at e2
    have e3 : φ s.1 = φ ((b.repr (H.X.dir s.1)) 0 • ((b 0 : W.V0) : W.V) + (b.repr (H.X.dir s.1)) 1 • ((b 1 : W.V0) : W.V) + H.X.c) := by
      rw [e2, ← e1]
    change φ s.1 = _
    rw [e3]; simp only [map_add, map_smul, smul_eq_mul, u]; ring
  exact ⟨u 0, u 1, fun e => key _, fun c t => key (jl H c t)⟩

/-- the outstanding argument, for every Common -/
def data : Data H where
  M := model H
  T := test H
  sharpEq _ := Iff.rfl
  readEq _ _ := rfl
  askEq _ := rfl
  pole _ := rfl
  jointEq _ _ _ := rfl
  hullEq _ := Iff.rfl
  valEq _ _ := rfl
  shape2 := shape H
end
end NativeAccess
