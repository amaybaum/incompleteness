# REPORT I4 — What of the past stays recoverable, and what that means for measurement

**Answer first.** In the released rule nothing is lost. The past of a cell spreads out at one cell per step, and only the holders change.
What a *part* of the world can recover depends on how the supply cells were prepared, not on the act of observing.
Each cell carries a pair: previous and current value. The rule preserves a pairing between these two (Lean).
This gives one exact law: *what the rest of the world can recover is what commutes with everything the reader can recover*.
It holds if and as long as each supply cell starts with exactly one of its two values known (or an equivalent commuting set: "half-known").
- **Hides exactly as much as quantum complementarity:** half-known supply, reciprocal linear rule. For odd q all tables of commuting readings
  then equal those of a real quantum model (one q-level system per cell).
- **Hides less:** some supply cell is fully known (for example at rest at zero), or the coupling is not reciprocal, or the rule is nonlinear.
  Then two readers can both own both conjugate values.
- **Hides more:** supply cells of unknown state, a missing clock, or a reader that misses one cell at the edge of the light cone.
Complementarity is therefore **not** a consequence of being an embedded observer here. It is bought by a condition on the initial supply.
The papers' own copy results (SM 4.1.2) start from fully fixed surroundings: that is the "hides less" case.

"Quantity" = linear combination of initial values. m = number of target cells. Excess e = (held by reader) + (held by rest) - 2m.

| Mechanism | Law | Result | Status | Extras charged |
|---|---|---|---|---|
| reader against rest | released rule; any coefficient; any symmetric linear coupling, all q, d | half-known supply: e = 0 always | paper + calc (1044/1044 rank cases); core step Lean | uniform target; half-known supply, log q per cell |
| same, f fully known pairs, g unknown pairs | same, q prime | -2g <= e <= 2f, both ends reached | paper + calc | full pair costs 2 log q |
| record held twice | same | two disjoint holders share only commuting quantities | Lean + paper | commuting supply |
| present moment of the whole world | same | shows exactly half of the past, commuting, at every t; two successive slices show all | paper + calc | half-known supply |
| private holding | same | one reader may hold both values, but only alone | paper + calc | reader must keep both slots |
| two-slot reading ("larger apparatus") | same | undoes the disturbance; not allowed in quantum theory if the record is read too | calc (exact) | access to pointer's other slot |
| no reciprocity | directed coupling | e up to 2 with half-known supply | calc | changed law |
| rounded rule | floor(sum/2), 3x3, q=3 (d=2 version of SM 4.1) | e from -0.135 to +0.200 log q | calc | none beyond supply |
| on-site nonlinearity | released + c^2 | e up to +0.205 log q | calc | changed law |

**Trace of the past (one target cell, half-known supply).**
- *Apparatus:* a reader of v cells holds at most 2v quantities. *Waste and environment* hold everything that commutes with these, exactly.
- *Forgetting:* what the reader has lost entirely, the rest holds entirely. On a ring the full pair sits in the arc |n| <= t-1 (c known) or
  |n| <= t (p known). Take away one edge cell on each side: one quantity is gone, and the remaining data say nothing about it (all or nothing).
- *Supply:* N lasting shared records need at least N known values, N log q of order. Half-known cells suffice.
- *Clock:* a decoder that must work at t and t+1 recovers 0 quantities (half-known), 1 (fully known), 2 with a clock (whole ring of 12).
- *References:* the known supply values must be known to the reader. If only another holder has them, count that holder as part of the reader.
- *Later readers:* any two disjoint later readers agree only on commuting quantities (144 cases, 0 exceptions).

**Enlargement.** A larger reader gains, the rest loses the matching part. Under half-known supply no enlargement breaks the law for shared records.
**Repeated use.** Read c, then p, then c. Third equals first with probability 1/3 (half-known, q=3), 1 (fully known). Quantum qutrits give the
same table as half-known.
**Selection.** Given records "c, then p", the pair *between* the two readings is fully certain in retrospect. That does not help prediction:
the next c is random. The value of p *before* the first reading stays unknown. Retrospective certainty is no violation of complementarity.

**Strongest construction.** The matched experiment: d=2, q=3, L=5, released rule, target beside the holder cell, read at t=3.
Same law, same cells, same time; only the supply differs. Fully fixed rest: holder 2, rest 2. Half-known rest: holder 0, rest 2. Unknown: 0 and 0.
Smaller, but not native: one target cell and one supply cell mixed to sum and difference gives 2+2, 1+1, 0+0.

**Strongest obstruction.** The condition "no supply cell fully known" is not supplied by the rule. The linear rule conserves the number of
fully known pairs: it neither makes nor removes them. The amount of order does not decide either: with equal order (7 log q), all half-known gives
e = 0 always; one full plus one unknown cell gives e from -2 to 2. A world that starts at rest has no complementarity at all.

**Strongest counterexample to my own answer.** The nonlinear rules. The rounded rule breaks the law in both directions with half-known supply.
In bits the excess grows with q in a small half-sum version (0.55 to 0.68 bit for q = 3 to 9); as a share of log q it falls (0.35 to 0.21).
With controlled nonlinear kicks two half-known cells can be turned into one fully known cell (group computation).
So the exact law belongs to linear reciprocal rules. Whether it survives approximately at large q under the rounded rule is *open*.

**Non-quantum model with the same restriction.** The released rule itself with half-known supply. It is a local classical model (of the kind known in
the literature as "epistemically restricted"; I knew that idea beforehand, from general reading, not from this project).
Equal hiding does not make it quantum. For q = 2 it hides the same sets, yet meets at most 3 of the 4 three-cell parity rules that quantum theory
meets together. For odd q the difference must come from non-linear (non-stabiliser) preparations or readings. I did not test these.

**What this means for measurement.**
1. An objective record, one that two separate readers can have, obeys complementarity automatically under half-known supply.
2. A private two-slot holding does not. Classical both-values knowledge exists there, but it cannot be shared or copied out.
3. Disturbance is reciprocity: the pointer's unknown slot is written back into the target. Without reciprocity there is no such price.
4. The amount hidden does not identify quantum theory. Correlations are a separate test.

**Predicted wrongly.** (i) Clock test, fully known supply: I expected 2 quantities, found 1. (ii) I expected the whole light cone to be needed for
the pair in every supply; with a fully known supply one cell is enough. (iii) I guessed no fall of the rounded excess with q; it falls in units of log q.
My other sealed predictions held.

**Additional assumptions.** Target uniform and independent of the supply. Finite tori, synchronous global clock, known law, exact arithmetic, perfect
access to cells in a region. The conjugate pair is (previous, current) of one cell. This is a different coding from Main 3.2, where each
slot has its own quantum system and the two values commute. The gates of the repeat test and the splitter are placed by hand.
Existence of the quantum evolution for odd q is a known theorem that I used from memory.

**Not done.** The common experiment in full: no formation probability, arrival rate or useful lifetime. My recorders are prebuilt.
I did not show that durable patterns exist in the released rule, or that any natural process prepares half-known supply.
The rounded tests are d=2 and ring versions, not the d=3 rule floor(sum/3).

**Next test most likely to change the answer.** Let observers *form* from a stated random background and measure the state of the supply they actually
use: is it half-known, fully known or unknown? If formation tends to deliver half-known cells, complementarity would be explained.
If it delivers fully known cells, the law fails in practice. Second: the d=3 rounded rule, excess per log q as q grows.

**Runs.** 12 attempted, 12 finished; 17.1 of 200 processor seconds; all controls passed. Four sheets sealed before their runs.
