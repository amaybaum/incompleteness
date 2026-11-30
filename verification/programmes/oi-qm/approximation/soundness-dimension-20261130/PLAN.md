# OI-QM-APPROX-1, SD-1: dimension dependence of the soundness constant

Plan, written before any argument of this unit. Status of every question here: **open**. The plan
is recorded, not frozen (§A.50 item 5); it takes effect only after independent plan acceptance.

- **Accountable home:** #1216 (OI-QM-APPROX-1), programme #1169. Open node O1 of unit 2
  (`../unit2/REPORT-r3.md` §8: "Optimal dimension dependence of the soundness constant (upper
  N(m+1)δ, lower of order δ)"). Record directory `soundness-dimension-20261130/`, branch
  `research/approx-1216-next-20261130`.
- **Authorization:** #1216 comment 7272838097 (owner `amaybaum`, posted 2026-11-30T08:22:55Z):
  bounded paper-only unit; Claude writer; plan accepted independently before any argument. No
  computation of any kind, no new premise, no manuscript change, no merge.
- **Pinned source:** `main` = `bfb66ac35435cb89bcb898167a103d3132d641a9`. Selection of O1 and the
  searches: `EVIDENCE.md` beside this file.
- **Goal link (§A.47).** Serves #1216 Level B ("one reusable mechanism and rule family approximates
  a whole specified class of experiments, including adaptive measurement and composition"). The
  unit decides whether the soundness half of Direction 1 admits a precision bound uniform in the
  carrier dimension, the first link of a size-uniform form of the stability of the operational
  characterization (row D13). It does not decide whether OI supplies the δ-conditions.

## 1. Setting (inherited unchanged)

From `../unit2/PLAN.md` §1–§3: carrier A, |A| = d; levels n ≥ 1, carrier dimension N = d·n, and
the system; complex matrix kinematics taken as given; `FiniteOperationalTheory` with its six rules
exact; "quantum instrument" = `IsFiniteEndomorphicKrausInstrument`; the family norm
‖F‖ = sup_{X≠0} Σ_a ‖F_a(X)‖₁/‖X‖₁ over all complex matrices; the δ-forms V_δ, I_δ, L_δ, U_δ,
C_δ and the notation C_δ[M, Λ]. Write V_δ[M, Λ], I_δ[M, Λ] for the two δ-forms restricted to
families with at most M outcomes and levels in Λ; "all" means every level and the system.

For an available family F at level n: dist_Q(F) := inf ‖F − J‖ over quantum instruments J at level
n with the same outcome set.

## 2. Questions (quantifiers and dependences declared now)

**Q-S (primary).** For a fixed outcome bound m ≥ 1, consider the two statements:

- **S⁺(m):** there exist c_m < ∞ and δ_m > 0 such that for all d ≥ 1, n ≥ 1, all δ ∈ (0, δ_m], all
  `FiniteOperationalTheory` T satisfying V_δ[m, all] and I_δ[m, all], and all available F at level
  n with at most m outcomes: dist_Q(F) ≤ c_m·δ.
- **S⁻(m):** for all c < ∞ and δ′ > 0 there exist d, n, δ ∈ (0, δ′], a `FiniteOperationalTheory` T
  satisfying V_δ[m, all] and I_δ[m, all], and an available F at level n with at most m outcomes,
  such that dist_Q(F) > c·δ.

S⁺(m) and S⁻(m) are logical complements. They are answered with separate evidence: S⁺ by a proof,
S⁻ by an explicit construction verified against every hypothesis. Neither is evidence for the
other's failure except by an actual proof or construction. A proof of S⁺ states the level set it
actually uses (Theorem 2 uses {n, N·n}); a construction for S⁻ must meet the hypotheses at every
level and on the system.

**Q-S full (strengthening of S⁻).** Whether an S⁻ construction can also satisfy
C_δ[max(m, 2), all] (all five δ-forms). Only such a construction bears on Direction 1 (Theorem 4),
whose hypothesis is the full conjunction.

**Q-C (secondary, not required by the stop rule).** The same dichotomy for the coverage constant
of Theorem 3 (ε_c ≤ (3k+2)δe^{(3k+1)δ}, k = ⌈log₂(mN²)⌉) under C_δ[max(m, 2), all]: is every
quantum instrument at level n within c′_m·δ of an available family, with c′_m independent of d, n?

**Declared dependences.**
- ε: the quantity is the ratio dist_Q(F)/δ; the target bound is linear in δ. The regime of
  interest is δ·N ≤ 1, since dist_Q is bounded by a constant of order 1 + mδ for every δ.
- Resources: the constant must not depend on d or n; δ_m must not depend on d or n (Theorem 2's
  condition δ(N(m+1)+1) < 1 does). The hypothesis level set may depend on n, and its use is
  recorded.
- Horizon: none in Q-S. Theorem 4's dependence on K, M_C ≤ ½((1+ε₁)^K − 1), is unchanged and is
  not studied.
- Structure rules: Theorem 2 uses none (`../unit3/REPORT-r3.md` §4: "ε_s … does not depend on η").
  A construction for S⁻ must be a `FiniteOperationalTheory` (η = 0), which also places it in every
  η-class.

## 3. Decision rule (first match, fixed now; not relaxed)

Verdict text is generated from what is derived, and only over green controls (§4).

| Line | Condition | Printed outcome |
| --- | --- | --- |
| D1 | S⁺(m) proved for every m ≥ 1 | "Soundness is dimension-free: dist_Q(F) ≤ c_m·δ for δ ≤ δ_m", with c_m, δ_m and the level set used |
| D2 | S⁻(m) for some m, by a construction meeting Q-S full | "Under the five δ-forms, the soundness half of Direction 1 is not uniform in the carrier dimension", with the growth rate obtained |
| D3 | S⁺(m) proved for every m under C_δ[max(m, 2), all] (not under V ∧ I alone) | "Soundness is dimension-free under the full conditions"; V ∧ I alone recorded separately |
| D4 | S⁻(m) for some m, construction meeting V ∧ I only | "V and I alone do not give dimension-free soundness; the full-condition question is open" |
| D5 | A proved bound f(N)·δ with f(N)/N → 0, f unbounded or not shown bounded | "Improved dimension dependence; uniformity open", with f |
| D6 | none of the above | "Open", with the gap stated as a named node |

A result for some m but not all is printed per m. Any proved result not selected by the first
match is recorded beside the verdict and does not change it. D1 and D2 cannot both hold; if both
appear to, the unit stops and reports the contradiction.

## 4. Controls

| ID | Check | Known answer |
| --- | --- | --- |
| C0a | Theorem 2's chain as written in unit 2 (through N2) reproduces ε_s = δ(4N(m+1)+3) under δ(N(m+1)+1) < 1; at d = 2, m = 2 on the system, η = 7δ and ε_s^{sys} = 28δ (`../unit2/REPORT-r3.md` §3.4) | reproduced symbol by symbol |
| C0b | Unit 3's statement that soundness is η-independent is unchanged; no hypothesis of Theorems 3η, 4η is altered | unchanged |
| C0c | No hypothesis or constant of the converse results (unit 2 Theorem 8, unit 3 Corollary 7c and Theorem 8η, Theorems G and U, Theorem D) is used or changed | unchanged |
| K1 | Exact QM (T = Q) | δ = 0, dist_Q = 0 |
| K2 | Rescaled QM T_s (unit 3 D1, partially verified): I holds exactly, V with δ = s, dist_Q = s; T_s lies in class(η) with η_r ≤ s(1+s), not in the `FiniteOperationalTheory` class of Q-S | ratio 1: no constant below 1 holds for V ∧ I alone over class(η); T_s is not a witness for S⁻ |
| K3 | T_dec (unit 2 Theorem 5) | outside the hypotheses: I_δ fails for δ < 1/2 |
| K4 | T_alg (Proposition 1), T^{(L)} (Proposition 9) | every available family is an instrument; dist_Q = 0 |
| K5 | The transpose mixture (1−λ)id + λθ (unit 2 §3.5 item 3) | not a witness of growth with N; any S⁻ candidate is checked not to reduce to it |
| CC-T1 | Hypothesis loading: "every available family is within δ of a quantum instrument" gives S⁺ with c = 1 trivially; the (M3)/Q0 test (no reference to the quantum instrument set) is applied to every hypothesis an S⁺ proof uses | the loaded hypothesis is rejected; V_δ, I_δ, L_δ, U_δ, C_δ pass |
| CC-T2 | Preloaded table: Level A's comb (Main:492–:494, :610) reproduces any fixed finite experiment's law exactly from a prior carrying the quantum conditionals; T = Q per level reproduces every law | neither instantiates or decides Q-S; no verdict line is triggered by a finite list of theories, levels or laws (finite test ⇒ universal claim is barred) |

A failed or vacuous control voids the verdict; the unit then stops and reports.

## 5. Provenance, support layers, and outcomes fixed in advance

**Provenance.** Prior corpus: the setting, δ-forms, Theorems 2–4, 3η, 4η, the examples of K2–K5
(units 2, 3). Standard external [O]: Choi–Jamiołkowski correspondence, Stinespring and Kraus
forms, the diamond norm and Smith's stabilization at ancilla dimension equal to the input dimension
(Kitaev 1997; Johnston–Kribs–Paulsen 2009; Paulsen 2002; Watrous 2009, 2018). New to the corpus:
the quantified statements S⁺, S⁻, Q-S full and Q-C in §2, and whatever the unit derives.

**Support layers.** [K] the definitions of `FiniteOperationalTheory`,
`IsFiniteEndomorphicKrausInstrument` and the five conditions, and the exact template
`cp_of_valid_inert` (OB/OperationalValidity.lean). [P-main] Main:574 (setting) and the unit 2/3
records (reviewed paper derivations, partially verified). [O] as above, each used for its named
statement. [P-here] every new step, unreviewed until the result review.

**Outcomes fixed in advance.**
1. At every fixed (d, n), soundness holds with c = 4N(m+1)+3 (Theorem 2); Q-S asks only about
   uniformity.
2. Over class(η), V ∧ I alone admit no constant below 1 (K2); for the `FiniteOperationalTheory` class of Q-S no lower bound on c_m is fixed in advance.
3. S⁺(m) under V ∧ I implies it under the full conditions; D1 excludes D2.
4. The converse records are unchanged whatever the outcome (C0c).
5. The writer's prior exposure, disclosed: before this plan, while reading the records, the writer
   noted that both dimension factors on `main` (N2 in Theorem 2, N3 in Theorem 8) convert between
   the induced trace norm and its stabilized form; considered informally whether gauge conjugates
   or transpose mixtures could witness growth with N; and considered whether the coverage factor
   could be shortened through a single wider readout, seeing an obstacle in coarse-graining. No
   derivation was written, and no outcome is anticipated.
6. The literature search (`EVIDENCE.md` §5) found no bibliographic record deciding Q-S.

## 6. Order of work and stop condition

1. Literature step before any closure attempt (§A.31, Step 4): bibliographic records on
   approximately completely positive maps in the induced trace norm; a found result is cited for its
   stated content only and the unit records whether it decides Q-S.
2. Controls C0a–C0c, K1–K5, CC-T1–CC-T2.
3. Q-S at m = 1 (single-outcome, trace clause), then m = 2, then general m; depth-first, each branch
   closed by a written check (§A.31). A branch favourable to the framework is pressure-tested before
   it is accepted.
4. Q-S full, if S⁻ is reached. Q-C only if effort remains.

**Stop** at the first matching line of §3 for Q-S at every m; or after three consecutive passes
with no NEW finding (§A.31), printing D5 or D6 with the gap named; or on a failed control or a
contradiction (§3). Partial results are recorded with their scope. The unit does not extend to O4,
UN1-a or any other node.

## 7. What this unit does not establish

- That OI, or any finite mechanism, supplies V_δ, I_δ or any δ-form (O5), or the complex matrix
  kinematics (O6).
- Size uniformity of Direction 1 as a whole: that also needs Q-C.
- Any converse statement, including O4 (level-uniform converse) and UN1-a.
- Level B, or a Level-A statement at finite register precision (#945).
- A physical error model: the δ-forms are the corpus's mathematical relaxation, not a measured
  apparatus specification; agreement or disagreement with diamond-norm error budgets is not tested.
- Any claim about K → ∞, or with preparations other than inputs (O7).
- Any premise, manuscript change or independent verification; a model review of the result is
  evidence of review only (§A.46 item 8).
