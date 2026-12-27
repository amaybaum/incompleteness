# Unit plan FINCAP-MIN: the weakest finite-capacity condition for each result that reads posit (xv)

Planning only. Base: `origin/main` at `2f8544bbd`; FINCAP-1 at `6fb192ab` (PR #1802); CAP-PHYS at `21d74d62` (branch `research/cap-phys-914-20261130`). Nothing is changed by this plan.

## 1. Goal link (§A.47)

Serves #914 and the owner direction at #914 comment 7463482160 ("whether OI actually needs the strongest condition or whether finite operational resolution suffices"), and §A.29's rule that a posit is kept only where a stated result needs it. For each result that reads (xv), the unit decides the weakest menu condition under which it holds, and whether that condition is sharp. It does not decide whether (xv) is kept; a result needing the uniform bound counts as much as one that does not.

## 2. Menu, fixed in advance

Setting: visible carrier `V` (any cardinality), hidden carrier `H`, map `F` on `V × H`, protocol class `P` of joint preparations; `A(p,t)` is the support of `X_t` under `p`.

- **FC1, finite resolution per observation:** `A(p,t)` is finite for every `p ∈ P` and every `t`.
- **FC2, finite per experimental sequence:** for each `K`, the union of `A(p,t)` over `p ∈ P` and `t ≤ K` is finite.
- **FC3, fixed finite total capacity:** the union over all `p` and `t` is finite.
- **(xv):** `V` is finite (the Definition of Main §1.2).
- **FC3e, the entropic reading of item 3:** `sup H(X_t) < ∞`, over all `p` and `t`.

The prefix avoids Main's conditions (C1)–(C4).

The order is O1–O4, to be proved: (xv) ⇒ FC3 ⇒ FC2 ⇒ FC1, and FC3 ⇒ FC3e; FC3e is incomparable with FC1 and with FC2. Collapse lemmas, exact. L0: for a finite `P`, FC1 ⇔ FC2; for one preparation the per-sequence reading of item 2 is FC1, so FC2's content is uniformity over `P`. L1: if `P` contains `δ_x` for every `x ∈ V`, as Main's transition matrices rooted at every visible configuration do, then FC2 ⇔ FC3 ⇔ (xv), and with closure under finite mixtures FC3e ⇒ (xv). The menu separates only for one-law results or a restricted `P`, where FC3 and (xv) differ by unreached states.

Witnesses, with `H` a point unless stated:

- **S1, FC1 without FC2:** `V = ℕ`, `F = id`, `P = {δ_n}`.
- **S2, FC2 without FC3:** the counter `n ↦ n+1` from `δ_0`. Its kernel form on `ℤ` is `FinPrecHorizon.counter_exact`, on `main`.
- **S3, FC3 without (xv):** `V = ℕ`, `F = id`, `P = {δ_0}`.
- **S4, FC3e without FC1:** `V = ℕ`, `F = id`, the geometric law `2^-(n+1)`, whose entropy is 2 bits.
- **S5, FC2 without FC3e:** `V = H = ℤ`, `F(x,h) = (x+1, h−1)` for `h ≥ 1` and `(x, h−1)` for `h ≤ 0`, a bijection; from `x = 0` with a prior on `h ∈ ℕ` of infinite entropy, `X_t = min(h, t)`, `A(·,t) = {0,…,t}` and `H(X_t)` increases to `H(h) = ∞`. With `H` a point, FC2 at `K = 0` bounds every `H(X_t)` by `log |A(·,0)|`.

## 3. Starting point (reused, not repeated)

- **CAP-PHYS, Part A3 (revision 2.1).** Maps thirteen consumers of (xv) and Lemma 1 to forms K-OCC, K-IND, U-T, U-P, U-O; none uses U-O. Its A5 leaves open whether consumers 6–8 survive restriction to accessible horizons. Physical-justification verdict: INCONCLUSIVE.
- **A1-FCLASS** (`verification/audits/foundations/a1-finiteness-classes-20261117/`). Its single class F3 is split here into FC1–FC3.
- **FINPREC** (`finprec-lean-1216-20261206`, on `main`). `horizon_gap` and `card_ge_of_exact_to_horizon`: a fixed finite carrier fails to track an irrational gate at every horizon.
- **FINCAP-1** (#1802, not on `main`). `FinCapOrbit` T-B1c and T-B2: locally finite carriers do not track uniformly. `FinCapCone` T-A1: no finite test family gives the ball's cone.
- **UNIFY capacity** (`verification/audits/foundations/unify-capacity-20261128/`). Geometry alone gives no uniform record bound.
- **Kernel.** `Equivalence.finite_horizon_equivalence`, `EquivalenceChain.isPermMatrix_of_stochastic_inverse`, `HiddenMemory.capacity_floor`, `C3Necessity.c3_necessity`, `RootedClassification.rootedMap_periodic` and `RootedClassificationAllTime.finiteRootedRealizable_iff_pper`. The last one's docstring asserts, unproved, that an infinite visible carrier need have no period.

## 4. Targets

Candidates are hypotheses, not expected outcomes.

| Id | Result (Main) | Candidate | Countermodel below |
|---|---|---|---|
| T1 | Stochastic-inverse lemma, §2.3 | finite carrier (one-sided); none (two-sided) | under FC2: S2's matrix `P(n,n+1)=1`, with `Q(0,0)=Q(n+1,n)=1`, gives `PQ = I`, and `P` is not a permutation; the two-sided form holds on any countable carrier: `AB = I` makes row `k` of `B` equal `e_i` for each `k` in the support of row `i` of `A`, and `BA = I` then makes row `i` of `A` one `e_k`, injective and onto |
| T2 | Readback lemma, §2.3 (no kernel identifier found) | FC1, or none | none expected |
| T3 | Capacity floor and per-process bound, §3.4(c) | FC1 (`H` finite, as stated) | none expected |
| T4 | `S ⇔ D ⇔ Q_fb` and the process dilation, §3.4 | FC1 for one law | under FC3e, incomparable: S4 at `K = 0`; under FC1 the proof restricts `finite_horizon_equivalence` to the finite joint support |
| T5 | Intervention dilation, §3.4 | FC1, with its finite action alphabet (by L0) | as for T4 |
| T6a | Characterization theorem and rooted classification at each accessible horizon (CAP-PHYS consumers 6 and 8, restricted as its A5 proposes) | FC2, one finite realization per horizon | the open item of CAP-PHYS A5 |
| T6b | The same with one carrier for all times | FC3, with finite `H` | under FC2: S2's rooted family is not periodic; FINPREC `counter_exact` |

| T8 | Finite-dimensional `H_V`, §3.1–§3.2 | FC2 per horizon | follows T4 |


Out of scope: the recurrence step of §2.3 and §4.6 (finite representative; CAP-PHYS consumer 7), and the lattice consumers (CAP-PHYS 11, 13).

## 5. Preserved results (controls)

Each kernel statement of §3 must follow from its generalization by a one-line `Fintype` specialization, and the FINPREC bounds on `main` must stand; FinCapOrbit is cited, not used, so no verdict waits on #1802; a failure halts the unit.

## 6. Support of the conditions, and the posit ledger

FC1–FC3e are named theorem conditions, each mathematically consistent.

- **FC1.** Physical: the ledger's own motivation for (xv), finite observer resolution. Empirical: finitely many outcomes per recorded measurement, which supports per-occurrence finiteness at most.
- **FC2.** Physical: finite duration and resources per experiment, as routes only (CAP-PHYS: provisional or open). Empirical: none, since it bounds possible states.
- **FC3 and (xv).** Physical: no route found (CAP-PHYS), and geometry alone gives none (UNIFY). Empirical: none, since it is a supremum over all times.
- **FC3e.** Physical: entropy and channel bounds, which bound information rather than cardinality. Empirical: none.

No posit-ledger change is made. Any later proposal to weaken (xv) goes to the owner under §A.50 items 2 and 6 and faces §A.29's Layer-0 test.

## 7. Decision rule (preregistered)

Verdicts are read from the build exit status, the controls and `#print axioms` (only `propext`, `Classical.choice`, `Quot.sound`; no `sorry`, `admit` or `native_decide`). The controls and S1–S4 are proved first.

For each target X:

- **Sharp.** X is proved under `FC_k`, and for each maximal menu condition that does not imply `FC_k` a kernel countermodel satisfies it and falsifies X. Verdict: "X holds under `FC_k`, minimal on the menu."
- **Free.** X is proved with no menu condition. Verdict: "X does not read (xv)."
- **Unsharp.** X is proved under `FC_k`, and no countermodel is found within the bound. Verdict: "X holds under `FC_k`; minimality open."
- **Refuted reading.** A countermodel falsifies a scope statement of Main or a CAP-PHYS consumer entry. It is recorded as such.
- **Undecided.** None of the above is reached.
- **Productivity (§A.31, fixed now).** A verdict that restates CAP-PHYS A3–A5 or A1-FCLASS for the same consumer is confirming; the unit is productive only if T1, T6a or L1 yields a statement those records do not contain.

Nothing is claimed off the menu or about actual observers.

## 8. Method

Lean-first, not Lean-only: statements over `ℕ` or finite types in one record-local file checked with plain `lean` (toolchain v4.33.0) with `LEAN_PATH` set to the built OIBridge and Mathlib library directories; physical standing is argued on paper.

**First check (cheapest; it could change the plan).** Prove L0 and L1 on paper, then classify each target as one-law, where the menu separates, or rooted at every visible configuration, where L1 reduces FC2 and FC3 to (xv). If every one-law target holds at FC1 by restriction to a finite support, the unit reduces to T1 and T6a before any Lean work.

**Follow-on 1.** S1–S4, O1–O4, and the countermodels for T1, T4 and T6b.

**Follow-on 2.** T6a, T3 and T4 for finitely supported laws, two-sided T1 on a countable type (summable rows), and S5 if within bound.

**Stop conditions:** a failed control or specialization; a contradiction with §5; a target needing an off-menu condition (recorded, not fitted); T6a undecided at 400 Lean lines; any step outside authorization.

## 9. Scope and authority

Exact support statements only; no tolerance forms or test-equivalence quotients. FINCAP-1 and CAP-PHYS are not on `main`: a verdict resting on either lands only with or after it (§A.42 item 8). Accountable Issue: #914, as for CAP-PHYS. Authority: planning only (#914 comments 7461487579 and 7463482160); execution needs an owner decision.

## 10. Resources and risks

One writer; one independent non-author reviewer (statements against §2, countermodels against §7); about 300–400 Lean lines; ordinary CI only, no dispatch.

**Assumption most likely wrong:** that "distinguishable states" means the support of the visible process. If it means distinguishability by available tests, the conditions apply to quotients and FINCAP-1's T-A1 bears on FC1. The plan takes the support reading: the observer's internal states are the elements of `C_V` (Main §1.2), and every consumer uses exact labels (CAP-PHYS A3); the test-quotient reading concerns effect cones (FINCAP-1 T-A1) and is out of scope. Item 3 is read as FC3, a capacity being a supremum over inputs; by L1, FC3e and FC3 agree once point preparations and mixtures are available, and FC3e is kept as a variant. A second risk is that L0 makes FC1 and FC2 indistinguishable for every target.
