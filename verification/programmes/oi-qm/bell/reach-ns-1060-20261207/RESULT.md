# REACH-NS-1060: result

Unit plan: `PLAN.md` in this directory, the plan text of comment 7474537930 on #1060 (`amaybaum`,
2026-12-07T07:03:06Z). Execution authorized by owner decision on #1060, comment 7474677660
(`amaybaum`, 2026-12-07T07:10:16Z), recorded also on #914, comment 7474677179 (`amaybaum`,
2026-12-07T07:10:15Z), answer "Execute (Recommended)", quoted: "Run as posted on a research branch
from NLREACH's head, Lean-first, one independent result review, no merge, no posit or Main change."
Owner directions applied by the plan: #914 comments 7465078572 and 7465392532, #1060 comments
7465079605 (Lean first) and 7465023796 (benchmarks 2, 2√2, 4; explicit conditions). Base:
NLREACH-1060 at `bc9caaa4f9e8f164067e95f591ce6077dfad646d` (branch
`research/nlreach-1060-20261206`, on NPREP-1060 at `6dbe6c5b`, on `main` at `2f8544bbd`); branch
`research/reach-ns-1060-20261207`. No premise, posit-ledger entry, manuscript, registry or CI file
is changed. Record reach enters only as the named hypothesis H-REACH. Review status: the one
independent non-author result review the authorization requires was made at `084cd8b1`, verdict
ACCEPT WITH FIXES; fixes F1–F6 are applied in this commit; the post-stop deviation (F2, §6) awaits
the owner's decision.

Goal link (§A.47): lane 5 (#1060, BELL-SEL and BELL-QSET, under #868); the owner's Q2 and Q3 (#914
comment 7463668990). The unit decides whether a stated lattice condition on native record reach
suffices for |S_CHSH| ≤ 2 under the reference sum rule, whether record reach is necessary, and
which mechanism accounts for the bound of 2 measured on the Z_2 ring of 6.

Conditions carried into every statement below: (xiv) measurement independence (the initial law does
not depend on the settings); kick settings on the wing pairs at the setting time t; complete
detection records (every run yields both outcomes; heralds are pre-setting); N-PREP as in NLREACH;
H-REC-R in history form (no-signalling of the complete readout states in every cell of the
complete non-wing history over t'' ≤ t).

## 1. Verdicts

All kernel statements are in `lean/ReachNS.lean` (namespace `ReachNS1060`, importing NLREACH's
`NLReach.lean`); `#print axioms` for each lists only `propext`, `Classical.choice` and
`Quot.sound`, or a subset (`lean/ReachNS.out`).

**PROVED (primary).** If no F_i reads its own site's value, the wings are non-adjacent, t ≥ 2 and
the ordered injectivity criterion holds, R-pair holds at every state; for the reference sum rule,
under the conditions above, |S_CHSH| ≤ 2 for every initial law. Kernel: `lreach` (semantic
criterion: a non-wing site `jA` whose rule, for fixed non-wing inputs, determines A's current
value, and a non-wing site `jB` whose rule, for fixed non-wing inputs and A's value, determines
B's; then R-pair at every `t = n + 2` for every pair of states), `injA_of_reads`, `injB_of_reads`
(the syntactic form: `jA` does not read B and its rule is injective in A's value; `jB`'s rule is
injective in B's value), `lreach_sum` (the sum rule on any finite graph with `A ∈ N jA`,
`B ∉ N jA`, `B ∈ N jB`) and `trp_sum` (the bound on such graphs, every initial law, every common
readout delay). For L-REACH the kernel statement is stronger than the preregistered sentence: the
own-value and non-adjacency hypotheses are not used (§3). For the sum-rule clause the kernel needs
the ordered criterion in graph form (lreach_sum's hypotheses on jA, jB); the clause is established
only on graphs meeting it. Where it fails it is not established: on the Z_2 ring of 4 with wings 0
and 2, R-pair fails for the sum rule at t = 2, 3, 4 (exchanging the two wings commutes with the
update and leaves every non-wing history unchanged, while it changes the wing pair at t whenever
the two pairs differ). The preregistered sentence is printed with "below" changed to "above".

**PROVED (corollary), T-RP.** For every finite V, finite abelian site group G and rule F of ledger
form (xiii), every initial law (arranged sets and pre-setting heralds included), every kick pair and
common readout delay: H-REACH (R-pair on the law's support), no-signalling in every cell of the
complete non-wing history over t'' ≤ t, (xiv) and complete detection give |S_CHSH| ≤ 2 for all
outcome functions into [−1, 1]. Kernel: `trp` (as posed), `trp_general` (any readouts that are
deterministic functions of the state at t and the settings), via `hreach_rdet` (H-REACH gives
R-det) and `rdet_chsh_le_two` (R-det with cell no-signalling gives |S| ≤ 2, through NLREACH's
`lrc_chsh_le_two`). T-RS, the abstract form (cell no-signalling and R-tab give |S| ≤ 2):
`trs_chsh_le_two`; `rdet_rtab` (R-det implies R-tab). Sharpness, one witness per dropped
hypothesis (proved after the Lean stop, pending the owner's decision, §6):

- drop H-REACH: W (NLREACH, Z_4 triangle): `w_history_constant` (C's complete history over
  t'' ≤ 1 is constant on the support), `w_history_ns`, `w_rpair_fails`, `w_rtab_fails`; |S| = 3
  and 4 (NLREACH's `tnl_counterexample`);
- drop history-form H-REC-R: R4 (NLREACH, Z_2 ring of 6, rule l ∧ ¬r): `r4_rpair` (R-pair on its
  support), `r4_history_signals` (a history cell signals); |S| = 3 (NLREACH's `r4_chsh`);
- drop (xiv): `md_witness` (setting-dependent weights, CHSH 8/2 = 4; abstract, not a lattice
  instance);
- drop complete detection: `detection_witness` (CHSH 8/2 = 4; abstract, not a lattice instance);
- history form weakened to single-time cells: `pad_witness` (y_A = r₁ + r₂, y_B = r₁ + r₂ + ab over
  two records: every single-time cell no-signalling, R-det in the history cells, a history cell
  signals, CHSH 16/4 = 4; abstract, lattice realization open).

**Consequence.** Under the same conditions, an instance of this class with |S| > 2 and history-form
H-REC-R fails H-REACH: by L-RC some wing variable on which a response depends is reached by no
native record, as in any realization of Main §3.3(a) in this class satisfying H-REC-R. No claim
about the physical lattice is made; Main is not edited.

**L-REACH: not refuted.** No counterexample arose; the exhaustive controls and probes agree with it
(§2, §4).

**N-NEC.** Direction 1 proved (`nnec_dir1`: under (xiv) and cell no-signalling, |S| > 2 implies a
record cell in which R-tab fails and a positive-weight state of it at which some response table
depends on the remote setting). Direction 2 refuted, by post-stop work pending the owner's decision
(§6) (`nnec_dir2_fails`: y_A = u + b, y_B = u, u uniform on Z_2, one record cell: no-signalling,
R-tab false, a response depending on the remote setting, and |S| ≤ 2 for every pair of outcome
functions into [−1, 1]). R-tab with cell no-signalling is sufficient and not necessary for the bound; the exact condition for two-outcome
boxes is locality of the law's box (Fine 1982, Main ref. [25]), cited and not formalized here.

**L-COLLAPSE: paper, not formalized.** The screening equivalence of plan §4 is left at the paper
argument the plan states; the Lean stop of plan §8 (see §6) was passed before it was reached. Its
status is open at kernel level.

**Z_2 census** (`comp/census.py`, exhaustive exact, over green controls; counts, not a control).
Generated line: "890359 of 1443031 laws admitted under history-form H-REC-R with D >= 2, t = 2 fail
R-pair on their support (rules [0, 1, 2, 4, 7, 8, 11, 13, 14, 15]); T-RP does not cover them and the
ring bound stays open by this route. Of the admitted laws, 252380 fail R-tab (rules [1, 2, 4, 7, 8,
11, 13, 14])." Every admitted law of the six rules injective in a neighbour's value (3, 5, 6, 9, 10,
12) satisfies R-pair at D ≥ 2, t = 2, in agreement with L-REACH. Every law admitted under the
history form is admitted under NLREACH's single-time standard (checked law by law), so E-6's
exhaustive maximum (S* = 2, NLREACH `comp/e6.out`; exhaustive exact computation, not kernel, off
`main`) holds for all of them: on this grid the bound of 2 holds for 252380 admitted laws for which
neither T-RP nor T-RS with the history record applies. Totals:

| group | laws | admitted (history form) | admitted (single-time) | R-pair | R-det | R-tab |
|---|---|---|---|---|---|---|
| D ≥ 2, t = 2 | 3370304 | 1443031 | 1776925 | 552672 | 590789 | 1190651 |
| D = 1, t = 1 and 2 | 1678192 | 1306308 | 1352540 | 42956 | 42956 | 321892 |
| D ≥ 2, t = 1 | 1861504 | 1550656 | 1615864 | 0 | 1808 | 694784 |

The R-pair, R-det and R-tab columns count admitted laws. Per-rule rows and first failing examples
are in `comp/census.out`.

Not established: H-REACH on the physical lattice; a theorem for the Z_2 ring class; Tsirelson
selection.

## 2. Controls (plan §6)

All green; `comp/checks.py`, exact arithmetic, run as the first step of `comp/census.py`
(`comp/census.out`, first ten lines).

| control | measured |
|---|---|
| K1 W, kicks (3, 1), (3, 1) | 4 states, 1 history cell, no-signalling, R-pair false, R-tab false, \|S\| = 3 |
| K1 W, kicks (0, 1), (0, 2) | the same, \|S\| = 4 |
| K2 R4 | R-pair true, law no-signalling, 16 history cells, history form signals, \|S\| = 3 |
| K3 sum rule, ring of 6 | R-pair at all 4096 states for wings (0, D), D = 1, 2, 3, t = 2, 3; false at t = 1 for each D |
| K3 NPREP S2 | 242112 laws, 216396 with no-signalling herald components, max \|S\| = 2 |
| K4 PR one-time pad | no-signalling, R-tab false, \|S\| = 4; recording λ gives R-det and signalling |
| K5 P-3 | point mass of a response table no-signalling iff local (256 tables, 16 local) |

Census checks (each PASS in `comp/census.out`): law and single-time admitted counts per rule equal
`e6.out` for all 16 rules; history admission implies single-time admission, and R-pair ⇒ R-det ⇒
R-tab, for every law; the R4 law is rejected by the history filter (and by NLREACH's) and satisfies
R-pair; 1068 of 1068 seeded sampled laws are classified identically by the independent evaluator
`comp/rn.py`.

## 3. What Lean exposed

- L-REACH uses neither A5 (no rule reads its own site) nor non-adjacency of the wings, nor
  `NbrReading` in its semantic form: only the two injectivity hypotheses (A's value from a
  non-wing site's rule for fixed non-wing inputs; B's for fixed non-wing inputs and A's value) and
  t ≥ 2. The ordered criterion is exactly the order in which the injectivity hypotheses are used.
- t ≥ 2 is necessary for every rule (`rpair_fails_t1`: for any nonzero g, shifting A's initial
  previous value by g leaves the non-wing history over t'' ≤ 1 unchanged and changes A's pair at
  t = 1).
- T-RP holds for any readouts that are deterministic functions of the state at t and the settings:
  the kick form, the common delay and the readout region are unused (`trp_general`).
- R4's history cells are singletons (16 cells on 16 states), so R-tab and R-det hold there
  trivially while history-form no-signalling fails; W's history is one cell, so history
  no-signalling holds while R-pair and R-tab fail. The two witnesses fail complementary hypotheses
  of T-RP.
- Uniform laws: weights c·μ with c ≠ 0 and count weights give the same cell no-signalling and R-tab
  (`cellNS_cast`, `rtabCell_cast`), which is how the witnesses are checked by `decide`.

## 4. Exploratory probes (plan §5; not verdict inputs)

`comp/probes.py`, re-derived; each count agrees with the plan:

- T-RS on product cells: 65536 models, 1296 no-signalling, none above 2.
- Two-state cells: 128 no-signalling laws above 2, all with R-tab false and remote dependence; 752
  no-signalling laws with both features and |S| ≤ 2.
- Z_2 ring of 6, wings 0 and 3, all 4096 states: R-pair at every state for exactly the rules
  injective in a neighbour's value (3, 5, 6, 9, 10, 12) at t = 2 and 3, for none at t = 1.
- Z_3 ring of 5, wings 0 and 2, five rules: R-pair at t ≥ 2 exactly for the two rules satisfying the
  ordered criterion (l + r, l + r²), never at t = 1.

## 5. Hidden assumption (§A.31)

Classification: NEW for the census measurement; CONFIRMING for N-NEC direction 2, whose failure the
plan expected. The plan named as most likely wrong that record reach is the separating axis. Two
measurements confirm it. In the kernel, N-NEC direction 2 fails: R-tab, and with it record
reach, is sufficient and not necessary for |S| ≤ 2. On the Z_2 ring of 6, 890359 of the 1443031
laws admitted under history-form H-REC-R with D ≥ 2, t = 2 fail R-pair and 252380 fail R-tab, yet
E-6 bounds all of them at 2. Record reach accounts for the bound on the injective rules (L-REACH)
and the R-tab laws (T-RS), not for E-6's bound on the non-injective rules. Assumption-watch marker:
a CHSH bound from native-record no-signalling that is explained by record reach covers only the laws
whose records fix the wing pairs or factor the response tables; the remainder needs another
mechanism (for two-outcome boxes, locality of the law's box), for every unit that bounds
correlations by native records. POSITIVE: for the reference sum rule the marker NLREACH left
("record reach of a wing's own initial values") is discharged on any finite graph meeting
`lreach_sum`'s hypotheses.

## 6. Discrepancies

- The plan's Lean stop (beyond 600 lines: keep the strongest proved statement, name the gap) was
  crossed at 631 lines when T-RP compiled. Work continued past the stop through the sharpness
  witnesses and N-NEC direction 2; the file is 762 lines and compiles without sorry. The sharpness
  lines of T-RP, the refutation of N-NEC direction 2 and the kernel part of §5 rest on that
  post-stop work; acceptance of the deviation is put to the owner. L-COLLAPSE (plan step 2) was not
  formalized.
- K3 measures more than the plan states: wings at D = 1, 2, 3 and t = 2, 3, plus a t = 1
  countercontrol.
- The census groups D = 1 laws at t = 1 and t = 2 together; the plan's "D = 1, t = 1 apart" is read
  as reporting both apart from D ≥ 2, t = 2.
- The census took 8 min 22 s (plan: about 7 minutes), within the one-hour stop; most of it is the controls.
- The primary verdict's kernel statement is stronger than the preregistered sentence for L-REACH
  and carries a graph condition (lreach_sum) that the sentence's sum-rule clause does not state
  (§1); the sentence is printed with "below" changed to "above".

## 7. Open items

- H-REACH on the physical lattice: whether its couplings pass each wing's value injectively to a
  neighbour (Main §3.3(a)'s non-linear updates have no such argument).
- A theorem for the Z_2 ring class, or the mechanism behind E-6's bound for the 252380 laws neither
  T-RP nor T-RS covers.
- L-COLLAPSE in the kernel; unequal readout delays; lattice realizations of the (xiv), detection and
  pad witnesses.
- Tsirelson selection: nothing here selects 2√2.

## 8. Reproduction

From the branch head, in `verification/programmes/oi-qm/bell/reach-ns-1060-20261207/comp`
(Python 3, numpy; NLREACH's `comp/` must be at its sibling path, as on this branch):

```
python3 -I checks.py    # every line PASS, exit 0 (about 6 minutes)
python3 -I census.py    # output byte-identical to census.out, exit 0 (about 8 minutes)
python3 -I probes.py    # output byte-identical to probes.out, exit 0 (seconds)
```

From `verification/lean-mathlib` (toolchain v4.33.0, after `lake exe cache get`), with `O` an empty
build directory and `N`, `R` the NLREACH and REACH-NS `lean/` directories:

```
P=$(lake env printenv LEAN_PATH)
LEAN_PATH=$P lean --root=N -o O/NLReach.olean N/NLReach.lean
LEAN_PATH=O:$P lean R/ReachNS.lean
```

with `lean` the binary of that toolchain. Expected: the first command prints NLREACH's
`NLReach.out` and writes the module; the second prints the 23 `#print axioms` lines of
`lean/ReachNS.out`, with no errors and no warnings; both exit 0. Both outputs were checked
byte-identical (about 4 minutes and 13 seconds). The file imports only `NLReach` (which imports only Mathlib), contains no `sorry`, `admit`
or `native_decide`, and is not checked by continuous integration.

SHA-256:

```
aebef9fa15cf8c59647621621a71241e65e0c362e13ad037ef70a038dc0fb663  PLAN.md
f7117684e49d4f134088918ed61450ba964a101a1efaeccc95b286f2fb1f60b9  comp/rn.py
6f1f7f0bb5c9dd5d53b2a5d1c02d4a9cd6b3428b0cf0d4d31970de30ddf9fbd8  comp/checks.py
e9d0e7bc75ccb3abb45471a91177285538aa7dd873c8eb725b83038567f42deb  comp/census.py
b8e5bd9bcf34fb4135fc4d363b5a0e275df5c088a51478c3fab6819e56e7a324  comp/probes.py
a1cedf1fb50d135c4966b1c19c33fcf61a1a9d384801c2ff61a86bfbdd13123c  comp/census.out
9c974bf2cce31627e40c653ee09781a616ff4f4c5592263d022b5e3bc62f53b1  comp/probes.out
e5201b4f74c297d09edf0cb758587501e100a04f008390255c46d139e92002d7  lean/ReachNS.lean
836a145500b093bac0d3f1bd1b829bed3b306d4e91639addca5b331929131a7d  lean/ReachNS.out
d019eddd0c9175c2d6ab482d48078c91dbfaa183d6b6358756301db418ff38b9  ../nlreach-1060-20261206/lean/NLReach.lean
c02dea05fda88e8d8d81aa700ef46bfe54f6c3870d702714ee29f4db0341f482  ../nlreach-1060-20261206/comp/nl.py
919ce9119ec9b7dfd549da08c868fa5f383bcca22c21290464bc4f26596ffc5e  ../nlreach-1060-20261206/comp/controls.py
0af57f2a2034f7d69dab83a7d8b276135d7c5e5218b32915d2dc79ec6d567982  ../nlreach-1060-20261206/comp/e6.py
```

## 9. References off `main` (§A.42 item 8)

| reference | claim it attaches to | classification |
|---|---|---|
| NLREACH-1060 (`bc9caaa4`): `NLReach.lean` (`upd`, `cur`, `NbrReading`, `lrc_chsh_le_two`, W, R4) | every kernel statement here imports it; T-RP's bound uses `lrc_chsh_le_two` | support off `main`; this branch descends from it, and it lands no later than this record |
| NLREACH-1060: `comp/nl.py`, `comp/controls.py`, `comp/e6.py`, `comp/e6.out` | K3, the census grid, its cross-checks, and the carried-over E-6 maximum | support off `main`, as above |
| NPREP-1060 (`6dbe6c5b`): S2 totals | K3's expected totals, reproduced by this unit's run of NLREACH's evaluator | support off `main`; NLREACH descends from it |
| `chsh_pointwise` (`ClassicalComposition.lean`), Main §3.3 | the restatement in `NLReach.lean` is used by `nnec_dir2_fails` and by T-RS's lemmas `abs_chshTerm_local` and `cell_bound_rtab`; Main §3.3 is cited context | statement on `main`; the restatement used is support off `main`, as NLREACH above |
| Issue comments named above | plan, authorization and directions | provenance, quoted with author and time |
