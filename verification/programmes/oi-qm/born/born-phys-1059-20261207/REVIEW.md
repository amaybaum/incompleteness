# BORN-PHYS (#1059): independent non-author result review

Reviewed object: branch `research/born-phys-1059-20261207`, head `90a71fef472d630e5395cb54117dcce03ddb18a8`; record `verification/programmes/oi-qm/born/born-phys-1059-20261207/`. Reviewer: an agent session that wrote none of this unit's work. Read-only: nothing pushed, committed or written to GitHub.

**Verdict: ACCEPT WITH FIXES** (fixes 1-9 below). Reproduction is exact and the controls are green, and the D4 label follows the preregistered rule. The fixes are all scope and wording. The main one is fix 1: on every listed instance the native-class negative holds by the definition of N2 (and N1), before any dynamics is evaluated, and the record has to say so.

## Checks performed

1. **Plan identity.** The body of #1059 comment 7480676732 (read with `gh api`), cut at its `# L2 unit plan` heading and with the posting preface and trailing attribution footer removed, is byte-identical to `PLAN.md` (`diff` empty). SHA-256 of all eight files matches RESULT §8.
2. **Lean.** `lean/BornPhys.lean` (295 lines, Mathlib only) was compiled in the prebuilt v4.33.0 env with `lake env lean`. Exit 0, and the output is byte-identical to `BornPhys.out`: 7 `#print axioms` lines, each `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `admit`, `native_decide`, `axiom`, `opaque`, `unsafe`, `implemented_by` or `set_option`. Statements:
   - `blockMonomial_of_diag`: from `hQ` ($Q_t\circ U=U\circ Q_{t+1}$), `hC`, window injectivity, $U$-invariance of $K$ and $K=\bigvee_x(K\sqcap K_x)$, it concludes that the blocks span $K$ (a restatement of the hypothesis), that they are independent, and that $U(K\sqcap K_x)\le K\sqcap K_{Mx}$. This matches the plan's corrected L4: block-monomial at the record level, arbitrary inside blocks. Over any commutative ring and module, with times in $\mathbb N$.
   - `blockMonomial_of_diag_S`: the same conclusion on `orbitSpan U (⨆ Sx)`, from `hSx : Sx x ≤ JE x`. This matches.
   - `weilForm_eq_zero`: a bilinear form (not required to be alternating) on $\mathrm{Fin}\,2\times\mathrm{Fin}\,n\to R$ with $n\ge3$ that vanishes on every pair of coordinate vectors avoiding a common site is zero. This matches.
   - `nonvac`: the $\mathbb Z/3$ permutation toy model, with a nonzero block, $S\ne K$ and the L4 conclusion. Non-vacuous for L4. It is not a listed graph (disclosed in §5.5).
   - Window injectivity is a *stronger* hypothesis than the plan's injectivity of $x\mapsto(C_tx)_t$ (fix 5). It holds for the graph dynamics, since $(C_0x,C_1x)=(c,Ac-p)$ determines $x$.
3. **Computation.** `python3 cp6.py first` (6.8 s) and `python3 cp6.py full` (8.1 s), run under `nice -n 10`, are byte-identical to `first.out` and `phys.out`. `classify.py` and `cp6.py` were committed (`be1a8e8d`) with the first check, before `phys.out` (`90a71fef`), and are unchanged afterwards, so the definitions and the precedence were fixed before the full run.
4. **Controls: green, with these findings.**
   - *K-mono* is non-vacuous. The Fourier-block model is detected through non-commuting readouts, and the stochastic action through the non-negative branch. However, no listed instance passes through `classify_unitary`. The native label is assigned in `cp6.py` as the literal `'monomial'` once the admissible space is 0, and the fitted label comes from `ns_model`'s commutator witness. K-mono therefore certifies the classifier that K-pos uses, not the instance labels (fix 8).
   - *K-hand.* The routes are closed-form encodings in `classify.py` (`route_bb1`, `route_fine_graining`, `route_dq`). K-hand (iii) checks that `route_label` separates `represents` from `kinematic-2` on those encodings, which it does. It does not test the routes themselves. The `independent` branch is reachable (for example $f\equiv\{2\}$) but no control exercises it. Every DQ model reads `kinematic-2` by construction, as the plan states. As a detector of an exponent inserted by hand, K-hand works at the level of the writer's route encodings. That is adequate for the plan's (iii), and it is stated in fix 8.
   - *K-pos* (the $(3,2)$ Weil model; 81 intertwinings; DQ (i) with 0 failures over 19×6×9) and *K-prior* (the $K_{1,3}$ model; 0 enumeration failures; diagonal entry 1/3) reproduce.
5. **Native class narrowing (the main finding).**
   - In `omega_spaces`, the rows from "vanishing on each single-site preparation's fixed coordinates" mark a pair as constrained when it avoids some site. For $n\ge3$ that is every pair.
   - I counted the constrained pairs: C4 28/28, C5 45/45, C6 66/66, $K_{1,3}$ 28/28, $K_{3,3}$ 66/66, cube 120/120. At $n=2$ only 2 of the 6 pairs are constrained.
   - So on every listed instance the admissible space is 0 from these rows alone. The $M$-invariance rows and the graph play no role. `weilForm_eq_zero` proves exactly this.
   - N1 is a permutation, and so monomial by definition.
   - Within N1 and N2, `nonmonomial-native`, `nonmonomial-stochastic` and `exponent-other` were therefore unreachable on the listed instances by construction. K-pos shows the admissibility routine non-vacuous only at $n=2$, outside the listed set.
   - The plan's definition of "native" is wider: any rule fixed before the counting laws are evaluated, with no state solved for. N1 and N2 are two such rules, and the requirement that each preparation's state be a joint eigenvector of all its deterministic coordinate Weyl operators is the decisive restriction. This is the plan's own named "assumption most likely wrong".
   - The label is correct under the precedence. The verdict must be scoped to N1 and N2 and must state that this negative is definitional (fixes 1-3).
6. **Composition step.** RESULT §1, §5.6 and §7 state that FH composed with `blockMonomial_of_diag_S` is a paper step. BORN-HM's `fh` concludes that "$Q_t(y)$ acts on $S_x$ as $[y=C_tx]$", which is `hSx` at each $t$, so the composition is sound on paper. However, the per-instance table gives `monomial-forced` without the flag. On C4, BORN-HM's `C4_fh` *assumes* the $\{0,1\}$-diagonal decomposition: C4 does not meet the window condition. RESULT does not carry this condition (fix 4).
7. **Overclaim.** The lane criterion is "not met". Reach states correctly that `nonmonomial-native` was not returned and that H0 and W6 are untouched, and nothing asserts the Born rule or an exponent. Remaining issues:
   - Answers (b), (c) and (d) are worded beyond the tested class.
   - In (c), "on graphs with three or more sites" generalizes beyond the listed instances. That is valid only because the negative is definitional, and the text must say so.
   - Answer (a) rests on cited BORN-MIX content (fixes 2 and 6).
8. **§A.42 item 8.**
   - BORN-HM (`4cffd46a`, the branch base) and BORN-W6-SYMP, BORN-WINDOW, BORN-GRAPH and BORN-PARITY-LEAN (all ancestors of the head) are correctly classified as "support off `main`", landing with or after them.
   - BORN-MIX `RESULT.md` is on `main`, but it is mis-classified as a control object only: answer (a) and the verdict's second clause use B-a and B-b1 as support (fix 6).
   - The plan's rows for born-exp-lean (`dedf1e52`, on `main`), cited by the preserved-results control, and for `LiftSource.lean` (on `main`) are missing from RESULT's table (fix 6).
   - The #914 and #1059 comments are provenance, which is correct.
9. **§A.31 classification.** The two NEW items are ELABORATING. The first is T1's and T3's mechanism, now in the kernel, as the item itself says. The second is the clock-register freedom that BORN-W6-SYMP T5 records (§5.2) (fix 7).
10. **Hygiene.** The `physalg.py` header names a nonexistent `controls.py` (fix 9). The line `DQ (i)+HM exact: True` in `phys.out` is the conjunction of the criterion checks, not a check of the built model (fix 8). Nothing else was found. Free disk stayed above 2 GB, and the scratch was deleted.

## Fixes (exact text)

**Fix 1 (RESULT §1, generated verdict and scope).**

(a) Replace the verdict sentence's opening, "On C4, C5, C6, $K_{1,3}$, $K_{3,3}$ and the cube at $q=3,5$, in the native class (N1, N2), the native interface supplies only fitted non-monomial actions (`blockMonomial_of_diag`, `blockMonomial_of_diag_S`, `weilForm_eq_zero`);", with:

> On C4, C5, C6, $K_{1,3}$, $K_{3,3}$ and the cube at $q=3,5$, with the native class taken as N1 and N2 and the preparations free at a nonempty site set, the native interface supplies only fitted non-monomial actions, found on $K_{1,3}$ (`blockMonomial_of_diag`, `blockMonomial_of_diag_S`, `weilForm_eq_zero`);

(b) Insert after the per-instance table:

> **Scope of the native negative.** On every listed instance the negative for the native class follows from the definitions of N1 and N2, before the dynamics is evaluated. N1 is the permutation $x\mapsto Mx$ of $V$, so it is record-monomial by definition. Under N2, each single-site preparation makes every coordinate functional off its free site deterministic, so $\Omega$ vanishes on every coordinate pair that avoids some site. With $n\ge3$ that is every pair, and `weilForm_eq_zero` gives $\Omega=0$ whatever the graph, $q$ or $M$. Every listed graph has $n\ge4$. In `omega_spaces` these rows alone have full rank on each instance, and the $M$-invariance rows do not affect the result. Within N1 and N2, `nonmonomial-native`, `nonmonomial-stochastic` and `exponent-other` were therefore unreachable on the listed instances. K-pos shows that the admissibility routine can return a nonzero form only at $n=2$. The D4 label records that N1 and N2 admit no non-monomial action on these graphs and that fitted ones exist on $K_{1,3}$. It does not reach native rules outside N1 and N2, and it does not show that no native non-monomial action exists.

**Fix 2 (RESULT §1, answers).** Replace answers (a)-(d) with:

> - (a) No §3 candidate forces an exponent beyond native preparations, by the cited results (BORN-MIX B-a and B-b1, the fine-graining criterion of plan §3) and the frame-function paper lemma (§2). These are cited, not re-proved here. On the listed instances N1 and N2 supply no non-monomial action, which is where every exponent route meets.
> - (b) Of the routes examined (B-b1, the fine-graining embedding, the DQ models), each that selects $p=2$ does so through kinematics. B-b1 reads `kinematic-2` and the fine-graining embedding reads `represents`. Every DQ model reads `kinematic-2` by construction, the native $(3,2)$ Weil model and the fitted NS models included.
> - (c) Within N1 and N2, with the single-site preparations, no non-monomial action exists on any graph with three or more sites. This follows from the definitions (N1 is a permutation; N2 forces $\Omega=0$ by `weilForm_eq_zero` and the paper admissibility link), not from the graph dynamics. Native rules outside N1 and N2 are not tested.
> - (d) Within N1 and N2 no non-quantum effective rule is supplied either: the record action is the permutation $x\mapsto Mx$ of $V$, which is neither `nonmonomial-stochastic` nor `exponent-other` nor `non-Born-rule`. Outside N1 and N2 the question is open.

**Fix 3 (RESULT §3, pressure test).** Replace the bullet "The native-class negative was tested against K-pos. … for the reason T1 and T3 already use." with:

> - The native-class negative was tested against K-pos. The admissibility computation admits the $(3,2)$ form at $n=2$, so the routine can return a nonzero form. At $n\ge3$ it cannot, because the single-site constraints alone cover every coordinate pair (`weilForm_eq_zero`). On the listed instances the native negative is therefore fixed by N2's definition, and no control can make it fail there (§1, scope of the native negative).

**Fix 4 (RESULT §1, `monomial-forced`).**

(a) In the per-instance table, replace the label cell `` `monomial-forced` `` in the C6, $K_{3,3}$ and cube rows with:

> `monomial-forced` (composition on paper)

and in the C4 row with:

> `monomial-forced` (composition on paper; decomposition assumed)

(b) Replace the bullet "*`monomial-forced`.* On the instances … supplies the hypothesis `hSx`." with:

> - *`monomial-forced`.* On the instances with $\ell^K_t=0$ at every $t$, FH (BORN-HM) makes every readout act on each $S_x$ as $[y=C_tx]$, under `hm2` and `det` at every time. These enter from full HM and DQ (i) through BORN-W6-SYMP's paper links. On C6, $K_{3,3}$ and the cube FH applies through `fh_graph`; on C4 it applies through `C4_fh`, where the $\{0,1\}$-diagonal decomposition is assumed, not derived. `blockMonomial_of_diag_S` then makes $U$ block-monomial on $K$. The composition of the two is a paper step, not kernel-checked: FH's per-time conclusion, taken at every $t<P$, supplies `hSx`. The label holds for models meeting full HM and DQ (i), whose trace rule carries $p=2$.

**Fix 5 (RESULT §5 item 4).** After "Labels are injective on the window $(C_0x,C_1x)$, not on all times.", insert:

> This is a stronger hypothesis than the plan's injectivity of $x\mapsto(C_tx)_t$, so L4 is proved in a narrower setting. It holds for the graph dynamics, since $(C_0x,C_1x)=(c,Ac-p)$ determines $x$.

**Fix 6 (RESULT, §A.42 item 8 table).**

(a) Replace the BORN-MIX row with:

> | BORN-MIX `RESULT.md` §4 (B-a, B-b1, B-b2) | answer (a) and the verdict's second clause (B-a, B-b1); B-b1 is also K-hand (iii)'s object | support on `main`; model-reviewed, not established; answer (a) and that clause carry its status (§A.46 item 7) |

(b) Add the rows:

> | born-exp-lean on `main` (`dedf1e52`) | preserved results (plan §8): the even-exponent exclusion | support on `main`; the branch is provenance |
> | `OIBridge/LiftSource.lean` on `main` | `reversibleExtension_conj_monomial`, compared with L4 and not used | provenance |

**Fix 7 (RESULT §6).**

(a) Replace "**NEW (assumption-watch marker).**" with "**ELABORATING (assumption-watch marker).**".

(b) Replace the second bullet with:

> - **ELABORATING.** On $K_{1,3}$ at $q=3,5$ (exact checks, with fibre enumeration at $q=3$), and in general by the paper NS argument of §2, a clock register gives a model whose readouts do not commute on $K$ whenever $\bigcap_iN_i^{01}\neq0$, at every time where $C_tw\neq0$. On $K_{1,3}$ this happens at nine of its twelve times, against two times ($\ell_t=0\neq\ell^K_t$) in BORN-HM's window question. The register's $U$ is a permutation of $|z,j\rangle$, and the non-monomiality is carried by the sector readouts, as BORN-W6-SYMP's T5 records. Record-level non-monomiality is therefore cheap in fitted models and carries no exponent information.

**Fix 8 (RESULT §1 and §3, how labels are obtained).**

(a) In §1 "*Fitted models.*", replace "the NS clock model meets DQ (i) at every time and full HM exactly." with:

> the NS clock model meets DQ (i) at every time and full HM by the paper NS argument of §2, with the exact criterion checks of `phys.out` (and exact enumeration of single-site fibres at $s=0,1$ for $q=3$). The clock model is not built as a matrix, and the entry `DQ (i)+HM exact: True` in `phys.out` is the conjunction of those checks.

(b) In §3, add to the K-mono row's Check cell:

> On the listed instances the native record label is assigned from $\Omega=0$ through L4, and the fitted label from `ns_model`'s commutator witness; neither passes through `classify_unitary`, which K-mono and K-pos exercise.

(c) Add to the K-hand (iii) row's Check cell:

> The routes are the closed-form encodings in `classify.py`; the control checks the label rule on them, and the `independent` outcome is not exercised.

**Fix 9 (hygiene).** In `comp/physalg.py` line 1, replace "shared by cp6.py and controls.py." with "shared by cp6.py and classify.py's callers." (or "used by cp6.py."). Then update the `comp/physalg.py` SHA-256 in RESULT §8 and re-run `cp6.py first` and `cp6.py full` against the stored outputs. If the code is not to be touched, leave the header and drop this fix.

## Not blocking

- The frame-function paper lemma checks out. The projection of the Born image is $\mathrm{conv}(E\cup\{0\})$ with $E$ a non-degenerate filled ellipse, and that has infinitely many extreme points.
- The NS construction at $q=5$ rests on BORN-HM's paper argument plus the exact criterion checks, which is disclosed in §5.7.
