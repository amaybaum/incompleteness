import Three
/-! C1.  Finite worlds for the rules of `Three.lean`, as exact tables.  Core Lean only.
Each innermost list is the set of possible outcomes (as binary codes) of one test on one preparation; outcomes in the list are equally likely.
Tables: `emit.py` from `worlds.py`. -/
namespace Three
/-- the list as it stands in a table; an empty or missing entry would become [0] -/
def runs (l : List Nat) : List Nat := match l with | [] => [0] | a :: t => a :: t
theorem runs_ne (l : List Nat) : runs l ≠ [] := by unfold runs; split <;> simp

def total {Ω : Type} (l : List Ω) (f : Ω → Int) : Int := (l.map f).sum
theorem total_add {Ω : Type} (l : List Ω) (f g : Ω → Int) : total l (fun x => f x + g x) = total l f + total l g := by
  induction l with | nil => rfl | cons a t ih => simp only [total, List.map_cons, List.sum_cons] at *; omega
theorem total_mono {Ω : Type} (l : List Ω) (f g : Ω → Int) (h : ∀ x, f x ≤ g x) : total l f ≤ total l g := by
  induction l with | nil => simp [total] | cons a t ih => simp only [total, List.map_cons, List.sum_cons] at *; have := h a; omega
theorem total_one {Ω : Type} (l : List Ω) : total l (fun _ => 1) = l.length := by
  induction l with | nil => rfl | cons a t ih => simp only [total, List.map_cons, List.sum_cons, List.length_cons] at *; omega
/-- equally likely runs -/
def ofRuns {Ω : Type} (l : List Ω) (h : l ≠ []) : Law Rat Ω where
  avg f := (total l f : Rat) / (l.length : Rat)
  one := by
    rw [total_one]; have : (l.length : Rat) ≠ 0 := by
      have := List.length_pos_iff.2 h
      intro e; have := Rat.natCast_inj.1 (by simpa using e : ((l.length : Nat) : Rat) = ((0 : Nat) : Rat)); omega
    rw [Rat.div_def]; exact Rat.mul_inv_cancel _ this
  add f g := by rw [total_add, Rat.intCast_add, Rat.div_def, Rat.div_def, Rat.div_def, Rat.add_mul]
  mono f g h := by
    have a : (total l f : Rat) ≤ (total l g : Rat) := Rat.intCast_le_intCast.2 (total_mono l f g h)
    have p : (0 : Rat) ≤ (l.length : Rat)⁻¹ := Lean.Grind.Field.IsOrdered.inv_nonneg_iff.2 Rat.natCast_nonneg
    rw [Rat.div_def, Rat.div_def]; exact Rat.mul_le_mul_of_nonneg_right a p

/-- bit n is the parity of the number of ones of n, for n < 64 -/
def PAR : Nat := 0x6996966996696996
def par (mk o : Nat) : Nat := Nat.mod (Nat.shiftRight PAR (Nat.land o mk)) 2
def val (mk o : Nat) : Int := 1 - 2 * (par mk o : Int)
/-- number of outcomes with an odd product -/
noncomputable def odd (l : List Nat) (mk : Nat) : Nat := List.rec 0 (fun o _ s => Nat.add (Nat.mod (Nat.shiftRight PAR (Nat.land o mk)) 2) s) l
noncomputable def len (l : List Nat) : Nat := List.rec 0 (fun _ _ s => Nat.succ s) l
theorem len_eq (l : List Nat) : len l = l.length := by induction l with | nil => rfl | cons a t ih => show Nat.succ (len t) = _; rw [ih]; rfl
def psum (l : List Nat) (mk : Nat) : Int := l.foldr (fun o s => val mk o + s) 0
theorem psum_total (l : List Nat) (mk : Nat) : psum l mk = total l (val mk) := by
  induction l with | nil => rfl | cons a t ih => simp only [psum, total, List.foldr_cons, List.map_cons, List.sum_cons] at *; rw [ih]
theorem psum_odd (l : List Nat) (mk : Nat) : psum l mk = (l.length : Int) - 2 * (odd l mk : Int) := by
  induction l with
  | nil => rfl
  | cons a t ih =>
    have e : odd (a :: t) mk = par mk a + odd t mk := rfl
    simp only [psum, List.foldr_cons, List.length_cons] at *; rw [ih, e]; unfold val; omega
def sdec (o : Nat) : Singles := ⟨o.testBit 0, o.testBit 1, o.testBit 2, o.testBit 3, o.testBit 4⟩
def fdec (o : Nat) : Full := ⟨o.testBit 0, o.testBit 1, o.testBit 2, o.testBit 3, o.testBit 4, o.testBit 5⟩
def b2 (b : Bool) (k : Nat) : Nat := if b then k else 0
def smask (t1 t2 t3 i j : Bool) : Nat := Nat.add (b2 t1 1) (Nat.add (b2 t2 2) (Nat.add (b2 t3 4) (Nat.add (b2 i 8) (b2 j 16))))
def fmask (c : Option Ax) (t i j : Bool) : Nat := Nat.add (match c with | none => 0 | some .X => 1 | some .Y => 2 | some .Z => 4) (Nat.add (b2 t 8) (Nat.add (b2 i 16) (b2 j 32)))
theorem sdec_all' : ∀ o, o < 64 → ∀ t1 t2 t3 i j, (sdec o).all t1 t2 t3 i j = val (smask t1 t2 t3 i j) o := by decide +kernel
instance {p : Ax → Prop} [DecidablePred p] : Decidable (∀ x, p x) := decidable_of_iff (p .X ∧ p .Y ∧ p .Z) ⟨fun h x => by cases x <;> simp [h], fun h => ⟨h _, h _, h _⟩⟩
instance {p : Pair → Prop} [DecidablePred p] : Decidable (∀ x, p x) := decidable_of_iff (p .p12 ∧ p .p13 ∧ p .p23) ⟨fun h x => by cases x <;> simp [h], fun h => ⟨h _, h _, h _⟩⟩
instance {p : Option Ax → Prop} [DecidablePred p] : Decidable (∀ x, p x) := decidable_of_iff (p none ∧ ∀ a, p (some a)) ⟨fun h x => by cases x <;> simp [h], fun h => ⟨h _, fun _ => h _⟩⟩
theorem fdec_prod' : ∀ o, o < 64 → ∀ c t i j, (fdec o).prod c t i j = val (fmask c t i j) o := by decide +kernel
theorem low (o i : Nat) (h : i < 6) : (o % 64).testBit i = o.testBit i := by
  rw [show 64 = 2 ^ 6 from rfl, Nat.testBit_mod_two_pow]; simp [h]
theorem sdec_low (o : Nat) : sdec (o % 64) = sdec o := by simp [sdec, low]
theorem fdec_low (o : Nat) : fdec (o % 64) = fdec o := by simp [fdec, low]
theorem par_low {mk : Nat} (o : Nat) (h : mk < 64) : par mk (o % 64) = par mk o := by
  have : Nat.land (o % 64) mk = Nat.land o mk := by
    apply Nat.eq_of_testBit_eq; intro i
    show ((o % 64) &&& mk).testBit i = (o &&& mk).testBit i
    rw [Nat.testBit_and, Nat.testBit_and, show 64 = 2 ^ 6 from rfl, Nat.testBit_mod_two_pow]
    by_cases c : i < 6
    · simp [c]
    · have : mk.testBit i = false := Nat.testBit_lt_two_pow (Nat.lt_of_lt_of_le h (by rw [show 64 = 2 ^ 6 from rfl]; exact Nat.pow_le_pow_right (by decide) (by omega)))
      simp [this]
  unfold par; rw [this]
theorem sdec_all (o : Nat) (t1 t2 t3 i j : Bool) : (sdec o).all t1 t2 t3 i j = val (smask t1 t2 t3 i j) o := by
  have m : ∀ t1 t2 t3 i j, smask t1 t2 t3 i j < 64 := by decide
  rw [← sdec_low, sdec_all' _ (Nat.mod_lt _ (by decide))]; unfold val; rw [par_low _ (m _ _ _ _ _)]
theorem fdec_prod (o : Nat) (c : Option Ax) (t i j : Bool) : (fdec o).prod c t i j = val (fmask c t i j) o := by
  have m : ∀ c t i j, fmask c t i j < 64 := by decide
  rw [← fdec_low, fdec_prod' _ (Nat.mod_lt _ (by decide))]; unfold val; rw [par_low _ (m _ _ _ _)]
def pmask (p : Pair) (t i j : Bool) : Nat := match p with | .p12 => smask true true t i j | .p13 => smask true t true i j | .p23 => smask t true true i j
theorem sdec_prod (p : Pair) (x : Singles) (t i j : Bool) : x.prod p true t i j = (match p with | .p12 => x.all true true t i j | .p13 => x.all true t true i j | .p23 => x.all t true true i j) := by
  cases p <;> simp [Singles.prod, Singles.all, Singles.pair, Singles.rest, use] <;> grind

def sLaw (m : List Nat) : Law Rat Singles := ofRuns ((runs m).map sdec) (by simpa using runs_ne m)
def fLaw (m : List Nat) : Law Rat Full := ofRuns ((runs m).map fdec) (by simpa using runs_ne m)
theorem total_dec {Ω : Type} (d : Nat → Ω) (f : Ω → Int) (mk : Nat) (m : List Nat) (h : ∀ o, f (d o) = val mk o) : total ((runs m).map d) f = psum (runs m) mk := by
  rw [psum_total]; unfold total; rw [List.map_map]; congr 1
  exact List.map_congr_left fun o _ => h o
noncomputable def same (m : List Nat) (mk : Nat) (m' : List Nat) (mk' : Nat) : Bool := Nat.beq (Nat.mul (odd (runs m) mk) (len (runs m'))) (Nat.mul (odd (runs m') mk') (len (runs m)))
theorem same_iff {m m' : List Nat} {mk mk' : Nat} (h : same m mk m' mk' = true) : psum (runs m) mk * (runs m').length = psum (runs m') mk' * (runs m).length := by
  have h := Nat.eq_of_beq_eq_true h
  rw [len_eq, len_eq] at h; rw [psum_odd, psum_odd]
  have h : odd (runs m) mk * (runs m').length = odd (runs m') mk' * (runs m).length := h
  have h' : (odd (runs m) mk : Int) * ((runs m').length : Int) = (odd (runs m') mk' : Int) * ((runs m).length : Int) := by exact_mod_cast h
  grind
theorem ratio {a b : Int} {m n : Nat} (hm : 0 < m) (hn : 0 < n) (h : a * n = b * m) : (a : Rat) / ((m : Nat) : Rat) = (b : Rat) / ((n : Nat) : Rat) := by
  have hm' : (0 : Rat) < (m : Rat) := by exact_mod_cast hm
  have hn' : (0 : Rat) < (n : Rat) := by exact_mod_cast hn
  have h' : (a : Rat) * (n : Rat) = (b : Rat) * (m : Rat) := by exact_mod_cast h
  grind
theorem near_of {Ω Ω' : Type} {l : List Ω} {l' : List Ω'} (h : l ≠ []) (h' : l' ≠ []) {f : Ω → Int} {g : Ω' → Int}
    (e : total l f * l'.length = total l' g * l.length) : Near ((ofRuns l h).avg f) ((ofRuns l' h').avg g) 0 := by
  have : (ofRuns l h).avg f = (ofRuns l' h').avg g := ratio (List.length_pos_iff.2 h) (List.length_pos_iff.2 h') e
  rw [this]; unfold Near; constructor <;> grind
theorem sure_of {m : List Nat} {Ω : Type} {d : Nat → Ω} {f : Ω → Int} {h} (k : ∀ o ∈ runs m, f (d o) = 1) : Sure (ofRuns ((runs m).map d) h) f 0 := by
  have : total ((runs m).map d) f = total ((runs m).map d) (fun _ => 1) := by
    unfold total; rw [List.map_map, List.map_map]; congr 1; exact List.map_congr_left k
  have o := (ofRuns ((runs m).map d) h).one
  have : (ofRuns ((runs m).map d) h).avg f = 1 := by rw [← o]; show (_ : Rat) / _ = _ / _; rw [this]
  unfold Sure; rw [this]; grind

theorem perm_sum {a b : List Int} (h : a.Perm b) : a.sum = b.sum := by
  induction h with
  | nil => rfl
  | cons x _ ih => simp only [List.sum_cons]; omega
  | swap x y l => simp only [List.sum_cons]; omega
  | trans _ _ h k => omega

/-- a finite world -/
structure Table where
  n : Nat
  pos : 0 < n
  (tu r0 r1 : List Nat)
  (sing ful : List (List (List Nat)))
namespace Table
variable (T : Table)
def at' (l : List Nat) (w : Fin T.n) : Fin T.n := ⟨l.getD w 0 % T.n, Nat.mod_lt _ T.pos⟩
def ax : Ax → Nat | .X => 0 | .Y => 1 | .Z => 2
def pr : Pair → Nat | .p12 => 0 | .p13 => 1 | .p23 => 2
def sm (w : Fin T.n) (q : Ax × Ax × Ax) : List Nat := (T.sing.getD w []).getD (9 * ax q.1 + 3 * ax q.2.1 + ax q.2.2) []
def fm (w : Fin T.n) (p : Pair) (q : Ax) : List Nat := (T.ful.getD w []).getD (3 * pr p + ax q) []
def rd (k : Bool) (w : Fin T.n) : Fin T.n := T.at' (if k then T.r1 else T.r0) w
def world : World Rat where
  Prep := Fin T.n
  start := ⟨0, T.pos⟩
  turn b w := match b with | .one => T.at' T.tu w | _ => w
  read := T.rd
  single w q := sLaw (T.sm w q)
  full w p q := fLaw (T.fm w p q)

theorem ff {m m' : List Nat} {mk mk' : Nat} {f g : Full → Int} (h : ∀ o, f (fdec o) = val mk o) (k : ∀ o, g (fdec o) = val mk' o) (e : same m mk m' mk' = true) :
    Near ((fLaw m).avg f) ((fLaw m').avg g) 0 := near_of _ _ (by rw [total_dec _ _ _ _ h, total_dec _ _ _ _ k]; simpa using same_iff e)
theorem fs {m m' : List Nat} {mk mk' : Nat} {f : Full → Int} {g : Singles → Int} (h : ∀ o, f (fdec o) = val mk o) (k : ∀ o, g (sdec o) = val mk' o) (e : same m mk m' mk' = true) :
    Near ((fLaw m).avg f) ((sLaw m').avg g) 0 := near_of _ _ (by rw [total_dec _ _ _ _ h, total_dec _ _ _ _ k]; simpa using same_iff e)
theorem ss {m m' : List Nat} {mk mk' : Nat} {f g : Singles → Int} (h : ∀ o, f (sdec o) = val mk o) (k : ∀ o, g (sdec o) = val mk' o) (e : same m mk m' mk' = true) :
    Near ((sLaw m).avg f) ((sLaw m').avg g) 0 := near_of _ _ (by rw [total_dec _ _ _ _ h, total_dec _ _ _ _ k]; simpa using same_iff e)

theorem start (h : ∀ o ∈ runs (T.sm ⟨0, T.pos⟩ (.X, .X, .X)), o % 8 = 0) : Start T.world 0 := fun b =>
  sure_of (h := by simpa using runs_ne _) fun o ho => by
    have a := h o ho
    have : ∀ o, o < 64 → o % 8 = 0 → (sg (sdec o).a1 = 1 ∧ sg (sdec o).a2 = 1 ∧ sg (sdec o).a3 = 1) := by decide
    have := this (o % 64) (Nat.mod_lt _ (by decide)) (by omega)
    rw [sdec_low] at this
    cases b <;> simp [Singles.ans, this]
theorem product (σ : Pair → Int) (h : ∀ w p q, ∀ o ∈ runs (T.fm w p q), σ p = val 7 o) : Product T.world σ 0 := fun w p q =>
  sure_of (h := by simpa using runs_ne _) fun o ho => by
    have a := h w p q o ho
    have : ∀ o, o < 64 → val 7 o * (sg (fdec o).xx * (sg (fdec o).yy * sg (fdec o).zz)) = 1 := by decide
    have := this (o % 64) (Nat.mod_lt _ (by decide))
    unfold val at this a; rw [par_low _ (by decide), fdec_low] at this
    rw [a]; exact this
theorem repeatable (h : ∀ w k q, ∀ o ∈ runs (T.fm (T.rd k w) (of k) q), val (if k then 36 else 20) o = 1) : Repeatable T.world 0 := fun w k q =>
  sure_of (h := by simpa using runs_ne _) fun o ho => by
    have a := h w k q o ho
    have : ∀ o, o < 64 → ∀ k : Bool, sg (if k then (fdec o).m else (fdec o).n) * sg (fdec o).zz = val (if k then 36 else 20) o := by decide
    have := this (o % 64) (Nat.mod_lt _ (by decide)) k
    unfold val at this a; rw [par_low _ (by cases k <;> decide), fdec_low] at this
    rw [← a]; exact this
theorem sumRule (h : ∀ w p A q t i j, same (T.fm w p q) (fmask (some A) t i j) (T.sm w (ask p A q)) (pmask p t i j) = true) : SumRule T.world 0 := fun w p A q t i j =>
  fs (fun o => fdec_prod o _ _ _ _) (fun o => by rw [sdec_prod]; cases p <;> exact sdec_all o _ _ _ _ _) (h w p A q t i j)
theorem silent (h : ∀ w p c q i j, same (T.fm w p q) (fmask c false i j) (T.fm w p .Z) (fmask c false i j) = true) : Silent T.world 0 := fun w p c q q' i j => by
  have a : Near ((fLaw (T.fm w p q)).avg fun x => x.prod c false i j) ((fLaw (T.fm w p .Z)).avg fun x => x.prod c false i j) 0 := ff (fun o => fdec_prod o _ _ _ _) (fun o => fdec_prod o _ _ _ _) (h w p c q i j)
  have b : Near ((fLaw (T.fm w p q')).avg fun x => x.prod c false i j) ((fLaw (T.fm w p .Z)).avg fun x => x.prod c false i j) 0 := ff (fun o => fdec_prod o _ _ _ _) (fun o => fdec_prod o _ _ _ _) (h w p c q' i j)
  show Near ((fLaw (T.fm w p q)).avg _) ((fLaw (T.fm w p q')).avg _) 0
  unfold Near at *; grind
theorem gentlePair (h : ∀ w k c q t j, same (T.fm (T.rd k w) (of k) q) (fmask c t (k && j) (!k && j)) (T.fm w (of k) q) (fmask c t (k && j) (!k && j)) = true) : GentlePair T.world 0 :=
  fun w k c q t j => ff (fun o => fdec_prod o _ _ _ _) (fun o => fdec_prod o _ _ _ _) (h w k c q t j)
theorem gentleOverlap (h : ∀ w k q t1 t2 t3 j, same (T.sm (T.rd k w) (ask (of k) .Z q)) (smask t1 t2 t3 (k && j) (!k && j)) (T.sm w (ask (of k) .Z q)) (smask t1 t2 t3 (k && j) (!k && j)) = true) :
    GentleOverlap T.world 0 := fun w k q t1 t2 t3 j => ss (fun o => sdec_all o _ _ _ _ _) (fun o => sdec_all o _ _ _ _ _) (h w k q t1 t2 t3 j)
/-- the old table with the sign of body 1's answer changed where needed is the new one, outcome by outcome -/
def flip1 (a : Ax) (o : Nat) : Nat := match a with | .Y => Nat.xor o 1 | _ => o
theorem flip_all' : ∀ o, o < 64 → ∀ a t1 t2 t3 i j, val (smask t1 t2 t3 i j) (flip1 a o) = (if t1 then (back a).2 else 1) * val (smask t1 t2 t3 i j) o := by decide +kernel
theorem flip_all (o : Nat) (a : Ax) (t1 t2 t3 i j : Bool) : val (smask t1 t2 t3 i j) (flip1 a o) = (if t1 then (back a).2 else 1) * val (smask t1 t2 t3 i j) o := by
  have m : ∀ t1 t2 t3 i j, smask t1 t2 t3 i j < 64 := by decide
  have k := flip_all' (o % 64) (Nat.mod_lt _ (by decide)) a t1 t2 t3 i j
  have f : flip1 a (o % 64) = flip1 a o % 64 := by
    cases a <;> simp only [flip1]
    show (o % 2 ^ 6) ^^^ 1 = (o ^^^ 1) % 2 ^ 6
    rw [Nat.xor_mod_two_pow]
  rw [f] at k; unfold val at *; rw [par_low _ (m _ _ _ _ _), par_low _ (m _ _ _ _ _)] at k; exact k
theorem turn (h : ∀ w a b c, (runs (T.sm (T.at' T.tu w) (a, b, c))).isPerm ((runs (T.sm w ((back a).1, b, c))).map (flip1 a)) = true) : Turn T.world .one 0 := fun w q t1 t2 t3 i j => by
  obtain ⟨a, b, c⟩ := q
  have p := List.isPerm_iff.1 (h w a b c)
  refine near_of (by simpa using runs_ne _) (by simpa using runs_ne _) ?_
  rw [total_dec _ _ _ _ (fun o => sdec_all o _ _ _ _ _)]
  simp only [List.length_map]
  have e : psum (runs (T.sm (T.at' T.tu w) (a, b, c))) (smask t1 t2 t3 i j) = total ((runs (T.sm w ((back a).1, b, c))).map sdec) fun x => sign .one (a, b, c) t1 t2 t3 * x.all t1 t2 t3 i j := by
    rw [psum_total]; unfold total
    have := p.map (val (smask t1 t2 t3 i j))
    rw [perm_sum this, List.map_map, List.map_map]; congr 1
    refine List.map_congr_left fun o ho => ?_
    show val _ (flip1 a o) = _ * (sdec o).all t1 t2 t3 i j
    rw [flip_all o, sdec_all o]; rfl
  have l : (runs (T.sm (T.at' T.tu w) (a, b, c))).length = (runs (T.sm w ((back a).1, b, c))).length := by simpa using p.length_eq
  show psum (runs (T.sm (T.at' T.tu w) (a, b, c))) (smask t1 t2 t3 i j) * ((runs (T.sm w ((back a).1, b, c))).length : Int) =
    (total ((runs (T.sm w ((back a).1, b, c))).map sdec) fun x => sign .one (a, b, c) t1 t2 t3 * x.all t1 t2 t3 i j) * ((runs (T.sm (T.at' T.tu w) (a, b, c))).length : Int)
  rw [e, l]
end Table
end Three
