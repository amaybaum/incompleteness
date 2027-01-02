# U5. Errors without a source of randomness, and final escape

## 1. Answer
1. **In a closed reversible world "export raises the outside entropy" is false.** The total entropy of the outside changes by at most ln|O|, for ever [Lean]. What is needed is order that arrives. It leaves again, tied to the disorder.
2. **The right statement about export concerns the observer's own history.** The outside tells about the observer's own past states at least their entropy minus ln|O| [Lean]. No error model is used. An observer that keeps noticing new things must therefore leave a growing record of its own past outside. A message it still holds need not be in that record.
3. **Noise is replaced by reach.** If unknown neighbours can drive the observer from every state to every other, it forgets everything. In the rounded rule this holds for *every* finite region [Lean for "no protected record", proof for the forgetting]. The loss enters only through the surface.
4. **Final escape is a property of the preparation.** On a clean outside with spaced signals waste never returns [Lean, whatever happens below]. One wrong cell beside the exit makes signals return every six ticks for ever [Lean]. With randomly placed wrong cells of density ρ, return is typical: chance about 1 − e^(−10ρT) up to tick T [numerical].

## 2. Results
| | Statement | Support | Weakest point |
|---|---|---|---|
| T1 | O × arrivals → O × departures one-to-one: for every complete outgoing record exactly \|O\| pairs (first state, all arrivals) remain. Observer in a known state now: exactly one | [Lean] `candidates`, `known_now` | needs the *complete* record |
| T2 | I(own past states; departures) ≥ H(own past states) − ln\|O\|, any laws, arrivals may depend on each other | [Lean] `own_history_leaves` | each arrival meets O once |
| T3 | Outside entropy after any time ≤ outside entropy before + ln\|O\| | [Lean] `outside_total` | none; the converse is the same theorem backwards |
| T4 | Order before + arriving order = order of O + order visible in the departure + tie (departure; O). For fully unknown arrivals O never gains order, and loses none iff the departure is fully random and unrelated to O | [Lean] `order_account`, `harmless_iff` | one tick, arrival independent of O |
| T5 | Entropy of a region changes by at most ln(states of its neighbour cells) per tick | [Lean] `surface` | – |
| T6 | Rounded rule: a quantity of a finite region that no neighbour values can change is constant | [Lean] `no_vault` | neighbour values are treated as free |
| W1 | A train of outgoing signals runs unchanged iff its record is "free"; spacing is sufficient | [Lean] `train_iff`, `spaced_free` | stripes |
| W2 | Clean half-space above a plane, free record: at every later tick the half-space shows this record and nothing else, *whatever* happens below | [Lean] `never_returns` | nothing else may stand above |
| W3 | One signal + one wrong cell: endless return; the cell alone: clean | [Lean] `E_law`, `E_returns`, `lone_law` | the cell stands directly beside the exit |
| W4 | Finite number of wrong cells: a slab is hit for ever, or everything ends as two packets of constant thickness, one up and one down, at one cell per tick | [proof], one case [finite] | |
| W5 | Return at low density | [numerical, two programs] | extrapolation in T |

## 3. Statements and proofs
**Model.** One tick is a one-to-one map O × In → O × Out, possibly another at each tick. Arrivals are parts of the unknown start. No random numbers. V = all departures. A second-order rule with a finite region fits: the neighbours' values b choose a permutation σ_b of the region's states (T5, T6).

**What happens to B1, B2, B3**
- *B1.* T3 forbids a steady rise. Unknown arrivals must leave: if O is known up to h nats, then H(arrivals | V) ≤ h [proof from T1]. Supply: if the harmful arrivals shrink J(O) by a factor κ < 1 per tick, order ≥ (1−κ)J0 must arrive per tick, and J(O_T) ≤ κ^T J_0 + c ln q/(1−κ) with c ordered cells per tick [proof from T4]. This order is not consumed. Summed over single departures it falls by exactly Σ I(O_{t+1}; V_t) + J(O_T) − J(O_0). An observer in a fixed known state spends none.
- *B2.* H(O_0,…,O_T) = H(O_0) + Σ I(O_{t+1}; U_t | earlier states), U_t = arrival. So own history = first state + everything noticed. With T2, all of it is told outside except ≤ ln|O|. More exactly: the past, given V, is never more uncertain than the present, given V.
- *B3.* O can hold ≤ ln|O| of a history that grows. If departures never return, the share it can ever read back goes to 0 [proof]. In a *finite* closed world with a fixed law everything comes back, since a permutation has finite order. There B3 is false [proof].

**The question about traces.** Observer in a known state now: yes, V is a complete record of what hit it, and also of its own first state and all states between. Must V contain traces of its *own* past? For one tick, I(O_t; V_t) = J(U_t) − J(V_t) + H(O_{t+1} | V_t, O_t). So with fully unknown arrivals an observer that notices nothing leaves no trace. Example: V = U xor O. The signal is changed, O is unharmed, V alone tells nothing about O [finite]. It would be read by someone who kept a copy of U. Traces are forced as soon as the own history has more entropy than O can hold.

**Which condition replaces "error with rate d on every cell"?** Let arrivals be independent of O and K the resulting chain on the states of O. K is doubly stochastic if the arrivals are fully unknown.
- No harm in a tick iff T4. Signals that pass through are of this kind.
- K forgets everything iff all states can reach each other and no clock survives [proof, standard]. Otherwise the class label, or the phase, is kept for ever without supply and without export: this is the general form of the counterexamples.
- *Noise as a special case:* arrival = (coin, fresh value), departure = (coin, old value). Not looking at the departure gives the kernel of U3 and U4. Their κ, noise limit and surface limit follow. Their "outside entropy" is the outside *without* this bath.
- *What does not carry over:* unknown signals enter through the surface. By T5 a region keeps J ≥ J_0 − t·b ln 2, so its life can grow like its size, not like ln(size). A known block in a fully random outside: centre exact until the front arrives, then lost at once (half-size 3, 6, 9, 12: spoiled at tick 4, 7, 10, 13) [numerical]. Independent errors with d = 1 % on all cells of a known cube need n·h(d/2) ≤ b ln 2 nats per tick, that is an edge of at most about 132 cells. For larger bodies such errors need a source *inside* [proof].

**T6, no vault.** g_t = any function of the slices t, t+1. If g_{t+1} = g_t for all values outside O, at all ticks, then g is constant. Proof: take the extreme cell s of O (largest x, then y, then z). Two of its upper neighbours can be set so that the third alone decides whether s toggles; this third one touches no other cell that is still bound. One tick forward with one setting and one back with the other flips s alone. So s becomes free, first in the older, then in the newer slice. Go on with the next cell. ∎ The same words give reach between all states without a clock. Hence with neighbours that are independent of O and show every pattern with probability ≥ ε at every tick, J(O_t) → 0 [proof]. Exact for 2×2×2 cells: 16 bits fall to 0.17 after 8 ticks, then by 0.65 per tick [finite].
*This does not say* that a real reacting outside supplies such neighbours. Given the neighbours' values, nothing is lost at all: O_0 follows from O_T and them.

**W2.** Wrong cells obey: a cell changes iff more of its two z neighbours are wrong than of its four side neighbours, or three more side ones [Lean, `law_iff`]. Written for the train S(x, y, t − z) this is a condition on S alone. Simple class: no column emits twice two ticks apart, neighbouring columns never emit one tick apart, no column has three neighbours emitting together. Then the half-space is a perfect, readable, unreachable archive. Wrong cells in other columns are harmless if their columns touch no signal column and no unused column has three used neighbours [proof; finite test].

**W3.** Slices 1, 2: signal (0,0,0) → (0,0,1) and wrong cell (0,1,0). At height −h, tick h + 5 + 6k, a wrong cell stands in column (0,0), for all h, k.
**W4.** Suppose the slab is clean from some tick on. Then the part above evolves alone. Look at the lowest level z + t. If its two slices do not cancel there, it is a signal going down for ever and hits the slab. So the lowest row rises one cell per tick, always. The top rises at most as fast, so the thickness falls or stays, and in the end is constant. Columns never leave their bounding rectangle. ∎ So a number of wrong cells that grows without end means that every slab is hit for ever.

## 4. Controls, numbers, negative results
- Waiting cells: 900 random sets at heights 4 to 12, slab |z| ≤ 3, tick 170. Endless hits *only because* one signal passed: 0 with 1 or 2 cells, 1 with 3, 5 with 4, 26 with 6. Example with 3 cells: quiet alone, 335 and 678 wrong cells at ticks 150 and 300 after the signal.
- Finite random sets in 5×5×6, slab |z| ≤ 8 clean at tick 300 (120 each): 1 to 3 cells 100 %, 6: 85 %, 8: 77 %, 12: 37 %, 20: 6 %. By the rule fixed before: typical only for few cells. In the longer sample at tick 150, 2 of 400 sets of three never end.
- My first candidate for endless return, three marks around an empty column, **failed**: last hit at tick 54, then two packets of thickness 50.
- Density (mark at the origin, window ±3, change visible again after tick 12): 1 − e^(−cρT) with c = 8 to 14 for ρ = 10⁻⁵ to 3·10⁻³ and T to 1,600. ρ = 0: never. Second program 0.62 against 0.59 to 0.65. Width 16 or 40: the same. A return is a trace, not a readable copy. At ρ = 0.001 the stripes themselves melt later (19 % wrong at tick 1,600).
- Not proved: that return has probability 1 at every positive density.

## 5. Resource account
| | |
|---|---|
| Preparation | O known: helps once, ≤ ln\|O\| |
| Incoming | unknown signals, and order ≥ (1−κ)J0 per tick if they do harm |
| Exported | the unknown signals, the order in tied form, own history minus ≤ ln\|O\| |
| Finite / indefinite | without supply at least J0/(b ln 2) ticks before all order is gone; indefinite needs endless ordered arrivals |
| Repair apparatus | is part of O; no error-free steps are assumed, all errors are arrivals |

## 6. Dynamics, preparation, assumption
Dynamics: reversibility, speed limit, no vault, conveyor. Preparation: stripes, clean region ahead, spacing, what is unknown. Assumption: finite O, arrivals meet O once (T1, T2), arrivals independent of O (T4, forgetting). Reversibility is needed: overwriting destroys T1 to T3. Finiteness of O is needed: otherwise it can bury its history inside.
**Claims that survive for B3 in this rule** [proof, W2 + T2]: clean outside, free waste record, unbounded own history: the outside holds it, the observer never gets it back.

## 7. Next step
1. A device whose waste is spaced *and* that takes in unknown streams (the reader of S1) checked against W2: then B2 and B3 hold there without error model. 2. Return with probability 1 at positive density. 3. Speed of forgetting for large regions; T6 gives none. 4. Literature: T1 to T5 resemble known facts on reversible channels and collision models; not searched. T6 may be new for this rule; not checked.

Files: Stream.lean (imports U3's Forget, Export, copied unchanged), NoVault.lean, Waste.lean (core), all_lean.sh, lean.log (standard axioms only), check.py + check.log (1 s), RULES.txt, raw.py, lev.py, vault.py, fin.py (R2), scan1.py, scan2.py, src.py, dens.cpp + dens.log (R3), dens2.py + dens2.log.
