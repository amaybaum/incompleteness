# OI-QM-APPROX-1, SD-1: dimension dependence of soundness from V ∧ I

Plan, revision 2, written before any argument of this unit. Status of every question here:
**open**. The plan is recorded, not frozen (§A.50 item 5); it takes effect only after independent
plan acceptance. Revision 2 applies the re-review of revision 1 (REVISE, minor); revision 1
applied the independent plan review of r0 (REVISE). The item map is `RESPONSE.md`.

- **Owner confirmation:** O1 for SD-1 confirmed by the owner (`amaybaum`), "as already
  authorized" (2026-11-30, coordinating conversation; a GitHub record is cited when the record
  lands). UN1-a stays open and deferred.
- **Accountable home:** #1216 (OI-QM-APPROX-1), programme #1169. Open node O1 of unit 2
  (`../unit2/REPORT-r3.md` §8: "Optimal dimension dependence of the soundness constant (upper
  N(m+1)δ, lower of order δ)"). Record directory `soundness-dimension-20261130/`, branch
  `research/approx-1216-next-20261130`.
- **Authorization:** #1216 comment 7272838097 (owner `amaybaum`, posted 2026-11-30T08:22:55Z):
  bounded paper-only unit; Claude writer; plan accepted independently before any argument. No
  computation of any kind, no new premise, no manuscript change, no merge.
- **Pinned source:** `main` = `bfb66ac35435cb89bcb898167a103d3132d641a9`. Selection of O1, the
  dimension dependence of each landed result and the searches: `EVIDENCE.md` beside this file.
- **Goal link (§A.47).** Serves #1216 Level B ("one reusable mechanism and rule family approximates
  a whole specified class of experiments, including adaptive measurement and composition"). The
  unit decides whether soundness from V ∧ I admits a bound uniform in the carrier dimension, in the
  family induced trace norm. That is a link of the Theorem-2 route to a size-uniform Direction 1.
  It does not decide size uniformity of Direction 1 as a whole, the diamond-norm form, or whether
  OI supplies the δ-conditions.
- **Scope of the question.** SD-1 bears on mathematical possibility only: whether the δ-forms as
  the corpus states them control distance to quantum instruments independently of size. It bears
  on neither selection nor realization. "Realistic finite precision" (the owner's objective) is
  the motivation, not a result of the unit: the δ-forms put one δ on every available family at
  every carrier size, global operations included, which is not a per-operation local-gate error
  model.

## 1. Setting (inherited unchanged)

From `../unit2/PLAN.md` §1–§3: carrier A, |A| = d; levels n ≥ 1, carrier dimension N = d·n, and
the system; complex matrix kinematics taken as given; `FiniteOperationalTheory` with its six rules
exact; class(η) as in `../unit3/PLAN.md` §2; "quantum instrument" =
`IsFiniteEndomorphicKrausInstrument`; the δ-forms V_δ, I_δ, L_δ, U_δ, C_δ and the notation
C_δ[M, Λ]. Write V_δ[M, Λ], I_δ[M, Λ] for the two δ-forms restricted to families with at most M
outcomes and levels in Λ; "all" means every level and the system.

**Norm of the conclusion (declared now).** dist_Q(F) := inf ‖F − J‖ over quantum instruments J at
level n with the same outcome set, where ‖F‖ = sup_{X≠0} Σ_a ‖F_a(X)‖₁/‖X‖₁ is the family induced
trace norm, not stabilized. Reason: it is the norm of Theorem 2's conclusion and of the hybrid
bound N4 through which Theorem 4 turns soundness into a history-law bound at a level, so a verdict
enters Direction 1 at each level unchanged, and control C0a compares like with like. Every printed
verdict names this norm.

**Consequences of the choice, fixed by the norm inequality ‖·‖ ≤ ‖·‖_⋄ alone.** An S⁻ result in
the induced norm is also an S⁻ result in the diamond norm. An S⁺ result in the induced norm gives
closeness at each level separately, which is what Theorem 4's history bound at that level uses; it
does not give closeness stable under tensoring with spectators, which composing separately
characterized subsystems needs. The plan review gives (1−λ)id + λθ as an illustration of the gap:
V ∧ I force λ = O(δ/N), so the induced-norm distance is O(δ/N) while the diamond-norm distance is
O(δ). That estimate is not derived here (sanity check K5). The diamond-norm form of Q-S is the
out-of-scope node SD-1-◇ (§7).

## 2. Questions (quantifiers and dependences declared now)

**Q-S, for each fixed outcome bound m ≥ 1.** Two statements:

- **S⁺(m):** there exist c_m < ∞ and δ_m > 0 such that for all d ≥ 1, n ≥ 1, all δ ∈ (0, δ_m], all
  `FiniteOperationalTheory` T satisfying V_δ[m, all] and I_δ[m, all], and all available F at level
  n with at most m outcomes: dist_Q(F) ≤ c_m·δ.
- **S⁻(m):** for all c < ∞ and δ′ > 0 there exist d, n, δ ∈ (0, δ′], a `FiniteOperationalTheory` T
  satisfying V_δ[m, all] and I_δ[m, all], and an available F at level n with at most m outcomes,
  such that dist_Q(F) > c·δ.

S⁺(m) and S⁻(m) are logical complements. They are answered with separate evidence: S⁺ by a proof,
S⁻ by an explicit construction verified against every hypothesis at every level and on the
system. Neither is evidence for the other's failure except by an actual proof or construction.

**Q-S full.** Whether an S⁻ construction can also satisfy C_δ[max(m, 2), all] (all five δ-forms).
Only such a construction bears on Direction 1 (Theorem 4), whose hypothesis is the full
conjunction. Correspondingly S⁺_full(m) is S⁺(m) with C_δ[max(m, 2), all] in place of V ∧ I.

**Q-L (uniformity in the level at fixed d).** S⁺_L(m): for every d ≥ 1 there exist c(d, m) < ∞ and
δ(d, m) > 0, independent of n, with the conclusion of S⁺(m) for all n ≥ 1 and δ ∈ (0, δ(d, m)].
Its hypothesis (V ∧ I, or the full conditions) is stated with any result.

**What every S⁺-type proof records.**
- The level set it uses (Theorem 2 uses {n, N·n}).
- The structure rules it uses. A proof that uses no structure rule is stated for every class(η)
  (class(η) contains `FiniteOperationalTheory`), and its constant is then at least 1, by K2. A
  proof that uses a rule (for example feed-forward, coarse-graining or discard) is stated for
  `FiniteOperationalTheory` only.

**Declared dependences.**
- ε: the quantity is the ratio dist_Q(F)/δ; the target bound is linear in δ.
- Resources: in S⁺ the constant and δ_m are independent of d and n (Theorem 2's condition
  δ(N(m+1)+1) < 1 is not); in Q-L they are independent of n. The hypothesis level set may depend
  on n, and its use is recorded.
- Horizon: none in Q-S. Theorem 4's dependence on K, M_C ≤ ½((1+ε₁)^K − 1), is unchanged and is
  not studied.
- Structure rules: Theorem 2 uses none (`../unit3/REPORT-r3.md` §4: "ε_s … does not depend on
  η"). An S⁻ construction is a `FiniteOperationalTheory` (η = 0), which places it in every
  η-class.

## 3. Decision rule (fixed now; not relaxed)

The rule is applied **separately for each m**, first match, to Q-S and Q-L at that m. Verdict text
is generated from what is derived, only over green controls (§4), and names the norm of §1.

| Line | Condition at m | Printed outcome |
| --- | --- | --- |
| D1 | S⁺(m) proved | "In the family induced trace norm, soundness from V ∧ I is dimension-free at outcome bound m: dist_Q(F) ≤ c_m·δ for δ ≤ δ_m", with c_m, δ_m, the level set, the rules used and the theory class |
| D2 | S⁻(m) by a construction meeting Q-S full | "In the family induced trace norm (hence also in the diamond norm), under the five δ-forms, soundness at outcome bound m is not uniform in the carrier dimension", with the growth rate in (d, n) obtained |
| D3 | S⁺_full(m) proved, S⁺(m) not proved | "In the family induced trace norm, soundness is dimension-free at outcome bound m under the full conditions; under V ∧ I alone it is [disproved, by a construction meeting V ∧ I only / open]", the bracket chosen by what is derived, with the same particulars as D1 |
| DL | S⁺_L(m) proved (under V ∧ I or the full conditions, stated) | "In the family induced trace norm, soundness at outcome bound m is uniform in the level at each fixed d", with c(d, m), δ(d, m) and the hypothesis |
| D4 | S⁻(m) by a construction meeting V ∧ I only, and S⁺_full(m) not proved | "In the family induced trace norm (hence also in the diamond norm), V and I alone do not give dimension-free soundness at outcome bound m; the full-condition question is open" |
| D5 | a proved bound dist_Q(F) ≤ f(d, n, m)·δ for all δ ∈ (0, δ_*(d, n, m)], with sup{f(d, n, m)/(d·n) : d·n ≥ M} → 0 as M → ∞ at fixed m (equivalently, f/(d·n) → 0 along every sequence of (d, n) with d·n → ∞), and f not shown bounded | "In the family induced trace norm, improved dimension dependence at outcome bound m; uniformity open", with f and δ_* |
| D6 | none of the above | "Open at outcome bound m", with the gap stated as a named node |

**Combining the per-m verdicts.** The work decides m = 1, then m = 2, then general m (§6). The
record prints one verdict per decided m and, for each line, the set of m at which it holds. A line
is stated "for every m ≥ 1" only when one proof or construction covers every m. No monotonicity
in m is assumed. Every m not decided prints D6. Any proved result not selected by the first match
at its m is recorded beside the verdict and does not change it. The following pairs cannot both
hold at one m; if one appears to, the unit stops and reports the contradiction:
- S⁺(m) proved and an S⁻(m) construction (D1 against D2 or D4);
- S⁺_full(m) proved and a construction meeting Q-S full;
- S⁺_L(m) proved under a hypothesis and a construction meeting that hypothesis whose distance
  ratio grows in n at some fixed d.

## 4. Controls and sanity checks

**Controls.** A failed or vacuous control voids the verdict; the unit then stops and reports.

| ID | Check | Known answer |
| --- | --- | --- |
| C0a | Theorem 2's chain as written in unit 2 (through N2) reproduces ε_s = δ(4N(m+1)+3) under δ(N(m+1)+1) < 1; at d = 2, m = 2 on the system, η = 7δ and ε_s^{sys} = 28δ (`../unit2/REPORT-r3.md` §3.4) | reproduced symbol by symbol |
| C0b | Unit 3's statement that soundness is η-independent is unchanged; no hypothesis of Theorems 3η, 4η is altered | unchanged |
| C0c | No hypothesis or constant of the converse results (unit 2 Lemma 7 and Theorem 8, unit 3 Corollary 7c, Lemma 7η and Theorem 8η, Theorems G and U, Theorem D) is used or changed; these results are ruled out as proof steps for S⁺, S⁺_full and S⁺_L, whose hypotheses do not include M_C | unchanged |
| K2 | Rescaled QM T_s (unit 3 D1, partially verified): I holds exactly, V with δ = s, dist_Q = s; T_s lies in class(η) with η_r ≤ s(1+s), not in the `FiniteOperationalTheory` class of Q-S | ratio 1: a rule-free S⁺ constant is at least 1; T_s is not a witness for S⁻ |
| K3 | Countercontrol for arguments that do not use I_δ: T_dec (unit 2 Theorem 5) satisfies V, U, C and L exactly, θ_n is available at level n, and θ_n has positive distance from the quantum instruments at level n (unit 2 §4.1), while I_δ fails for δ < 1/2 | an argument whose steps hold for T_dec would give dist_Q(θ_n) = 0 and is rejected; every S⁺ proof identifies its use of I_δ |
| CC-T1 | Hypothesis loading: "every available family is within δ of a quantum instrument" gives S⁺ with c = 1 trivially; the (M3)/Q0 test (no reference to the quantum instrument set) is applied to every hypothesis an S⁺ proof uses | the loaded hypothesis is rejected; V_δ, I_δ, L_δ, U_δ, C_δ pass |
| CC-T2 | Preloaded table: Level A's comb (Main:492–:494, :610) reproduces any fixed finite experiment's law exactly from a prior carrying the quantum conditionals; T = Q per level reproduces every law | neither instantiates or decides Q-S; no verdict line is triggered by a finite list of theories, levels or laws (finite test ⇒ universal claim is barred) |

**Sanity checks** (outside the void clause; a mismatch is recorded and investigated, not used to
void):
- K1: exact QM (T = Q) has δ = 0 and dist_Q = 0.
- K4: T_alg (Proposition 1) and T^{(L)} (Proposition 9): every available family is an instrument,
  dist_Q = 0.
- K5: the transpose mixture (1−λ)id + λθ. Its known answer (unit 2 §3.5 item 3, "a lower bound of
  order δ only"; the plan review's estimate λ = O(δ/N)) is an unproved inherited assertion. It is
  derived in step 2; until then it is not used as a known answer, and any S⁻ candidate is checked
  not to reduce to it.

## 5. Provenance, support layers, and outcomes fixed in advance

**Provenance.** Prior corpus: the setting, δ-forms, Theorems 2–4, 3η, 4η, Lemma 7 and the examples
of K2–K5 (units 2, 3). Standard external [O]: Choi–Jamiołkowski correspondence, Stinespring and
Kraus forms, the diamond norm and Smith's stabilization (Kitaev 1997; Johnston–Kribs–Paulsen 2009;
Paulsen 2002; Watrous 2009, 2018). New to the corpus: the quantified statements S⁺, S⁻, S⁺_full,
S⁺_L in §2, and whatever the unit derives.

**Support layers.**
- [K]: the definitions of `FiniteOperationalTheory`, `IsFiniteEndomorphicKrausInstrument` and the
  five conditions; the exact template `cp_of_valid_inert` (OB/OperationalValidity.lean).
- [P-main]: Main:574 (setting and the five conditions).
- [P-rec]: the unit 2 and unit 3 records, reviewed paper derivations recorded as partially
  verified, not independently verified.
- [O]: as above, each used for its named statement.
- [P-here]: every new step, unreviewed until the result review.

**Conditionality (§A.46 item 7).** Any result of this unit that uses an inherited step is stated
as conditional on it. This covers N1–N5, T_dec, T_s and Theorem 2's chain, including N2, which
`../unit2/PRESERVATION.md` §3 records as "checked by the first review by recall only".

**Outcomes fixed in advance.**
1. At every fixed (d, n), soundness holds with c = 4N(m+1)+3 for δ with δ(N(m+1)+1) < 1
   (Theorem 2); Q-S asks only about uniformity.
2. Over class(η), V ∧ I alone admit no constant below 1 (K2); for the `FiniteOperationalTheory`
   class of Q-S no lower bound on c_m is fixed in advance.
3. S⁺(m) implies S⁺_full(m) and S⁺_L(m); D1 excludes D2 at the same m.
4. An S⁻ result in the induced norm transfers to the diamond norm; an S⁺ result is not shown to
   transfer (§1).
5. Under the M_C hypothesis, map-level soundness is already dimension-free (Lemma 7); Q-S concerns
   V ∧ I only.
6. The converse records are unchanged whatever the outcome (C0c).
7. The writer's prior exposure, disclosed as it happened: before this plan, while reading the
   records, the writer noted that both dimension factors on `main` (N2 in Theorem 2, N3 in Theorem
   8) convert between the induced trace norm and its stabilized form; considered informally whether
   gauge conjugates or transpose mixtures could witness growth with N; and considered whether the
   coverage factor could be shortened through a single wider readout, seeing an obstacle in
   coarse-graining. No derivation was written, and no outcome is anticipated.
   **Correction (r1):** only N3 is that conversion. Theorem 2's factor N comes from normalizing
   the Choi state J/N before N2, the Choi bound ‖Φ‖_⋄ ≤ ‖J‖₁, is applied. The landed results also
   carry Theorem 3's log₂(mN²) and Theorem 3η's factor 2d. The norm-conversion idea is a candidate
   mechanism, not a finding.
8. As for the uniform-norm-control record, the commit order of this plan certifies only that the
   decision rule precedes the report, not that no derivation had started.
9. The literature search (`EVIDENCE.md` §5) found no bibliographic record deciding Q-S.

## 6. Order of work and stop condition

1. Literature step before any closure attempt (§A.31, Step 4): bibliographic records on
   "physical implementability", "Choi negativity", "distance of Hermitian-preserving
   trace-preserving maps to CPTP", "almost completely positive", "approximately completely
   positive", "stability of complete positivity". A found result is cited for its stated content
   only, and the unit records whether it decides Q-S.
2. Controls C0a–C0c, K2, K3, CC-T1, CC-T2; sanity checks K1, K4 and the derivation of K5.
3. Q-S and Q-L at m = 1 (single-outcome, trace clause), then m = 2, then general m; depth-first,
   each branch closed by a written check (§A.31). A branch favourable to the framework is
   pressure-tested before it is accepted.
4. Q-S full, if S⁻ is reached at some m.

**A pass** is one numbered branch node of §A.31's depth-first walk, closed by a written check
(algebra or citation) whose verdict is recorded at the node and classified NEW, POSITIVE,
ELABORATING, CONFIRMING or BORDERLINE.

**Stop** at a first-match line for every m the work reaches (m = 1, m = 2, general m); or after
three consecutive passes none of which is classified NEW, printing D5 or D6 at each undecided m
with the gap named; or on a failed control or a contradiction (§3). Partial results are recorded
with their scope. The unit does not extend to O4, UN1-a or any other node.

## 7. What this unit does not establish

- That OI, or any finite mechanism, supplies V_δ, I_δ or any δ-form (O5), or the complex matrix
  kinematics (O6).
- **SD-1-◇ (out of scope, named node):** Q-S with dist_Q in the diamond norm. Only the transfer of
  §1 (S⁻ transfers, S⁺ does not) is recorded.
- **SD-1-C (out of scope, named node):** the coverage constant's log₂(mN²) factor (Theorem 3).
  Size uniformity of Direction 1 as a whole needs SD-1-C as well as an S⁺-type verdict here.
- Any converse statement, including O4 (related: its only dimension constant is N3's) and UN1-a
  (open and deferred).
- Level B, or a Level-A statement at finite register precision (#945).
- A physical error model, or any selection or realization claim (header, "Scope of the
  question").
- Any claim about K → ∞, or with preparations other than inputs (O7).
- Any premise, manuscript change or independent verification; a model review of the result is
  evidence of review only (§A.46 item 8).
