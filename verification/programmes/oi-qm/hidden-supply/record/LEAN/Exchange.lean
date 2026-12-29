import CycleBase

/-! # OPP's exception: exchanging cells alone never opens the second digit

Any pool `J` of cells `(x, p)`. All `x` are known at the start, all `p` are open. -/
namespace Exchange
open Finset Cycle

variable {K J : Type*} [Field K] [DecidableEq J]

/-- What insiders and machine do, steered by facts in any way: `check k seat`: any five different cells are
taken as the block (so cells may be exchanged at will before every check), check `k` of the code becomes a
fact, and the five cells get that check's kick; `shift`: any correction or damage of any cell. -/
inductive Plan (K J : Type*)
  | stop
  | check (k : Fin 4) (seat : Fin 5 ↪ J) (next : K → Plan K J)
  | shift (j : J) (e : K × K) (next : Plan K J)

/-- the block's new contents written back into the pool -/
noncomputable def back (seat : Fin 5 ↪ J) (c : Block K) (z : J → K × K) : J → K × K := fun j =>
  if h : ∃ i, seat i = j then c h.choose else z j

/-- the facts. `d`: the digit that kicks, ANY function of the facts so far: from any store, known or not. -/
noncomputable def run (d : List K → K) : Plan K J → List K → (J → K × K) → List K
  | .stop, h, _ => h
  | .check k seat next, h, z =>
    let f := S k fun i => z (seat i)
    run d (next f) (h ++ [f]) (back seat (kick k (d h) fun i => z (seat i)) z)
  | .shift j e next, h, z => run d next h fun l => if l = j then z l + e else z l

/-- one amount added to the `p` of EVERY cell -/
def lift (a : K) (z : J → K × K) : J → K × K := fun j => ((z j).1, (z j).2 + a)

omit [DecidableEq J] in
/-- no check notices it, because the coefficients of every check add up to 0 -/
theorem check_blind (k : Fin 4) (a : K) (z : J → K × K) (seat : Fin 5 ↪ J) :
    (S k fun i => lift a z (seat i)) = S k fun i => z (seat i) := by
  simp only [S, lift, mul_add, ← add_assoc, Finset.sum_add_distrib, ← Finset.sum_mul]
  rw [code_pairs.2.2.1 k]; ring

/-- **No fact ever changes**, whatever the plan, the exchanges and the kicks. -/
theorem facts_blind (d : List K → K) (a : K) (t : Plan K J) : ∀ (h : List K) (z : J → K × K),
    run d t h (lift a z) = run d t h z := by
  induction t with
  | stop => intro h z; rfl
  | check k seat next ih =>
    intro h z
    have e : back seat (kick k (d h) fun i => lift a z (seat i)) (lift a z)
        = lift a (back seat (kick k (d h) fun i => z (seat i)) z) := by
      funext j
      by_cases c : ∃ i, seat i = j
      · simp only [back, lift, dif_pos c, kick]; refine Prod.ext rfl ?_; simp only; ring
      · simp only [back, lift, dif_neg c]
    simp only [run]
    rw [check_blind, e, ih]
  | shift j e next ih =>
    intro h z
    have : (fun l => if l = j then lift a z l + e else lift a z l) = lift a fun l => if l = j then z l + e else z l := by
      funext l
      by_cases c : l = j
      · simp only [lift, if_pos c]; refine Prod.ext rfl ?_; simp only [Prod.snd_add]; ring
      · simp only [lift, if_neg c]
    simp only [run]
    rw [this, ih]

variable [Fintype K] [DecidableEq K] [Fintype J]

/-- **One digit stays hidden for ever.** Start: all `x` known (`x0`), all `p` open. After any history `h` of any
plan, for any cell `j`: a guess `g` of its `p` at the start is right in at most the share `1/q` of the starts
that fit. -/
theorem one_digit_hidden (d : List K → K) (t : Plan K J) (x0 : J → K) (h : List K) (j : J) (g : K) :
    (univ.filter fun p : J → K => run d t [] (fun i => (x0 i, p i)) = h ∧ p j = g).card * Fintype.card K
      ≤ (univ.filter fun p : J → K => run d t [] (fun i => (x0 i, p i)) = h).card := by
  rw [← Finset.card_univ (α := K), ← Finset.card_product]
  refine Finset.card_le_card_of_injOn (fun w => fun i => w.1 i + w.2) (fun w hw => ?_) ?_
  · have hw := (Finset.mem_filter.1 (Finset.mem_product.1 hw).1).2
    refine Finset.mem_coe.2 (Finset.mem_filter.2 ⟨Finset.mem_univ _, ?_⟩)
    rw [← hw.1]
    exact facts_blind d w.2 t [] fun i => (x0 i, w.1 i)
  · rintro ⟨p, a⟩ hp ⟨p', a'⟩ hp' e
    have h1 : p j = g := (Finset.mem_filter.1 (Finset.mem_product.1 (Finset.mem_coe.1 hp)).1).2.2
    have h2 : p' j = g := (Finset.mem_filter.1 (Finset.mem_product.1 (Finset.mem_coe.1 hp')).1).2.2
    have e : (fun i => p i + a) = fun i => p' i + a' := e
    have ea : a = a' := by
      have : p j + a = p' j + a' := congrFun e j
      rw [h1, h2] at this; exact add_left_cancel this
    subst ea
    have : p = p' := funext fun i => add_right_cancel (show p i + a = p' i + a from congrFun e i)
    rw [this]

omit [DecidableEq J] [Fintype K] [DecidableEq K] [Fintype J] in
/-- **Control: one cell read differently ends it.** The `p` of a single cell does notice the lift. -/
theorem control_single (a : K) (ha : a ≠ 0) (z : J → K × K) (j : J) : (lift a z j).2 ≠ (z j).2 := by
  simp [lift, ha]

end Exchange

#print axioms Exchange.facts_blind
#print axioms Exchange.one_digit_hidden
