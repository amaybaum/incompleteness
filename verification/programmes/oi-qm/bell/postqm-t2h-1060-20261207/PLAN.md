# OI-POSTQM-1060 T2-H follow-up: bounded Lean attempt and corrected search (unit plan)

Goal link (§A.47): lane 5 (#1060, BELL-SEL and BELL-QSET, under #868; #914 row 16). The unit
decides whether stage 1's A5 verdict (BELL-LOCAL under A5, kick settings, a uniform coset initial law
and NS-hist) extends from NS-hist to NS-obs alone, that is, whether additivity of the update, translation invariance and (xi) on the stage-1 rings,
together with the observer's own no-signalling, exclude CHSH above 2 for every herald set
(additivity with no-signalling alone does not, by the plan reviewer's exact computation, cited as provenance only until `t2h_general_ce` certifies it). Either answer
serves both candidates the owner named: a proof narrows where supra-classical native correlations can
come from, a countermodel locates one. Owner direction (`amaybaum`, #914 comment 7487438236,
2026-12-07T15:44:44Z): "T2-H: prioritize a bounded Lean proof attempt over expanding the exhaustive
search." and "Search defect: correct it before any subsequent computational run. Preserve the existing
UNDECIDED verdict." Authorization: not authorized. Base `D`: stage-1 head
`410e59ffc6edf54e3adef84349f01e6c5480c134`; branch `research/postqm-t2h-1060-20261207` from it;
records `verification/programmes/oi-qm/bell/postqm-t2h-1060-20261207/`.

## 1. Question and the stage-1 record

Physical property: an observer pair whose own complete readouts never reveal the remote setting
(NS-obs), in a substratum whose update is additive (A5), selects runs by a pre-setting record of a
third region taking several values (a several-value herald). Can the selected runs carry correlations
that no local model reproduces?

Stage 1 (`RESULT.md` at `D`) leaves this UNDECIDED: the exhaustive search stopped at its 15-minute
limit. That verdict, its counts and its scripts stay as they are; nothing in this unit edits the
stage-1 directory. Any new run gives a new verdict, named T2-H/2, under the rule of §5 fixed here.

## 2. Overlap check

On the branch at `D` (support off `main`, see §9):
- NPREP `6dbe6c5b`: `weighted_chsh_le_two`, `coset_chsh_le_two`, `herald_chsh_le_two`, `leap`,
  `leapIter`, `regionRec`; enumerations over Z_2 and Z_3, where every bijection is affine.
- NLREACH `bc9caaa4`: `lrc_chsh_le_two`, `pointMass_ns_iff`.
- Stage 1: `a5_cell_bound` and `a5_single_herald_bound` (single-value herald under NS-obs, or any
  herald under cell no-signalling); `stab_local_chsh` (invariance under translations carrying the
  remote shifts gives |S| ≤ 2 for setting-dependent outcome functions); `pad_transfer_iff`.
- Abstract fact (stage-1 plan T2-H): uniform laws on bijection graphs with additive shifts reach
  CHSH 4 over Z_4 (g = (0,1,3,2)) and 18/5 over Z_5. A T2-H proof must therefore use native
  structure; the abstract readout-level statement is false.

On `main`: Main §3.3 (Bell ceiling under CONE and (iv); option (a)'s update is not linear); no
result bounds herald-conditioned additive laws under NS-obs. New here: the several-value case. Before
the Lean attempt, a literature search (Step 4) covers Bell nonlocality in additive (linear) cellular
automata and finite-field linear hidden-variable dynamics; its findings are recorded with the result.

## 3. Lean attempt (primary)

New file `lean/PostQMT2H.lean`, importing `PostQM`, `NPrep` and `NLReach` from `D` unchanged.
Hypotheses, weakest first; a proof states exactly the ones it uses:
- H1: Q a finite abelian group; F : (ι → Q) →+ (ι → Q), update in ledger form (xiii) (A5). Translation
  invariance, (xi) and a particular graph are not assumed.
- H2: initial law uniform on c₀ + K₀ for a subgroup K₀ (Main Lemma 3's canonical measure on an
  arranged set).
- H3: kick settings κ_a, μ_b added at time t; complete readouts of regions RA, RB at t + d, any d.
- H4: herald weight w = f ∘ ρ, with f : R → Bool arbitrary and ρ = `regionRec F P t'` composed with
  the update, t' ≤ t, P disjoint from the kicked and readout regions (pre-setting, non-wing).
- H5: NS-obs of the herald-weighted complete readouts (weighted count equalities, as in `CellNS`
  with the cell replaced by the herald weight).
- H6 (the stage-1 class): ι = Z_L (a ring), F_i = α c_(i−1) + β c_(i+1) (translation invariant,
  no own-site term, (xi)), wings, herald site and kicks as in stage 1's T2-H space. A proof may
  use any part of H6; a proof using less is stronger.

Targets (each equivalence split into its two directions, with a named witness for each, §A.34):

- **T2H-R (reduction; expected).** Under H1–H4 the herald-weighted readout law equals
  Σ_{v ∈ f⁻¹(1)} unif(J(v) + G₀) shifted by (p_b + s_a, t_b + q_a), with J, G₀, p, q images of one
  additive map. An identity, not an equivalence.
- **T2H-N (NS-obs as class invariance).** Under H1–H4: NS-obs iff the herald's class counts modulo
  N_A = proj_A G₀ are invariant under +p, and modulo N_B under +q. ⇒ `t2h_ns_imp_inv`; ⇐
  `t2h_inv_imp_ns`.
- **T2H-A (strongest bound).** Under H1–H6, |S| ≤ 2 for outcome functions into [−1, 1] that may
  depend on the local setting, for every herald set. One direction (implication). Under H1–H5
  alone the bound is false (`t2h_general_ce`, below; until it compiles, the plan reviewer's exact computation, cited as provenance only until `t2h_general_ce` certifies it), so a proof
  must use H6.
- **T2H-S (characterization).** Under H1–H4 and H6: NS-obs iff the herald-weighted law is invariant under
  translations (p_b + tA_a, tB_b + q_a) for some tA, tB. ⇐ `t2h_stab_imp_ns` (expected). ⇒
  `t2h_ns_imp_stab` is stronger than T2H-A (with `stab_local_chsh` it gives T2H-A) and may fail even where T2H-A holds; each direction keeps its own status.
  Under H1–H4 alone ⇒ is false (`t2h_general_ce` with `stab_local_chsh`; until it compiles,
  the plan reviewer's exact computation, cited as provenance only until `t2h_general_ce` certifies it).
- **Fallback P1 (fixed now).** If the herald set is a union of cosets of a subgroup H₀ with
  p ∈ N_A + J_A(H₀) and q ∈ N_B + J_B(H₀), then |S| ≤ 2 (generalized certificate).

Refutation route: a kernel countermodel inside the native class of the stage-1 question: Q ∈
{Z_4, Z_5}, an additive translation-invariant rule F_i = α c_(i−1) + β c_(i+1) meeting (xi), on a ring
of NPREP, one-site pre-setting herald, uniform arranged set, kick settings. The certificate computes the herald-weighted readout law from the update itself (`leapIter`,
`regionRec`) on the explicit instance, or from T2H-R only if T2H-R is proved in the same file
(at most 625 readout points) and checks NS-obs and CHSH > 2 with explicit
outcome functions by `decide` or `norm_num`; `native_decide` is not used. A countermodel outside this
class is recorded as a fact about the abstract class, not as REFUTED.

Countercontrols in the kernel: `t2h_hyp_instance` (a several-value herald instance meeting
H1–H6, so the hypotheses are not vacuous); `t2h_general_ce`: Z_4, four sites, F(c) = M c with
M = [[0,2,1,1],[2,0,3,0],[1,2,0,1],[0,1,1,0]] (zero diagonal), kicks (0, 1) on sites 0 and 1 at
t = 0, readouts of sites 0 and 1 three steps later, K₀ the pair of site 2, herald set
{(0,0), (0,1), (1,1), (1,2)}: H1–H5 hold, NS-obs holds and CHSH = 3 with fixed outcome functions,
computed from the update by `decide`. It shows a proof of T2H-A must use H6; it is a fact about
the class H1–H5, not REFUTED. `t2h_abstract_ce` (the uniform Z_4 bijection-graph law reaches 4)
is kept as a readout-level illustration only. Until `t2h_general_ce` compiles, the instance is the
plan reviewer's exact computation (exhaustive over the outcome functions of that instance), cited
as provenance, not as a result of this unit.

Caps: 500 new lines in `PostQMT2H.lean`; 30 `lake env lean` invocations, each at most 15 minutes
wall; 3 hours of Lean wall time in total. At any cap the attempt ends with the strongest proved
statement kept and the gap named.

## 4. Search corrections (before any computational run)

Each correction is an edit to a copy, `comp/t2h2.py`, of the stage-1 `t2h.py`; the stage-1 file is
not edited. Each comes with a control that passes on the corrected code and fails on the stage-1
code, run on fixtures only (seconds), before any search.

- **X1 (F7: coset-support vertices above 2).** A herald vertex with |S| > 2 and coset support is
  counted undecided (`undecided_coset_above2`), and NOT REALIZED requires every undecided count to be
  0. Control: the per-vertex classification and the verdict function are factored out; a fixture with
  one vertex (|S| = 3, herald, coset support) and no other vertex above 2 must give UNDECIDED.
  Countercontrol: the same fixture through the stage-1 logic, transcribed into the fixture file with
  its source lines cited, must give NOT REALIZED. C6 is amended: at each brute-forced instance, let b be the maximum |S| over herald laws with
  NS-obs and non-coset support. C6 fails if b > 2 while the instance has no realization and no
  undecided vertex, or if the instance has a realization of value v > b. The amended C6 also runs
  on the X1 fixture's instance (if it is a brute-forceable instance) or on a constructed one with
  that defect, and must fail there under the stage-1 classification.
- **X2 (F5: evaluation order).** The vertex classification is: (1) if `stab_cert` holds, the vertex is bounded by 2 through
  `stab_local_chsh` and is not undecided; CHSH is still evaluated where `chsh_box` can, for C3;
  (2) otherwise CHSH is evaluated; if it cannot be, the vertex is `undecided_eval`, whatever its
  support; (3) a value ≤ 2 is bounded; a value > 2 is `undecided_nonherald` if not a herald law,
  `undecided_coset_above2` (X1) if a herald law with coset support, and a realization otherwise.
  The coset test is consulted only in step 3. C3 and C4 each report the number of vertices they
  checked, and a count of 0 fails the control. Control: the review's instance (Z_4, ring
  (6, 3, 3), α = 0, β = 1, herald site 2, arranged sites 0, 3 and 4, remote shifts (0, 1) and (0, 0))
  is `undecided_eval` under stage-1 order and stab-certified under the corrected order.
  Countercontrol: the same 256-state support with one weight changed (invariance broken, 16 readout
  values per wing) must still be `undecided_eval`. The fixture builds the vertex law through the
  stage-1 pipeline (`build_types` parameters, `ns_eqs`, `extreme_rays`, `law_of`) and asserts 256
  states, 16 readout values per wing, one ray (1, 1), `chsh_box` None and `stab_cert` True before
  classifying.
- **X3 (F4: C8 reached).** C8 runs before the search on a fixed seeded sample of 3000 laws over
  Z_4 and Z_5, of which at least 1000 are uniform on a coset and at least 1000 are invariant
  under a nonzero translation carrying (p, ·) and (·, q); it compares `is_coset` and `stab_cert`
  with their reference forms and reports how many True and False values each produced (each
  count > 0, or C8 fails). The search starts only if C8 is green. Countercontrols: each of the
  mutants `is_coset` ≡ True, `is_coset` ≡ False, `stab_cert` ≡ True and `stab_cert` ≡ False must
  fail C8; a `stab_cert` ≡ True mutant must also fail X2's countercontrol.

`comp/t2h2_fixtures.py` holds X1–X3 with their expected output stated in the result.

## 5. Decision rules (preregistered; text generated from the measurements)

Lean (L-verdict; printed only with `#print axioms` showing `[propext, Classical.choice, Quot.sound]`
at most, and no `sorry`, `admit` or `native_decide`):
- **PROVED** if T2H-A compiles under hypotheses within H1–H6. Template: "Under [H used], every
  several-value herald law with NS-obs has |S| ≤ 2 (kernel: [ids]); stage 1's A5 verdict extends from
  NS-hist to NS-obs alone." If a hypothesis H* beyond H1–H6 was needed: "PROVED UNDER [H*]", H* named with
  its status, and T2-H for the stated class stays open.
- **REFUTED** if a kernel countermodel in the class of §3 compiles. Template: "[instance] has NS-obs,
  non-coset support and |S| = [v] > 2 (kernel: [ids]); for A5 the bound holds exactly for single-value
  heralds or NS-hist."
- **OPEN** otherwise. Template: "Proved: [partial ids and statements]; gap: [named step]."

Search (T2-H/2), only if the L-verdict is OPEN, same space and method as stage 1, corrected:
- REALIZED if some herald law in the space has NS-obs, non-coset support and |S| > 2 in exact
  arithmetic, with C1–C8 and X1–X3 green; the witness is then certified in the kernel within the
  remaining caps, and REFUTED is printed only over that certificate. If the kernel certificate does
  not compile within the remaining caps, T2-H/2 prints REALIZED (exhaustive finite computation,
  exact arithmetic, C7 replay green) and the L-verdict stays OPEN with the witness named as the
  gap.
- NOT REALIZED if the search completes with every undecided count (including `undecided_coset_above2`) 0 and C1–C8 and X1–X3 green; the negative
  covers that space only (exhaustive finite computation), and T2-H beyond it stays open.
- UNDECIDED otherwise, including the time limit.

A verdict over a failed or unreached required control is void. The stage-1 UNDECIDED is cited, not
replaced.

## 6. Controls summary

K1–K6 of stage 1 re-run unchanged (`comp/controls.py` at `D`, expected CONTROLS GREEN). Kernel:
`t2h_hyp_instance` (positive), `t2h_general_ce` (negative: H1–H5 without H6 reach 3). Search:
C1–C8 as amended, X1–X3 with their stage-1 countercontrols. A REFUTED countermodel is re-simulated
by the update itself (C7) as well as certified in the kernel.

## 7. Hard stops

- Lean line, invocation or wall-time cap reached (§3).
- Any reported theorem depending on an axiom beyond the three above.
- A proof needing a hypothesis that changes a posit: work stops and the case goes to the owner
  (§A.29, §A.50 item 6).
- A failed X1–X3 or C8 before the search: no search is run.
- Search wall time 15 minutes (checked between types, as in stage 1); outputs under 5 MB; one run.
- Free disk below 500 MB on the transcript filesystem: no new agent; below 250 MB: suspend and
  preserve (§A.40). Provenance anomaly: sweep and halt (§A.26).
- Any change to Main, the posit ledger, manuscripts, the census registry or CI is outside scope.

## 8. Resources

Lean in the shared prebuilt environment (`leanenv`: Lean v4.33.0, Mathlib `db584cd6`) through the flock lock file `lean.lock` beside `leanenv` (`flock lean.lock lake env lean …`;
absolute session paths are not recorded in the repository), one process at a time, about 6 GB peak; no `lake update`, no download, no garbage
collection. One sparse worktree. Total time limit: 6 hours of wall time for the unit. One writer;
one independent non-author result review before the result is posted.

## 9. References off `main` (§A.42 item 8)

| reference | claim | classification |
|---|---|---|
| stage-1 head `410e59ff`: `PostQM.lean` (`a5_cell_bound`, `stab_local_chsh`, `CellNS`, `ro`), `t2h.py`, `plib.py`, `controls.py` | §3 imports, §4 base code, K1–K6 | support off `main`; the branch descends from it and lands no earlier |
| NPREP `6dbe6c5b`: `weighted_chsh_le_two`, `leap`, `leapIter`, `regionRec`, rings | T2H-R, class of §3 | support off `main`, ancestor of `D`, as above |
| NLREACH `bc9caaa4`: `lrc_chsh_le_two` | `stab_local_chsh`, P1 | support off `main`, as above |
| REACH-NS `ee047804`: NS-hist | scope of §1 | support off `main`, as above |
| `RESULT.md` at `D`: T2-H measurement, Remediation | X1, X2, X3 defect statements | support off `main`, as above |
| review instance for X2 (review only; removed from `RESULT.md` by the F5 drop option) | X2 control | provenance; the instance's parameters and its expected classification are stated in `comp/t2h2_fixtures.py` and its expected output, which land with this record (support on `main` when it lands) |
| review scratch diagnostics (`postqm-prof/`) | none | not used |
| plan reviewer's countermodel computation (exact, session scratch) | H6, T2H-A and T2H-S scope, `t2h_general_ce` | provenance only; the claim rests on `t2h_general_ce` once it compiles on the branch |
| #914 c.7487438236, #1060 c.7485420003 | direction, questions | provenance; owner decision quoted with author and time |
| Main §3.3, ledger (xi), (xiii), Lemma 3 | class and measure | support on `main` |

## 10. Authorization and open owner questions

Planning only. Execution, including the corrections, any Lean build and any run, needs the owner's
recorded approval (§A.45 rule 3); freezing this plan is §A.50 item 5. No merge, no posit, Main,
manuscript, registry or CI change.

Open owner questions, carried with the execution request and not decided here:
1. Approve execution of this unit (corrections with their fixture controls, the Lean attempt, and
   the conditional search)?
2. H6 restricts T2H-A to the stage-1 class because of the plan reviewer's countermodel for general
   additive F (provenance until `t2h_general_ce` compiles). Is the stage-1 class the intended scope,
   or should a class between H1–H5 and H6 (for example translation invariance without the ring) be
   named as a further target?
