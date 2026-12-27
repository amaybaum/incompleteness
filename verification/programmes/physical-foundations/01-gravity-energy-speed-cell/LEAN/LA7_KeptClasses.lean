/-
LA7_KeptClasses. Three steps that A1's report uses and A1.lean leaves to the text.
 law1_forever    control law 1: constraint at two successive ticks => constraint at EVERY later tick (A1.lean has one step).
                 A moves by 1 along x, B by 2 along y; j = number of contacts AA -> BB, any integers, may depend on K.
 fronts          the growth rule of the flat fronts (A1 F3, step 1): the corner relations are kept by every tick.
 not_entered     a one-to-one law that maps a FINITE class into itself never brings an outside state into it. Only the class must
                 be finite, not the world. (A1.lean assumes a finite order instead.)
 infinite_class  nearest failure: an infinite class can be entered (n -> n+1, class n >= 1)
 many_to_one     nearest failure: a law that isn't one-to-one can enter a finite class
 fluctuation     a quantity bounded by B in every state of a finite ensemble has mean square <= B^2; so a mean square of at least
                 v per cell on V cells needs v*V <= B^2
 no_hot_medium   with V = 8 R^3 and B = 180 K R (A1 F7, d = 3): v*R <= 4050 K^2
 no_density      same bound, no background subtracted (critic C1): at least e0 per cell on 8 R^3 cells needs e0*R^2 <= 22.5 K
Does NOT say: that the registers of law 1 stay bounded, that law 1 is one-to-one (both in A1/PROOFS.md P2), or that the bound
180 K R holds (taken from A1 P7 as an input). No statement that a class of this kind occurs in nature.
-/
namespace LA7
theorem law1_forever (K Ap Am Bp Bm j : Nat → Int → Int → Int)
    (mAp : ∀ t x y, Ap (t+1) x y = Ap t (x-1) y - j t (x-1) y) (mAm : ∀ t x y, Am (t+1) x y = Am t (x+1) y - j t (x+1) y)
    (mBp : ∀ t x y, Bp (t+1) x y = Bp t x (y-2) + j t x (y-2)) (mBm : ∀ t x y, Bm (t+1) x y = Bm t x (y+2) + j t x (y+2))
    (step : ∀ t x y, K (t+2) x y = K (t+1) (x+1) y + K (t+1) (x-1) y - K t x y - (Bp (t+1) x y + Bm (t+1) x y + j (t+1) x y))
    (h : ∀ t, t < 2 → ∀ x y, K t (x+1) y + K t (x-1) y - K t x (y+2) - K t x (y-2) = Ap t x y + Am t x y + Bp t x y + Bm t x y) :
    ∀ t x y, K t (x+1) y + K t (x-1) y - K t x (y+2) - K t x (y-2) = Ap t x y + Am t x y + Bp t x y + Bm t x y := by
  have go : ∀ t, (∀ x y, K t (x+1) y + K t (x-1) y - K t x (y+2) - K t x (y-2) = Ap t x y + Am t x y + Bp t x y + Bm t x y) ∧
      (∀ x y, K (t+1) (x+1) y + K (t+1) (x-1) y - K (t+1) x (y+2) - K (t+1) x (y-2)
        = Ap (t+1) x y + Am (t+1) x y + Bp (t+1) x y + Bm (t+1) x y) := by
    intro t; induction t with
    | zero => exact ⟨h 0 (by omega), h 1 (by omega)⟩
    | succ t ih =>
      refine ⟨ih.2, fun x y => ?_⟩
      have a := ih.2 (x+1) y; have b := ih.2 (x-1) y
      have c := ih.1 x y
      have p1 := mAp t (x+1) y; have p2 := mAm t (x-1) y; have p3 := mBp t x (y+2); have p4 := mBm t x (y-2)
      rw [step, step, step, step, mAp (t+1), mAm (t+1), mBp (t+1), mBm (t+1)]
      simp only [Int.add_sub_cancel, Int.sub_add_cancel, show ∀ z : Int, z - 2 + 2 = z by omega, show ∀ z : Int, z + 2 - 2 = z by omega] at *
      omega
  exact fun t => (go t).1
/-- shifts: `sh a b u` is u moved by (a,b) -/
def sh (a b : Int) (u : Int → Int → Int) : Int → Int → Int := fun x y => u (x-a) (y-b)
theorem fronts (f1 f2 g1 g2 v1 v2 : Int) (A B C Q V W W' : Int → Int → Int)
    (hA : ∀ x y, A x y - sh g1 g2 A x y = W x y - C x y) (hB : ∀ x y, B x y - sh f1 f2 B x y = W' x y - C x y)
    (hQ : ∀ x y, Q x y - sh f1 f2 Q x y - sh g1 g2 Q x y + sh (f1+g1) (f2+g2) Q x y = V x y - W x y - W' x y + C x y) :
    let C2 := sh (v1+f1+g1) (v2+f2+g2) C
    let A2 := sh (v1+f1) (v2+f2) fun x y => A x y + C x y
    let B2 := sh (v1+g1) (v2+g2) fun x y => B x y + C x y
    let Q2 := sh v1 v2 fun x y => Q x y + A x y + B x y + C x y
    let W2 := sh (v1+f1) (v2+f2) W
    let W2' := sh (v1+g1) (v2+g2) W'
    (∀ x y, A2 x y - sh g1 g2 A2 x y = W2 x y - C2 x y) ∧ (∀ x y, B2 x y - sh f1 f2 B2 x y = W2' x y - C2 x y) ∧
    (∀ x y, Q2 x y - sh f1 f2 Q2 x y - sh g1 g2 Q2 x y + sh (f1+g1) (f2+g2) Q2 x y = sh v1 v2 V x y - W2 x y - W2' x y + C2 x y) := by
  simp only [sh] at *
  refine ⟨fun x y => ?_, fun x y => ?_, fun x y => ?_⟩
  · have := hA (x-(v1+f1)) (y-(v2+f2))
    rw [show x-g1-(v1+f1) = x-(v1+f1)-g1 by omega, show y-g2-(v2+f2) = y-(v2+f2)-g2 by omega,
      show x-(v1+f1+g1) = x-(v1+f1)-g1 by omega, show y-(v2+f2+g2) = y-(v2+f2)-g2 by omega]; omega
  · have := hB (x-(v1+g1)) (y-(v2+g2))
    rw [show x-f1-(v1+g1) = x-(v1+g1)-f1 by omega, show y-f2-(v2+g2) = y-(v2+g2)-f2 by omega,
      show x-(v1+f1+g1) = x-(v1+g1)-f1 by omega, show y-(v2+f2+g2) = y-(v2+g2)-f2 by omega]; omega
  · have q := hQ (x-v1) (y-v2)
    have a := hA (x-v1) (y-v2); have a' := hA (x-v1-f1) (y-v2-f2)
    have b := hB (x-v1) (y-v2); have b' := hB (x-v1-g1) (y-v2-g2)
    simp only [show x-f1-v1 = x-v1-f1 by omega, show y-f2-v2 = y-v2-f2 by omega, show x-g1-v1 = x-v1-g1 by omega,
      show y-g2-v2 = y-v2-g2 by omega, show x-(f1+g1)-v1 = x-v1-f1-g1 by omega, show y-(f2+g2)-v2 = y-v2-f2-g2 by omega,
      show x-(v1+f1) = x-v1-f1 by omega, show y-(v2+f2) = y-v2-f2 by omega, show x-(v1+g1) = x-v1-g1 by omega,
      show y-(v2+g2) = y-v2-g2 by omega, show x-(v1+f1+g1) = x-v1-f1-g1 by omega, show y-(v2+f2+g2) = y-v2-f2-g2 by omega,
      show x-v1-(f1+g1) = x-v1-f1-g1 by omega, show y-v2-(f2+g2) = y-v2-f2-g2 by omega,
      show x-v1-g1-f1 = x-v1-f1-g1 by omega, show y-v2-g2-f2 = y-v2-f2-g2 by omega] at *
    omega
/-- a single front started by one contact (C = V = W = W' = one marker, A = B = Q = 0) obeys the hypotheses -/
theorem fronts_start (f1 f2 g1 g2 : Int) (m : Int → Int → Int) : let O : Int → Int → Int := fun _ _ => 0
    (∀ x y, O x y - sh g1 g2 O x y = m x y - m x y) ∧
    (∀ x y, O x y - sh f1 f2 O x y - sh g1 g2 O x y + sh (f1+g1) (f2+g2) O x y = m x y - m x y - m x y + m x y) := by
  simp only [sh]; exact ⟨fun _ _ => by omega, fun _ _ => by omega⟩
theorem len_le {α : Type} [DecidableEq α] : ∀ {l m : List α}, l.Nodup → (∀ a ∈ l, a ∈ m) → l.length ≤ m.length
  | [], _, _, _ => by simp
  | a :: l, m, hl, h => by
    have ⟨ha, hl'⟩ := List.nodup_cons.1 hl
    have hm : a ∈ m := h a (by simp)
    have := len_le (m := m.erase a) hl' fun b hb =>
      (List.mem_erase_of_ne (fun e => ha (by rw [← e]; exact hb))).2 (h b (by simp [hb]))
    rw [List.length_erase_of_mem hm] at this
    have := List.length_pos_of_mem hm
    simp only [List.length_cons]; omega
theorem not_entered {α : Type} [DecidableEq α] (f : α → α) (hf : ∀ x y, f x = f y → x = y) (C : List α) (hC : C.Nodup)
    (kept : ∀ x ∈ C, f x ∈ C) (x : α) (h : f x ∈ C) : x ∈ C := by
  refine Decidable.byContradiction fun hx => ?_
  have n : ((x :: C).map f).Nodup :=
    List.Pairwise.map f (fun s t (n : s ≠ t) e => n (hf s t e)) (List.nodup_cons.2 ⟨hx, hC⟩)
  have := len_le n (m := C) fun a ha => by
    rcases List.mem_map.1 ha with ⟨b, hb, rfl⟩
    rcases List.mem_cons.1 hb with rfl | hb
    · exact h
    · exact kept b hb
  simp at this; omega
theorem infinite_class : ∃ (f : Nat → Nat) (C : Nat → Prop), (∀ x y, f x = f y → x = y) ∧ (∀ x, C x → C (f x)) ∧ ¬ C 0 ∧ C (f 0) :=
  ⟨fun n => n+1, fun n => 1 ≤ n, fun x y h => Nat.succ.inj h, fun x _ => Nat.succ_le_succ (Nat.zero_le x), by decide, by decide⟩
theorem many_to_one : ∃ (f : Bool → Bool) (C : List Bool), C.Nodup ∧ (∀ x ∈ C, f x ∈ C) ∧ false ∉ C ∧ f false ∈ C :=
  ⟨fun _ => true, [true], by decide⟩
def S {α : Type} : List α → (α → Nat) → Nat
  | [], _ => 0
  | a :: l, f => f a + S l f
/-- Om: the states of the ensemble; X: the quantity in a state (a constant background may be subtracted already) -/
theorem fluctuation {α : Type} (Om : List α) (h0 : 0 < Om.length) (X : α → Int) (B v V : Nat) (h : ∀ w ∈ Om, (X w).natAbs ≤ B)
    (fl : v*V*Om.length ≤ S Om fun w => (X w).natAbs * (X w).natAbs) : v*V ≤ B*B := by
  have : ∀ l : List α, (∀ w ∈ l, (X w).natAbs ≤ B) → S l (fun w => (X w).natAbs * (X w).natAbs) ≤ B*B*l.length := by
    intro l; induction l with
    | nil => intro _; simp [S]
    | cons a l ih =>
      intro h
      have a1 := Nat.mul_le_mul (h a (by simp)) (h a (by simp))
      have a2 := ih fun w hw => h w (by simp [hw])
      simp only [S, List.length_cons, Nat.mul_add]; omega
  exact Nat.le_of_mul_le_mul_right (Nat.le_trans fl (this Om h)) h0
theorem no_hot_medium {α : Type} (Om : List α) (h0 : 0 < Om.length) (X : α → Int) (K v R : Nat) (hR : 0 < R)
    (h : ∀ w ∈ Om, (X w).natAbs ≤ 180*K*R)
    (fl : v*(8*(R*R*R))*Om.length ≤ S Om fun w => (X w).natAbs * (X w).natAbs) : v*R ≤ 4050*(K*K) := by
  have := fluctuation Om h0 X _ v _ h fl
  have p : 0 < 8*(R*R) := by have := Nat.mul_pos hR hR; omega
  refine Nat.le_of_mul_le_mul_right ?_ p
  calc v*R*(8*(R*R)) = v*(8*(R*R*R)) := by grind
    _ ≤ 180*K*R*(180*K*R) := this
    _ = 4050*(K*K)*(8*(R*R)) := by grind
theorem no_density (E K e0 R : Nat) (hR : 0 < R) (h : E ≤ 180*K*R) (he : e0*(8*(R*R*R)) ≤ E) : 2*(e0*(R*R)) ≤ 45*K := by
  refine Nat.le_of_mul_le_mul_right (c := 4*R) ?_ (by omega)
  calc 2*(e0*(R*R))*(4*R) = e0*(8*(R*R*R)) := by grind
    _ ≤ 180*K*R := Nat.le_trans he h
    _ = 45*K*(4*R) := by grind
end LA7
#print axioms LA7.law1_forever
#print axioms LA7.fronts
#print axioms LA7.fronts_start
#print axioms LA7.not_entered
#print axioms LA7.infinite_class
#print axioms LA7.many_to_one
#print axioms LA7.fluctuation
#print axioms LA7.no_hot_medium
#print axioms LA7.no_density
