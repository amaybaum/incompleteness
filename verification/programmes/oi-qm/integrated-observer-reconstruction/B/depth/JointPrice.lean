import Fresh

namespace Integrated.Joint
variable {α γ : Type}
abbrev Check (α : Type) := α → Bool × Bool
def bin (xs : List α) (f : Check α) (b : Bool × Bool) := xs.filter fun x => f x == b
def sum4 (v : Bool × Bool → Nat) :=
  v (false,false) + v (false,true) + v (true,false) + v (true,true)
def prod4 (v : Bool × Bool → Nat) :=
  v (false,false) * v (false,true) * v (true,false) * v (true,true)
def tab (xs : List α) (c : α → Nat) (f : Check α) (b : Bool × Bool) :=
  mass (bin xs f b) c

private theorem partition (xs : List α) (f : Check α) (c : α → Nat)
    (v : Bool × Bool → Nat) :
    mass xs (fun x => v (f x)*c x) = sum4 (fun b => v b*tab xs c f b) := by
  induction xs with
  | nil => simp [mass,tab,bin,sum4]
  | cons x xs ih =>
    obtain ⟨a,b,h⟩ : ∃ a b, f x = (a,b) := ⟨_,_,rfl⟩
    cases a <;> cases b <;>
      simp [h,tab,bin,mass,sum4,Nat.mul_add] at * <;> omega

theorem counts (xs : List α) (f : Check α) (c : α → Nat) :
    sum4 (tab xs c f) = mass xs c := by
  simpa [sum4] using (partition xs f c (fun _ => 1)).symm

private theorem split_prod (xs : List α) (f : Check α) (c : α → Nat)
    (v : Bool × Bool → Nat) :
    geom xs c (fun x => v (f x)) = prod4 (fun b => v b ^ tab xs c f b) := by
  induction xs with
  | nil => simp [geom,tab,bin,mass,prod4]
  | cons x xs ih =>
    obtain ⟨a,b,h⟩ : ∃ a b, f x = (a,b) := ⟨_,_,rfl⟩
    change v (f x)^c x * geom xs c (fun y => v (f y)) = _
    rw [ih]
    cases a <;> cases b <;> simp [h,tab,bin,mass,prod4,Nat.pow_add] <;> ac_rfl

def price (xs : List α) (c : α → Nat) : List (Check α) → Nat
  | [] => 1
  | f::fs => prod4 (fun b => tab xs c f b ^ tab xs c f b) * price xs c fs
def pay (xs : List α) (c : α → Nat) : List (Check α) → α → Nat
  | [], _ => 1
  | f::fs, x => tab xs c f (f x) * pay xs c fs x

theorem regroup (xs : List α) (c : α → Nat) (fs : List (Check α)) :
    geom xs c (pay xs c fs) = price xs c fs := by
  induction fs with
  | nil =>
    simp [pay,geom,price]
    induction xs with
    | nil => rfl
    | cons x xs ih => simp [ih]
  | cons f fs ih =>
    change geom xs c (fun x => tab xs c f (f x) * pay xs c fs x) = _
    rw [geom_mul xs c (fun x => tab xs c f (f x)) (pay xs c fs),
        split_prod xs f c (tab xs c f), price, ih]

def separates (xs : List α) (z : α → γ) (fs : List (Check α)) :=
  ∀ x ∈ xs, ∀ y ∈ xs, z x = z y → (∀ f ∈ fs, f x = f y) → x = y

theorem capacity (rows : List α) (c : α → Nat) (xs : List α)
    (z : α → γ) (ys : List γ) (fs : List (Check α))
    (hn : xs.Nodup) (cover : ∀ x ∈ xs, z x ∈ ys) (hu : separates xs z fs) :
    mass xs (pay rows c fs) ≤ mass rows c ^ fs.length * ys.length := by
  induction fs generalizing xs with
  | nil =>
    have h0 : uniqueCode xs z [] := fun x hx y hy e _ => hu x hx y hy e (by simp)
    simpa only [pay,ticket,List.length_nil,Nat.pow_zero] using
      pack 1 (fun _ => 0) (by simp) xs z ys [] hn cover h0
  | cons f fs ih =>
    let n := mass rows c ^ fs.length * ys.length
    have h (b : Bool × Bool) : tab xs (pay rows c fs) f b ≤ n := by
      unfold tab bin
      apply ih _ (hn.filter _)
      · exact fun x hx => cover x (List.mem_filter.mp hx).1
      · intro x hx y hy e he
        obtain ⟨mx,px⟩ := List.mem_filter.mp hx
        obtain ⟨my,py⟩ := List.mem_filter.mp hy
        apply hu x mx y my e
        intro g hg
        rcases List.mem_cons.mp hg with rfl|hg
        · exact (beq_iff_eq.mp px).trans (beq_iff_eq.mp py).symm
        · exact he g hg
    change mass xs (fun x => tab rows c f (f x)*pay rows c fs x) ≤ _
    rw [partition xs f (pay rows c fs) (tab rows c f)]
    have hb (b : Bool × Bool) := Nat.mul_le_mul_left (tab rows c f b) (h b)
    apply Nat.le_trans (Nat.add_le_add (Nat.add_le_add
      (Nat.add_le_add (hb (false,false)) (hb (false,true))) (hb (true,false))) (hb (true,true)))
    rw [← Nat.add_mul,← Nat.add_mul,← Nat.add_mul]
    change sum4 (tab rows c f)*n ≤ _
    rw [counts,List.length_cons,Nat.pow_succ]
    exact Nat.le_of_eq (by unfold n; ac_rfl)

/-- Complete joint error cost for arbitrary correlated error columns. -/
theorem joint_price (xs : List α) (c : α → Nat) (z : α → γ) (ys : List γ)
    (fs : List (Check α)) (hn : xs.Nodup) (hc : ∀ x ∈ xs, 0 < c x)
    (cover : ∀ x ∈ xs, z x ∈ ys) (hu : separates xs z fs) :
    mass xs c ^ mass xs c * price xs c fs ≤
      (mass xs c ^ fs.length * ys.length)^mass xs c * geom xs c c := by
  have a := coding xs c _ _ hc (capacity xs c xs z ys fs hn cover hu)
  rw [regroup] at a
  exact a

/-- One additional event, the disagreement of the two errors, turns the
two one-coordinate frequencies into a four-bin observation. -/
def total (t : Bool × Bool → Nat) := sum4 t
def fstErr (t : Bool × Bool → Nat) := t (true,false)+t (true,true)
def sndErr (t : Bool × Bool → Nat) := t (false,true)+t (true,true)
def parityErr (t : Bool × Bool → Nat) := t (true,false)+t (false,true)

theorem identify (t u : Bool × Bool → Nat) (n : total t = total u)
    (a : fstErr t = fstErr u) (b : sndErr t = sndErr u) (c : parityErr t = parityErr u) :
    t = u := by
  unfold total sum4 at n
  unfold fstErr at a
  unfold sndErr at b
  unfold parityErr at c
  funext p
  rcases p with ⟨i,j⟩
  cases i <;> cases j <;> omega

variable {S : Type}
def errors : List (Stage α S) → (α → S) → List (Check α)
  | [], _ => []
  | a::as, s =>
    (fun x => (((a.data x).1 ^^ (a.read false (acquired a s x)).getD false),
               ((a.data x).2 ^^ (a.read true (acquired a s x)).getD false))) ::
      errors as (step a s)

private theorem position (a b : Bool) : (a == b) = !(a ^^ b) := by
  cases a <;> cases b <;> rfl

theorem reduce (as : List (Stage α S)) (s : α → S) (x y : α)
    (he : ∀ f ∈ errors as s, f x = f y) :
    ∀ t ∈ tests as s, t.right x = t.right y := by
  induction as generalizing s with
  | nil => simp [tests]
  | cons a as ih =>
    rw [errors] at he
    have h := Prod.mk.inj (he _ (List.mem_cons_self ..))
    rw [tests]
    intro t ht
    simp only [List.mem_cons] at ht
    rcases ht with rfl|rfl|ht
    · simp only [column,position,h.1]
    · simp only [column,position,h.2]
    · exact ih _ (fun f hf => he f (List.mem_cons_of_mem _ hf)) t ht

theorem repeated_joint (xs : List α) (c : α → Nat) (as : List (Stage α S)) (s : α → S)
    (slots : List (S × List Bool)) (hn : xs.Nodup) (hc : ∀ x ∈ xs, 0 < c x)
    (cover : ∀ x ∈ xs, (finalStock as s x, queries as x) ∈ slots)
    (sep : ∀ x ∈ xs, ∀ y ∈ xs, s x = s y → messages as x = messages as y →
      queries as x = queries as y → x = y) :
    mass xs c ^ mass xs c * price xs c (errors as s) ≤
      (mass xs c ^ as.length * slots.length)^mass xs c * geom xs c c := by
  have len : (errors as s).length = as.length := by
    clear cover sep
    induction as generalizing s with
    | nil => rfl
    | cons a as ih => simp [errors,ih]
  conv => rhs; lhs; lhs; lhs; rhs; rw [← len]
  apply joint_price xs c (fun x => (finalStock as s x,queries as x)) _ _ hn hc cover
  intro x hx y hy eq e
  have result := recover as s x y (Prod.mk.inj eq).2 (Prod.mk.inj eq).1 (reduce as s x y e)
  exact sep x hx y hy result.1 result.2 (Prod.mk.inj eq).2

#print axioms repeated_joint
#print axioms joint_price
#print axioms identify
end Integrated.Joint
