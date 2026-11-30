# SUBSTATE-1 (#1014): checkpoint CK-1

## 0. Standing

- **What this is.** Checkpoint CK-1 of the plan frozen at `3c1cc1befb1e8845b88e48a8a787251f646724c5` (PR #1684):
  - the consumer map, re-derived from `main` with line citations;
  - frozen together: the dossiers, HS-1 to HS-4, the predictions with their non-restatement verdicts, the ordering
    and the detector.

  No control is run here and nothing is scored (CK-2 and CK-3). PLAN.md and EVIDENCE.md are unchanged.
- **Execution authorization (CK-0, the owner's freeze).** `amaybaum`, #914 c.7286622061 (2026-11-30T17:38:24Z),
  quoted: "Approve execution of all six investigations at the independently accepted commits.", lane 5
  "SUBSTATE-1 | 3c1cc1be"; "Accept all remaining owner-question defaults specified in the plans."; "Explicitly
  authorize SUBSTATE-1's bounded local exact computations and replays."; "SUBSTATE-1: Do not restore A1 or reopen
  E3."; "An unreachable favourable verdict within a bounded plan must not be interpreted as a general physical
  impossibility."
- **Writer.** Claude, as designated with the execution approval relayed by the coordinating session.
- **Pin.** `main` at `dac20314b45e5470e736f2ffa21fc9207cc31bb3`. Every line number is at this commit unless stated.
- **Method.** Reading only. No computation.

## 1. Consumer map (re-derived from `main`)

Tags as in PLAN §1: M is microscopic cardinality, O is observational capacity, B is boundary entropy. "Pre-label"
is the Σ-C label fixed before scoring. It may move only upward at CK-3, and only with proof.

| # | Site | Statement used | Tag | Use | Σ-C pre-label |
|---|---|---|---|---|---|
| 1 | Main:42 | Definition: V "with finitely many distinguishable internal states" | O | K1 | consistency only |
| 2 | Main:46 | "No restriction is imposed on its cardinality" | M | M left open | not applicable |
| 3 | Main:48 | Lemma 1: 𝒞_V finite from the finite-capacity clause | O | K1 | consistency only |
| 4 | Main:62 | Status Remark; a factor of any cardinality adjoined, independently prepared | M | baseline | not applicable |
| 5 | Main:738 (xv) | finite-capacity clause, "stipulated" | O | K1 (in L) | consistency only |
| 6 | Main:78 | (C3): log₂\|𝒞_H\| ≥ I* | M (lower bound) | consistency | satisfied by infinite carriers. The stipulated horizon count A/ε² ~ 10^122 at the same line is E3-adjacent, recorded and not used |
| 7 | Main:80 | (C4): history readback at an accessible order | O | K4 | survives unchanged expected; checked at CK-3 |
| 8 | Main:115 | recurrence theorem on finite 𝒞_V × 𝒞_H | O | all-time | not applicable (finite-representative scope) |
| 9 | Main:133 | Corollary (near-return), on a measurable hidden carrier | O | all-time, infinite-carrier route | survives unchanged expected; checked at CK-3 |
| 10 | Main:135 | Lemma (stochastic inverse), finite square matrix | O | K4 route | survives unchanged expected |
| 11 | Main:139 | history readback with finite recurrence implies indivisibility | O | all-time | not applicable (finite representative) |
| 12 | Main:145 | overlap and return, finite 𝒞_V, 𝒞_H | O | all-time | not applicable (finite representative) |
| 13 | Main:175 | readback lemma, accessible window | O | K4 | survives unchanged expected |
| 14 | Main:528 | finite-horizon process dilation | O | K1, K4 | not applicable (constructs a finite hidden space) |
| 15 | Main:548, :554 | characterization; "every finite accessible horizon K ≥ k+1" | O | all-time (unboundedly many finite horizons) | recheck under H-ACC |
| 16 | Main:558 | finite-horizon equivalence | O | K1, K4 | survives unchanged expected |
| 17 | Main:608 | uniform continuum realization (finite net, fixed K, ε) | O | K1 | not applicable (one realization per envelope) |
| 18 | Main:652 | rooted all-time classification on a finite set | O | all-time | not applicable (finite set) |
| 19 | Main:714 | holographic bounds circular at the foundational layer | B | detector, E3-REOPEN (d) | not applicable |
| 20 | Main:760 | theorem for "any partition V of bounded coupling-graph diameter" | O | H-OBS context | not applicable |
| 21 | GR:58 | H-count, with "that the total system is finite" | M, B | C-HC; Q-HC baseline | needs new proof (Q-HC) |
| 22 | GR:88 | status of ħ: requires H-count, "including finiteness of the total system" | M | C-HC | IMP-𝓘2 |
| 23 | GR:90 | one-mode-per-area count gives finitely many boundary modes | B | K2 | cited at existing status |
| 24 | GR:98 | "a mode with q internal states carries at most ln q" | B | R-σ, K2 | vacuous for a continuum mode |
| 25 | GR:112–130 | Boundary-only Lemma, "finite product … uniform hidden prior"; H-BD at :122 | O | K2 list | needs new proof at (D4), (D5) |
| 26 | GR:132, :138 | deep-sector gauge Corollary, any cardinality under (D1)–(D5) | O | H-DEC preserved result | needs new proof at (D4), (D5) |
| 27 | GR:150 | ħ = c³ε²/(4Gσ) | B | K2 list | IMP-𝓘2; not scored |
| 28 | SM:122, :124 | area-law lemma, uniform class, H-µ(φ,Θ) | B | K3 | vacuous (log₂ q = ∞); K3 asked for V's carrier under λ_E ⊗ ν |
| 29 | SM:150 | area-law step | B | K3 | as row 28 |
| 30 | P7B :32, :33, :35, :39, :40; 6.1 (:177); 6.2 (:179); 6.3 (:185–189); Theorem (:205–223) | H1, H2, H4, H8, H9; reciprocity; specified law; invariance under decoupling | B | Q-HC baseline | needs new proof at replacements (i)–(v) |
| 31 | `continuous-substates/BOUNDARY-CONTROLS.md`:41–50, :69–76 | R map: H(b_0…b_n) = n+1 bits; a cumulative bound needs a further condition | O | K4 | cited record; replayed at CK-2 |
| 32 | `OIBridge/ObservableMeasureReturn.lean`:63, :83; `ObservableFactorRecurrence.lean`:68 | return on any carrier; P-indivisibility from exact return | O | H-ACC; all-time | kernel-checked; survives |
| 33 | Sub:82; Sub:92 at `feca0cd4`; Sub:251, :268 | E3; A1; Theorem 24; effective finiteness | M, B | detector; C-NEG | not applicable |

**Corrections found (recorded; the frozen files are not edited):**
- EVIDENCE §2 cites P7B's H8 and H9 at :42–43. On `main` they are at :39 and :40.
- PLAN §3 names "readback lemma" and "(C4)" without lines. They are Main:175 and Main:80.
- Rows 6 and 9 are added to the map. Row 6 is a lower bound on M; row 9 is the infinite-carrier route to
  P-indivisibility.

## 2. Frozen ordering (PLAN §4)

**Primitive clauses:**
- H-DEC: 3 clauses (normalized ν; ν independent of the V∪B shell energy; product dynamics).
- H-HAAR-SHELL: 3 clauses (μ = Haar on the V∪B carrier; λ_E by disintegration along e; product with ν), and it
  presupposes H-DEC.
- H-ACC: 1 clause.

**Model inclusion:**
- H-DEC + H-HAAR-SHELL ⊆ models of H-DEC, so H-DEC is weaker than the combination.
- H-ACC is incomparable with both: it constrains horizons, not laws.
- HS-4 forms: W2, a disintegration of a specified reference measure, is weaker than H-HAAR-SHELL, since Haar measure
  is one specified reference measure. W1 requires invariance and W2 does not, so W1 and W2 are incomparable as
  stated.
- A tie among survivors is reported, not broken.

## 3. Frozen dossiers and decision rules

**H-DEC, H-HAAR-SHELL and H-ACC** are frozen as stated in PLAN §4 at `3c1cc1be`. The rules below make each
clause decidable at CK-3.

**Witness schemas for T-MOD** (fixed now; checked at CK-3):
- **W-R (Σ-C(R)).**
  - V∪B carrier: (R/Z)^{2L}, L ≥ 3, with the wave matrix F of the README (integer, det ±1).
  - Deep sector: (R/Z)^ℕ with product Haar ν and the left shift χ.
  - φ = F × χ.
  - |S| is uncountable (M).
- **W-p (Σ-C(p)).** As W-R with Z_p in place of R/Z. F ∈ GL(2L, Z_p).

**Energy class 𝓔 for Q-HC and HS-2** (fixed now; no other e may be used without IMP-𝓘2 labelling):
- e = e_V∘π_V + E_B on the V∪B carrier, with e_V constant on visible cells (P7B's e_i);
- E_B is continuous (Σ-C(R)) or locally constant (Σ-C(p));
- e is invariant under the V∪B map.

**Default candidate energy.** The invariant character of F, with k = (−1,…,−1, 1,…,1) (kF = k, since b(A − 2I) = 0
forces constant b on the ring):
- Σ-C(R): e_k(x) = 1 − cos 2π k·x;
- Σ-C(p): e_p(x) = ι(k·x mod p), with ι: Z/p → {0, …, p−1}.

Whether a member of 𝓔 is nonconstant and of additive form is HS-2 part (d) below. The energy reference and its
identification with physical energy are GRAV-PHYS's (IMP-𝓘2).

**HS-1 status rule.**
- *supported*: both of the following hold:
  - (a) μ is shown to be preserved by the instance's dynamics (for an integer matrix of determinant ±1 on a torus,
    or for F ∈ GL(2L, Z_p));
  - (b) an observed statistical symmetry of the carrier's physical analogue is cited with its source. An AMB-Q source
    is labelled non-native, and both answers are printed.
- *motivated*: (a) holds with a symmetry argument, but no observational source.
- *unsupported*: otherwise.
- Bearing record: `yangmills-substate-bridge.md`:25–56. Its proof is not independently reviewed, and it is not a
  premise.

**HS-2 status rule, by part.**
- (0) *yes* if the energy shell is itself a closed subgroup or a coset of one, carrying a normalized Haar measure;
  *no* if it is not; *open* if this is undecided. The expected answer is "generally no". If the answer for
  character energies differs, because their level sets are unions of cosets of ker(k·), that is recorded as found.
- (a) λ_E is defined at each compared shell E, not only for almost every E: *yes*, *no* with a countermodel, or
  *open*.
- (b) Ω(E), the density of e_*μ, is finite and positive at each compared E.
- (c) λ_E is invariant under the V∪B map.
- (d) 𝓔 contains a nonconstant member for the instance: *yes* with the member, *no* with proof, or *open*.

**HS-3.** Only the consequences listed in §4 count (fixed at CK-1). All of them fail the non-restatement test, so
HS-3 can only be scored "none".

**HS-4 status rule.** Each step of P7B 6.1–6.3, re-run in Σ-C, is recorded with whether it uses:
- the group operation or translation invariance; or
- only a normalized, φ-invariant disintegrated law (W1); or
- only a specified reference measure (W2).

The status is: *Haar needed* if some step uses group structure; otherwise *W1 suffices* or *W2 suffices* (W2 is
recorded where invariance is not used); *open* if a step is undecided.

**Rejection (c) of H-HAAR-SHELL, operational.** Because HS-3 can only be "none", (c) fires if HS-1 is "unsupported",
or if HS-4 is "W1 suffices" or "W2 suffices".

**H-DEC rejection (c) ("no hidden influence"), operational.** It fires if, in both W-R and W-p, no visible conditional
depends on the B or deep state at any step up to the accessible horizon K (frozen at K = 2L).

**H-ACC rejection, operational.** It fires if restricting any of rows 8–18 to accessible horizons changes the
displayed statement of a theorem that is not already horizon-scoped.

## 4. Frozen predictions and non-restatement verdicts

The test (PLAN §4) has three clauses: (1) the quantity is absent from the definition and from K1–K4; (2) the
prediction does not follow by data processing or monotonicity alone; (3) it is fixed here.

| Id | Candidate | Prediction | Clause 1 | Clause 2 | Verdict |
|---|---|---|---|---|---|
| P-DEC-1 | H-DEC | β invariant under enlarging the deep sector | fails: ν is fixed independently of the energy by definition | fails: monotone in the product form | FAIL |
| P-ACC-1 | H-ACC | accessible-window statements are unchanged | fails: K4 | — | FAIL |
| P-HS-a | H-HAAR-SHELL | near a nondegenerate minimum of e on a d_B-dimensional collar, β(E) = (d_B/2 − 1)/E | fails: a value of K2's β | passes (coarea computation) | FAIL; also conditional on e (IMP-𝓘2) |
| P-HS-b | H-HAAR-SHELL | visible cell weights (π_V)_*μ are equal for rank-full integer readouts (README fact (H)) | fails: the cell weights are fixed in the definition | — | FAIL |
| P-HS-c | H-HAAR-SHELL | for W-p with e_p, λ_E is finite counting on Z/p levels times Haar measure on the higher digits, reproducing P7B's finite answer | fails: shell weights are in K2 and in the definition | passes | FAIL; recorded as a Q-HC item, not a prediction |

**Result of the test.** No candidate has a passing prediction, so COEXIST is unreachable for H-DEC, H-HAAR-SHELL and
H-ACC (PLAN §7). The best label available is PARTIAL. Under the owner's instruction, this is a limit of the bounded
plan, not a general physical impossibility.

## 5. Frozen detector (PLAN §5, with its operating rules)

- **Definitions.** A1-RESTORE (a)–(e), E3-REOPEN (a)–(f) and E3-ADJ, as stated in PLAN §5 at `3c1cc1be`.
- **T-TXT match rule.** Each clause of a candidate is read and assigned to at most one item. A clause matches an
  item when its content states:
  - a finite bound on |S| or on a sector (M);
  - a counting measure on all of S;
  - H-count's finite-total clause beyond GR:58;
  - a law with support in a union of finite invariant sets of φ;
  - or the content of an E3-REOPEN item.

  The clause, the item and the reason are recorded. A clause that only names a law used as the hypothesis of a
  stated result does not match E3-REOPEN (c).
- **T-MOD.** Run on W-R and W-p (§3).
  - *witness*: the candidate holds in the schema with |S| infinite.
  - *proved obstruction*: A1-RESTORE (a).
  - *undetermined*: GUARD-UNDETERMINED.
- **T-DEP checklist, per proof step:**
  - a finite-representative result (rows 8, 11, 12, 14, 18) used outside its scope;
  - any E3, holographic or Bekenstein step;
  - any QTY-SUBST, including inferring transfer bandwidth from the readout alphabet and B from O without R-H.
- **Controls.** The detector controls and their known answers are those of PLAN §8. They are run at CK-2, before
  the detector is applied to any candidate.

## 6. Not done at CK-1

- No control was run and no candidate was scored.
- No witness was verified, and 𝓔 was not tested.
- The CK-2 replays and computations run in a temporary directory with the Python standard library only, as the owner
  authorized.
