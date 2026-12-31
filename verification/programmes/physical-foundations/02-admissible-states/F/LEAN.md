# F: Lean (core 4.33.0; no sorry, no own axioms; `propext`, `Quot.sound` only)
**D.lean against the report**
| Theorem | Verdict |
|---|---|
| `exchange_needs_noncommuting` | Matches T1. Assumes T0 = 0, not linear or one-to-one. Existence of P is a hypothesis. Spin and mass corollaries aren't in Lean |
| `no_time_space_swap` | Correct, but only for a·x² − b(t²+y²) without cross term, integer a, b. It isn't T2 (finite group, invariant ℓ), which has no Lean proof |
| `swap_ok_in_one_dim` | Control for the form, not for a law |

**F.lean**
| Paper statement | Lean statement | Not covered |
|---|---|---|
| Exchanging a space axis with the short axis, for the net and the links together, reverses every square in their plane, at any coupling | `plaq_swap`: plaq(swp U)(n) = inv(plaq U (n₂,n₁)), values non-commuting | staple sums, the step E, U, traces, ring, stability, speeds, states |
| The exchange maps the free matter step to the light step only at equal strength | `swap_step_iff`: exchange commutes with the pair step on all states ⇔ κ = κ′ (the ⇒ is the failing broken version) | one space axis, integers, no interaction |
| A cone in 2+1 can be symmetric under t↔x, with both normals timelike | `tilted_cone_swap`: form 8(ω+k)²−(ω−k)²−q² | the law itself (REVIEW-D point 3, α = β = ½); its stability is by hand |

Lean checks these implications, not the physical reading.
