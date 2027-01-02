import Capacity
/-!
What every deterministic law with capacity AND a half-step must do (uses `World`, `Cap`, `Exchange` of #2150, depth/HD).
`Hid`: hidden states behind a world.  The contact with question q and push h reads `ans` and moves the hidden state by `step`.
The hidden state may contain anything: carriers, surroundings, pointers, clocks, far links.
-/
namespace Q
open HD
variable {Qu : Type} {om : Qu → Qu → Bool} {W : World Qu om}
/-- hidden states Λ and pushes H behind the world W.  `sup s l` = the hidden state can be l when preparation s is at hand. -/
structure Hid (W : World Qu om) (Λ H : Type) where
  sup : W.P → Λ → Prop
  ans : Qu → H → Λ → Bool
  step : Qu → H → Λ → Λ
  ok : ∀ s l, sup s l → ∀ q h, W.poss s q (ans q h l) ∧ sup (W.next s q (ans q h l)) (step q h l)
variable {Λ H : Type} (D : Hid W Λ H)
theorem Hid.sure {s l q a} (hs : D.sup s l) (h : Sure W s q a) (x : H) : D.ans q x l = a := h _ (D.ok s l hs q x).1
theorem Hid.go {s l q a} (hs : D.sup s l) (h : Sure W s q a) (x : H) : W.poss s q a ∧ D.sup (W.next s q a) (D.step q x l) := by
  have := D.ok s l hs q x; rwa [D.sure hs h x] at this
/-- p, q, r certain in THREE DIFFERENT preparations that share one hidden state: their answers still obey the line's constant -/
theorem Hid.cross [Nonempty H] {p q r : Qu} {K} (f : Fixed W p q r K) (pq : om p q = false) (pr : om p r = false) (rp : om r p = false)
    (rq : om r q = false) {s t u l a b c} (hs : D.sup s l) (ht : D.sup t l) (hu : D.sup u l)
    (sa : Sure W s p a) (tb : Sure W t q b) (uc : Sure W u r c) : (a ^^ b ^^ c) = K := by
  obtain ⟨x⟩ := ‹Nonempty H›
  have e := D.sure hs sa x
  have t1 := D.ok t l ht p x; have u1 := D.ok u l hu p x; rw [e] at t1 u1
  have tp := sure_next t1.1; have tq := gentle pq t1.1 tb; have ur := gentle pr u1.1 uc
  have e2 := D.sure u1.2 ur x
  have t2 := D.ok _ _ t1.2 r x; rw [e2] at t2
  exact f _ _ _ _ (gentle rp t2.1 tp) (gentle rq t2.1 tq) (sure_next t2.1)
/-- two certain answers on a line make the third certain -/
theorem third_sure {p q r : Qu} {K} (f : Fixed W p q r K) (rp : om r p = false) (rq : om r q = false) {s a b}
    (sa : Sure W s p a) (sb : Sure W s q b) : Sure W s r (a ^^ b ^^ K) := by
  intro c hc
  have := f _ _ _ _ (gentle rp hc sa) (gentle rq hc sb) (sure_next hc)
  rw [← this]; cases a <;> cases b <;> cases c <;> rfl

theorem bits1 : ∀ a b a' b' a'' b'' k0 k1 k5 : Bool, (k0 ^^ k1 ^^ (a ^^ b' ^^ b'') ^^ (a' ^^ b ^^ a'') ^^
    (a ^^ b ^^ k0 ^^ (a' ^^ b' ^^ k1) ^^ (a'' ^^ b'' ^^ k5)) ^^ k5) ≠ true := by decide
theorem bits2 : ∀ a b c x k : Bool, x = (a ^^ b ^^ c ^^ (a ^^ x ^^ (c ^^ b ^^ k) ^^ k)) := by decide
theorem bits3 : ∀ a b c d k0 k1 k2 k3 k4 k5 : Bool, (k0 ^^ k1 ^^ k2 ^^ k3 ^^ k4 ^^ k5) = true →
    (c ^^ k3 ^^ (b ^^ k2) ^^ k5) = (a ^^ k0 ^^ (d ^^ k1) ^^ k4) → (a ^^ b ^^ c ^^ d) = true := by decide
abbrev Two := Fin 4 × Fin 4
variable {V : World Two om2}
/-- "the pair has been settled by the questions p and q": both answers are certain -/
def Settled (V : World Two om2) (p q : Two) (s : V.P) : Prop := (∃ a, Sure V s p a) ∧ ∃ b, Sure V s q b
/-- **No hidden state is common to the three ways of settling a pair** (X₁ and X₂; Z₁ and Z₂; ZX and XZ), once the six constants add up to 1. -/
theorem no_common_state [Nonempty H] (D : Hid V Λ H) {K} (L : Lines V Prod.mk K)
    (odd : (K 0 ^^ K 1 ^^ K 2 ^^ K 3 ^^ K 4 ^^ K 5) = true) {s t u l} (hs : D.sup s l) (ht : D.sup t l) (hu : D.sup u l)
    (S : Settled V (1,0) (0,1) s) (T : Settled V (2,0) (0,2) t) (U : Settled V (2,1) (1,2) u) : False := by
  obtain ⟨⟨a, ha⟩, b, hb⟩ := S; obtain ⟨⟨a', ha'⟩, b', hb'⟩ := T; obtain ⟨⟨a'', ha''⟩, b'', hb''⟩ := U
  have c := third_sure L.l0 (by decide) (by decide) ha hb
  have c' := third_sure L.l1 (by decide) (by decide) ha' hb'
  have c'' := third_sure L.l5 (by decide) (by decide) ha'' hb''
  have e2 := D.cross L.l2 (by decide) (by decide) (by decide) (by decide) hs ht hu ha hb' hb''
  have e3 := D.cross L.l3 (by decide) (by decide) (by decide) (by decide) ht hs hu ha' hb ha''
  have e4 := D.cross L.l4 (by decide) (by decide) (by decide) (by decide) hs ht hu c c' c''
  rw [← e2, ← e3, ← e4] at odd
  exact bits1 _ _ _ _ _ _ _ _ _ odd
/-- p certain in one preparation, q in another, both sharing the hidden state l: whatever l answers to the third question r of their line obeys the constant -/
theorem Hid.pair {p q r : Qu} {K} (D : Hid W Λ H) (f : Fixed W p q r K) (pq : om p q = false) (pr : om p r = false) (rp : om r p = false) (rq : om r q = false)
    {s u l a b} (hs : D.sup s l) (hu : D.sup u l) (sa : Sure W s p a) (ub : Sure W u q b) (x : H) : (a ^^ b ^^ D.ans r x l) = K := by
  have s1 := D.ok s l hs r x; have u1 := D.ok u l hu r x
  generalize D.ans r x l = c at s1 u1 ⊢
  have sp := gentle rp s1.1 sa; have uq := gentle rq u1.1 ub; have ur := sure_next u1.1
  have u2 := D.ok _ _ u1.2 p x; rw [D.sure s1.2 sp x] at u2
  exact f _ _ _ _ (sure_next u2.1) (gentle pq u2.1 uq) (gentle pr u2.1 ur)
theorem bits4 : ∀ a b a' b' y k0 k1 k2 k3 : Bool, (k0 ^^ k1 ^^ k2 ^^ k3 ^^ ((a ^^ b ^^ k0) ^^ (a' ^^ b' ^^ k1) ^^ y) ^^ ((a' ^^ b ^^ k3) ^^ (a ^^ b' ^^ k2) ^^ y)) ≠ true := by decide
/-- **Single questions suffice.**  No hidden state is common to four preparations settled by X₁,X₂ · X₁,Z₂ · Z₁,X₂ · Z₁,Z₂, each carrier asked on its own. -/
theorem no_common_single [Nonempty H] (D : Hid V Λ H) {K} (L : Lines V Prod.mk K) (odd : (K 0 ^^ K 1 ^^ K 2 ^^ K 3 ^^ K 4 ^^ K 5) = true) {s t u v l}
    (hs : D.sup s l) (ht : D.sup t l) (hu : D.sup u l) (hv : D.sup v l)
    (S : Settled V (1,0) (0,1) s) (T : Settled V (1,0) (0,2) t) (U : Settled V (2,0) (0,1) u) (Y : Settled V (2,0) (0,2) v) : False := by
  obtain ⟨x⟩ := id ‹Nonempty H›
  obtain ⟨⟨a, ha⟩, b, hb⟩ := S; obtain ⟨⟨a1, ha1⟩, b', hb'⟩ := T; obtain ⟨⟨a', ha'⟩, b1, hb1⟩ := U; obtain ⟨⟨a2, ha2⟩, b2, hb2⟩ := Y
  obtain rfl : a1 = a := by rw [← D.sure hs ha x, ← D.sure ht ha1 x]
  obtain rfl : b1 = b := by rw [← D.sure hs hb x, ← D.sure hu hb1 x]
  obtain rfl : a2 = a' := by rw [← D.sure hu ha' x, ← D.sure hv ha2 x]
  obtain rfl : b2 = b' := by rw [← D.sure ht hb' x, ← D.sure hv hb2 x]
  have e4 := D.pair L.l4 (by decide) (by decide) (by decide) (by decide) hs hv (third_sure L.l0 (by decide) (by decide) ha hb) (third_sure L.l1 (by decide) (by decide) ha2 hb2) x
  have e5 := D.pair L.l5 (by decide) (by decide) (by decide) (by decide) hu ht (third_sure L.l3 (by decide) (by decide) ha' hb1) (third_sure L.l2 (by decide) (by decide) ha1 hb') x
  rw [← e4, ← e5] at odd
  exact bits4 _ _ _ _ _ _ _ _ _ odd
/-- the four questions on single carriers that matter -/
def single (q : Two) : Prop := q = (1,0) ∨ q = (2,0) ∨ q = (0,1) ∨ q = (0,2)
/-- **A hidden state that every single question can lead back to does not exist.**  Let M be hidden states that occur, such that for X and Z on either
carrier each state of M can be the result of asking that question in a state of M.  Then capacity 4 and a half-step cannot both hold.
Nothing is assumed about the contacts of joint questions, nor about how the half-step is done. -/
theorem no_return [Nonempty V.P] [Nonempty H] (D : Hid V Λ H) (cap : Cap V 4) {act sX sZ} (h : Exchange V Prod.mk act sX sZ) (half : (sX ^^ sZ) = true)
    (M : Λ → Prop) (ne : ∃ l, M l) (occ : ∀ l, M l → ∃ s, D.sup s l) (back : ∀ q, single q → ∀ l, M l → ∃ m x, M m ∧ D.step q x m = l) : False := by
  obtain ⟨K, L, odd⟩ := capacity_and_half_step cap h half
  obtain ⟨l, hl⟩ := ne
  have settle : ∀ p q, single p → single q → om2 q p = false → ∃ s, D.sup s l ∧ Settled V p q s := by
    intro p q sp sq o
    obtain ⟨m, x, hm, e⟩ := back q sq l hl; obtain ⟨n, y, hn, e'⟩ := back p sp m hm
    obtain ⟨s, hs⟩ := occ n hn
    have g1 := D.ok s n hs p y; rw [e'] at g1
    have g2 := D.ok _ m g1.2 q x; rw [e] at g2
    exact ⟨_, g2.2, ⟨_, gentle o g2.1 (sure_next g1.1)⟩, _, sure_next g2.1⟩
  obtain ⟨s, hs, S⟩ := settle (1,0) (0,1) (by simp [single]) (by simp [single]) (by decide)
  obtain ⟨t, ht, T⟩ := settle (1,0) (0,2) (by simp [single]) (by simp [single]) (by decide)
  obtain ⟨u, hu, U⟩ := settle (2,0) (0,1) (by simp [single]) (by simp [single]) (by decide)
  obtain ⟨v, hv, Y⟩ := settle (2,0) (0,2) (by simp [single]) (by simp [single]) (by decide)
  exact no_common_single D L odd hs ht hu hv S T U Y
/-- **Shuffling laws.**  Finitely many hidden states, and the contact of each SINGLE question, at each value of the push, sends different hidden
states to different hidden states.  Then capacity 4 and a half-step cannot both hold, for any start. -/
theorem no_shuffling_law [Nonempty V.P] [Nonempty H] [Finite Λ] (D : Hid V Λ H) (cap : Cap V 4) {act sX sZ}
    (h : Exchange V Prod.mk act sX sZ) (half : (sX ^^ sZ) = true) (occ : ∃ s l, D.sup s l)
    (one : ∀ q, single q → ∀ x, Function.Injective (D.step q x))
    : False := by
  obtain ⟨x⟩ := id ‹Nonempty H›
  obtain ⟨s, l, hsl⟩ := occ
  refine no_return D cap h half (fun l => ∃ s, D.sup s l) ⟨l, s, hsl⟩ (fun _ h => h) (fun q sq l hl => ?_)
  let g : {l // ∃ s, D.sup s l} → {l // ∃ s, D.sup s l} := fun m => ⟨D.step q x m.1, by obtain ⟨s, hs⟩ := m.2; exact ⟨_, (D.ok s _ hs q x).2⟩⟩
  have gi : Function.Injective g := fun a b e => Subtype.ext (one q sq x (congrArg Subtype.val e))
  obtain ⟨m, hm⟩ := Finite.surjective_of_injective gi ⟨l, hl⟩
  exact ⟨m.1, x, m.2, congrArg Subtype.val hm⟩
open Classical in
/-- Not empty: every world has hidden states of this kind (the hidden state is then the preparation itself, the push supplies open answers). -/
noncomputable def ownHid (W : World Qu om) : Hid W W.P Bool where
  sup s l := s = l
  ans q h l := if W.poss l q h then h else !h
  step q h l := W.next l q (if W.poss l q h then h else !h)
  ok := by
    rintro s _ rfl q h
    refine ⟨?_, rfl⟩
    by_cases k : W.poss s q h
    · simpa [k] using k
    · obtain ⟨a, ha⟩ := W.ans s q
      have : a = !h := by cases a <;> cases h <;> first | rfl | exact (k ha).elim
      simpa [k, this] using this ▸ ha

/-! ### Comparison values -/
/-- **Three certain comparisons force the fourth.**  Only capacity and the ordinary conditions are used (no half-step). -/
theorem fourth_forced (cap : Cap V 4) : ∃ k, ∀ s a b c, Sure V s (1,1) a → Sure V s (1,2) b → Sure V s (2,1) c → Sure V s (2,2) (a ^^ b ^^ c ^^ k) := by
  obtain ⟨K, L⟩ := capacity_lines cap
  refine ⟨K 4 ^^ K 5, fun s a b c h1 h2 h3 x hx => ?_⟩
  have y := third_sure L.l5 (by decide) (by decide) h3 h2
  have := L.l4 _ _ _ _ (gentle (by decide) hx h1) (sure_next hx) (gentle (by decide) hx y)
  rw [← this]; exact bits2 _ _ _ _ _
/-- With a half-step the forced fourth value is the WRONG one for ordinary answers: counted against the single answers, the four comparisons
add up to 1.  Such a preparation has Bell value 4. -/
theorem forced_to_four [Nonempty V.P] (cap : Cap V 4) {act sX sZ} (h : Exchange V Prod.mk act sX sZ) (half : (sX ^^ sZ) = true) :
    ∃ e : Fin 4 → Fin 4 → Bool, (∀ a b, (a = 1 ∨ a = 2) → (b = 1 ∨ b = 2) → Fixed V (a,0) (0,b) (a,b) (e a b)) ∧
      ∀ s a b c d, Sure V s (1,1) (a ^^ e 1 1) → Sure V s (1,2) (b ^^ e 1 2) → Sure V s (2,1) (c ^^ e 2 1) → Sure V s (2,2) (d ^^ e 2 2) →
        (a ^^ b ^^ c ^^ d) = true := by
  obtain ⟨K, L, odd⟩ := capacity_and_half_step cap h half
  refine ⟨fun a b => if a = 1 then (if b = 1 then K 0 else K 2) else (if b = 1 then K 3 else K 1), ?_, ?_⟩
  · rintro a b (rfl | rfl) (rfl | rfl)
    exacts [L.l0, L.l2, L.l3, L.l1]
  · intro s a b c d h1 h2 h3 h4
    have y := third_sure L.l5 (by decide) (by decide) h3 h2
    have z := third_sure L.l4 (by decide) (by decide) h1 h4
    exact bits3 _ _ _ _ _ _ _ _ _ _ odd (y.uniq z)
#print axioms no_common_state
#print axioms no_common_single
#print axioms no_return
#print axioms no_shuffling_law
#print axioms fourth_forced
#print axioms forced_to_four
end Q
