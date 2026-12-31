import Veil
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false
open Finset
/-! ## The small world of sealed halves -/
namespace World
open Veil
/-- station: `r q g` = half still sealed, setting q, open now if g; `d q o` = opened with setting q, outcome o -/
inductive St | r (q g : Bool) | d (q o : Bool)
deriving DecidableEq, Fintype
abbrev C := St × St
/-- contents (first digit, second digit) of the halves that are still sealed (before any opening both halves hold the same two digits) -/
abbrev H := Bool × Bool
/-- the law, one tick: opening shows the digit that the setting asks for and destroys the seal and both digits;
over the link it turns the second digit of the sealed partner, if the own setting is 1. No limit on the distance. -/
def F : C × H → C × H
  | ((.r p true, .r q true), (x, y)) => ((.d p (if p then y else x), .d q (if q then xor y p else x)), (false, false))
  | ((.r p true, .r q false), (x, y)) => ((.d p (if p then y else x), .r q false), (x, xor y p))
  | ((.r p false, .r q true), (x, y)) => ((.r p false, .d q (if q then y else x)), (x, xor y q))
  | ((.r p true, .d q o), (x, y)) => ((.d p (if p then y else x), .d q o), (false, false))
  | ((.d p o, .r q true), (x, y)) => ((.d p o, .d q (if q then y else x)), (false, false))
  | w => w
/-- the veil: before opening one fair digit, twice; after one opening known to whoever knows setting and outcome there -/
def w : C → H → ℕ
  | (.r _ _, .r _ _), (x, y) => if x = y then 1 else 0
  | (.d p o, .r _ _), (x, y) => if x = o ∧ y = xor o p then 2 else 0
  | (.r _ _, .d q o), (x, y) => if x = o ∧ y = xor o q then 2 else 0
  | (.d _ _, .d _ _), (x, y) => if x = false ∧ y = false then 2 else 0
noncomputable def u (c : C) (h : H) : ℝ := (w c h : ℝ) / 2

theorem total : ∀ c, ∑ h, w c h = 2 := by decide +kernel
theorem check : ∀ c c' h', 2 * (∑ h, if F (c, h) = (c', h') then w c h else 0) = (∑ h, if (F (c, h)).1 = c' then w c h else 0) * w c' h' := by
  decide +kernel
theorem u1 (c : C) : ∑ h, u c h = 1 := by
  unfold u; rw [← sum_div, ← Nat.cast_sum, total]; norm_num
theorem veil : IsVeil u F := by
  intro c c' h'
  have q := congrArg (Nat.cast (R := ℝ)) (check c c' h')
  push_cast at q
  have e1 : (∑ h, if F (c, h) = (c', h') then u c h else 0) = (∑ h, if F (c, h) = (c', h') then (w c h : ℝ) else 0) / 2 := by
    rw [sum_div]; exact sum_congr rfl fun h _ => by split_ifs <;> simp [u]
  have e2 : K u F c c' = (∑ h, if (F (c, h)).1 = c' then (w c h : ℝ) else 0) / 2 := by
    unfold K; rw [sum_div]; exact sum_congr rfl fun h _ => by split_ifs <;> simp [u]
  rw [e1, e2]; unfold u; linarith

/-- **The global split can't be the readers' split.** Given the far *outcome* (which the readers don't have), the own outcome is
no longer a coin toss: the condition `Alike` with everything visible in `c` fails, as it must when S > 2. -/
theorem not_alike : ¬ Alike u (fun c : C => c.1) F F := by
  intro h
  have t := h.2.2 (.r false true, .d false false) (.r false true, .d false true) rfl (.d false false)
  have e : ∀ c x, (∑ c' : C, if c'.1 = x then K u F c c' else 0) = ((∑ c' : C, if c'.1 = x then (∑ h, if (F (c, h)).1 = c' then w c h else 0) else 0 : ℕ) : ℝ) / 2 := by
    intro c x; push_cast; rw [sum_div]
    refine sum_congr rfl fun c' _ => ?_
    split_ifs
    · unfold K; rw [sum_div]; exact sum_congr rfl fun h _ => by split_ifs <;> simp [u]
    · simp
  rw [e, e] at t
  have l : (∑ c' : C, if c'.1 = .d false false then (∑ h, if (F ((.r false true, .d false false), h)).1 = c' then w (.r false true, .d false false) h else 0) else 0) = 2 := by decide +kernel
  have r : (∑ c' : C, if c'.1 = .d false false then (∑ h, if (F ((.r false true, .d false true), h)).1 = c' then w (.r false true, .d false true) h else 0) else 0) = 0 := by decide +kernel
  rw [l, r] at t; norm_num at t

/-! The readers' split: the far station shows only its setting, go-digit and seal; its outcome counts as hidden for the readers. -/
inductive Far | r (q g : Bool) | d (q : Bool)
deriving DecidableEq, Fintype
/-- `o` = far outcome (false while the far half is sealed) -/
abbrev HR := (Bool × Bool) × Bool
def far : Far → Bool → St
  | .r q g, _ => .r q g
  | .d q, o => .d q o
def hide : St → Far × Bool
  | .r q g => (.r q g, false)
  | .d q o => (.d q, o)
/-- the same law, readers at station 1 / at station 2 -/
def F1 (z : (St × Far) × HR) : (St × Far) × HR :=
  let n := F ((z.1.1, far z.1.2 z.2.2), z.2.1); ((n.1.1, (hide n.1.2).1), (n.2, (hide n.1.2).2))
def F2 (z : (St × Far) × HR) : (St × Far) × HR :=
  let n := F ((far z.1.2 z.2.2, z.1.1), z.2.1); ((n.1.2, (hide n.1.1).1), (n.2, (hide n.1.1).2))
def wR : St × Far → HR → ℕ
  | (.r _ _, .r _ _), ((x, y), o) => if x = y ∧ o = false then 1 else 0
  | (.d p a, .r _ _), ((x, y), o) => if x = a ∧ y = xor a p ∧ o = false then 2 else 0
  | (.r _ _, .d q), ((x, y), o) => if x = o ∧ y = xor o q then 1 else 0
  | (.d p a, .d q), ((x, y), o) => if x = false ∧ y = false ∧ o = xor a (p && q) then 2 else 0
noncomputable def uR (c : St × Far) (h : HR) : ℝ := (wR c h : ℝ) / 2
def k : St → St → ℕ
  | .r q true, x => if x = .d q false ∨ x = .d q true then 1 else 0
  | s, x => if x = s then 2 else 0
theorem same1 : ∀ c h, 0 < wR c h → (let n := F1 (c, h); ((n.1.1, far n.1.2 n.2.2), n.2.1)) = F ((c.1, far c.2 h.2), h.1) := by decide +kernel
theorem same2 : ∀ c h, 0 < wR c h → (let n := F2 (c, h); ((far n.1.2 n.2.2, n.1.1), n.2.1)) = F ((far c.2 h.2, c.1), h.1) := by decide +kernel
theorem totalR : ∀ c, ∑ h, wR c h = 2 := by decide +kernel
theorem check1 : ∀ c c' h', 2 * (∑ h, if F1 (c, h) = (c', h') then wR c h else 0) = (∑ h, if (F1 (c, h)).1 = c' then wR c h else 0) * wR c' h' := by
  decide +kernel
theorem check2 : ∀ c c' h', 2 * (∑ h, if F2 (c, h) = (c', h') then wR c h else 0) = (∑ h, if (F2 (c, h)).1 = c' then wR c h else 0) * wR c' h' := by
  decide +kernel
theorem one1 : ∀ c x, (∑ c', if c'.1 = x then (∑ h, if (F1 (c, h)).1 = c' then wR c h else 0) else 0) = k c.1 x := by decide +kernel
theorem one2 : ∀ c x, (∑ c', if c'.1 = x then (∑ h, if (F2 (c, h)).1 = c' then wR c h else 0) else 0) = k c.1 x := by decide +kernel
theorem uR1 (c : St × Far) : ∑ h, uR c h = 1 := by
  unfold uR; rw [← sum_div, ← Nat.cast_sum, totalR]; norm_num

theorem alike_of (f : (St × Far) × HR → (St × Far) × HR)
    (ch : ∀ c c' h', 2 * (∑ h, if f (c, h) = (c', h') then wR c h else 0) = (∑ h, if (f (c, h)).1 = c' then wR c h else 0) * wR c' h')
    (on : ∀ c x, (∑ c', if c'.1 = x then (∑ h, if (f (c, h)).1 = c' then wR c h else 0) else 0) = k c.1 x) :
    Alike uR (fun c : St × Far => c.1) f f := by
  have e2 : ∀ c c', K uR f c c' = (∑ h, if (f (c, h)).1 = c' then (wR c h : ℝ) else 0) / 2 := by
    intro c c'; unfold K; rw [sum_div]; exact sum_congr rfl fun h _ => by split_ifs <;> simp [uR]
  have v : IsVeil uR f := by
    intro c c' h'
    have q := congrArg (Nat.cast (R := ℝ)) (ch c c' h')
    push_cast at q
    have e1 : (∑ h, if f (c, h) = (c', h') then uR c h else 0) = (∑ h, if f (c, h) = (c', h') then (wR c h : ℝ) else 0) / 2 := by
      rw [sum_div]; exact sum_congr rfl fun h _ => by split_ifs <;> simp [uR]
    rw [e1, e2]; unfold uR; linarith
  refine ⟨v, v, fun c1 c2 e x => ?_⟩
  have t : ∀ c, (∑ c', if c'.1 = x then K uR f c c' else 0) = (k c.1 x : ℝ) / 2 := by
    intro c; rw [← on c x]; push_cast; rw [sum_div]
    exact sum_congr rfl fun c' _ => by split_ifs <;> simp [e2]
  rw [t, t]; simp only at e; rw [e]
theorem alike1 : Alike uR (fun c : St × Far => c.1) F1 F1 := alike_of F1 check1 one1
theorem alike2 : Alike uR (fun c : St × Far => c.1) F2 F2 := alike_of F2 check2 one2

/-- S = 4: outcomes always satisfy "differ exactly if both settings are 1", whoever opens first or together -/
theorem together : ∀ p q h, 0 < w (.r p true, .r q true) h → ∃ o o', (F ((.r p true, .r q true), h)).1 = (.d p o, .d q o') ∧ xor o o' = (p && q) := by decide +kernel
theorem first_one : ∀ p q h, 0 < w (.r p true, .r q false) h → ∃ o o', (F (((F ((.r p true, .r q false), h)).1.1, .r q true), (F ((.r p true, .r q false), h)).2)).1
    = (.d p o, .d q o') ∧ xor o o' = (p && q) := by decide +kernel
theorem first_two : ∀ p q h, 0 < w (.r p false, .r q true) h → ∃ o o', (F ((.r p true, (F ((.r p false, .r q true), h)).1.2), (F ((.r p false, .r q true), h)).2)).1
    = (.d p o, .d q o') ∧ xor o o' = (p && q) := by decide +kernel

/-! ## Everybody else against one station: the readers hold the other half, a whole second pair and any visible machine `E` -/
theorem alike_all {X Y : Type*} [Fintype X] [Fintype Y] [DecidableEq X] [DecidableEq Y] {v : X → Y → ℝ} {f : X × Y → X × Y} (h : IsVeil v f) :
    Alike v (fun c : X => c) f f := ⟨h, h, fun c1 c2 e x => by simp only at e; rw [e]⟩
theorem machine_veil {E : Type*} [Fintype E] [DecidableEq E] (m : E → E) :
    IsVeil (C := E) (H := Unit) (fun _ _ => 1) (fun z => (m z.1, z.2)) := by
  intro c c' h'; simp [K]

variable {E : Type*} [Fintype E] [DecidableEq E]
/-- visible world: (own station, far station), (second pair, machine) -/
abbrev Big (E : Type*) := (St × Far) × (C × E)
abbrev BigH := HR × (H × Unit)
noncomputable def U (c : Big E) (h : BigH) : ℝ := uR c.1 h.1 * (u c.2.1 h.2.1 * 1)
def law (first : Bool) (m : E → E) : Big E × BigH → Big E × BigH :=
  side (if first then F1 else F2) (side F (fun z : E × Unit => (m z.1, z.2)))
/-- all the readers hold: everything visible but the far station -/
def rd (c : Big E) : St × (C × E) := (c.1.1, c.2)
theorem alike_big (first : Bool) (m : E → E) : Alike (U (E := E)) rd (law first m) (law first m) := by
  have a := alike_side (alike_all veil) (alike_all (machine_veil m))
  cases first
  · exact alike_side alike2 a
  · exact alike_side alike1 a
theorem U1 (c : Big E) : ∑ h, U c h = 1 := by
  have a := uR1 c.1; have b := u1 c.2.1
  have e : ∀ h : BigH, U c h = uR c.1 h.1 * u c.2.1 h.2.1 := fun h => by simp [U]
  calc ∑ h, U c h = ∑ h : HR × (H × Unit), uR c.1 h.1 * u c.2.1 h.2.1 := sum_congr rfl fun h _ => e h
    _ = ∑ x, ∑ z : H × Unit, uR c.1 x * u c.2.1 z.1 := Fintype.sum_prod_type _
    _ = ∑ x, uR c.1 x * ∑ y, u c.2.1 y := by
      refine sum_congr rfl fun x _ => ?_
      rw [mul_sum, Fintype.sum_prod_type]; simp
    _ = 1 := by simp_rw [b, mul_one]; exact a

/-- visible acts: settings and go-digits of sealed halves may be changed by any rule; seals, outcomes shown and settings used stay -/
def keepS : St → St → Prop | .r _ _, .r _ _ => True | .d p o, .d p' o' => p = p' ∧ o = o' | _, _ => False
def keepF : Far → Far → Prop | .r _ _, .r _ _ => True | .d p, .d p' => p = p' | _, _ => False
def Act (G : Big E → Big E) : Prop :=
  ∀ c, keepS c.1.1 (G c).1.1 ∧ keepF c.1.2 (G c).1.2 ∧ keepS c.2.1.1 (G c).2.1.1 ∧ keepS c.2.1.2 (G c).2.1.2
theorem uR_act (s s' : St) (t t' : Far) (a : keepS s s') (b : keepF t t') : uR (s', t') = uR (s, t) := by
  funext h
  cases s <;> cases s' <;> cases t <;> cases t' <;> simp only [keepS, keepF] at a b <;> (try exact a.elim) <;> (try exact b.elim) <;> simp_all [uR, wR]
theorem u_act (s s' t t' : St) (a : keepS s s') (b : keepS t t') : u (s', t') = u (s, t) := by
  funext h
  cases s <;> cases s' <;> cases t <;> cases t' <;> simp only [keepS] at a b <;> (try exact a.elim) <;> (try exact b.elim) <;> simp_all [u, w]
theorem U_act (G : Big E → Big E) (a : Act G) (c : Big E) : U (G c) = U c := by
  funext h
  obtain ⟨p, q, r, s⟩ := a c
  unfold U
  rw [show uR (G c).1 = uR c.1 from uR_act _ _ _ _ p q, show u (G c).2.1 = u c.2.1 from u_act _ _ _ _ r s]

/-- **One law, two pairs, S = 4 in both, and no station can send.** The far party holds one station of pair 1 (either one) and sets it at
every tick by any visible rule, in the second case by another rule. All others together hold the other station of pair 1, all of pair 2
and any machine E with any law m; they act by any rule on all they hold. Their complete joint history has the same chances. -/
theorem no_station_can_send (first : Bool) (m : E → E) (L : List ((Big E → Big E) × (Big E → Big E)))
    (ok : ∀ g ∈ L, Act g.1 ∧ Act g.2 ∧ ∀ c1 c2, rd c1 = rd c2 → rd (g.1 c1) = rd (g.2 c2))
    (c1 c2 : Big E) (e : rd c1 = rd c2) (vs : List (St × (C × E))) :
    (∑ h, U c1 h * if view rd (L.map fun g => fun z => law first m (g.1 z.1, z.2)) (c1, h) = vs then 1 else 0)
      = ∑ h, U c2 h * if view rd (L.map fun g => fun z => law first m (g.2 z.1, z.2)) (c2, h) = vs then 1 else 0 := by
  refine silent U1 rd _ _ ?_ c1 c2 e vs
  rw [List.forall₂_map_left_iff, List.forall₂_map_right_iff, List.forall₂_same]
  intro g hg
  obtain ⟨a, b, s⟩ := ok g hg
  exact alike_ctrl (alike_big first m) g.1 g.2 (U_act _ a) (U_act _ b) s
end World
#print axioms World.veil
#print axioms World.together
#print axioms World.first_one
#print axioms World.first_two
#print axioms World.no_station_can_send
#print axioms World.not_alike
#print axioms World.same1
#print axioms World.same2
