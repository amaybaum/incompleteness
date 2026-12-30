# LEAN: report 2 (Breaks, Give)
Lean 4.33 with Mathlib, no errors, no `sorry`, no `native_decide`, only the three usual axioms. The joint act in Breaks is BUILD's (section 3), as is the form of the reciprocity statement (section 2); the proofs are new. Processor in total: 121 of 300 s.

| Statement | Lean name | Exact premises |
|---|---|---|
| **The PAIR (x, p) is one fact:** the regions {(1,0,0),(0,0,0)} and {(2,0,0),(-1,0,0)} each give both digits, at one moment, after 2 steps | `Breaks.pair_is_fact`, details `four_cells` | rounded rule, q = 2, infinite cubic lattice Z^3. Of every cell outside the record exactly ONE digit is prescribed: first coordinate >= 1: "now" of even, "before" of odd cells; elsewhere the other way round. Prescribed values 0, except now(2,0,0) = before(3,0,0) = before(-2,0,0) = 1. All other digits and the record arbitrary |
| Every choice of the other digits and every record occurs in the class | `Breaks.every_choice` | - |
| Control: with the additive rule and the same class, "before" of the record cell after 2 steps isn't settled by the record; it depends on now(1,0,0) | `Breaks.additive_differs` | two explicit starts |
| **Reciprocity:** over one link r-s in one step, X_s' = X_s + X_r + (other neighbours of s), P_r' = P_r + P_s + (other neighbours of r), X_r' = X_r, P_s' = P_s | `Give.reciprocal` | additive rule, any graph with finitely many neighbours per cell, any commutative group (every q). X_r = now r, P_r = -before r, X_s = -before s, P_s = now s; afterwards X_r' = before r, P_r' = now r, X_s' = now s, P_s' = before s. An identity for each single state, so also for linked cells |
| Control: without a link neither transfer takes place | `Give.no_link` | same |
| **The catch:** two laws that agree on the updates of one world give the same digits in this world for ever, whatever they do in the other | `Give.other_law` | laws "next = F t n (now) - before", may depend on site and moment; the first reads only sites of the other colour; two-colouring |
| The two receiving digits (X at s, P at r) always lie in different worlds | `Give.transfers_apart` | r and s have different colours |
| The transfer of X stays as it is if the law is changed in any way in the world that receives P | `Give.X_without_P` | same start, same two-coloured lattice |

**What this means.** The class that protects under the additive rule (`Exclude.pair_no_fact`) doesn't protect under the rounded rule: the single unprescribed digit that enters, now(1,0,0), is rounded away, as floor((0+1)/3) = floor((1+1)/3) = 0. For the additive rule the two directions are carried by one coupling in the formula, but on a two-coloured lattice either can be changed without the other.

**With the coordinator's reading of T5** (the pair is ONE fact): `Exclude.pair_no_fact` proves that no such fact exists in the class for the additive rule at one moment (finite graph with symmetric links, q prime, start uniform on the class). `Overlap.lean` is then no counterexample, but shows that x and p can each be a fact there.

**Not proved.** Breaks for q >= 3; that the control's class forbids the pair on the infinite lattice (`pair_no_fact` is for finite graphs); that other class choices also fail under the rounded rule (one is enough to refute the general protection). `reciprocal` says nothing about readability afterwards: the other neighbours' sums must be known for that.
