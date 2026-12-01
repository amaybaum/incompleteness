# POSIT-MIN (#1480): result of the assumption audit of A2, A3, A4 and A6

**Standing.** Writer's research record (writer: Claude), revision 1. The plan's result review, by
one independent non-author reviewer, returned ACCEPT WITH NITS on revision 0; its nits R1–R8 are
applied here with no further review cycle (dispositions in §12). No classification changed. Paper-only source reading. No computation, no Lean build,
and no premise, manuscript, Lean, ledger, identifier or registry change. No GitHub write. Every
classification below is a finding under the preregistered criterion. None is a decision about
which conditions the framework keeps, and none changes a posit (§A.50 item 6).

**Authorization.** Owner `amaybaum`, #1480 comment 7311651477 (2026-12-01T12:47:29Z), own words:
"Execute POSIT-MIN as an audit, selecting OQ-1 option (b)." The plan is `PM-PLAN.md` revision 2 and
the evidence audit is `PM-AUDIT.md` revision 1, both on PR #1700 at
`4a3d470abc01d5f31737724d6da0a8426300ff07`. Both are byte-identical to the copies executed here.

**Goal link (§A.47).** As in `PM-PLAN.md`: #1480, serving §A.29's minimal-substratum rule.

**Layers.**
- [K] kernel-checked on `main`.
- [P] paper statement or derivation in the manuscripts.
- [R] research record on `main`, at its stated standing.
- [W] this record's reasoning, unreviewed.

## 0. Summary

1. **Calibrations pass (§2).** The four K2 expectations are returned unchanged, so the FP, MCR and
   MC classes and role M inside Theorem 23 are all usable.
2. **No clause of A2, A3, A4 or A6 is a foundational posit (FP).**
   - A2.1, A2.2, A2.3, A2.5, A3.1, A4.1 and A4.2 are **model-class restrictions (MCR)**.
   - A2.4, A4.3 and A6.2 are **model choices (MC)**.
   - A6.1 restricts no rule, so it is classified through A6.2.
   - Per-consumer roles are given in §4.
3. **A2 is a model-class restriction, not an ontological commitment.** Main:82 item (1) discharges
   every role-N use: on finite horizons, every observable law has a finite reversible deterministic
   realization. The corpus describes A2 as "the key ontological commitment" (Sub:217) and as
   excluding "intrinsically stochastic theories" "from the outset" (Sub:205–208). These
   descriptions are stronger than any consumer needs (F1).
4. **Observation forces two A2 clauses, within the registered scope.**
   - Injectivity on states carrying distinct registered records (A2.2) is forced by O3.
   - The empirical prong (A2.3) is forced given the uniform prior of ledger item (iv).
   - No clause of A3, A4 or A6 is forced. A2.1 and A2.5, stated of the whole of `φ`, are also
     observationally idle on finite horizons (Main:82 item (1), which supplies both directions).
     A3.1, A4.1 and A4.3 are not forced. As clauses about the whole of `φ`, no observation at a
     fixed visible/hidden interface can establish them: decoupled enlargement realizes every law of
     a model satisfying the clause by a model violating it (assumption-watch marker AW-PM-2, §6).
     The converse, that every law of a violating model is realized by a satisfying one, is not
     supplied, so these clauses are not classed as idle. For A4.1's coupled sector the status is
     anchored. A2.4 is not forced.
5. **A6's formal interface is A5 restricted to local rules [W].** A second-order rule with finite
   read sets is link-coupled with additive link maps (A6.2) exactly when its `F` is additive (A5).
   Both directions are traced in §4.4. A6 as formalized therefore has content only on the A5 branch,
   and its covariant form (A6.1) holds for every such rule (`a6cov_all` [K]) (F2).
6. **A3 has no independent consumer outside Main §3.3.**
   - In the reconstruction, A3 is implied by A4.1 together with the finite read sets of item (xiii)
     [W].
   - §4.6's proof uses only finite read sets, which hold automatically on a finite representative
     [W].
   - Main:740 (ix) says A3 "is used by §4.6"; that is stronger than §4.6's proof needs (F3).
7. **A4.3 (no self-term) is a model choice.** It is used only to select the wave form, in SM:224
   and :228 and in Stage 2(b) at Sub:159, and in the construction constraint of SM:108. This is
   reported as an **input to #1454 PM-D4**, under OQ-1 option (b), with no ledger change.
8. **Further findings, all routed and none corrected (§7).**
   - Meth:339 presents a finite set with a bijection of bounded coupling degree as a "forced output"
     of the reconstruction; these are among its inputs (F4).
   - Str §6.2 says that a stochastic substratum "breaks the framework's identification of substratum
     bijection with observable QM unitarity" (F5).
   - Sub:98 refers to a "question flagged in §1" that does not exist (F6), and attaches its
     homogeneity anchor to the second sense of A4 rather than the first (F7).
9. **Productivity test (`PM-PLAN.md` §5): met** (§5).

## 1. S0: pin and checks

- **Pin.** `main` at `2bfc567198786d1b881d2963946e176d51e5a86f`, the merge of #1697. Between the
  plan's base D (`29e3f44b`) and the pin, `papers/`, `book/`, `verification/lean/`,
  `verification/lean-mathlib/` and `AGENTS.md` are unchanged; the diff over those paths is empty.
  So every line citation of `PM-AUDIT.md` and `PM-PLAN.md` holds at the pin, and no statement site
  changed.
- **A1 and A5.** The outcomes are unchanged: A1 retired (#1169 c.7270129153); A5 a named conditional
  assumption (#1049 c.7306540086).
- **Str:136.** Str:136 lists "(A5) Linearity of the update" among the conditions by which OI
  "selects a specific universality class (and a specific substratum representative)", citing
  [Substratum §3]. Str:140 names the membership conditions of the finite OI class as "finiteness,
  A2–A4 and A6". This is consistent with A5 as a named conditional assumption: Theorem 23
  (Sub:193) takes A2–A6 as hypotheses, so A5 is among the conditions that select the representative
  without being a membership condition of the class. The reviewer accepted this reading. Nothing is
  routed.
- **Sub:104.** The comma splice (`PM-AUDIT.md` §4 item 7) was routed to #1049. The owner has since
  directed "Correct the Substratum:104 punctuation" (#1480 c.7311651477). It is not corrected here.

## 2. Calibration (K2), run before any other verdict

The rules of `PM-PLAN.md` §2 were applied without change.

**Interpretive point fixed before any audited clause was classified (DV-1).** Main:740 closes with
"the framework's claims are conditional on the full list". The tie-break of `PM-PLAN.md` §2.2
admits as role K only a use confined by "a stated scope qualification whose own warrant is
recorded". The closing sentence declares the ledger items assumed and records no warrant for
confining any result's physical reading to a class of models, so it fails that clause on its own
terms. DV-1 is therefore an application of the plan's text, not a departure from it. *Remark:* read
the other way, every ledger item would be role K and calibration K2-FP would fail by construction;
this consequence is noted, not used as the ground. A scope qualification counts only when it is
attached to a result and names a class of models, as in "within A4's assumed periodic-lattice
class" (SM:30) or "where in a finite bijective `(S, φ)`" (Main:758).

| Item | Expected | Returned | Basis |
|---|---|---|---|
| Axiom 2, recurrence (Main:740 (i)) | FP | FP | Its consumers' physical conclusions are multi-time statements about actual registrations: observed non-Markovian memory and P-indivisibility of observed statistics (§2.3, §3.4). They need differentiation to recur in nature. Main:82 item (1) is stated on finite accessible horizons of successive moments, so it presupposes recurrence and cannot discharge it. No scope qualification confines it (DV-1). Main:36's single-moment countermodel shows it is not derivable. Undischarged role N. Pass. |
| Finite-substratum scope of Theorem 23, Stage 1 (Sub:123, Sub:193) | MCR | MCR | Stage 1's conclusions (C1 and C4 for the memory-bearing sector, given M1-T) concern the finite representative. Main:82 item (1) and Main:62 ("does not identify nature with a finite reversible substratum") discharge the need for finiteness of nature at finite horizons, so the role is K. E3 is an inferred input (§A.24); no Stage 1 conclusion asserts that nature is finite. The class is non-degenerate: finite substrata satisfying E1–E3 and A2 include members whose visible laws differ on a finite horizon. Pass. |
| Main §3.2's displayed realization, `q = 2` with `F` the nearest-neighbour sum (Main:740 (xiii); Lemma 2 at Main:308; Corollaries 1–2 at Main:320–326) | MC | MC | The steps compute the channel of that realization. Main:328: "All of this concerns the realization displayed above and is not a property of arbitrary finite bijections". The coherence statements at Main:218 and :360 are stated "for the linear lattice realization". No N or K use. Other second-order local rules are admissible under item (xiii) with general `F`. Pass. |
| A5 in Stage 2(b) (Sub:159) | role M | role M | The step selects `f = αΣx_j` from the center-free, cubic-isotropic, nearest-neighbour second-order rules. Nonlinear members of that set satisfy the step's other hypotheses and are admissible (#1049 c.7306540086). The downstream steps that use the selected form (dispersion, the six-link carrier, Stage 2(d)) are statements about the selected construction and do not quantify over A5 members, so no K use arises. Pass. A5's own status is not reclassified. |

All four pass. K2′: the nearest-neighbour range (x) was not used as a calibration and is not
classified here.

## 3. S1: consumer trace (search record)

**Searches run.** All were run over `papers/*.md`, `book/*.md` and the Lean trees at the pin.
- The identifiers `A2`, `A3`, `A4` and `A6`.
- The range forms of `PM-PLAN.md` §4. These gave 64 hits: 43 `A2–A4`, 33 `A2–A6`, 4 `A3–A6`,
  1 `A3–A4` and 1 `A5–A6`, of which 28 are in Structure.
- The name searches: center independence, center-free, self-term, background independence, bounded
  coupling, bounded degree, degree bound, and ledger items (iii), (ix), (xi), (xii).

**Reading.** Every hit in Main, Substratum, SM, GR, Methodology and Computation was read in
context. So were the book chapters that are not mirrors (ch05, ch09, ch19) and Structure §1.4,
§2–§3 Level D and §6. The book mirrors were checked for agreement with their source and not traced
twice. For `translation`, `deterministic`, `bijection` and `covarian`, the hits were read in the
files above only.

**Deviation DV-2.** The paraphrase terms `translation`, `deterministic`, `bijection` and `covarian`
were not read exhaustively in Structure Part II or in the book chapters other than ch02–ch05, ch09
and ch19. A consumer reachable only through those terms in those files would be missed. Every such
file also carries the identifier or range forms, and those hits were read. *Sample check (result
review):* the Structure Part II hits for "deterministic" and "bijection" (Str:709, :725, :991–997,
:1037) were read. They are class-membership and comparison statements ("A2 … fails" for loop
quantum gravity, causal sets and QFT) and give no role-N use, so A2's classification is unaffected.
Str:993 ("where OI takes the substratum dynamics to be deterministic …") is comparison data of
F1's kind and is added to F1's sites.

**Exclusions (K3)**, each listed with its reason:
- `book/appendix-b-derivations.md:236–254` and FULL:5915–5933: the anomaly conditions (A2)–(A6).
- `verification/lean/OI_Gauge_Certificates.lean:398–440`: character labels ("A2–A4, A6",
  irreducible-character multiplicity certificates).
- `OIBridge/OperationalRigidity.lean:834–842` (`hΦA2`, `hA2`) and `verification/lean/OI_Structural_Core.lean:389–394`
  (`susskind3`, variables `A0`–`A2`): local variable names.
- SM:104, the "background independence in the geometric sense": the state-dependent-graph
  principle, which is distinct from A6 by Sub:102 and SM:104.

No consumer was found only through a range form. The range hits outside Structure are:
- hypothesis lists or scope statements of Theorem 23 and their mirrors (Sub:104, :191, :193, :223,
  :233; Meth:339, :345, :367–369; ch02:88, :94, :118, :122; ch03:34; ch05:19; ch04:10, :26);
- class-membership statements (Str:140; ch03:44; GR:673; Sub:205, :212);
- non-entailment statements, which give no role (GR:261; Sub:133).

Under T2, listing alone confers no role. These hits inherit the stage-step roles below.

**Kernel rows.** No Lean declaration has a physical reading, so none gives a role. The relevant
proved properties are:
- `a2_every_substratum` (A2 holds for every second-order substratum);
- `a3_of_fintype` (A3 is vacuous at one finite lattice);
- `a6cov_all` (A6-cov holds for every link-coupled rule);
- `hexSubstratum_A2`, `_A3`, `_A4Exact`: a reversible fluid witness satisfying A2–A4 and failing A5
  by a non-additive rule (`OIBridge/HexLatticeGas.lean:38–39`, :94).

No kernel declaration states A4's second sense.

## 4. S2–S4: per-clause results

Each clause lists its consumers with their roles, its forcing status (`PM-PLAN.md` §2.5, first
category that applies), its weaker alternatives (§2.6), its support levels (§2.7) and its
classification with the rule that admitted it.

### 4.1 A2: determinism / bijection

| Clause | Consumers and roles | Forcing | Weaker alternative | Class |
|---|---|---|---|---|
| A2.1 bijectivity on a finite representative (Sub:94) | Main §2.3 recurrence and §3.2 permutation unitarity (Main:62, :272), Lemma 3's counting measure: K, discharged by Main:82 (1), with recurrence-scale conclusions scoped to finite representatives (Main:62). Stage 1 (Sub:123): K, discharged as in K2-MCR. Bell Corollary (Main:424), "every … deterministic completion": K (the completions examined form the class). Structure §6 (Str:256–335), class membership for matrix models: K. Stage 2 and the kernel substrata: no independent role, since A2.1 holds for every second-order substratum (`a2_every_substratum` [K]). GR universality results: not used (GR:673, :679 [P]). | **partly forced**: O3 forces A2.2. A non-injective map merging hidden-only differences keeps every registered record (Main:62's example map on `{0,1}×{a,b,c}`). As stated of the whole of `φ` it is also observationally idle (Main:82 (1); AW-PM-2). | A2.2 for the record-retention consumers (Main:76). A2.5 (REV) for the measurable-carrier consumers. For finite-horizon consumers, the existence of a realization, which Main:82 (1) supplies. Inside the second-order class, item (xiii) implies it. | **MCR** (role K, non-degenerate: bijections with different visible laws) |
| A2.2 injectivity on distinct registered records (Main:36, :62) | Main:62 first prong; C2-structural retention (Main:76, Sub:129): K, discharged. | **forced** at its scope [P]. Observation O3: records persist and stay mutually consistent. Implication, stated conditionally at Main:36: "If the dynamics preserves registered records, states differing in those records have distinct successors". Countercontrol: a map that sends two states with distinct registered records to one successor loses one record within the interval, contradicting O3. | none needed | **MCR** (discharged K); also forced |
| A2.3 empirical prong (Main:62) | Main:62 injectivity for hidden-only differences that visibly merge successors: K, discharged. | **forced** under the named hypothesis of ledger item (iv), the uniform prior [P]. Observation E1 (unistochastic statistics). The implication is Main:62's: such a merge breaks double stochasticity of the uniform-prior marginal. | none needed | **MCR** |
| A2.4 eventual-image restriction (Main:62) | Main:62 second prong: **M**. It selects the restriction to `E` as the representative. Main:62 records that the counting measure on `E` need not reproduce the uniform-prior statistics. | **not forced**. Only the trace-free merge itself is unobservable. The choice of the restriction is distinguishable under the measure the corpus attaches to it: in Main:62's example, the non-injective description gives the uniform-prior one-step matrix `(2/3, 1/3; 1/3, 2/3)`, while the restriction to `E` with Lemma 3's counting measure gives `(1/2, 1/2; 1/3, 2/3)`. | none | **MC**. The alternative, the non-injective description, is stated admissible and coincides with the restriction on registered histories in `E` (Main:62). |
| A2.5 REV, bimeasurable bijection (Main:740 (iii)) | the measurable-carrier forms (Main:62, (NR)-based corollary; A1-REMAINDER M11 on RIGID, HIST, GLUE [R]): K, discharged at finite horizons. | **observationally idle** (Main:82 (1)) | A2.2 for record retention | **MCR** |

**Support levels (A2).**
- *Physical property:* information about the past is not destroyed.
- *Mathematical:* consistent and productive; it gives permutation unitarity and the counting
  measure.
- *Physical:* independently motivated as information conservation (Main:740 (iii), citing unitary
  quantum mechanics and Hamiltonian flow).
- *Empirical:* O3 for A2.2; E1 with item (iv) for A2.3. The matter-wave anchor of Sub:94 supports
  unitarity of the effective dynamics. Under O2's recorded reading it does not support bijectivity
  of the ontic map, and this reading was checked against Main:62 at the pin: "observed
  near-unitarity is the empirical input motivating the choice".

**Pressure (K6).**
- On A2.2 "forced": records are observed only for finitely many registered distinctions over finite
  intervals. The forcing holds on that domain only and says nothing about hidden-only differences.
- On A2.3 "forced": the hypothesis (iv) is itself a posit (Main:740 (iv)). Without it the status
  falls to anchored.

### 4.2 A3: bounded coupling degree (family form)

| Clause | Consumers and roles | Forcing | Weaker alternative | Class |
|---|---|---|---|---|
| A3.1 one degree bound across the family (Sub:96; Main:740 (ix)) | **Main §3.3, bounded growth of the coupling-graph cone across the family:** K. The cone itself needs only finite read sets ("The local-rule version of the cone in §3.3 applies on an arbitrary site set when each updated component reads a specified finite set of sites", Main:62). **§4.6 (Main:758–774):** no independent role [W]. The proof step is "the bounded per-step range of `φ` (its causal cone)": the round trip stays in `Σ_loc(V)`, which is finite for finite read sets. The theorem is stated for "a finite bijective `(S,φ)`", where the bound holds automatically (`a3_of_fintype` [K]). **Stage 2(a) growth exponent (Sub:157; SM:202–210):** no independent role [W]. A rule that commutes with translations on `ℤ^d` or its quotients and reads a finite stencil has degree `|N_0|` at every site of every member of the family, so A4.1 together with item (xiii)'s finite read sets implies A3.1 for a family carrying one rule. **SM:30 and ch05:15**, describing the minimal object: description only. | **not forced**. Stated of the whole of `φ`, no observation at a fixed interface can establish it (AW-PM-2). For the coupled sector: O1 motivates it (bounded cone growth is the corpus's sufficient route to a finite signal speed), and no implication and no consistent violating model are traced. Main:422's Bell branch uses "bounded-degree long edges". | finite read sets: sufficient for the cone (Main:62) and for §4.6 [W]; not for bounded growth across a family | **MCR** (role K in Main §3.3. Non-degenerate: bounded-degree families with different growth exponents differ in dimension.) |

**Support levels (A3).**
- *Physical property:* each degree of freedom interacts directly with boundedly many others.
- *Mathematical:* consistent and productive (cone growth, growth exponent).
- *Physical:* motivated by locality ("Required for locality and the emergence of a coupling graph
  with well-defined dimension", Sub:96). This is a result-need, not an independent motivation.
- *Empirical:* none at the substratum level.

### 4.3 A4: center independence

| Clause | Consumers and roles | Forcing | Weaker alternative | Class |
|---|---|---|---|---|
| A4.1 translation commutation up to gauge on `ℤ^d` or `ℤ^d/P` (Sub:98) | **The `d = 3` selection (SM:210 Corollary, "Any bijection whose coupling graph is a `d`-dimensional periodic lattice …"; Sub:157):** K, confined by a stated scope with recorded warrant (SM:30, SM:202–208). **The consumers of A4's lattice listed by A1EXIT-Q1 [R]** (Theorems 2, 3, 8, 8b, 10, 12, 13; SM:539; SM:1536): K. **The wave-form Lemma (SM:224, translation-invariant branch):** M. **Kernel (`A4Exact`, `A4`):** no physical reading. **Mixed:** "MCR; role M in SM:224 and Stage 2(b)". | **not forced** as stated of the whole of `φ`: no observation at a fixed interface can establish it (AW-PM-2). For the coupled sector, **anchored**: the homogeneity of physical law motivates it, and a violating model is consistent with the observation at its scope, for example a coupled rule whose translation-breaking defects lie outside every accessible region [W]. Anchoring needs no cited descent; AW-PM-1 governs "forced", and no descent to the rule-level clause is cited. Sub:98 attaches this anchor to the second sense (F7). | translation commutation on `ℤ^d` without the finite periodic lattice (O-A4 verdict (i) [R]). This is already the standard construction in Sub:98, so it is not a new alternative. | **MCR** (non-degenerate: translation-commuting lattice rules with different `d`, or with different dispersion at one `d`) |
| A4.2 integer lattice rank (SM:202–210) | Stage 2(a) filters E5–E7 over ranks `d ≥ 1`: K. Downstream users of the three-dimensional branch, each carrying "A4's lattice class" as stated scope (Complexity:13, :37, :117, :206, :210; Computation:13; ch10:26, :28; ch11:8; ch18:226, :242): K, by inheritance. | **not forced**. SM:202 and Sub:157 state that intermediate and irregular growth are not excluded. The observations in the fixed set that bear on dimension (E6) act inside the lattice class. | none traced (Gromov's theorem does not apply, SM:208) | **MCR** (non-degenerate: ranks differ in dimension) |
| A4.3 no explicit self-term (Sub:98) | **Wave-form Lemma (SM:224, :228: "`f` reduces to a function of the `2d` neighboring values"):** M. **Stage 2(b) (Sub:159):** M, the same step as K2's A5 calibration. **State-dependent-graph constraint (ii) (SM:108), a design constraint on that construction:** M. **SM §4.3, Theorem 3:** not a consumer; SM:306 states that identifying onsite terms with center dependence of the update "requires a separate bridge". **SM §4.4 `C = 0` (SM:312), SM:274 `p_0 = 0` and ch05:85, :99:** observer-level conditions, not A4.3 (SM:236, :276: "microscopic CI alone does not imply `p_0=0`"); routed to EMERGENT-LIN. **Main:** listed at Main:740 (xi) only. **Kernel:** no predicate. | **not forced**. Stated of the whole of `φ`, no observation at a fixed interface can establish it (AW-PM-2). For the coupled sector: SM:236's two-bit swap shows it does not descend to observer-level statistics. | none needed (role M). For the observer-level results, observer-level center-freedom (SM:274) is a different object, not a weaker clause. | **MC**. The alternative is the rule `x_i(t+1) = x_i(t) + Σ_{j∼i} x_j(t) − x_i(t−1)` of Sub:98: reversible, translation-commuting and isotropic, reading its own site. It satisfies the other hypotheses of the selecting steps apart from A4.3 itself. **Input to #1454 PM-D4** (OQ-1 option (b)); no ledger change. |

**Support levels (A4).**
- *Physical property:* the laws are the same everywhere.
- *Mathematical:* consistent and productive. It gives the wave form, the integer rank and the
  `O_h` steps. The two senses are logically independent, with a witness for each direction (Sub:98
  [P]).
- *Physical:* A4.1 is motivated by the homogeneity of law. Sub:98 attaches that anchor
  grammatically to the second sense ("The second sense is what the wave-equation derivation of
  Stage 2 uses. Its observational anchor is the homogeneity of physical law …"); this record assigns
  it to A4.1, since homogeneity bears on translation and not on self-terms, and records the
  attribution as finding F7. A4.2 has no independent motivation; SM:208 calls it an "input". For
  A4.3 the corpus records the question of independent warrant as open (Sub:98), and its
  back-reference is dangling (F6).
- *Empirical:* homogeneity of emergent law, which bears on A4.1 only through a descent that is not
  cited.

**Note to OQ-1 (T3) confirmed.** A4.3's Stage 2(b) use is role M, as A5's is. A4.3's class
follows from all its consumers: none gives role N or K at the substratum level.

### 4.4 A6: background independence

| Clause | Consumers and roles | Forcing | Weaker alternative | Class |
|---|---|---|---|---|
| A6.1 covariance with link data transported (`A6Cov`) | Restricts no rule in its class (`a6cov_all` [K]; Main:740 (xii)). Classified by A6.2 (`PM-PLAN.md` §2.4). | **observationally idle** (no restriction) | — | via A6.2 |
| A6.2 link-coupled form with additive link maps (`linkF : V →+ V`) | **SM §3.1 local gauge reading and Stage 2(d) (SM:114–118, Sub:163):** M. The step promotes the global group of the selected six-link carrier to local invariance, on the H-link and H-cust single-copy branch. That carrier's multi-component update is stated on the observer-level branch (SM:312), and its complex lift is not a finite substratum (`cx3b_complex_not_A1` [K]); the observer-level part is routed to #1694, G4.3. **Kernel modules (`BackgroundIndependence`, `A6Instantiation`):** no physical reading. **GR partition geometry:** not used (GR:673). | **not forced** (§2.5 item 5). No observation in the fixed set implies additive link data (POSIT-MIN 2026-11-20 row (vii)(c), on the same clause; see below). | A covariance statement for non-additive link data "may exist". None is stated in the corpus; A5-Q3's offset laws cover affine rules only [R]. Deciding it needs a formal statement, which is not built here. | **MC**, through the corpus's admissibility statement: "nonlinear updates are admissible" (Sub:100). A non-additive update violates A6.2 by the equivalence below. `hexSubstratum` (a reversible non-additive rule satisfying A2–A4 [K]) and the rounded rule of SM:294 witness only that non-additive substrata exist; neither meets the consumer's six-link cubic carrier hypotheses. |

**A6.2 is equivalent to A5 for local rules [W; both directions traced, K5].** Let `F` be the
update of a second-order rule on sites `ι` with values in a finite abelian group `V`, and let each
`F_i` read only the finite set `N_i`.
- (⇒) If `F = linkF N M` with every `M i j : V →+ V`, then `F_i(c) = Σ_{j∈N_i} M i j (c_j)` is a
  finite sum of additive maps, so `F` is additive.
- (⇐) If `F` is additive, put `M i j (v) := F_i(δ_j v)`, where `δ_j v` is the configuration with
  `v` at `j` and `0` elsewhere. Each `M i j` is additive. Since `F_i` depends only on the
  coordinates in `N_i`, which is finite, `F_i(c) = F_i(Σ_{j∈N_i} δ_j c_j) = Σ_{j∈N_i} M i j (c_j)`.

So, among rules with finite read sets, "link-coupled with additive link maps" and "A5" define the
same class. An affine rule with a nonzero offset satisfies neither. This sharpens A5-DEP row R12
("N: A6 needs a statement not typed additively") and POSIT-MIN 2026-11-20's DV-1 marker (F2). The
classification of A6.2 as MC concerns its role in the consumers above. A5's own status is settled
and is not reclassified (`PM-PLAN.md` §8).

**Support levels (A6).**
- *Physical property:* internal labels can be chosen independently at each site, with the relations
  between sites carried by the links.
- *Mathematical:* consistent [K].
- *Physical:* motivated as "the standard gauge-theoretic requirement" (Sub:221).
- *Empirical:* the observed local gauge structure bears on the observer-level carrier, not on
  A6.2 at the substratum level.

## 5. S5: comparison and productivity

| Condition | Corpus description | Result | Agreement |
|---|---|---|---|
| A2 | "the key ontological commitment" (Sub:217); "a Level D commitment" (Str:140); excludes "intrinsically stochastic theories" "from the outset" (Sub:205–208); "restrictions on the class of constructions" (Meth:345); "model-class assumptions" (ch19:212, for A3, A4, A6 only) | MCR (A2.1–A2.3, A2.5), MC (A2.4); no FP | differs from Sub:217 and Sub:205–208; agrees with Meth:345 |
| A3 | "conventional" (Sub:218); "pure class-specific" (Str:140); "model-class assumptions" (ch19:212) | MCR, with no independent consumer outside Main §3.3 | agrees as to class; differs from Main:740 (ix) as to consumers |
| A4 | "pure class-specific" (Str:140); "model-class assumptions" (ch19:212) | A4.1 and A4.2 MCR; A4.3 MC | partly differs (A4.3) |
| A6 | "the standard gauge-theoretic requirement" (Sub:221); "imposes no restriction on such a rule" (Main:740 (xii)) | A6.1 no restriction; A6.2 MC and equivalent to A5 on local rules | agrees with Main:740 (xii); adds the A5 equivalence |

**Productivity test: met.**
- Criterion 1 (a classification that differs from the corpus's description): A2 and A4.3.
- Criterion 2 (a clause stronger than every consumer needs, located with evidence): A3 for §4.6
  (F3); A2's ontological wording (F1).
- Criterion 3: no weaker alternative with cited sufficiency was found that the corpus does not
  already name. The finite-read-set sufficiency for §4.6 is [W], not cited.

**Agreement with prior work (K4).** Each difference is stated with its cause.

| Prior source | Prior verdict | This record | Cause |
|---|---|---|---|
| POSIT-MIN 2026-11-20 row (iii) | KEEP (REP), REV form; injectivity forced by O3 | A2.2 forced; A2.5 MCR | agree; different question |
| Row (ix) | KEEP-RES, "cone growth, §4.6" | §4.6 needs only finite read sets [W] | new evidence: step-level reading of §4.6's proof |
| Row (xi) clause 1 | `PARTLY` forced | not forced (whole `φ`); anchored (coupled sector) | different rule: "forced" and "partly forced" count only implications to the same object (AW-PM-1, `PM-PLAN.md` §2.5) |
| Row (xi) clause 2 | KEEP-RES (`CONV`) | MC | agree |
| Row (xi)(b) | listed A1 among the consumers | — | superseded by the A1 retirement; A1EXIT-Q1 agrees |
| Row (xii) | KEEP (REP), with the additivity marker | A6.1 no restriction; A6.2 ≡ A5 on local rules | new evidence ([W] equivalence) |
| O-A4, A1EXIT-Q1 | — | agree | — |
| A5-DEP R5, R9, R23 | — | agree | — |
| A5-DEP R12 | "N: A6 needs a statement not typed additively" | equivalence with A5 on local rules | sharpened |

## 6. Assumption-watch marker AW-PM-2

**Decoupled enlargement: whole-map clauses cannot be established by observation [W on [P]].** Main:62 and Theorem 24(iii) (Sub:257) state the
following. A factor of any cardinality, prepared independently in a normalized state and evolved
by its own dynamics (a unitary or isometry, or a measurable map), with product dynamics, leaves
every visible transition probability unchanged.

Take such a factor with a site factorization whose own dynamics violates a clause: unbounded degree
across a family, no translation commutation, self-terms, or a non-injective map. Adjoining it gives
a model that violates the clause and has the same visible laws as the original. So no observation
at a fixed visible/hidden interface can establish a clause stated of the whole of `φ`. At most,
observation bears on the coupled sector. The marker supplies one direction only (every law of a
model satisfying the clause is a law of a violating model). It does not show the converse, so on
its own it does not make a clause observationally idle in `PM-PLAN.md` §2.5's sense.

The marker applies to every substratum clause stated of the whole map, ledger items (viii)–(xiii)
included. Each later audit of such a clause states which sector it concerns. Routed to #1694
(observational-equivalence structure) and to NL-DEPTH (#1010) for its cross-level form. It is
recorded as NEW and minor: §A.31 classification by the reviewer.

## 7. Findings and routing (nothing corrected)

| Id | Finding | Evidence | Routed to |
|---|---|---|---|
| F1 | The corpus describes A2 more strongly than its consumers need. Sub:217 calls it "the key ontological commitment"; Str:993 ("where OI takes the substratum dynamics to be deterministic …") is comparison data of the same kind. Sub:205–208 says stochastic theories are excluded "from the outset", although Main:82 (1) gives every finite-horizon stochastic law a bijective realization. | §4.1 | owner via #1480; candidate correction home #1028 |
| F2 | A6 as formalized (additive link maps) coincides with A5 on rules with finite read sets. A6 in that form therefore has content only on the A5 branch, and results that use A6 in its formalized (additive link-coupled) form also use A5. The observer-level carrier of SM:312 is a different object and is not covered. | §4.4 [W] | #1049 (A5 status), #1065 (A6-LABEL), #1694 |
| F3 | Main:740 (ix) says A3 "is used by §4.6", but §4.6's proof needs only finite read sets, which hold automatically on its finite representative. In the reconstruction, A3 is implied by A4.1 together with item (xiii)'s finite read sets. | §4.2 [W] | owner via #1480; #1454 PM-D3 (ledger form) |
| F4 | Meth:339 says the reconstruction "yields, as forced outputs rather than fitted parameters, a finite set with a bijection of bounded coupling degree and statistical isotropy". The finite scope, A2 and A3 are hypotheses of Theorem 23 (Sub:193), named in the same paragraph ("given E1–E7, A2–A6"). This presents inputs as outputs (claim/evidence boundary). | Meth:339 | #1028 |
| F5 | Str §6.2 says a stochastic substratum "breaks the framework's identification of substratum bijection with observable QM unitarity". By Main:82 (1), a stochastic finite-horizon law has a bijective realization, so A2's failure for a matrix model excludes the model as a representative (role K), not its observable unitarity. Str §6.8(iv) partly acknowledges this. The conclusion of §6.7 about representatives is unaffected. | Str:256–335 | #1028 |
| F6 | Sub:98: "remains the question flagged in §1". No such question exists in Substratum §1 at the pin, nor at `e7ed439d6`, the earliest reachable commit carrying the phrase. | `PM-AUDIT.md` §4 item 4 | #1029 (cross-references) |
| F7 | Sub:98 attaches its observational anchor, the homogeneity of physical law, grammatically to the second sense (no explicit self-term); homogeneity bears on translation commutation (the first sense). The attribution is either a cross-reference slip or an anchor overclaim for A4.3. | Sub:98; §4.3 | #1029, with F6; or #1028 as an anchor overclaim |
| — | The Sub:104 comma splice | `PM-AUDIT.md` §4 item 7 | owner-directed correction (#1480 c.7311651477) |

## 8. Controls

- **K1:** this record touches only its own directory.
- **K2:** pass (§2).
- **K2′:** (x) is not used as a calibration and is not classified.
- **K3:** exclusions are listed (§3). No range-only consumer was found. DV-2 states the limit of the
  paraphrase search.
- **K4:** differences are stated with their causes (§5).
- **K5:** the A6.2 ⇔ A5 equivalence is traced in each direction. Each "forced" status (A2.2, A2.3)
  has a countercontrol or a named hypothesis.
- **K6:** pressure is stated for every "forced" status (§4.1). The only FP outcome is the
  calibration item Axiom 2, whose strongest objection is the single-moment countermodel; it shows
  that observation cannot exclude a single moment, not that recurrence is discharged.

## 9. Deviations

- **DV-1** (§2): "conditional on the full list" is not read as a scope qualification, because it
  records no warrant (`PM-PLAN.md` §2.2's warrant clause). This applies the plan's text.
- **DV-2** (§3): the paraphrase-term reading was not exhaustive in Structure Part II and the
  remaining book chapters.
- **DV-3** (§4.3, §2): a step whose conclusion is the form of the selected rule (the wave-form
  Lemma, SM:224 and :228; Stage 2(b), Sub:159) is read as role M, as calibrated by K2's A5 item.
  Such a step can also be described as proving a property of every member of the class "the clause
  and the step's other hypotheses", which is role K's wording. A4.3's classification as MC, the
  input to #1454 PM-D4, rests on this reading.
- No observation was added. No computation was run.

## 10. Verification status and remediation (§A.46 item 4)

- **Status.** Every row is [W] over [P], [K] and [R] inputs at their stated layers. No row is
  established. The two [W] structural statements are the A6.2 ⇔ A5 equivalence and the A3
  redundancies. Each could be kernel-checked by a short Lean lemma; that is not done here and would
  need separate approval.
- **Accountable Issue:** #1480.
- **Remediation:** the result review (`PM-PLAN.md` §9), then the owner's decision on landing and on
  the routed findings.

## 11. Off-`main` references (§A.42 item 8)

- **PR #1700 at `4a3d470a`** (the plan and evidence audit executed here): provenance. Both files are
  reproduced byte-identically from the plan's own record and are needed on `main` with this record
  if it lands.
- **PR #1695 (`cf919bedf`):** provenance only. No row uses its content. The A6 rows rest on
  `BackgroundIndependence.lean`, `A6Instantiation.lean` and `HexLatticeGas.lean` on `main`.
- **Owner comments** (#1480 c.7311093449 and c.7311651477; #1049 c.7306540086; #1169
  c.7270129153): provenance for authorization and settled status.

## 12. Disposition of the result review (ACCEPT WITH NITS)

No classification changed under R1–R8.

| Finding | Disposition | Where |
|---|---|---|
| R1 ("observationally idle" assigned on a one-directional argument) | Accepted. A3.1, A4.1 and A4.3 are recorded as not forced, with AW-PM-2 stated as non-establishability; AW-PM-2 states that it supplies one direction only; summary item 4 corrected. A2.1 and A2.5 keep idle through Main:82 item (1), which supplies both directions | §0 item 4, §4.2, §4.3, §6 |
| R2 (A2.4 idle conflicts with Main:62's example) | Accepted. A2.4 is recorded as not forced, with Main:62's two one-step matrices; class MC unchanged | §4.1 |
| R3 (DV-1's ground) | Accepted. DV-1 rests on the plan's warrant clause; the calibration consequence is kept as a remark | §2, §9 |
| R4 (record the selection-step reading) | Accepted as DV-3 | §9 |
| R5 (Sub:98 anchor attribution; A4.1 coupled sector) | Accepted. The attribution is finding F7 (#1029 with F6, or #1028); A4.1's coupled-sector status is anchored | §4.3, §7 |
| R6 (A6.2's admissibility statement) | Accepted. Sub:100 cited; the hexagonal gas and the rounded rule kept as witnesses that non-additive substrata exist | §4.4 |
| R7 (F2's wording) | Accepted. Narrowed to results that use A6 in its formalized form; the observer-level carrier excluded | §7 |
| R8 (Str:993; DV-2 sample) | Accepted. Str:993 added to F1; the reviewer's sample check recorded in DV-2 | §3, §7 |
