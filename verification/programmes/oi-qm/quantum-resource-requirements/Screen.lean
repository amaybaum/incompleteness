import Std

/- A classical message chosen before a late edge-parity query.
   No finiteness assumption on the rest of the world.
   All sets actually counted are supplied as lists. -/
namespace Screen

variable {V Q X M : Type}

def same (send : X → M) (bit : X → V → Bool) (m : M) (i j : V) : Prop :=
  ∀ x y, send x = m → send y = m → (bit x i = bit y i ↔ bit x j = bit y j)

theorem eqv (send : X → M) (bit : X → V → Bool) (m : M) :
    Equivalence (same send bit m) where
  refl _ _ _ _ _ := Iff.rfl
  symm h x y a b := (h x y a b).symm
  trans h k x y a b := (h x y a b).trans (k x y a b)

theorem fixed (send : X → M) (bit : X → V → Bool) (m : M) (i j : V) (z : Bool)
    (ok : ∀ x, send x = m → (bit x i ^^ bit x j) = z) : same send bit m i j := by
  intro x y hx hy
  have e := (ok x hx).trans (ok y hy).symm
  revert e
  generalize bit x i = a, bit y i = b, bit x j = c, bit y j = d
  cases a <;> cases b <;> cases c <;> cases d <;> decide

structure Split (R : V → V → Prop) (vertices reps : List V) (deps : List (V × V)) : Prop where
  size : reps.length + deps.length = vertices.length
  cover : ∀ i ∈ vertices, i ∈ reps ∨ ∃ j, (i,j) ∈ deps
  distinct : ∀ i ∈ reps, ∀ j ∈ reps, R i j → i = j
  parent : ∀ e ∈ deps, e.2 ∈ reps ∧ R e.1 e.2

theorem split (R : V → V → Prop) (he : Equivalence R) (vs : List V) :
    ∃ rs ds, Split R vs rs ds := by
  induction vs with
  | nil => exact ⟨[],[],by constructor <;> simp⟩
  | cons i vs ih =>
    obtain ⟨rs,ds,s⟩ := ih
    by_cases h : ∃ j ∈ rs, R i j
    · obtain ⟨j,hj,hij⟩ := h
      refine ⟨rs, (i,j)::ds, ?_⟩
      constructor
      · simp [← s.size, Nat.add_assoc]
      · intro a ha
        rcases List.mem_cons.mp ha with rfl|ha
        · exact .inr ⟨j,by simp⟩
        rcases s.cover a ha with h|⟨b,h⟩
        · exact .inl h
        · exact .inr ⟨b, List.mem_cons_of_mem _ h⟩
      · exact s.distinct
      · intro e he'
        rcases List.mem_cons.mp he' with rfl|h
        · exact ⟨hj,hij⟩
        exact s.parent _ h
    · refine ⟨i::rs, ds, ?_⟩
      constructor
      · simp only [List.length_cons]; have := s.size; omega
      · intro a ha
        rcases List.mem_cons.mp ha with rfl|ha
        · exact .inl (by simp)
        exact (s.cover a ha).imp_left (List.mem_cons_of_mem _)
      · intro a ha b hb r
        rcases List.mem_cons.mp ha with rfl|ha' <;> rcases List.mem_cons.mp hb with rfl|hb'
        · rfl
        · exact (h ⟨_,hb',r⟩).elim
        · exact (h ⟨_,ha',he.symm r⟩).elim
        exact s.distinct _ ha' _ hb' r
      · intro e he'
        obtain ⟨hj,hij⟩ := s.parent e he'
        exact ⟨List.mem_cons_of_mem _ hj,hij⟩

def labels (q : V → V → Q) : List (V × V) → List Q
  | [] => []
  | (a,b)::ds => q a b :: (ds.map fun e => q a e.1) ++ labels q ds

theorem labels_size (q : V → V → Q) (ds : List (V × V)) :
    2 * (labels q ds).length = ds.length * (ds.length+1) := by
  induction ds with
  | nil => rfl
  | cons e ds ih =>
    rcases e with ⟨a,b⟩
    simp only [labels,List.length_cons,List.length_append,List.length_map]
    rw [Nat.succ_mul ds.length (ds.length+1+1), Nat.mul_succ ds.length (ds.length+1)]
    omega

theorem parent_label (q : V → V → Q) (ds : List (V × V)) {i j : V}
    (h : (i,j) ∈ ds) : q i j ∈ labels q ds := by
  induction ds with
  | nil => simp at h
  | cons e ds ih =>
    rcases e with ⟨a,b⟩
    simp only [labels,List.mem_append,List.mem_cons]
    rcases List.mem_cons.mp h with h|h
    · cases h; exact .inl (.inl rfl)
    · exact .inr (ih h)

theorem cross_label (q : V → V → Q) (sym : ∀ i j, q i j = q j i)
    (ds : List (V × V)) {i j a b : V} (ne : i ≠ j)
    (hi : (i,a) ∈ ds) (hj : (j,b) ∈ ds) : q i j ∈ labels q ds := by
  induction ds with
  | nil => simp at hi
  | cons e ds ih =>
    rcases e with ⟨u,v⟩
    simp only [labels,List.mem_append,List.mem_cons]
    rcases List.mem_cons.mp hi with ei|ei <;> rcases List.mem_cons.mp hj with ej|ej
    · cases ei; cases ej; contradiction
    · cases ei
      exact .inl (.inr (List.mem_map.mpr ⟨_,ej,rfl⟩))
    · cases ej
      exact .inl (.inr (List.mem_map.mpr ⟨_,ei,sym _ _⟩))
    exact .inr (ih ei ej)

theorem covered {R : V → V → Prop} (he : Equivalence R)
    {vs rs : List V} {ds : List (V × V)} (h : Split R vs rs ds)
    (q : V → V → Q) (sym : ∀ i j, q i j = q j i)
    {i j : V} (hi : i ∈ vs) (hj : j ∈ vs) (ne : i ≠ j) (r : R i j) :
    q i j ∈ labels q ds := by
  rcases h.cover i hi with a|⟨k,a⟩ <;> rcases h.cover j hj with b|⟨l,b⟩
  · exact (ne (h.distinct i a j b r)).elim
  · obtain ⟨hl,rl⟩ := h.parent _ b
    have e : i = l := h.distinct _ a _ hl (he.trans r rl)
    rw [e,sym]
    exact parent_label q ds b
  · obtain ⟨hk,rk⟩ := h.parent _ a
    have e : j = k := h.distinct _ b _ hk (he.trans (he.symm r) rk)
    rw [e]
    exact parent_label q ds a
  exact cross_label q sym ds ne a b

def words : Nat → List (List Bool)
  | 0 => [[]]
  | n+1 => ((words n).map (false :: ·)) ++ ((words n).map (true :: ·))

theorem words_length (n : Nat) : (words n).length = 2^n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [words,ih,Nat.pow_succ,Nat.mul_two]

theorem in_words (x : List Bool) : x ∈ words x.length := by
  induction x with
  | nil => simp [words]
  | cons a xs ih => cases a <;> simp [words,ih]

theorem map_count {T U : Type} (xs : List T) (good : xs.Nodup) (f : T → U)
    (inj : ∀ x ∈ xs, ∀ y ∈ xs, f x = f y → x = y) :
    (xs.map f).Nodup := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    obtain ⟨ha,hs⟩ := List.nodup_cons.mp good
    apply List.nodup_cons.mpr
    constructor
    · intro h
      obtain ⟨b,hb,eq⟩ := List.mem_map.mp h
      have eb := inj b (by simp [hb]) a (by simp) eq
      exact ha (eb ▸ hb)
    · exact ih hs (fun x hx y hy => inj x (by simp [hx]) y (by simp [hy]))

def codes (rs : M → List V) (m : M) :=
  (words (rs m).length).map (fun x => (m,x))

theorem budget (ms : List M) (rs : M → List V) (k : Nat)
    (short : ∀ m ∈ ms, (rs m).length ≤ k) :
    (ms.flatMap (codes rs)).length ≤ ms.length * 2^k := by
  induction ms with
  | nil => simp
  | cons m ms ih =>
    rw [List.flatMap_cons,List.length_append,List.length_cons,Nat.succ_mul,Nat.add_comm]
    have h := ih (fun a ha => short a (List.mem_cons_of_mem _ ha))
    have g : (codes rs m).length ≤ 2^k := by
      rw [codes,List.length_map,words_length]
      exact Nat.pow_le_pow_right (by decide) (short m (by simp))
    omega

theorem data_count (xs : List X) (ms : List M) (vs : List V)
    (send : X → M) (bit : X → V → Bool)
    (good : xs.Nodup) (range : ∀ x ∈ xs, send x ∈ ms)
    (diff : ∀ x ∈ xs, ∀ y ∈ xs, (∀ i ∈ vs, bit x i = bit y i) → x = y)
    (rs : M → List V) (ds : M → List (V × V))
    (s : ∀ m, Split (same send bit m) vs (rs m) (ds m))
    (k : Nat) (short : ∀ m ∈ ms, (rs m).length ≤ k) :
    xs.length ≤ ms.length * 2^k := by
  let f := fun x => (send x,(rs (send x)).map (bit x))
  have ig : (xs.map f).Nodup := by
    refine map_count xs good _ ?_
    intro x hx y hy h
    simp only [f,Prod.mk.injEq] at h
    obtain ⟨e,h⟩ := h
    rw [← e] at h
    have eq := List.map_inj_left.mp h
    apply diff _ hx _ hy
    intro i hi
    rcases (s (send x)).cover i hi with h|⟨j,h⟩
    · exact eq i h
    obtain ⟨h1,h2⟩ := (s (send x)).parent _ h
    exact (h2 x y rfl e.symm).mpr (eq j h1)
  have cover : xs.map f ⊆ ms.flatMap (codes rs) := by
    intro u hu
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hu
    apply List.mem_flatMap.mpr
    refine ⟨send x,range x hx, List.mem_map.mpr ⟨(rs (send x)).map (bit x),?_,rfl⟩⟩
    simpa using in_words ((rs (send x)).map (bit x))
  simpa using Nat.le_trans (ig.length_le_of_subset cover) (budget ms rs k short)

theorem small_class (xs : List X) (ms : List M) (vs : List V)
    (send : X → M) (bit : X → V → Bool)
    (a : Nat) (capacity : ms.length ≤ 2^a)
    (good : xs.Nodup) (full : xs.length = 2^vs.length)
    (range : ∀ x ∈ xs, send x ∈ ms)
    (diff : ∀ x ∈ xs, ∀ y ∈ xs, (∀ i ∈ vs, bit x i = bit y i) → x = y) :
    ∃ m ∈ ms, ∃ r d, Split (same send bit m) vs r d ∧ d.length ≤ a := by
  have all := fun m => split _ (eqv send bit m) vs
  let rs := fun m => Classical.choose (all m)
  have h1 : ∀ m, ∃ ds, Split (same send bit m) vs (rs m) ds :=
    fun m => Classical.choose_spec (all m)
  let ds := fun m => Classical.choose (h1 m)
  have s : ∀ m, Split (same send bit m) vs (rs m) (ds m) :=
    fun m => Classical.choose_spec (h1 m)
  have ex : ∃ m, m ∈ ms := by
    cases e : xs with
    | nil =>
      rw [e,List.length_nil] at full
      have : 0 < 2^vs.length := Nat.pow_pos (by decide)
      omega
    | cons x l => exact ⟨send x, range x (by simp [e])⟩
  apply Classical.byContradiction
  intro bad
  have hard : ∀ m ∈ ms, a < (ds m).length := by
    intro m hm
    exact Nat.lt_of_not_ge fun small => bad ⟨m,hm,rs m,ds m,s m,small⟩
  have short : ∀ m ∈ ms, (rs m).length ≤ vs.length - (a+1) := by
    intro m hm
    have := (s m).size
    have := hard m hm
    omega
  have h := data_count xs ms vs send bit good range diff rs ds s _ short
  have g := Nat.le_trans h (Nat.mul_le_mul_right _ capacity)
  rw [full, ← Nat.pow_add] at g
  have := (Nat.pow_le_pow_iff_right (by decide : 1 < 2)).mp g
  obtain ⟨m,hm⟩ := ex
  have ht := (s m).size
  have hh := hard m hm
  omega

/-- For a menu of distinct labels each admitting an exact deterministic
    parity answer from an a-bit message, twice its size is at most a(a+1).
    The answering pair may depend on the message and the query. -/
theorem exact_limit (xs : List X) (ms : List M) (vs : List V) (qs : List Q)
    (send : X → M) (bit : X → V → Bool) (label : V → V → Q)
    (a : Nat) (capacity : ms.length ≤ 2^a)
    (good : xs.Nodup) (full : xs.length = 2^vs.length)
    (range : ∀ x ∈ xs, send x ∈ ms)
    (diff : ∀ x ∈ xs, ∀ y ∈ xs, (∀ i ∈ vs, bit x i = bit y i) → x = y)
    (queries : qs.Nodup) (sym : ∀ i j, label i j = label j i)
    (answer : ∀ m ∈ ms, ∀ q ∈ qs, ∃ i ∈ vs, ∃ j ∈ vs, i ≠ j ∧ label i j = q ∧
        ∃ z : Bool, ∀ x, send x = m → (bit x i ^^ bit x j) = z) :
    2 * qs.length ≤ a * (a+1) := by
  obtain ⟨m,hm,rs,ds,s,small⟩ := small_class xs ms vs send bit a capacity good full range diff
  have sub : qs ⊆ labels label ds := by
    intro q hq
    obtain ⟨i,hi,j,hj,ne,h,z,ok⟩ := answer m hm q hq
    rw [← h]
    exact covered (eqv send bit m) s label sym hi hj ne (fixed send bit m i j z ok)
  have l := Nat.mul_le_mul_left 2 (queries.length_le_of_subset sub)
  rw [labels_size] at l
  exact Nat.le_trans l (Nat.mul_le_mul small (Nat.succ_le_succ small))

variable {n : Nat}

def Covers (qs bs : List (BitVec n)) : Prop :=
  ∀ z ∈ qs, ∃ i ∈ (0#n :: bs), ∃ j ∈ (0#n :: bs), i ^^^ j = z

def offsets (ds : List (BitVec n × BitVec n)) :=
  ds.map (fun e => e.1 ^^^ e.2)

theorem rooted {R : BitVec n → BitVec n → Prop} (he : Equivalence R)
    {vs rs : List (BitVec n)} {ds : List (BitVec n × BitVec n)}
    (h : Split R vs rs ds) (i : BitVec n) (hi : i ∈ vs) :
    ∃ k ∈ rs, R i k ∧ (i ^^^ k) ∈ (0#n :: offsets ds) := by
  rcases h.cover i hi with a|⟨j,hj⟩
  · exact ⟨i,a,he.refl _, by simp⟩
  obtain ⟨hk,r⟩ := h.parent _ hj
  exact ⟨j,hk,r,List.mem_cons_of_mem _ (List.mem_map.mpr ⟨_,hj,rfl⟩)⟩

theorem shift (a b r : BitVec n) :
    (a ^^^ r) ^^^ (b ^^^ r) = a ^^^ b := by
  rw [BitVec.xor_assoc a r, BitVec.xor_comm b r, ← BitVec.xor_assoc r r b,
      BitVec.xor_self, BitVec.zero_xor]

theorem one_shift (a i : BitVec n) :
    ∃ r, a ^^^ r = i ∧ ∀ t, a ^^^ t = i → t = r := by
  refine ⟨a ^^^ i,?_,?_⟩
  · rw [← BitVec.xor_assoc,BitVec.xor_self,BitVec.zero_xor]
  · intro t ht
    rw [← ht,← BitVec.xor_assoc,BitVec.xor_self,BitVec.zero_xor]

def protocol (xs : List X) (vs qs : List (BitVec n))
    (bit : X → BitVec n → Bool) (a : Nat) : Prop :=
  ∃ (ms : List (List Bool)) (send : X → List Bool), ms.length ≤ 2^a ∧
    (∀ x ∈ xs, send x ∈ ms) ∧
    ∀ m ∈ ms, ∀ q ∈ qs, ∃ i ∈ vs, ∃ j ∈ vs, i ≠ j ∧ i ^^^ j = q ∧
      ∃ z : Bool, ∀ x, send x = m → (bit x i ^^ bit x j) = z

theorem cover_necessary (xs : List X) (vs qs : List (BitVec n))
    (bit : X → BitVec n → Bool) (a : Nat)
    (good : xs.Nodup) (full : xs.length = 2^vs.length)
    (diff : ∀ x ∈ xs, ∀ y ∈ xs, (∀ i ∈ vs, bit x i = bit y i) → x = y)
    (p : protocol xs vs qs bit a) :
    ∃ bs, bs.length ≤ a ∧ Covers qs bs := by
  obtain ⟨ms,send,cap,ran,ok⟩ := p
  obtain ⟨m,hm,rs,ds,s,small⟩ := small_class xs ms vs send bit a cap good full ran diff
  refine ⟨offsets ds,by simpa [offsets],?_⟩
  intro z hz
  obtain ⟨i,hi,j,hj,_,q,b,hb⟩ := ok m hm z hz
  have e := eqv send bit m
  obtain ⟨k,hk,rk,u⟩ := rooted e s i hi
  obtain ⟨l,hl,rl,v⟩ := rooted e s j hj
  have eq := s.distinct k hk l hl
    (e.trans (e.symm rk) (e.trans (fixed send bit m i j b hb) rl))
  subst l
  exact ⟨_,u,_,v,(shift i j k).trans q⟩

def relative (bs : List (BitVec n)) (bit : X → BitVec n → Bool)
    (r : BitVec n) (x : X) :=
  bs.map fun i => bit x (i ^^^ r) ^^ bit x r

theorem decode {bs : List (BitVec n)} {bit : X → BitVec n → Bool} {r : BitVec n}
    {x y : X} (h : relative bs bit r x = relative bs bit r y)
    (i : BitVec n) (hi : i ∈ (0#n :: bs)) :
    (bit x (i ^^^ r) ^^ bit x r) = (bit y (i ^^^ r) ^^ bit y r) := by
  rcases List.mem_cons.mp hi with rfl | u
  · simp
  exact List.map_inj_left.mp h i u

theorem recover {bs : List (BitVec n)} {bit : X → BitVec n → Bool}
    (r : BitVec n) {x y : X} (h : relative bs bit r x = relative bs bit r y)
    (i : BitVec n) (hi : i ∈ (0#n :: bs)) (j : BitVec n) (hj : j ∈ (0#n :: bs)) :
    (bit x (i ^^^ r) ^^ bit x (j ^^^ r)) = (bit y (i ^^^ r) ^^ bit y (j ^^^ r)) := by
  have a := decode h i hi
  have b := decode h j hj
  revert a b
  generalize bit x (i ^^^ r) = u, bit x (j ^^^ r) = v, bit y (i ^^^ r) = w,
    bit y (j ^^^ r) = z, bit x r = f, bit y r = g
  cases u <;> cases v <;> cases w <;> cases z <;> cases f <;> cases g <;> decide

theorem cover_sufficient (xs : List X) (vs qs : List (BitVec n))
    (bit : X → BitVec n → Bool) (a : Nat) (all : ∀ i, i ∈ vs)
    (nz : ∀ q ∈ qs, q ≠ 0#n) (r : BitVec n)
    (bs : List (BitVec n)) (sz : bs.length ≤ a) (h : Covers qs bs) :
    protocol xs vs qs bit a := by
  refine ⟨words bs.length, relative bs bit r,?_,?_,?_⟩
  · rw [words_length]; exact Nat.pow_le_pow_right (by decide) sz
  · intro x _
    simpa [relative] using in_words (relative bs bit r x)
  · intro m _ q hq
    obtain ⟨i,hi,j,hj,ij⟩ := h q hq
    refine ⟨_, all (i ^^^ r), _, all (j ^^^ r), ?_, (shift i j r).trans ij, ?_⟩
    · intro eq
      have zero := (shift i j r).trans ij
      rw [eq,BitVec.xor_self] at zero
      exact nz q hq zero.symm
    · by_cases used : ∃ x, relative bs bit r x = m
      · obtain ⟨x,hx⟩ := used
        exact ⟨_, fun y hy => recover r (hy.trans hx.symm) i hi j hj⟩
      · exact ⟨false, fun x hx => (used ⟨x,hx⟩).elim⟩

/-- Exact fixed-width feasibility is equivalent to covering the query list
    by differences of at most a+1 points, including the origin. -/
theorem iff_basis (xs : List X) (vs qs : List (BitVec n))
    (bit : X → BitVec n → Bool) (a : Nat)
    (good : xs.Nodup) (full : xs.length = 2^vs.length)
    (diff : ∀ x ∈ xs, ∀ y ∈ xs, (∀ i ∈ vs, bit x i = bit y i) → x = y)
    (all : ∀ i, i ∈ vs) (nz : ∀ q ∈ qs, q ≠ 0#n) :
    protocol xs vs qs bit a ↔ ∃ bs, bs.length ≤ a ∧ Covers qs bs := by
  constructor
  · exact cover_necessary xs vs qs bit a good full diff
  · rintro ⟨bs,sz,h⟩
    exact cover_sufficient xs vs qs bit a all nz 0#n bs sz h

#print axioms Screen.split
#print axioms Screen.covered
#print axioms Screen.labels_size
#print axioms Screen.data_count
#print axioms Screen.small_class
#print axioms Screen.exact_limit
#print axioms Screen.shift
#print axioms Screen.one_shift
#print axioms Screen.cover_necessary
#print axioms Screen.recover
#print axioms Screen.cover_sufficient
#print axioms Screen.iff_basis
end Screen

#print axioms Screen.eqv
#print axioms Screen.fixed
#print axioms Screen.parent_label
#print axioms Screen.cross_label
#print axioms Screen.words_length
#print axioms Screen.in_words
#print axioms Screen.map_count
#print axioms Screen.budget
#print axioms Screen.rooted
#print axioms Screen.decode
