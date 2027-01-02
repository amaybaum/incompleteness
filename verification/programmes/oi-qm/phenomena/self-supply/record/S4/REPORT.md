# S4: large q, weak signals. Does COPY-1's restriction return for averages?

## 1. Answer
**As a ban: no. Verdict BROKEN, by an explicit apparatus.** Every apparatus cell has one known slot, and its other slot is uniform over all q values. Two disjoint parts then fix c and p of one source cell in a single run, each with an error of about q^(1/3) (best decoder) or sqrt(q) (weighted sums). Signals much larger than that error and below q/6 are therefore readable in both places with small relative error. There one part gives c and the other gives p; that BOTH parts give BOTH values is shown for unknown slots of width up to q/5 (result 7), not for completely unknown ones.
What does return is weaker, a limit on precision. For weighted sums on these apparatuses, (error of c) x (error of p) = about 0.27 x (sd of the unknown slots). It is not universal: three apparatuses or decoders go below it (3.4).
For signals below about q^(1/3) with completely unknown slots I found no apparatus that copies both. UNDECIDED there.

## 2. Results
Definitions. Deviations are counted from the midpoint q//2. Source S: c = newer slot, p = older slot, |c|,|p| <= s. Known slot: exactly known. Unknown slot: uniform, width w, sd sigma = w/sqrt(12). Rounding error of one update: values -1/3, 0, 1/3, sd rho = sqrt(2/27) = 0.272. Error = rms error over all inputs and noise.

| # | Result | Tag | Weakest point |
|---|---|---|---|
| 1 | Linear counterpart, any lattice, any tick T, any disjoint parts: if every apparatus cell has sd(newer) x sd(older) >= h, then E_c x E_p >= h | [Lean] `tradeoff` | unbiased weighted sums; independent slots |
| 2 | With exactly known slots h = 0. The linear rule then has no ban for real-valued averages. COPY-1 needs exactness and noise that is uniform over the whole group | [proof] | h = 0 only says "no bound"; that it is used follows from 3 and 4 |
| 3 | Row device, unknown slots uniform over all q: E_c <= 0.69 sqrt(q), and E_p about the same size | [proof] 3.2 | weighted sum over about q cells |
| 4 | Same device on the raw rule in 3-D. q=1001: weighted sum 8.4 / 8.4; exact Bayes 4.3 / 3.1 (signal sd 87) | [numerical], two programs | independent runs: 120 and 300 |
| 5 | Exact Bayes for q = 101 ... 10001: E_c = 0.42 to 0.46 x q^(1/3), E_p smaller. E_c x E_p / (rho sigma) falls 0.38, 0.27, 0.18, 0.13, 0.10 | [numerical] | exponent: heuristic reason only; at q=30001 the row is too short |
| 6 | Snapshot apparatus (all older slots known, all newer unknown): odd cells give c, even cells give p. Product = rho sigma to about 2 % in the formula, 0.88 to 0.99 in the raw rule | [proof] formula, [numerical] | w <= q/2; at w = q wrap-around destroys the weighted sum |
| 7 | BOTH parts give BOTH c and p: snapshot apparatus, two random halves of a 10^3 torus, tick 3, w=1001: errors 11.0/7.8 and 14.0/10.1; signal sd 1155, unknown sd 289 | [numerical] | w <= q/5; decoder uses a whole half; one or two random splits per case |
| 8 | Smooth (Gaussian) unknown slots on the row: exact Bayes is no better than weighted sums, product 1.03 and 0.85 x rho sigma | [numerical], sd 30 and 100 | one apparatus, 100 runs each |

## 3. Statements and proofs
**3.1 Trade-off.** A weighted sum read at tick T, pulled back to tick 0, is a pair (x,y) of weights on newer and older slots. The bracket sum(x y' - y x') is unchanged by the linear rule [Lean `br_pull_iter`]. It is zero for disjoint parts [Lean `br_disjoint`]. If one sum is c + noise and the other p + noise, the two noise terms have bracket -1. Cauchy-Schwarz gives E_c E_p >= h.
For the mean of N cells with free contents the bracket is 1/N, so the bound is h/N. For N runs with the same c and p, errors fall like 1/sqrt(N) [proof; 16 runs: 8.4 -> 1.2 and 2.5]. Averaging weakens the restriction and does not create it.
**Rounding.** A row or snapshot cell obeys X(1) = sum/3 - known + r. So r acts as uncertainty rho of the known slot. When the errors r are uncorrelated with each other and with the unknown slots, h = rho sigma. This is exact when 3 divides w.

**3.2 Row device.** Cells x = -m..m on a line. Row cells other than S: older slot known, newer slot unknown. All other cells: newer slot known (= midpoint), older slot unknown. Tick 1.
- Odd cell 1 shows c + u2, cell 3 shows u2 + u4, and so on, each to +-1. So c = 3y1 - 3y3 + 3y5 - ... +- u(2n). Take the mean over n = 1..N. The variance is at most sigma^2/N + 9 rho^2 N, which is 6 rho sigma at N = sigma/(3 rho). This gives 0.69 sqrt(q).
- S shows (v1 + v-1)/3 - p. The other even cells give v1 and v-1 in the same way. Variance about (4/3) rho sigma + rho^2.
- No wrap-around: the sum of two unknown slots stays within +-q, a third of it within +-q/3. This needs s < q/6. More than three unknown neighbours would spoil it.
- Part 1 = odd cells, part 2 = even cells with S. They are disjoint and are read at the same tick.

**3.3 Why the additive rule differs.** There y = c + u2 mod q. The wrap-around erases everything, so one of the two views has exactly the same law for all source values (exact for q=5, and COPY-1). In the rounded rule X(1) shows the sum modulo 3q, not modulo q. Unknown slots that are uniform over q values do not cover that range. The factor 1/3 makes the difference, not a threshold used as a switch. No switch occurs in these devices.

**3.4 Below rho sigma.**
- Hard edges: a slot uniform on an interval has walls. A shift of c must fit all n unknown slots of the row, which limits it to about q/n. Rounding lets the estimate wander by sqrt(n). Equal at n = q^(2/3), hence q^(1/3) (heuristic; agrees with result 5).
- Residue mod 3 of the unknown slots known (1.6 bits per cell): rounding noise disappears. q=1001: 0.8 / 9.1 instead of 8.4 / 8.4 [numerical].
- Three pointers with known offsets 0,1,2 read c exactly [Lean `three_offsets`]. Then p is lost up to 0.58 sigma, so this is not a copy of both.
- Width w <= 3: a single unknown neighbour is hidden completely [Lean `hidden_three`]. This is the q=2 mechanism of #2144; for w much larger than 3 it does nothing.

## 4. Controls and negative results
- Fully known apparatus (w=1): both parts give c and p within 1. An ordinary bit coded as level +-60 at q=1001 is read by both parts, 80 of 80.
- Failing control: no known slots, errors 9704 and 3774 (nothing copied). Additive rule: never both.
- Simplest device, one pointer: E_c = 0.82, E_p = sigma/3. Product = rho sigma. The trade runs from (1, sigma/3) to (sqrt, sqrt).
- Very weak signals |c|,|p| <= 3 at q=1001: 1.7 and 1.8 of a prior sd 2.0 stay unknown on the row. I have no lower bound over all apparatuses.
- Snapshot with w = q: weighted sums fail completely (sum of six unknown slots wraps). The row avoids this.
- Finite torus: at sigma/rho larger than L the error of c stays small and that of p grows; the product stays.
- Not tested: exact Bayes in 3-D, exact Bayes for "both parts both values", thresholds at the wrap-around value in the apparatus.

## 5. Resource account
| Device | Known slots used | Unknown | Ticks | Out | Tolerance | Left behind |
|---|---|---|---|---|---|---|
| Row, q=1001, half-row 600 | 1 per row cell, and the newer slots of the row's neighbours; midpoint surroundings | the other slot of every apparatus cell, all q values | 1 | c in 600 cells, p in 601 | weighted sum degrades smoothly; exact Bayes assumes no error | row spoiled, one use, not renewed |
| Snapshot, two halves of 10^3 | all older slots | all newer slots, w <= q/5 | 2 to 6 | (c,p) in both halves | not tested | whole torus mixed, one use |
| One pointer | 1 + 5 neighbours | 1 | 1 | c to +-1; p lost to sigma/3 | – | one use |

Correlations used: none at tick 0. No incoming signals. No renewal, so finite operation only (n = 1).
**Available versus usable.** The figures are available information with a stated decoder. One pointer cell shows c to +-1 as a raw value. The copy of both needs a signed sum over hundreds of cells with known older slots. I built no device inside the rule that forms this sum. Exact Bayes is a computation, not a device.

## 6. Dynamics or preparation?
- Dynamics: equal action both ways (the bracket), rounding error rho, the factor 1/3 that shows sums modulo 3q.
- Preparation: which slots are known, midpoint surroundings, the law of the unknown slots. The strength of the limit depends on that law: hard edges and known residues weaken it.
- The product rho sigma is not a constant of the rule. It scales with the ignorance put in.

## 7. Next step
Low priority as a source of a copying ban. Two bounded questions remain: (a) a lower bound for any decoder and any half-known apparatus when s < q^(1/3); (b) whether a device inside the rule can form the signed sum. Neither supports a ban for signals much larger than sqrt(q).

Files: Tradeoff.lean (Mathlib, standard axioms), check.py (15 s, separately written plain loops for the raw rule; it shares the decoders of row.py), row.py/.log, snap.py/.log, spec.py (formula), both.py/.log.
