# FINCAP-MIN under #914: result

## Standing

Branch `research/fincap-min-914-20261206`, based on `main` at `2f8544bbd283031068d58b85402967915ad7ea9e`. Executed under the owner's approval recorded at #914 comment 7464460026 (`amaybaum`, 2026-12-06), answer "Execute (Recommended)", option text "Run the plan as posted on a research branch, Lean-first, one independent result review, no merge, no posit change." The plan is #914 comment 7464400401, reproduced in `PLAN.md` without its header paragraph and footer. Not merged. No posit-ledger change is made or proposed. The one independent non-author review the approval provides for returned REVISE, with the kernel layer confirmed and no verdict outcome changed; its fixes, which narrow scope labels and correct descriptions, are applied in this record.

## Support off `main` (§A.42 item 8)

| Reference | Used by | Classification |
|---|---|---|
| CAP-PHYS, branch `research/cap-phys-914-20261130` at `21d74d62b3ae4566febe1cbb3145b05f93e056b7`, `REPORT.md` A3–A5 | The productivity line (§A.31) and the consumer correspondences of the targets (T6a as CAP-PHYS consumers 6 and 8, A5's open item) | Support off `main`: a gap. The productivity line and those correspondences land only with or after CAP-PHYS (plan §9). No kernel verdict uses it. |
| FINCAP-1, PR #1802 at `6fb192ab5b8209cf2acc8878e7be54f4672bab59` | Plan §3 citation only; `FinCapOrbit` is not imported or used | Provenance |
| #914 comments 7464400401 (plan) and 7464460026 (approval) | Authorization and plan text, quoted here and in `PLAN.md` | Provenance |

Everything else used is on `main` at the base: the OIBridge library (`verification/lean-mathlib/OIBridge/`), FINPREC (`verification/programmes/oi-qm/approximation/finprec-lean-1216-20261206/FinPrecHorizon.lean`), A1-FCLASS and UNIFY capacity. The OIBridge library used for checking was built from `4a2c1d9bbffd72e13936fa194c1f607e90854a0e`, an ancestor of the base whose `verification/lean-mathlib/` tree is identical to the base's.

## Goal link (§A.47)

Serves #914 and the owner direction at #914 comment 7463482160: for each result that reads posit (xv), the unit decides the weakest condition on the plan's menu under which it holds and whether that condition is sharp. It does not decide whether (xv) is kept.

## Files

- `PLAN.md`: the frozen plan.
- `lean/FinCapMin.lean`: the record-local kernel file (694 lines, 460 of them code).
- `lean/FinCapMin.out`: its output, including every `#print axioms`.
- `comp/verdicts.py`: runs the record file and FINPREC, evaluates the controls, and prints the verdict lines below.

## First check (plan §8), on paper

**L0.** For a finite protocol class, a finite union of finite sets is finite, so FC1 ⇒ FC2; FC2 ⇒ FC1 always. For one preparation the per-sequence reading of FC2 is FC1. Kernel: `l0`.

**L1.** If every `x ∈ V` is the root of some preparation (`μ 0 x ≠ 0`), the union at `K = 0` is `V`, so FC2 ⇒ (xv), and with O1 FC2 ⇔ FC3 ⇔ (xv). If `P` also contains the uniform mixture over every finite `s ⊆ V`, its entropy is `log |s|`, so FC3e bounds `|s|` and gives (xv). Kernel: `l1_rooted`, `l1_mix`.

**Classification of the targets.**

| Target | Object | Menu on that object |
|---|---|---|
| T1 | a square stochastic matrix; its rows are the laws of `X_1` from every root | rooted: FC2 = FC3 = (xv) (L1) |
| T2, T3, T4, T8 | one law over a finite horizon (T8 read through the Q_fb leg of T4; read through §3.1–§3.2's transition families, which start from every visible configuration, T8 is rooted and needs (xv) by L1) | one preparation: FC1 = FC2 (L0) |
| T5 | one realization for a finite action alphabet and horizon | finite class: FC1 = FC2 (L0) |
| T6a, T6b | a rooted family `Γ_t`, one row per root | rooted: FC2 = FC3 = (xv) (L1) |

Every one-law target holds at FC1 by restriction to the finite union of the supports of `X_0, …, X_K`, on which the finite-carrier statement applies. Per plan §8 the unit then reduces to T1 and T6a. The kernel work also covers the controls, S1–S4 and O1–O4 (plan §7), and T4, T8 and T6b, whose positive halves are short.

## Results

| Id | Statement | Kernel identifier | Layer |
|---|---|---|---|
| O1–O3 | (xv) ⇒ FC3 ⇒ FC2 ⇒ FC1 | `xv_fc3`, `fc3_fc2`, `fc2_fc1` | kernel |
| O4 | FC3 ⇒ FC3e for a class of laws (entropy at most `log` of the finite union) | `fc3_fc3e`, `ent_le_of_support` | kernel |
| O4 | FC3e does not imply FC1 (S4) | `s4` | kernel |
| O4 | FC2 does not imply FC3e (S5) | none | paper (below) |
| L0, L1 | as above | `l0`, `l1_rooted`, `l1_mix` | kernel |
| S1 | FC1, not FC2 | `s1` | kernel |
| S2 | FC2, not FC3 | `s2` | kernel |
| S3 | FC3, not (xv) | `s3` | kernel |
| S4 | FC3e (entropy 2 bits), not FC1 | `s4`, `geom_ent` | kernel |
| T1 one-sided | On `ℕ`, `P(n,n+1) = 1` and `Q(0,0) = Q(n+1,n) = 1` are stochastic, `PQ = I`, `P` is not a permutation matrix. Its rooted class satisfies FC1 and FC3e and fails FC2. The finite case is the kernel lemma. | `t1_one_sided_fails`, `shiftRooted_menu`; `isPermMatrix_of_stochastic_inverse` | kernel |
| T1 two-sided | On any carrier, stochastic `A`, `B` with `AB = I` and `BA = I` make `A` a permutation matrix | `t1_two_sided` | kernel |
| T4 | A trajectory law supported in `W^(K+1)`, `W` finite, is the extension by zero of a law on `Traj W K`, which lies in (S), (D) and (Q_fb). The process dilation of §3.4 (hidden prior independent of X_0) is not formalized | `t4_restrict` | kernel (equivalence only) |
| T4, T8 countermodel | A finite carrier read out into `ℕ` has finite support; the geometric law (S4, `K = 0`) has full support. This is the form of (Q_fb) at `K = 0`, so S4 falsifies the S ⇔ Q_fb leg; (D) with a finite hidden carrier on infinite `V` realizes S4 at `K = 0` (`Hid` a point, identity step), and the S ⇔ D leg fails under FC3e only at `K = 1` (`X_0 = 0`, `X_1` geometric: at most `|Hid|` trajectories), on paper | `finite_readout_support`, `t4_fails_fc3e` | kernel |
| T6a (consumer 8 only) | On a finite `V`, every rooted family with `Γ_0 = I` and every `Γ_t` stochastic is reproduced at `t ≤ K` by one finite realization, for every `K` | `t6a_horizon` | kernel |
| T6a countermodel | On `ℕ`, `Γ_0 = I` and every later row `a` the truncated geometric law on `{0, …, a}`: the rooted class satisfies FC1 and FC3e (entropy at most 2 bits) and fails FC2, and no finite hidden carrier reproduces it at horizon 1 | `t6a_fails_fc1_fc3e`, `rootedMap_row_support`, `tg_ent` | kernel |
| T6b countermodel | On `ℤ`, the counter with a one-point hidden carrier is a `RootedRealization` whose rooted family has no period; its rooted class satisfies FC1 and FC3e and fails FC2; one root satisfies FC2 | `t6b_fails`, `ctr_menu`, `ctr_root_fc2` | kernel |

**S5 (paper).** `V = H = ℤ`, `F(x,h) = (x+1, h−1)` for `h ≥ 1` and `(x, h−1)` for `h ≤ 0`. `F` is a bijection, with inverse `(y,g) ↦ (y−1, g+1)` for `g ≥ 0` and `(y, g+1)` for `g ≤ −1`. From `x = 0` and `h ≥ 0`, `X_t = min(h, t)`, so `A(·,t) ⊆ {0, …, t}` and FC2 holds for the one preparation. The variables `min(h,t)` generate increasing partitions converging to the discrete one, so `H(X_t)` increases to `H(h)`, which is infinite for a prior of infinite entropy. FC2 and FC1 therefore do not imply FC3e. Not formalized: a law on `ℕ` of infinite entropy was judged outside the line bound.

## Verdicts (plan §7)

Generated by `comp/verdicts.py` over the controls below:

```
T1 (one-sided) holds under (xv), equal to FC2 and FC3 on its rooted class (L1), minimal on the menu.
T1 (two-sided) does not read (xv).
T4 (equivalence S, D, Q_fb; process dilation not formalized) holds under FC1, minimal on the menu.
T8 (through the Q_fb leg of T4: a finite-dimensional representation of one law) holds under FC1, equal to FC2 for one preparation (L0), minimal on the menu.
T6a (rooted classification at each horizon, CAP-PHYS consumer 8) holds under FC2, equal to (xv) on the rooted class (L1), minimal on the menu.
T6b holds under FC3 with finite H, equal to (xv) on the rooted class (L1), minimal on the menu.
Productivity (A.31): productive: T1, T6a and L1 give statements absent from CAP-PHYS A3-A5 and A1-FCLASS.
```

The maximal menu conditions that do not imply the stated condition, and the countermodel used for each:

- T1 one-sided, T6a: FC1 and FC3e, both satisfied by one countermodel (the shift's rooted class; the truncated-geometric rooted class).
- T6b: on the rooted class FC2 = FC3, so the maximal conditions not implying FC3 there are FC1 and FC3e, satisfied by the counter's rooted class; for the one-root reading, the root `0` satisfies FC2 and its row is aperiodic (inside the proof of `t6b_fails`); that FC3 with finite H makes a single row periodic is shown on paper only.
- T4, T8: FC3e, satisfied by S4, which falsifies the S ⇔ Q_fb leg.

T2, T3 and T5: undecided at the kernel level. On paper they hold under FC1 by restriction to a finite support (T5 under FC1 = FC2 by L0, its family of laws being finite), and S4 falsifies T5 with a single action as it does T4. The proofs of the readback lemma (Pinsker on one conditioning state) and of the capacity floor (data processing to `log |H|`) use no finiteness of the visible alphabet, so both are candidates for "does not read (xv)"; neither is kernel-checked off a finite alphabet.

No refuted reading: no countermodel falsifies a scope statement of Main or a CAP-PHYS consumer entry. Main's §1.2 Remark assigns the stochastic-inverse lemma Lemma 1's finiteness, which the one-sided verdict confirms; the docstring of `finiteRootedRealizable_iff_pper` asserts without proof that over an infinite visible carrier no period need exist, which `t6b_fails` now witnesses.

The productivity line rests on a comparison with CAP-PHYS A3–A5 (off `main`) and A1-FCLASS made by reading them: neither contains the two-sided form of T1, a countermodel to the one-sided form, the horizon-restricted rooted statement, or L1. L1, the two-sided T1 and the shift countermodel were stated on paper in the plan; the kernel certifies them. The horizon-restricted rooted statement, its countermodel and `t6b_fails` are new to this unit. The productivity line is fixed text in `verdicts.py`, conditioned on the kernel theorems, not computed from CAP-PHYS.

## Controls

| Id | Control | Result |
|---|---|---|
| C0 | record file builds, exit status 0 | green |
| C1 | no `sorry`, `admit` or `native_decide` in the record file | green |
| C2 | every `#print axioms` within `propext`, `Classical.choice`, `Quot.sound` (43 declarations) | green |
| C3 | menu, order, collapse lemmas and S1–S4 proved first | green |
| C4 | kernel statements of plan §3 resolve with clean axioms: `finite_horizon_equivalence`, `isPermMatrix_of_stochastic_inverse`, `capacity_floor`, `c3_necessity`, `rootedMap_periodic`, `finiteRootedRealizable_iff_pper`, `pper_of_finiteRootedRealizable` | green |
| C5 | Fintype specializations: `t1_two_sided_fintype` gives the kernel lemma's conclusion `A = σ.permMatrix ℝ`; `t1_kernel_agrees` derives it by the kernel lemma; `t4_restrict_univ` discharges the support hypothesis with `W = univ` | green |
| C6 | FINPREC on `main` builds; `horizon_gap`, `card_ge_of_exact_to_horizon`, `counter_exact` stand with clean axioms | green |

Countercontrol: with `Classical.choice` removed from the allowed set, the script reports C2–C6 red and prints no verdict; with the axioms line of `t6a_fails_fc1_fc3e` (or `t4_fails_fc3e`) removed from the output, the T6a (or T4 and T8) verdict becomes "minimality open", and productivity becomes "confirming" in the first case.

## What formalization exposed

1. **The menu collapses on every target in scope.** On a rooted object (T1, T6a, T6b) FC2, FC3 and (xv) coincide (L1); on a one-law object (T2–T5, T8) FC1 and FC2 coincide (L0). The menu therefore separates these targets only into two groups: one-law results, which need FC1, and rooted results, which need (xv) for the roots they range over. FC2 and FC3 never separate a target of the plan; this is the second risk of plan §10, realized.
2. **At a finite horizon the rooted classification has no visible content beyond `Γ_0 = I` and stochasticity.** The period of `P_per` is an all-time condition; restricting to accessible horizons (CAP-PHYS A5) keeps realizability by one finite carrier per horizon and removes the classifying condition. On a finite `V`: sufficiency `t6a_horizon`; necessity `rootedMap_mem_PPer` (`Γ_0 = I` and stochasticity of every finite realization).
3. **The one-sided stochastic-inverse lemma needs the carrier finite; the two-sided lemma does not.** For stochastic rows the products `AB` and `BA` converge absolutely, so the two-sided proof needs no hypothesis beyond row-stochasticity.
4. **The infinite-carrier form of the rooted classification fails in the forward direction.** `RootedRealization` and `PeriodicFamily` require no `Fintype V`, so the statement is expressible on `ℤ`, and a one-point hidden carrier gives an aperiodic realizable family.
5. **The kernel's classes (S), (D), (Q_fb) are defined only for a `Fintype` visible carrier.** On an infinite carrier T4 is stated through restriction (`t4_restrict`) and its failure through finite readout (`t4_fails_fc3e`).
6. **FC3e needs an explicit summability clause.** A Lean `tsum` of a non-summable family is `0`, so a bound on `∑' negMulLog` alone would admit laws of infinite entropy. The record's `FC3e` carries summability.
7. **T6a's countermodel needs unbounded row support.** A finite hidden carrier bounds each row's support by `|H|` (`rootedMap_row_support`); a family with uniformly bounded row support on an infinite carrier is not covered by the countermodel.

## Open items

- S5 in the kernel (FC2 ⇏ FC3e and FC1 ⇏ FC3e), which needs a law on `ℕ` of infinite entropy.
- T2, T3, T5 in the kernel: the restriction steps, and whether the readback lemma and the capacity floor hold with no condition on the visible alphabet.
- The step from FC1 for one law to the support hypothesis of `t4_restrict` (each positive-probability trajectory lies in the product of the time-marginal supports) is stated on paper.
- Off the menu, recorded and not fitted: whether a rooted family on an infinite carrier with uniformly bounded row support is reproduced at each finite horizon by a finite hidden carrier.
- Consumer 6 of CAP-PHYS (the characterization theorem) at each accessible horizon reduces on paper to T4 at that horizon, its existence direction being the per-horizon process dilation; not formalized here.
- T8 in §3.2's form (`H_V = ℂ^{|C_V|}` carrying the permutation unitary of a given bijection on `C_V × C_H`) and the process dilation of §3.4 off a finite alphabet: not formalized.
- Physical standing (plan §6) is unchanged: the one-law results need FC1, which the plan lists with the observer-resolution motivation and per-occurrence empirical support; the rooted results need finitely many roots, that is (xv) for the configurations they range over, for which plan §6 records no physical route.

## Discrepancies with the plan

- T1 and T6b countermodel column ("under FC2: S2's matrix", "under FC2: S2's rooted family"). The one-preparation class `{δ_0}` satisfies FC2 (`s2`, `ctr_root_fc2`); the rooted class that the matrix and the family read satisfies FC1 and FC3e and fails FC2. Both are recorded. T6b's counter is on `ℤ`, as in FINPREC, because on `ℕ` the counter is not a bijection of `V × H`.
- T1 two-sided was proved on any carrier, not only a countable one.
- Control §5 applies to the two generalizations of kernel statements (`t1_two_sided`, `t4_restrict`). The one-sided kernel lemma does not follow from the two-sided generalization, whose hypothesis is stronger; `t1_kernel_agrees` checks agreement on the finite case.
- The record file has 460 code lines against the plan §10 estimate of 300–400. The stop condition (T6a undecided at 400 lines) was not met: `t6a_horizon` is at about line 315 of code and the countermodel is complete at about line 410.

## Recipe

From any directory inside the repository at this branch's head, with `LEAN` a command that runs `lean` v4.33.0 with `LEAN_PATH` set to the built OIBridge and Mathlib library directories:

```
LEAN="<lean command>" python3 verification/audits/foundations/fincap-min-914-20261206/comp/verdicts.py
```

Expected: seven `GREEN` control lines, then the verdict lines quoted above, exit status 0; `lean/FinCapMin.out` is rewritten with the same content.
