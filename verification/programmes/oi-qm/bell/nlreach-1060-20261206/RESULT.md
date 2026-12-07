# NLREACH-1060: result

Unit plan: `PLAN.md` in this directory, the plan text of comment 7465139240 on #1060 (`amaybaum`,
2026-12-06T21:19:24Z; its preamble and footer omitted). Execution authorized by owner decision on
#1060, comment 7465262733 (`amaybaum`, 2026-12-06T21:27:32Z), recorded also on #914, comment
7465262397 (`amaybaum`, 2026-12-06T21:27:31Z), answer "Execute (Recommended)", quoted: "Run the
plan as posted: Lean theorem first, 6-site enumeration as discovery aid and control, 8-site only if
needed; one independent result review." Owner directions applied by the plan: #1060 comments
7465023796 (benchmarks 2, 2√2, 4; explicit conditions) and 7465079605 (Lean-driven discovery).
Base: NPREP-1060 at `6dbe6c5b1869607e30879d4db2f13aaba4910912` (branch
`research/nprep-1060-20261206`, itself on `main` at `2f8544bbd`); branch
`research/nlreach-1060-20261206`. No premise, posit-ledger entry, manuscript, registry or CI file is
changed; adopting a non-additive `F` would need §A.50 items 2 and 6 and is not proposed. Review
status: one independent non-author result review returned ACCEPT WITH FIXES, and its fixes are
applied here.

Goal link (§A.47): #1060 (BELL-SEL, BELL-QSET), #868; the owner's Q2 and Q3 (#914 comment
7463668990). The unit decides whether a general theorem bounds |S_CHSH| at 2 for every
neighbour-reading update of ledger form (xiii) under N-PREP with native-record no-signalling,
which of its hypotheses are necessary, and where the value falls against 2, 2√2 and 4.

## 1. Verdicts

**T-NL: refuted by a kernel-checked counterexample** (`tnl_counterexample`, `lean/NLReach.lean`,
section W). The statement checked: site group `ZMod 4`; the triangle `A`, `B`, `C`; the rule
`F_A(c) = c_B` if `c_C = 1`, else `0`; `F_B(c) = c_A` if `c_C = 1`, else `0`;
`F_C(c) = c_B − g(c_A)` with `g = (3, 1, 0, 2)`; then `NbrReading` holds for the triangle, no
site reads its own value (A5), `F_C` is not additive, the arranged set is the subgroup
`x_A(−1) = x_B(−1) = 0`, `C`'s pair `(0, 0)` (parametrised by `u = x_A(0)`, `v = x_B(0)`), the
herald "`C`'s complete pair at `t' = 1` equals `(0, 1)`" selects the four states `v = g(u) + 1`, and
with the setting at `t = 1` and readout one step later (inside the graph cone):

- kicks `(3, 1)` on both wings: every cell of `C`'s complete pair at `t'' = 0` and at `t'' = 1` is
  no-signalling in the complete readout states, and CHSH = 12/4 = 3 > 2√2;
- kicks `(0, 1)` on `A` and `(0, 2)` on `B`: the same no-signalling statement, and CHSH = 16/4 = 4,
  the algebraic maximum, with outcome functions of the complete readout pairs.

With outcome functions of the wing site's current value alone (O-site), the maximum over admitted
kick pairs is 3 (`comp/witness.py`). Against the benchmarks, 3 > 2√2 (9 > 8) and 4 is the algebraic
maximum: in the class of plan §4, native-record no-signalling does not select the quantum bound, and
the class then owes an account of why physically accessible correlations obey 2√2.

The hypotheses of T-NL (plan §6) hold in this instance: (xiv) (the kicks are constants), kick
settings reading and writing only the wing pairs at `t`, complete detection records (every run
yields both outcomes; the herald is pre-setting), N-PREP (a herald on a located non-wing region at
`t' ≤ t`), and H-REC-R (`C` is the whole non-wing region, and every cell of its complete state at
each `t'' ≤ t` is no-signalling). The arranged set is a coset of the state group that fixes the
wings' previous values but not their whole pairs (§6). Since `C`'s records at `t'' = 0` and
`t'' = 1` are both constant on the selected law, refinement by the two records jointly is the law
itself, so the counterexample also holds for two-time records of `C` (paper, from the two cell
statements).

**E-6: BOUNDED-2**, for the enumerated Z_2 neighbour-reading rules, ring size 6, kick settings and
N-PREP, under (xiv) measurement independence, kick settings as the admissible settings and complete
detection records: No native law in the enumerated class exceeds 2 under H-REC-R; the class gives no
route past 2. (`comp/e6.py`, exhaustive exact enumeration over green controls; S* = 2 under O-all
and O-site; affine, non-affine and reflection-symmetric non-affine rules each 2.)

**E-8: BOUNDED-2**, for the enumerated Z_2 neighbour-reading rules, ring size 8, arranged sets near
the wings, kick settings and N-PREP, under (xiv) measurement independence, kick settings as the
admissible settings and complete detection records: No native law in the enumerated class exceeds 2
under H-REC-R; the class gives no route past 2. (`comp/e8.py`, the E-6 grid at size 8 with arranged
sets every subset of the non-wing sites within distance 1 of either wing; S* = 2 under O-all and
O-site; with H-REC-R replaced by no-signalling of the law alone, by the herald components alone or by
the refinement at t'' = t alone, the maximum is also 2; with no filter, 4.)

## 2. Controls (plan §7)

`comp/controls.py`, exact integer arithmetic, run at the start of `comp/e6.py` and `comp/e8.py`,
which print no verdict unless every control passes; both runs: every line PASS.

| Control | Content | Status |
|---|---|---|
| K1 | each of the 16 Z_2 rules on the 6-ring gives a bijection of the 4096 states | PASS |
| K2 | the sum rule through this unit's evaluator in NPREP's S2 mode: 242112 laws; 216396 with every component no-signalling, max 2; 25716 with a signalling component, max 4; 1364 restricted-record laws, max 2 (S2's totals); the other seven affine Z_2 rules in the same mode: 795060 laws with non-signalling components, max 2 | PASS |
| K3 | wings outside the cone ((D, k) = (2, 1), (3, 1), (3, 2)), every rule, t ∈ {1, 2}: the remote kick leaves each readout unchanged state by state; 5235936 native laws, no filter, max 2 | PASS |
| K4 (countercontrol) | C3's abstract law passes the evaluator as no-signalling with \|S\| = 3 | PASS |
| K5 (countercontrol) | one-time-pad PR law: \|S\| = 4 and no-signalling; refining by λ as a native record flags signalling | PASS |
| K6 | P-3: the point mass of a response table is no-signalling iff local (256 tables, 16 local) | PASS |

`comp/witness.py` runs K4–K6 (the evaluator's own controls) before evaluating W.

## 3. Step 0

**L-A (paper).** Under A5 and criterion (a) the update is additive, every located record is an
additive function of the initial state, and a per-run selection by a record value selects a coset
law (NPREP §3, `fibre_coset`); a restricted record class adds no law beyond NPREP's affine branch.
A non-affine herald needs a non-additive read, which is the class of this unit.

**L-RC (kernel, `lrc_chsh_le_two`, `pointMass_ns_iff`).** For any finite family of components with
weights that do not depend on the settings, each determining its complete readouts and each
no-signalling in them, |S| ≤ 2 for all outcome functions with values in [−1, 1] (which may also
depend on the local setting). A point mass is no-signalling exactly when its readout does not move
with the remote setting. Consequence (paper): under deterministic dynamics, |S| > 2 under H-REC-R
needs a response-relevant variable that no native record reaches. L-RC holds, so the stop "L-RC
false" is not met; W is consistent with it (its refinement cells contain four states with
different response tables).

`upd_bijective` (kernel): the update of ledger form (xiii) is a bijection for every local rule `F`.

## 4. Step 1: E-6 (plan §10)

`comp/e6.py`, output `comp/e6.out`. Grid: the 16 rules, ring of 6, (D, k) ∈ {(1, 1), (2, 2),
(2, 3), (3, 3)}, t ∈ {1, 2}, arranged sets every subset of the non-wing sites, herald regions of one
or two non-wing sites at every t' ≤ t (all nonempty herald sets of one site's values; every
component of a two-site region), all kick pairs. Admission: every cell of the complete non-wing
state at every t'' ≤ t, within each herald component, no-signalling in the complete readout states
(for a herald set of several values of one site this also conditions on the herald record, so the
admitted class is contained in that of single-time H-REC-R on the herald-selected law). The
independent result review re-tested every such law with unfiltered |S| > 2 under single-time
H-REC-R on the herald-selected law and found no additional admission (2943 laws at size 6, 2021 at
size 8).

| Standard | max \|S\| over the enumerated laws |
|---|---|
| H-REC-R (complete non-wing state at every t'' ≤ t) | 2 |
| refinement at t'' = t only | 2 |
| herald components only (NPREP's standard) | 3 (rules l ∧ ¬r and ¬l ∧ r) |
| no-signalling of the law alone | 3 (the same rules) |
| no filter | 4 |

Per-rule law and admitted counts are in `comp/e6.out`; two runs gave identical per-rule counts and
maxima. The value 3 is reached only by the two rules that are not reflection-symmetric; for them,
H-REC-R's refinement clause is what brings the bound to 2 (§5, N1).

## 5. Step 2: T-NL in Lean, and N1–N4

T-NL was formulated over arbitrary finite graphs, site groups and rules (`upd`, `NbrReading`); the
general statement is false (§1), so no proof was attempted and the 600-line stop was not reached
(`lean/NLReach.lean`, 402 lines). Following plan §9, the Lean target became the condition that
separates the counterexample from the bounded class.

**What Lean exposed.** The plan's candidate mechanism (the wing's own pre-setting pair, reached by
no native record disjoint from the wing, makes every surviving response dependence local) holds in
the opposite direction. In W the unreached variable is the wing's own initial value `u = x_A(0)`:
`C` records only `v − g(u)`, which the herald fixes, so `u` stays uniform in every native cell and
acts as a one-time pad. On the selected law A's readout pair is `(κ_c, λ_c − u − κ_p)`, with `κ`
and `λ` the kicks applied to A and B, so a refinement by A's own pre-setting pair `(u, 0)` signals (paper). W hides a
remote-setting dependence that a record of the wing's own state would expose, the fine-tuning of
Wood and Spekkens (2015) and Valentini (2002) (plan §3); H-REC-R as posed admits only regions
disjoint from both wings. The non-additive rule `F_C` correlates the wings' values on the graph of
the non-affine bijection `g`; at the setting time the wings' current values are zero, and on the
selected law the response is the sum rule (`F_A`, `F_B` read the other wing when `c_C = 1`), so
each wing's kick shifts the other wing's readout by a fixed amount, masked by the pad. This is
NPREP's C3 law produced natively: a non-coset pre-setting law, from a non-additive herald rule,
with an additive response.

**N1 (necessity).** Since T-NL fails with all of its hypotheses, no hypothesis is shown necessary
for it. In the enumerated Z_2 ring class the refinement clause of H-REC-R is used: `lean/NLReach.lean`
section R4 kernel-checks a native law of the rule l ∧ ¬r (ring of 6, wings at 0 and 3, sites 2, 5
arranged zero, herald on sites 1, 4 at t' = 0, t = 2, k = 3, kicks (1, 0) and (1, 1)) that is
no-signalling as a law and in its herald component, has CHSH = 48/16 = 3, and whose refinement by
the complete non-wing state at t'' = 1 signals (`r4_law_ns`, `r4_chsh`, `r4_refinement_signals`).
Removing (xiv), complete detection or the coset arrangement was not tested in this unit
(literature and NPREP: measurement dependence and data rejection reach 4; C3 reaches 3).

**N2 (record reach).** W survives two-time records of `C` (§1). `comp/witness.py` adds two recorder
sites, each a neighbour of one wing only, fixed to zero at time 0, with rule `h` of that wing's
current value (the wing rules ignore them), and re-tests W under the complete non-wing state
(`C` and both recorders) at t'' = 0, 1: for both kick pairs W survives for exactly the 4 constant
rules `h` of the 256, with |S| = 3 and 4 respectively, and fails H-REC-R for every non-constant `h`.
Exhaustive finite computation for this witness and this recorder family.

**N3 (A5).** Not run: T-NL fails under A5, so whether it survives a read of the site's own value
does not arise for the general statement; the Z_2 ring class was enumerated under A5 only.

**N4 (sharpness).** Under every T-NL hypothesis the supremum 4 is attained (W, kicks (0, 1) and
(0, 2); kernel). A uniform law on finitely many states gives rational correlators, so no instance
of this form gives exactly 2√2. `comp/sup.py` enumerates the graph-law family that W's response
produces when the outcome functions read only the shifted values (all bijections `g` of Z_n and all
kick shifts): affine `g` give 2 for n = 4, 5, 6; non-affine `g` give 3 (n = 4), 14/5 (n = 5, below
2√2) and 10/3 (n = 6). Exhaustive finite computation; the instance with 14/5 was not realized
dynamically.

**Discovery search.** `comp/search.py`: Z_2, the edge A–B and the path A–C–B with every per-site
rule, t, k ∈ {1, 2}, every site-level arrangement, herald and kick pair: max |S| under H-REC-R is 2
(unfiltered 4) on both graphs. Not a verdict input.

## 6. Scope and discrepancies

- W's arranged set fixes the wings' previous values `x_A(−1) = x_B(−1) = 0` and leaves their
  current values free: a subgroup of the state group, uniform on a coset of each wing's pair group,
  admitted by the general form of plan §4 and by NPREP's coset arrangements, but not a site-level
  zero set as in the E-6 and E-8 grids. Whether a site-level arrangement yields a counterexample was
  not determined (at t = 1 a free previous value pads the wing's current value, and the cross shift
  vanishes; paper).
- The plan's question compares T-NL against the general form "over arbitrary V, G and F"; the
  counterexample uses G = Z_4 and site-dependent rules. The Z_2 ring class stays at 2 (E-6, E-8).
  Every bijection of Z_2 and of Z_3 is affine (as are all bijections of Z_2^2), so the
  single-coordinate graph law of W has no analogue there; this is an observation, not a theorem
  about those groups.
- Plan §10 step 3 (repeat each EXCEEDS witness at the next ring size with two added arranged
  recorder sites) concerns enumeration witnesses; E-6 has none. Its analogue for W is the N2
  recorder test above.
- Plan §9 names the size-8 sweep as conditional on T-NL failing or being out of reach; T-NL failed,
  so E-8 was run. Its cost was estimated from a timed size-8 run of one rule and one (D, k) before
  launch.
- The CHSH-4 kick pair of W was found by the evaluator's scan of all kick pairs of the witness law
  (`comp/witness.py`), after the CHSH-3 pair had been designed by hand; both are kernel-checked.
- The EXCEEDS verdict branches of `comp/e6.py` and `comp/e8.py`, which no run reached, print a
  shortened form of the plan §8 templates; no output is affected.

## 7. Hidden assumption (§A.31)

Classification: NEW. The plan named as most likely wrong that H-REC-R's binding refinement is the
right standard. The finding is sharper: H-REC-R bounds correlations only where native records reach
the response-relevant variables (L-RC), and a single wing's own initial value need not be reached
by any record disjoint from the wings. With a non-additive rule that correlates the two wings'
values non-affinely and is then read only through a herald, native no-signalling holds in every
cell while |S| reaches 4. Native-record no-signalling therefore does not select the quantum bound
in the general class of plan §4; whether it does on the Z_2 ring (E-6, E-8: no route past 2 in
the enumerated grids) is open. Assumption-watch marker: record reach of a wing's own initial
values (whether the physical lattice gives every wing neighbours whose records, arranged or
heralded, reach its pair), for every unit that bounds correlations by native-record no-signalling.
Also found (CONFIRMING NPREP): the non-coset law C3, which NPREP excluded by the coset arrangement,
is produced natively from a coset arrangement by a non-additive herald rule.

## 8. Open items

- A general theorem for the Z_2 ring class (or the obstruction to one): E-6 and E-8 are finite.
- Whether a site-level arrangement admits a T-NL counterexample (§6).
- Whether the physical lattice's neighbour records reach every wing's pair (assumption-watch
  marker, §7); the recorder test covers one witness and one recorder family.
- N3 for the Z_2 ring class; removal of (xiv), complete detection or the coset arrangement inside
  that class.
- Adopting any non-additive `F` is a posit change (§A.50 items 2 and 6) and is not proposed.

## 9. Reproduction

From the branch head, in `verification/programmes/oi-qm/bell/nlreach-1060-20261206/comp` (Python 3,
numpy):

```
python3 -I controls.py   # every line PASS, exit 0 (about 6 minutes)
python3 -I e6.py         # output byte-identical to e6.out, exit 0 (about 7 minutes)
python3 -I e8.py         # output byte-identical to e8.out, exit 0 (about 18 minutes, 3 processes)
python3 -I witness.py    # output byte-identical to witness.out, exit 0
python3 -I sup.py        # output byte-identical to sup.out
python3 -I search.py     # output byte-identical to search.out
```

From `verification/lean-mathlib` (toolchain v4.33.0, after `lake exe cache get`):

```
lake env lean ../programmes/oi-qm/bell/nlreach-1060-20261206/lean/NLReach.lean
```

Expected: the twelve `#print axioms` lines of `lean/NLReach.out` (each theorem uses only `propext`,
`Classical.choice`, `Quot.sound`, or a subset), no errors, no warnings, exit 0. The check was run
with the `lean` binary of that toolchain and `LEAN_PATH` set to the package build directories of a
Mathlib build, which is what `lake env` sets. The file imports only Mathlib, contains no `sorry`,
`admit` or `native_decide`, and is not checked by continuous integration.

Measured runs: `e6.py` 7 min 21 s; `e8.py` 18 min 24 s wall clock (40 min of processor time); the
others under a minute. Each run stayed within the plan's one-hour stop.

SHA-256:

```
ab5ba34c00e4e15aa8238da3ad27d29155c31990396e726a2d6f8bd978f7c87a  PLAN.md
c02dea05fda88e8d8d81aa700ef46bfe54f6c3870d702714ee29f4db0341f482  comp/nl.py
919ce9119ec9b7dfd549da08c868fa5f383bcca22c21290464bc4f26596ffc5e  comp/controls.py
0af57f2a2034f7d69dab83a7d8b276135d7c5e5218b32915d2dc79ec6d567982  comp/e6.py
bc8bf78d9cd984fd8db1e2c045b7264d1b896e79d57c57b9bd8a92e2961b3a9a  comp/e8.py
c126c804db0bf57633ba3bea6565c17b4f2c25159859a345fee9550a4bf36423  comp/witness.py
b0099c7c8b7bc75ff9823e5523015f74f1cb464b7805d12670ce203e46dcba07  comp/sup.py
d31c079cc5c73df62b001b92f1000454ba9cdbbf2bd768234dd81c3f6019ffd7  comp/search.py
08bbc9766ef6f52a03cda9cc4d4a13b9d51c1744a1e1de4ab19f0dab7c6b3523  comp/e6.out
9167cb72c49eed4bf8114f9b63dc7d04ed26b880ceb44da49cbf19c09ed32a02  comp/e8.out
3b41dad3537e09d829d1732cf11e66c7489bd949f5af1442bb731ecc0bb950e0  comp/witness.out
9b4e9191c9bf53c1e7e74e8ba2692082584f7c2cea020bbc8d8fe59db9df6094  comp/sup.out
d395d9ff76bd7114b215f13f55b15d83e1377d5a12ae50ac8a9075ce046bb295  comp/search.out
d019eddd0c9175c2d6ab482d48078c91dbfaa183d6b6358756301db418ff38b9  lean/NLReach.lean
af93e871fbcdce47fc1810dccde7ab8dfad5fbb4a30bf2e32fb832c0a125d381  lean/NLReach.out
```

## 10. References off `main` (§A.42 item 8)

- NPREP-1060 (branch `research/nprep-1060-20261206`, `6dbe6c5b`): this branch descends from it.
  S2's totals are reproduced as control K2 by this unit's own code; C3 is re-derived as K4 and its
  law reproduced natively in W; `fibre_coset` is cited in L-A (paper; NPREP's record lands on `main` with this one, which descends from it) and not used by any kernel
  statement here. Support on this branch.
- PREP-SHAPE P-3: re-derived (K6).
- H-SDC branch: provenance only.
- `chsh_pointwise` (COMPOSE-868) is on `main`; it is
  restated with its proof.
- Issue comments named above: provenance; the plan text and the authorization are quoted here.
