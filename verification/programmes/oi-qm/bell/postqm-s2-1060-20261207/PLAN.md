# OI-POSTQM-1060 stage 2: BEYOND-Q and QBOUND on a cubic representative (unit plan)

Goal link (§A.47): lane 5 (#1060, BELL-SEL and BELL-QSET, under #868; #914 row 16). The unit
decides, for a stated native class on a finite simple-cubic representative, whether the reachable
CHSH set exceeds 2√2, whether native correlators leave the quantum correlator set while staying
within 2√2, and whether a named Tsirelson candidate follows from native premises. It serves both
candidates the owner named, with equal weight (`amaybaum`, #914 comment 7487438236,
2026-12-07T15:44:44Z): "Stage 2: approve planning now, independently of the T2-H follow-up. Deriving
the quantum bound and discovering physically justified departures from it remain equally legitimate
objectives." Authorization: not authorized. Base `D`: stage-1 head
`410e59ffc6edf54e3adef84349f01e6c5480c134`; branch `research/postqm-s2-1060-20261207` from it; records
`verification/programmes/oi-qm/bell/postqm-s2-1060-20261207/`. #1060's readiness is `blocked: O-K2`;
The stage-1 plan states that T4 (here N1) and claims about performable Bell tests need O-K2.
N1(i) uses independent repetitions and N1(ii) composition with communication; whether they
may proceed while #1060 is `blocked: O-K2`, or only in a form restricted to single-run
statements, is put to the owner with the execution request. §5's confrontation is not made.

## 1. Physical property, then representation

Property: two observers at separated wings of one deterministic substratum each choose a setting by a
local kick and later read their own wing. The substratum's own couplings carry the remote kick to the
local wing within the run (the graph cone is not respected by the readout time). The observers'
records do not reveal the remote choice (NS-obs), the preparation is the canonical one (Main
Lemma 3's uniform measure on an arranged set) selected by a pre-setting record elsewhere (a herald),
and measurement independence (xiv) holds. Question: how strong can the registered correlations be?

Representation: R(P), the set of CHSH values, and C(P), the set of correlator quadruples
(E00, E01, E10, E11), over herald-conditioned laws meeting the conditions P, with outcome functions
into {+1, −1} that may depend on the local setting. Quantum mechanics is not assumed: the quantum
correlator set enters only as a detector (§4), never as a constraint on what is searched.

Independence from T2-H: every class below either contains non-additive rules, or contains additive
rules only as a control (§6). No target uses the T2-H outcome.

## 2. Native class (fixed now)

- Graph: periodic simple-cubic torus of side L = 2(1 + d) + r + 1, so that the union of the two
  wings' dependence balls (radius 1 + d) embeds in ℤ³ without wrap-around; the dynamics is
  simulated on that union only (sites outside it do not affect the readouts by t = 1 + d), with
  the background evolved exactly when h(0) ≠ 0. The L = 3 torus is not used: its 3-cycles fail
  (x) as stage 1 reads it (K2).
- Update: ledger form (xiii), (p_i, c_i) ↦ (c_i, F(Σ_{j~i} c_j) − p_i), with h = F : Q → Q any
  function, Q ∈ {Z_2, Z_3, Z_4}: translation invariant, point-group symmetric and center independent
  ((xi)); 4 + 27 + 256 = 287 rules. These are the (xi)-rules that depend on the neighbours only through
  their sum, a chosen subclass of the point-group symmetric rules (chosen because Main §3.2's displayed nearest-neighbour rule
  is its instance with q = 2 and h the identity, and because it keeps the count fixed); results
  cover this subclass only. Linear h (h(0) = 0) form the A5 subclass.
- Wings: A at site 0, B at graph distance r ∈ {1, 2, 3}; kicks add a nonzero k_A, k_B ∈ Q to the
  wing's c-component at t = 1 for setting 1; readouts are the complete wing pairs at t = 1 + d,
  d ∈ {1, 2, 3}. CONE holds iff d < r.
- Arranged set: up to 3 free sites, pairs uniform, within distance d of a wing; every other site 0.
  Herald: the t = 0 pair of one non-wing site; any nonempty herald value set.
- P_cub: (x), (xi), (xiii), (xiv), canonical measure, herald conditioning, NS-obs, CONE dropped.
  ROB is not imposed (stage-1 T1: ROB gives ≤ 2); every law found above 2 reports its ROB status.

## 3. Overlap check

On `main`: Main §3.3 (Bell ceiling 2 under CONE and (iv); option (a); option (b)'s bound
min{4, 2 + 4√(2 ln 2 I_ont)}); Methodology and Substratum §6.4 (globally controlled OI realizations
can produce PR behaviour; the Barandes–Hasan–Kagan bound 2√2 holds at the stochastic causal-local
indivisible layer only; no-signalling, hidden memory and indivisibility do not select the quantum
set). No result on `main` bounds native correlations by 2√2. Off `main`, on the branch: NLREACH's W
(CHSH 4) and graph laws 14/5, 3 and 10/3, on graphs failing (x) or (xi); NPREP; stage 1 (ROB ⇒ ≤ 2;
A5 with a coset law and NS-hist ⇒ ≤ 2). Not known: any value above 2 for a rule meeting (x), (xi) and (xiii). The plan
reviewer of this unit and of the T2-H follow-up computed exactly a general additive rule on Z_4
(four sites, zero diagonal, not translation invariant) with NS-obs and CHSH 3; it is cited as
provenance only, not as a result, until the T2-H unit's `t2h_general_ce` certifies it, and no
target here uses it. Literature (Step 4, before closure attempts): Tsirelson (1980); Landau (1988); Masanes
(2003); Popescu and Rohrlich (1994); Pawłowski et al. (2009); Navascués and Wunderlich (2010);
Barandes, Hasan and Kagan (2025, Main ref. [24]).

## 4. Targets (Lean first; each equivalence split, §A.34)

Kernel, new file `lean/PostQMS2.lean`, importing `PostQM` from `D`:

- **Q1 (vector condition ⇒ 2√2).** Unit vectors u_a, v_b in a real inner-product space with
  E_ab = ⟨u_a, v_b⟩ give |S| ≤ 2√2: `vec_chsh_le` (Cauchy–Schwarz and the parallelogram law). This
  is a bound from the vector condition only. Tsirelson's characterization (quantum correlators have
  such vectors, and such vectors are quantum) is an external input (Tsirelson 1980), each direction
  cited separately; only (a′) and G5 use the direction quantum ⇒ unit vectors (see D1).
- **Q2 (Uffink form ⇒ 2√2).** (E00 + E01)² + (E10 − E11)² ≤ 4 gives |S| ≤ 2√2: `uffink_chsh_le`.
  Information causality implies this inequality (Pawłowski et al. 2009, external, cited).
- **D1 (departure detector).** For a rational quadruple, a rational dual certificate (a positive
  semidefinite 4×4 matrix checked by an exact LDL factorization, with zero entries at the two free
  Gram positions, whose pairing with the fixed entries is negative) shows that no unit vectors
  realize it: `dual_cert_no_vec`. Only this direction is used ("certificate ⇒ outside"). Placing such a quadruple outside the quantum correlator set uses one external direction,
  Tsirelson (1980): quantum correlators are realized by unit vectors; it is cited as an input
  wherever a verdict says "quantum". The converse and the Landau / Tsirelson–Landau–Masanes
  form are not used. Certificates are sought in a stated family (the 8 CHSH symmetry images of
  Z = z₁z₁ᵀ + z₂z₂ᵀ with rational t, then a floating-point SDP rounded to rationals) and accepted
  only by the exact check; a quadruple with no certificate found is not counted as quantum.
- **B1 (BEYOND-Q witness).** For a law found in P_cub: the reduced readout law computed from the
  update, NS-obs, and CHSH = v with v > 2 and v² > 8, all by `decide` or `norm_num` on the explicit
  instance (no `native_decide`).
- **D2 (inside-interval departure witness).** For a law in P_cub with 2 < S ≤ 2√2: NS-obs, its
  correlators, and a D1 certificate. The detector is applied to the
  correlators of every outcome-function pair examined at the law; the pair used is reported.
- **N1 (native ⇒ candidate).** For each Tsirelson candidate, stated physically first:
  (i) macroscopic locality: coarse-grained intensities of N independent repetitions at √N resolution
  admit a local model (Navascués and Wunderlich 2010, which gives the NPA level-1 set, hence 2√2);
  (ii) information causality: m bits of communication give at most m bits of information about a
  remote data set (gives Q2's inequality) (the derivation's hypotheses on the boxes and protocol are stated
  with the citation);
  (iii) causal locality of the reduced observer-level process (Barandes, Hasan and Kagan).
  The candidate is stated as a property of the native stochastic process; if BHK's 2√2 is
  reached through the Barandes stochastic–quantum correspondence, N1(iii) is recorded as
  resting on that representation, and its verdict text says so.
  For each: either a kernel or paper proof that every law in P_cub meets it, or a kernel-certified
  law in P_cub violating it. A box-level violation of (i) or (ii) places the box outside the quantum set by the external
  results that quantum boxes satisfy macroscopic locality and information causality (cited, with
  direction); a violation stated for the native process only does not.

Discovery (secondary, bounded): before freeze, a timing pilot on one rule per Q fixes a
deterministic sub-space of §2 that the 30-minute limit covers (for instance, arranged sets up to
lattice symmetry, r and d restricted), stated as a list in the plan; `comp/s2search.py`
enumerates exactly that list, and (b0) refers to it only. For each instance it computes the
herald-conditioned laws by the stage-1 polytope method (herald laws are integer points of the
NS-obs polytope; CHSH is convex, so the maximum is bounded by the vertices).
Vertex classification uses the corrected order of the T2-H follow-up: certificate first, then the
coset test, then exact CHSH; a coset-support vertex above 2 and an unevaluable vertex count as
undecided. Every candidate reported is certified by B1 or D2 before it enters a verdict.

## 5. Decision rules (preregistered; verdict text generated from the measurements)

Each verdict carries its P; several may hold for different P. None is preferred. If (a) and (b),
or (a) or (a′) and (b0), compile for one P, the unit stops and the case goes to the owner.

- **(a) BEYOND-Q** if B1 compiles for a law in P_cub. Template: "Under [P], native law [id] reaches
  |S| = [v] > 2√2 (kernel: [ids]); ROB fails, with signalling ε under admixture ε (`admixture_sig`);
  its signature for an observer with preparation precision ε is [value]." No confrontation with performed Bell tests (§A.24) is made in this unit: it needs O-K2
  (#1060 readiness `blocked: O-K2`) and is put to the owner. Physical justification is stated at three levels (§A.29): mathematical,
  physical (which premise permits it), empirical.
- **(a′) DEPART-IN** if D2 compiles: "Under [P], native correlators [E] have 2 < S = [v] ≤ 2√2 and admit no unit-vector realization (kernel: [ids]); by Tsirelson (1980, quantum ⇒ unit
  vectors; external input) they lie outside the quantum correlator set." Same: no confrontation in this unit.
- **(b) QBOUND** if some candidate C has N1 proved for all of P_cub, C implies the hypothesis of Q1 or of Q2 (kernel, paper, or a cited external result with its
  direction; for (i): macroscopic locality ⇒ NPA level 1 (Navascués–Wunderlich) ⇒ the principal
  submatrix on A0, A1, B0, B1 is a unit-diagonal Gram matrix ⇒ Q1's hypothesis), Q1 or Q2
  compiles, and a law in P_cub with |S| > 2 is kernel-certified (NS-obs and its value, as in B1
  without v² > 8). Template: "[C] follows from [premises] (layer: [kernel /
  paper]); under it |S| ≤ 2√2, and [id] attains [v] > 2." If C is only assumed, the text reads
  "conditional on [C], a named hypothesis with support [levels]", and the verdict is (c).
- **(b0) BELL-LOCAL** if the search over the frozen sub-space completes with every undecided count 0, all
  controls green, and every value ≤ 2: "Within [space], every native law with NS-obs is
  Bell-local; a value above 2 requires [condition outside P_cub]." Exhaustive finite computation,
  that space only.
- **(c) OPEN** otherwise: "Within [P] the reachable set found is [R]; [undecided counts]; no candidate derived; candidates violated by kernel-certified laws: [C, id]."

Verdicts print only over green controls (§6).

## 6. Controls (positive and negative, each able to fail)

- **G1 classical, negative.** Every CONE-satisfying instance (d < r) must give ≤ 2 (Main §3.3
  Corollary); a value above 2 fails the control and voids the search.
- **G2 A5 subclass, negative.** Linear h, an arranged set (uniform coset law) and NS-hist
  (computed over the cells of the complete non-wing history) must give |S| ≤ 2 for outcome
  functions fixed per wing (stage-1 `a5_cell_bound`, whose scope is fixed functions); the
  setting-dependent value is reported beside it and is not part of the control. The number of
  instances checked is reported and must be > 0.
- **G3 PR law, positive.** NLREACH's W must certify at CHSH 4 with NS-obs, and the class-membership
  check must reject it as non-native (it fails (x) and (xi)). Fails if either test errs.
- **G4 quantum box, positive.** u0 = (1, 0), u1 = (0, 1), v0 = (3/5, 4/5), v1 = (3/5, −4/5) give
  E = (3/5, 3/5, 4/5, −4/5), S = 14/5: Q1 holds by explicit vectors in the kernel; D1 must find no
  certificate (the box is quantum).
- **G5 departure, positive.** E = (1, 1, 1, 1/5), S = 14/5 ≤ 2√2: D1 must certify that no unit
  vectors realize it (Z = z₁z₁ᵀ + z₂z₂ᵀ, z₁ = (0, 1, −1, 1), z₂ = (−2, 0, 1, 1) in the order
  (u0, u1, v0, v1), pairing −3/5) (E00 = E01 = 1 forces u0 = v0 = v1, so E11 = E10). With G4 it shows the detector does
  not threshold S.
- **G6 PR, negative for Q1.** E = (1, 1, 1, −1) must have a D1 certificate and must fail Q2's
  hypothesis.
- **G7 signalling, negative.** W biased by 1/100 on two states must be rejected by the NS-obs test
  (signalling 1/50).
- **G8 exactness.** Rational arithmetic throughout; S > 2√2 decided by S > 2 and S² > 8; a
  floating-point value is never a verdict input.
- **G9 replay.** Each reported law is re-simulated by the update itself and must reproduce its
  reduced law elementwise.
- Every control reports the number of cases it checked; a count of 0 fails it.
- Kernel hypotheses: each of Q1, Q2, D1 has a named instance (G4, G5).

## 7. Hard stops

- Lean: 600 new lines in `PostQMS2.lean`; 40 `lake env lean` invocations, each at most 15 minutes
  wall; 4 hours of Lean wall time. At a cap, the strongest proved statement is kept and the gap named.
- Search: 30 minutes wall per run, at most 3 runs (one per Q), outputs under 10 MB; the space of §2 is
  not widened within the unit.
- Any reported theorem depending on an axiom beyond `[propext, Classical.choice, Quot.sound]`, or
  containing `sorry`, `admit` or `native_decide`.
- A required control failing: the affected verdict is void and no further run is made.
- A candidate needing a new premise of the framework: stop and put it to the owner (§A.29, §A.50
  item 6).
- Free disk below 500 MB: no new agent; below 250 MB: suspend and preserve (§A.40). Provenance
  anomaly: sweep and halt (§A.26).
- No change to Main, the posit ledger, manuscripts, the census registry or CI.

## 8. Resources

Lean in the shared prebuilt environment (`leanenv`: Lean v4.33.0, Mathlib `db584cd6`) through the flock lock file `lean.lock` beside `leanenv` (`flock lean.lock lake env lean …`;
absolute session paths are not recorded in the repository), one process at a time, about 6 GB peak; no `lake update`, no download, no garbage
collection. One sparse worktree. Unit wall time 8 hours. One writer; one independent non-author
result review.

## 9. References off `main` (§A.42 item 8)

| reference | claim | classification |
|---|---|---|
| stage-1 head `410e59ff`: `PostQM.lean` (`rob_iff_local`, `admixture_sig`, `a5_cell_bound`), `plib.py`, `t2h.py` method | ROB status, G2, search method | support off `main`; the branch descends from it and lands no earlier |
| NLREACH `bc9caaa4`: W, `pointMass_ns_iff` | G3, G7 | support off `main`, ancestor of `D`, as above |
| NPREP `6dbe6c5b`: polytope reduction, rings | search method | support off `main`, as above |
| T2-H follow-up corrections (separate unit) | vertex classification order | support off `main` if adopted from that branch; otherwise reimplemented here with its X1–X3 fixtures, which land with this record |
| Main §3.3, Lemma 3, ledger (x), (xi), (xiii), (xiv); Substratum §6.4 | class, controls G1 | support on `main` |
| Tsirelson; Landau; Masanes; Pawłowski et al.; Navascués–Wunderlich; Barandes–Hasan–Kagan | external inputs to Q1, Q2, D1, N1 | external, cited with their status; no verdict rests on an uncited step |
| plan reviewer's countermodel computation (exact, session scratch) | §3 overlap note only | provenance only; no target or verdict uses it |
| #914 c.7487438236, #1060 c.7485420003 | direction, questions | provenance; owner decision quoted with author and time |

## 10. Authorization and open owner questions

Planning only, as the owner approved. Execution (any Lean build, search or record) needs the owner's
recorded approval (§A.45 rule 3); freezing this plan is §A.50 item 5. No merge.

Open owner questions, carried with the execution request and not decided here:
1. O-K2 readiness: may N1(i) (independent repetitions) and N1(ii) (composition with
   communication) proceed while #1060 is `blocked: O-K2`, or only in a form restricted to
   single-run statements? The confrontation with performed Bell tests is not made in this unit.
2. Timing pilot: approve the pre-freeze pilot on one rule per Q that fixes the frozen sub-space of
   the discovery search (§4). It has not been run.
3. Approve execution of the unit once the sub-space is fixed and the plan frozen (§A.50 item 5).
