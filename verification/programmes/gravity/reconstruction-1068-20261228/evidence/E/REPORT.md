# Report E: smallest length and action

Start 15:34 UTC. Processor time 12.2 s. Sheets 1–3 sealed before their runs. Proofs in `PROOFS.md`; output in `out1.txt`–`out3.txt`. Not checked by anyone else.

## Answer
- No cell size, tick or action follows from pure numbers. The exact list of freedoms is in claim 1.
- **One statement survives all units and all regrouping, for a whole class of laws:** in a stable linear world of finite reach, waves are slower than the fastest influence in almost every direction. Where the two speeds agree, dispersion vanishes exactly.
- One energy–frequency ratio is **not** forced. The exact condition is claim 5.

## Baseline
Already in the papers: *GR* leaves σ, the entropy per boundary mode, free. *Main* §3.3 gives both speeds for the nearest-neighbour law. Record 10 gives one sufficient exchange condition.

## Claims

**1. Freedom theorem.** *Proved on paper; mostly elementary.* Hypotheses: finite-range law that commutes with shifts, a kept weight, readouts that are counts.

| Change | Alters | Leaves fixed |
|---|---|---|
| units | cell a, tick τ, energy unit | all pure numbers |
| regrouping | displayed cell, tick, σ per cell face | entropy per area η, wave speed c, reach speed V(n), dispersion curve, finest translation cell of the law |
| silent partner added to the hidden part | σ, by any amount | every visible statistic |
| splitting boundary modes | number of modes, σ per mode | their product |

- Exchange rates fix hidden entropy up to one constant (finite system, uniform shell, symmetric counts). So entropy per *mode* isn't physically selected.
- Entropy per *area* is observable only through the horizon first law (**F1**) and the energy clause.
- *Objection:* a silent partner is an artificial addition.

**2. Reach theorem.** *Proved on paper. Level 6 for its class.*
Hypotheses: linear rule, any number of components per cell, any dimension, finite reach, same rule everywhere, bounded powers at each real wave number. No Lorentz metric, no positivity, no reversibility, no small numbers. Let R(n) be the largest distance influence moves per tick in direction n.
- (i) Every undamped wave has group speed at most R(n).
- (ii) If a wave reaches R(n) at one wave number, that wave has no dispersion at all along that line.
- (iii) In two or more dimensions, let c be the same in all directions for long waves (and the branch smooth at zero wave number). Then c < R(n) in **all but finitely many directions**.

Mechanism: finite reach limits growth at imaginary wave numbers, stability bounds the wave at real ones, and the maximum principle does the rest. For scalar laws it is the Bernstein–Szegő inequality.

- *Meaning:* no such world has a round light cone that is also its limit of influence. V(n)/c is a pure number and needs no calibration. For the cubic law it is √3 along an axis and 1 along a body diagonal.
- *Consequence for OI (argued):* a horizon defined with c isn't a strict barrier for the linear reference law. Hidden cells can influence visible ones across it, in almost every direction. This bears on GR's use of the horizon as a causal partition.
- *Objection:* for smooth signals the leading edge is tiny. In the real-valued cubic law a one-cell kick arrives after t ticks along an axis with size 3^−t (computed to t = 8). Rounded and other nonlinear rules are outside the theorem. For arithmetic modulo q the reach is exact, but this wave analysis doesn't apply.

**3. What dispersion says about length.** *Proved on paper; example computed.* Stable scalar wave laws; ω² = c²k²(1 − B(n)k² + …); R and s = cτ are lengths per tick.
- 12B ≤ (R⁴ − s⁴)/s² always. 12B ≤ R² − s² if all neighbour weights are non-negative. So B > 0 gives a **lower** bound on the reach, valid for every regrouping. The cubic law attains the second bound along axes, face and body diagonals.
- **No upper bound exists.** For every order there is a stable cubic law of finite reach whose dispersion vanishes to that order in all directions. Explicit case with B(n) = 0 for every n: weights 13/96, 1/192, −1/128 on neighbours (100), (110), (200). Algebra exact; stability checked on an 81³ grid.
- *So B alone doesn't identify the cell size* (PL2). It does so only after a class of laws is chosen.
- *Objection:* the hiding laws have tuned weights. They show possibility, not likelihood.

**4. Relations inside the cubic nearest-neighbour class.** *Computed exactly; conditional on that class.*
- With an unknown slowing factor, B_axis − B_body = a²/18 still holds. B_axis alone fails.
- Without slowing, three numbers need no calibration: B_face/B_axis = 1/4, B_body = 0, and next-order coefficient over B² = −1/5 along an axis. They can reject the class.
- With crossing links as boundary modes: **entropy per link = 12η(B_axis − B_body)**. This gives an entropy value, not a prediction, because nothing fixes that entropy independently.
- If η is obtained from a horizon, this needs **F1**, the energy clause and thermal response. Level 1.
- *Objection:* the corpus already contains this content for the unslowed law, through its dispersion coefficient proportional to σ.

**5. One ratio of energy to frequency: exact condition.** *Proved on paper; mostly linear algebra.* Hypotheses: free modes before and after each process; total frequency and energy are sums over modes and are kept.
- One ratio is forced **exactly when frequency is the only additive kept quantity** of the whole process network. Otherwise e = aω + (other kept charges), with free coefficients. Momentum is such a charge; cubic symmetry of the energy removes it. Particle numbers stay.
- n parts that never exchange modes have n free ratios.
- This extends record 10 to every order of coupling, and makes its condition necessary as well as sufficient in this setting.
- **Unexpected limit:** with discrete time, frequency is kept only up to multiples of 2π/τ. If a single process uses that freedom, no universal nonzero ratio can exist. So a tick world needs a rule that forbids such processes.
- *Objection:* it assumes well-defined modes. In a finite one-to-one rule the frequencies themselves are ambiguous (*GR* §2.3).

**6. Two ratios with a shared store.** *Counterexample, computed exactly on all 24,576 states (sheet 1).* Two kinds of matter with inner clocks of 5 and 7 ticks each trade one energy unit with one store.
- The rule is one-to-one and local. Energy is the only non-trivial additive kept quantity.
- Both kinds have the same thermal weights in energy. On 99% of states the orbit shows each kind excited while the other is not.
- Their energy–frequency ratios are 5 : 7.

So trading energy, even through a common reservoir, doesn't force one ratio. **Frequency must be passed on too.** Equivalently, given one β and e = a_iω, one ratio holds exactly when the reservoir shows both kinds the same thermal *time*. The premise is as strong as the conclusion.
- *Objection:* "frequency" here means the basic clock rate; a permutation also has overtones. The world is finite and built for the purpose.

**7. Scale theorem.** *Proved on paper; elementary.* If a law commutes with scaling all amplitudes, and its energy scales by a nonzero power, then E/ω takes every positive value. So real linear waves contain no action scale. A grain in the cell values, or a selected state, must supply it. *Objection:* it says where the action must come from, not its value.

## The two targets of the question
| Question | Result |
|---|---|
| Is entropy per boundary mode selected? | No (claim 1) |
| Second measurement that separates cell size from entropy? | Only inside a chosen class (4). In general it gives a lower bound on reach (3) |
| Is one ratio forced? | No. Necessary and sufficient condition in 5, counterexample in 6 |

## Failed attempts
- B as an upper bound on cell size: refuted by the hiding laws.
- 12B ≤ R² − s² for all stable laws: 62 random signed laws break it.
- At least ln 2 of entropy per link: unequal or correlated weights allow less.
- "If energy is the only additive kept quantity, one ratio follows": false by claim 6.

## Supplied inputs
- Claims 2 and 3: linearity and exact shift symmetry (**F9** as restriction of the class).
- Claim 4: F1 if η comes from a horizon, plus one mode per link.
- Claim 5: additive energy and frequency, close to **F8** in form; no ratio put in.
- Claim 6: finite and one-to-one (F9).
- Not used: F2–F7.

## Limits
Claim 2 most needs an outside check at steps 6 and 7 of its proof. The random test (12,877 stable one-dimensional laws) covers scalar laws; for several components I ran only one known unitary walk.

## Recommended deeper question
**Can a horizon defined by the wave speed c be a causal partition when influence travels faster than c in almost every direction?** Test it with a lattice wave law on a flow that passes c but not R(n). Measure how much information about cells behind the c-horizon reaches readouts of fixed resolution outside, as the horizon grows.

*What would show the concern wrong:* a proof, for a stated class including rounded laws, that this information goes to zero with horizon size for every start the observer cannot exclude. *What would confirm it:* one local law and an ordinary start where it stays finite.
