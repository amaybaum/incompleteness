# Independent review: `native-preparation.md` (transport of the load-dependent launch resource)

Reviewer: independent, non-author. Read-only. Sources read at `origin/main` =
`38e8460358ac91c4408cd7b5dde82321aad001bb`. `OSR` as in the plan.

## Verdict

**ACCEPT WITH REQUIRED CHANGES.** The question is well posed, decidable by finite exact linear algebra,
not a duplicate, and it takes up the opening that the accepted loading result leaves explicitly ("Other
preparation horizons and geometries remain open", `OSR/NATIVE-COMMON-LOADING-NEXT-RESULT.md`,
*Physical sourcing decision*). The reduction is correct. Three blocking defects need fixing before an
execution decision: the definition of a loading region leaves open whether the background may depend
on the stocks; one sentence of §1 claims more than the computation can establish; and CP1 is a
tautology as written.

## Verification of cited facts

- Every cited path exists at `origin/main`: the six `OSR` files, `native-preparation-source-1-20261110/PREPARATION-SCREEN.md`,
  `native-producer-2-20261117/SOURCE-SCREEN.md`, `controller-preparation-1-20261108/SELECTION.md`,
  `native-preparation-quantum-behaviour-914-20261202/1-NATIVE-PREPARATION-RESULT.md`,
  `hobs-native-access-memory-914-20261202/{2-ACCESS,SYNTHESIS}.md` and
  `born/physical-law-selection-1059-20261201/RESULT.md`. The quoted lesson ("reversibility supplies a
  formal predecessor of a designed state") is at line 9 of the 1-NATIVE-PREPARATION-RESULT record,
  where it reads "Q's reversibility supplies …".
- The update, `A`, `J`, the finite-cone formula, the pair convention `P_j M^t X = (u_{t-1}(j), u_t(j))`,
  the stock patterns `w_± = (0, ±(e_{±5} − e_{±7}))` and the six scored pairs (contacts ±5 at cuts 0, 2, 3, 4;
  site 0 at cuts 8 and 10) match `OSR/COMMON-F3-INTERFACE-NEXT-RESULT.md`. The backward reference
  `M^{-1}(0,c) = (−c, 0)` and the four-cell witness (ports `(p,q,0,−q,t)` at distances 1, 3, 5, 7, 9;
  lag cells at −8, −6, −2, 6; entries `t_±` at ±10) match `OSR/NATIVE-COMMON-LOADING-NEXT-RESULT.md`. So
  `R_w` in C2 is transcribed correctly.
- The identity `S M S = M^{-1}` holds: both send `(p,c)` to `(Ap − c, p)`.
- The Issues exist and are open: #866 (title "P0: physical observable carrier and evolution selection",
  with the row "Native preparation/request source", readiness "blocked: qualifying native source" and no
  authorization for a successor), #1147 (O-RDY, `not authorized`) and #1794.
- No record poses a horizon-uniform or region-uniform localization test. A grep for "loading region",
  "preparation horizon", "transported packet" and "donor hull" over `verification/` and `papers/` finds
  only the accepted loading result. The plan is not a duplicate.

## Independent well-posedness re-run (reviewer's own code; not evidence for the result)

I wrote my own implementation of the §2 test: exact mod-3 elimination, written from the source
definitions without the planner's code. It found:
- the order of `M` is 96; the 12 scored rows restricted to `a = u_{−1}` have rank 12, so `dim K = 20`;
- **C2 reproduces the accepted bound**: `R_w` passes at `T = 1`; each removal of one lag cell (−8, −6, −2 or 6)
  fails; removing `u_{−2}|_J` fails for all eight loads; the full region passes;
- `R_out` (26 cells) fails at every `T ≤ 96`; C5 (`u_0` fixed only on `J`, rows dropped) passes from `T = 8`,
  as does the ablation of step 7 for `R_out` and `R^J_1`. The countercontrol can therefore return remote
  positives, and a negative would come from the scored rows;
- for the secondary families, in my circular-distance convention: `R^J_0` passes at 48 of the 96
  horizons, first at `T = 7–12`, then fails at `T = 13–16`; `R^J_1` and `R^J_2` fail at every horizon;
  `R^S_0` and `R^S_1` pass at some horizons.

These numbers serve only to show that the test is executable and its controls are not vacuous. Two of
the planner's scratch indications differ from them: "`R^J_0` passed from `T = 7` onward" and
"`R^J_1` failed for `T ≤ 12`". This supports the plan's own rule that the scratch probe is not evidence
(finding N1).

## Findings

### Blocking

**B1. Stock dependence of the background is not specified.** §1 says there is "a load-independent
background", and that for each load "at fixed stocks" a configuration differs from it only on `R`. It
does not say whether the background may vary with `(k_−, k_+)`. The answer decides the outcome. In the
accepted witness the previous slice at the odd sites is `−k_− w_− − k_+ w_+`, so the stock-dependent
supply sits inside `H` at ±5 and ±7. If the background had to be independent of the stocks, `R_out` or
`R_w` would also have to carry the stock variation. C2 would then test a different statement from the
accepted one, and the reduction in §2 (load differences only) would not be the stated question.
*Required change:* define the background as a function of the stocks alone, `b(k_−, k_+)`, independent
of `d`, and say in §2 that the eight load contrasts are taken at each fixed stock value. If a
stock-independent variant is wanted, state it as a separate, preregistered question. Do not merge it
into this one.

**B2. §1 claims more for the negative than the computation supports.** "Why this question is next"
says that a negative "rules out the whole class of separated loaders, including an observer register
outside the hull, for every horizon". The test covers loaders that set the ring state at **one** time
`−T` and then evolve autonomously under `M` up to time 0. Two classes are not covered:
(i) open or driven loaders that inject load-dependent content outside `H` at **several** times (their
combined effect lies in `Σ_k M^{T_k} V_R`, which can succeed when each single-horizon test fails);
(ii) registers that are not cells of this ring. §8 states the correct scope ("at any single earlier
time"), so the two sections disagree.
*Required change:* rewrite the §1 sentence to say "every loader whose load-dependent content lies
outside `H` at a single earlier time and which then evolves autonomously under the pinned update on
this ring". Add to §8 that multi-time injection and registers outside the ring are not addressed.
Alternatively, add the multi-horizon span `Σ_{T≤T*} M^T V_{R_out}` as a preregistered secondary row
(this is cheap). The choice must be fixed before execution.

**B3. CP1 is a tautology as specified.** The "reference pairs" depend on load and stock: `(r_j, 0)` at
cut 2, `(0, s(j))` at cut 3, `(0, s)` at the target. If they are computed as the trajectory of `(0, u_0)`,
then "the backward reference passes all rows" holds by construction, and CP1 checks nothing.
*Required change:* CP1 must compare the trajectory of `(0, u_0(d,k))` against the closed-form table
values of `OSR/COMMON-F3-INTERFACE-NEXT-RESULT.md` (*Witness and controls*: `(0, k_±)`, `(r_{±5}, 0)`,
`(0, s_±)`, `(s_±, 0)`, `(0, s)`), entered independently, for all 2304 load and stock pairs.

### Required, non-blocking

**R1. The certificates must not depend on the solver's `K`.** A dual certificate needs
`yᵀ(K ⊕ 0) = 0`. If the checker takes `K` from the solver, or recomputes a kernel, the two scripts share
a failure mode. *Change:* each failure certificate also carries the multipliers `λ ∈ F_3^{12}` with
`y_p = Σ_r λ_r · row_r|_a` (and `y_c` free). The checker verifies `y_p` from the 12 rows it rebuilds
itself, checks `yᵀ M^T e_c = 0` for every cell `c ∈ R` using its own propagator, and checks
`y_c(i) ≠ 0`.

**R2. Missing checkpoints (§A.41).** Add rows for these invariants: (a) `u_0(d,k) − u_0(0,k) = Σ d_i e_i`
exactly (linearity in the loads; the reduction uses it); (b) the rank of the 12 scored rows on `a` and
`dim K`, recorded and recomputed by the checker; (c) the six region definitions frozen as explicit cell
lists, with the circular-distance convention stated (`min((j−x) mod 32, (x−j) mod 32)`). Point (c)
matters because the secondary verdicts depend on that convention.

**R3. Label C1, C3 and C4 as implementation controls.** C3 (`S M S = M^{-1}`) and C4 (mirror) are exact
identities. They test the code, not the verdict. C1 passes trivially because `M^T` is invertible. C2
and C5 are the substantive controls, together with the independent certificate and witness checker
(C6). Say so in §7, so that a green C1, C3 or C4 is not read as independent support for the verdict.

**R4. Rule for the secondary table.** "Largest `g`, `h` with a pass at some horizon" is well defined.
In addition, report the full pass/fail set of horizons for each family (it is periodic with period
dividing `n`), not only the minimal horizon. The pass set need not be an interval: in my re-run,
`R^J_0` passes at `T = 7–12` and fails at `13–16`. "Passes from `T` onward" would then be an
overstatement.

### Non-blocking

**N1. Scratch disclosure.** The disclosure is appropriate in kind. Two of its indications do not match
my independent re-run (see above). Either delete the specific numbers or mark them as unchecked. The
decision rule is already indifferent to them, so this is not blocking.

**N2. Fit with the accountable Issue.** The #866 row "Native preparation/request source" asks for a
candidate lead and has no successor authorization. This plan proposes no candidate (correctly, given
the stopped screens). It tests a necessary localization condition on every candidate. Say this
explicitly when the execution decision is requested, so the owner can place it under #866 or under the
#914 loading lane.

**N3. Time-reversal reading.** The recording interpretation in §1 (a loader at horizon `T` is the slot
swap of a recorder) is an exact restatement and adds no physical content. Keep it as a stated identity.
Do not let it be read as a result about embedded observers. §3 already scopes the Wolpert-type remark
correctly.

## Checklist against the brief

- Decidable and finite: yes (periodicity at `n`; one rank test per region, horizon and load).
- Not a duplicate: yes.
- Decision rule fixed in advance; verdict generated from structured data (§A.44): yes. No expected
  numbers enter the rule.
- Controls: C2 (regression) and C5 (countercontrol) are non-vacuous; I confirmed both are executable.
  The arithmetic is exact. The invariant→checkpoint table is present but incomplete (R2).
- No new premise adopted: yes. The region families are bookkeeping. §8 scopes the negative to the
  class actually ruled out (once B2 is fixed in §1). Neither outcome changes "Physical measurement
  sourcing remains NOT PASSED".
- Budget and stops: bounded (75 min paper, a 10 min CPU cap, no CI dispatch). Stops are stated,
  including a ban on adding region families after seeing results.
