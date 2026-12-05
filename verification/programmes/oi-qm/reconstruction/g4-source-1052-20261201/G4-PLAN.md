# G4-SOURCE (#1052): bounded research plan

**Standing.** Plan draft 1, model-written by the designated writer.
- Draft 0 was independently reviewed: REJECT, text-only fixes, delta review sufficient. This
  draft applies the review; §11 records how each finding was handled.
- Planning only: nothing here is executed, computed, committed or adopted.
- Companion: `G4-AUDIT.md`, which holds the inventory, the objects O1–O4, the derivations W1–W7
  and W2b, and findings F1–F6.
- Base: `main` at `2bfc567198786d1b881d2963946e176d51e5a86f`. Line references are as in the
  audit.

- **Authorization.** Owner `amaybaum`, #1052 comment 7311652634 (2026-12-01T12:47:31Z): "Start
  bounded G4-SOURCE planning, respecting existing writer assignments and concurrency limits."
  The same record: "Minimize verification and procedural complexity. No new universal physical
  premise is adopted." Execution of any part needs the owner's separate approval after the delta
  review. Computations (§7) need their own approval.
- **Goal link (§A.47).** #1052 (High), serving #914 (OI ↔ QM, highest priority).
  - The unit decides whether the phase-locking lemma's spectral conditions, (G2) and (G4), hold
    for an observer-level Hamiltonian that OI specifies, for linear and nonlinear rules.
  - If they do not, it decides whether a condition stated differently carries the
    reconstruction, or what input would be needed.
  - It moves no #914 row directly. It bears on the continuous-time uniqueness of the
    reconstructed Hamiltonian, which `Main:348`, `GR:174`–`GR:186` and the gauge unit (#1694)
    consume.
- **Premises (§A.29, "Introduce, then challenge").** No premise is adopted.
  - Where a question needs an assumption (a branch of the logarithm, a complex structure J), it
    enters as a local named hypothesis of that question.
  - Each is stated first as the physical property it describes, with its support recorded at the
    mathematical, physical and empirical levels.
  - Its ability to produce (G4) is not physical support.
- **Already routed.** The counterexample W7 to `Main:264`'s single-cycle parenthetical
  (audit F2) went to the owner as a correction candidate. The correction is now on PR #1702
  (commit `395ad12a` and its successor). It is not part of this plan.

## 1. Fixed definitions

- **Conditions.** (G1)–(G4) exactly as `Main:232` and [K] `TriangleGeneric`. In this unit's
  records, "(G4)" means (G4) of the phase-locking lemma (audit F4).
- **Objects** (audit §3):
  - O1: a generator Ĥ of U_φ on the full finite carrier;
  - O1-dil: its ancilla-marginal reading;
  - O2: Ĥ_eff = Tr_H[(1⊗ρ_H)Ĥ], equal up to a scalar shift to H_V + Tr_H[V_int(1⊗ρ_H)];
  - O3: a Hermitian H' reproducing T(t);
  - O4: the kernel path `driveQ`, which has no group law;
  - L_obs: the field-level operator, EMERGENT-LIN's object, used only in Q4 and Q6.
- **Class 𝒦.** φ a bijection of a finite carrier 𝒞_V × 𝒞_H, linear or not; |𝒞_V| = n ≥ 3; ρ_H
  any real probability on 𝒞_H (uniform by default). 𝒦_even is the subclass of even permutations,
  and 𝒦_rev the subclass of (xiii) rules, which are reversible.
- **Branch rules.** Every statement names the rule it uses.
  - **B-REAL:** Ĥ = iA with A a real antisymmetric logarithm of U_φ. It exists iff φ is even.
  - **B-PRIN:** the principal branch, with eigenphases in (−π, π]. It equals B-REAL iff φ has
    no even-length cycles.
  - **B-ANY:** any Hermitian Ĥ with e^{−iĤ} = U_φ.
- **Continuous Hamiltonian-flow models** (`Main:159`, `GR:298`) are out of scope except as a
  remark in Q1. Their generators have continuous spectrum in general, outside the
  finite-dimensional lemma.

## 2. Questions, in depth-first order

Each question has three outcomes. A question starts only once the questions it depends on have
a recorded outcome.

**Q1. Symmetry obstructions (first; short, since most of it is in hand).**
- **(a) B-REAL.** On 𝒦_even under B-REAL, is the spectrum of O1, O1-dil and O2 symmetric about
  0, so that (G2) fails for n ≥ 3 and (G4) fails for n ≥ 4, with (G4) holding at n = 3 (W2)?
  Include the parity theorem, and the even-cycle case where B-REAL needs a ±π pairing.
- **(c) Time reversal (W2b).** On 𝒦_rev under B-PRIN, does U_R Ĥ U_R = −Ĥ hold off the −1
  eigenspace?
  - Does it descend to O2 when R = R_V ⊗ R_H and ρ_H is R_H-invariant? With an even cycle,
    B-PRIN gives Ĥ = Ĥ_s + πP_W with P_W commuting with U_R, so no descent is assumed there.
    This case, odd φ included, is decided here and by K1.
  - What happens on the −1 eigenspace, and for partitions that split a site's two time slices
    (the companion realization of `SM:252`)?
- **Outcomes, per part.**
  - *OBSTRUCTION:* proved on the stated class and branch rule, with exact n thresholds.
  - *NEGATIVE:* a member of the stated class with an asymmetric spectrum, or an error in the
    setup.
  - *INCONCLUSIVE:* the gap named.
- **Also recorded:**
  - from (a), that −Ĥ* = Ĥ, so the lemma's antiunitary alternative is trivial on B-REAL;
  - that W2 and W2b do not cover O4.
- **Q1(b) is closed by W7** (audit §4), a hand-checked counterexample routed to the owner. P1
  only confirms that W7 sits inside Q1(a)'s proof as its n = 3 instance.

**Q2. What breaks the symmetry, and what it costs** (W3; after Q1). For each route, does it
yield an observer-level object satisfying (G1)–(G4), and on which input?
- **(a) Non-real branches under B-ANY.** Does T(t) at non-integer t depend on the branch, so
  that (G2)/(G4) become conventions of the interpolation? Do non-real branches escape W2b?
- **(b) Odd φ.** No real generator exists. Does the spectrum away from the −1 eigenvalues stay
  symmetric (W2b), and is the placement of the −1 eigenvalues anything but a convention?
- **(c) A positive-frequency complex structure J.** This consumes #1217's recorded status: a
  candidate off the null modes, conditional on LIN and LIFT, and absent at them. Is there any map
  from the field-level J to the configuration-space objects O1/O2? If so, does the restricted
  generator satisfy (G2)/(G4) generically?
- **(d) The observer partition** (`Main:264`'s mechanism, as PR #1702 rewrites it). Can a
  factorization-breaking symmetry remove an anti-symmetry that factorizes, such as K or a
  factorizing R?
- **(e) O4.** Its non-reality comes from the sign chosen in `unit`. Does any group-law
  interpolation through O4's layers satisfy (G1)? Its layer spectra lie in πℤ.
- **Outcomes, per route:**
  - *SUPPLIES:* with the input named and its support levels stated;
  - *DOES-NOT-SUPPLY*;
  - *OPEN*.
- **Not decided here.** Whether a phase source exists is #914 row 8's question, and whether J is
  physically sourced is #1217's.

**Q3. A reconstruction condition for the real class** (acceptance criterion 2, adapted; the main
mathematics). Take real antisymmetric generators A, so that O(t) = e^{tA} is real orthogonal, with
T(t) = |O(t)|² entrywise and positive frequencies θ₁ < … < θ_r.
- **The conditions:**
  - (G2-R): the only gap coincidences are those forced by the ± pairing;
  - (G4-R): the only three-term relations among gaps of three different pairs are triangle
    identities and relations forced by the pairing.
- **The question.** Does T determine A up to relabelling and conjugation by a diagonal ±1 matrix?
  On this class the shift and the antiunitary branch are trivial.
- **Outcomes.**
  - *PROVED:* with the exact relation of (G4-R) to (G4) and to H-BG stated. (G2) fails on the
    real class, so the lemma and Q3 cover disjoint classes. Whether (G4-R) implies (G4) for the
    positive half is part of the statement.
  - *COUNTEREXAMPLE:* two real generators, not related by those operations, with equal T, both
    satisfying (G2-R) and (G4-R).
  - *OPEN:* the gap named.
- (G4-R) must be stated on the spectrum alone and must not encode the pair matching (#1052). If
  Q1(c) holds, the same question is posed for the R-symmetric class.

**Q4. The test cases of #1052, object by object** (W4; independent of Q1–Q3).
- **Cases:** the ring 2cos(2πk/N), its compression to an interval of n sites, and circulant
  Hamiltonians.
- **Question:** which of (G1), (G2), (G4) fails, for which object (full, partition-compressed,
  reduced), and at what precision (exact or approximate)? The n thresholds are those of Q1(a).
- **Outcomes, per case:** the failing condition named with its proof; *all hold*, with proof; or
  *OPEN*.
- These are single-particle operators, and the record keeps them apart from O1–O4.

**Q5. The coefficient route (the owner's candidate outcome)** (W6; independent of Q1).
- **Question.** Do coefficient-labelled frequency data identify the level pairs without (G4),
  under a condition on eigenvectors that does not encode the matching? An example is W6's
  unitarity sum-rule test, under (G3) and a moduli-genericity condition.
- **Outcomes.**
  - *SUFFICIENT:* a theorem with its condition and its relation to (G4) and H-BG.
  - *OBSTRUCTED:* an exact class, beyond circulants, where the data cannot identify pairs, in
    particular the symmetric classes of Q1, whose mirror levels have conjugate or R-related
    eigenvectors.
  - *OPEN.*
- This answers the owner's protocol item "OI may not need (G4) at all", and is reported as that.
  It does not meet acceptance criterion 2 as written, because its condition is not on the
  spectrum alone.

**Q6. Does nonlinearity change any verdict?** (after Q1, Q4).
- **(a)** Under B-REAL and B-PRIN, is every Q1 verdict independent of linearity of φ? This is
  expected from NL4, and is to be checked, not assumed.
- **(b)** Under B-ANY, does linearity of φ (A5) constrain the cycle structure, including parity,
  in a way that bears on (G1)–(G4) for O1?
- **(c)** Take an observer-level object that EMERGENT-LIN has defined, under exact or
  leading-order NL5. Does the additive structure of W5 force (G2) failure on configuration space?
  Does an interacting (nonlinear) observer law remove it?
- **Outcomes, per part:** *CHANGES* (stated), *DOES-NOT-CHANGE* (proved), *OPEN*.
- Part (c) runs only on a definition that EMERGENT-LIN has recorded. This unit draws no
  linearity conclusion.

## 3. Decision rules (fixed now; mapped to #1052's acceptance outcomes)

- **D-OBS (criterion 3, obstruction).** Applies when Q1(a) is OBSTRUCTION, and no Q2 route is
  SUPPLIES except through a branch convention or a premise absent from `Main:740`'s ledger. The
  report reads:
  - "On 𝒦_even under B-REAL, O1, O1-dil and O2 fail (G2) for n ≥ 3 and (G4) for n ≥ 4.
    `Main:276` fixes no branch, and OI as stated supplies no principle selecting a branch on
    which (G2) and (G4) hold."
  - The Q1(c) clause for 𝒦_rev under B-PRIN is added if Q1(c) is OBSTRUCTION.
  - Each Q2 route is listed with its required input, and the scope exactly as proved.
- **D-WEAK (criterion 2, adapted).** Applies when Q3 is PROVED. The report gives the theorem, the
  relation of (G4-R) to (G4) and H-BG, and the class it covers. It does not claim criterion 2 as
  written ("strictly weaker than (G4)") unless that relation is proved. If D-OBS also holds, the
  two are reported together: the obstruction concerns (G2)/(G4), and the reconstruction is
  recovered on the real class under (G4-R).
- **D-DER (criterion 1, derivation).** Applies only if a Q2 route is SUPPLIES from stated OI
  principles, with every premise status-labelled, the Q4 cases checked against it, and one
  consequence beyond (G4) stated and not used in its construction.
- **D-COEF.** Q5 = SUFFICIENT is reported as an identification result that bypasses (G4), with
  its eigenvector condition. It is not reported as a derivation of (G4).
- **D-INC.** Any other combination. The record names the decisive open step.
- **Standing rules.**
  - Failure on a measure-zero set never counts as a derivation.
  - A finite check never establishes a universal statement.
  - If Q1(a) is NEGATIVE, the unit goes on to Q4, Q5 and Q2(c), with (G4) treated as in
    `Main:264`, and W7 is re-examined at once.
  - A favourable outcome (SUPPLIES, PROVED, SUFFICIENT) gets a second written check by a
    different route before it is recorded (§A.31).
  - An unfavourable outcome (Q1 OBSTRUCTION) must pass C3, C3b and C4 before it is recorded.

## 4. Controls (each can fail; a failed control voids the verdict it guards)

| Id | Guards | Fixture | Fails when |
|-|-|-|-|
| C1 | definitions used in Q1–Q5 | H = [[0, 1, 2i], [1, 1, 3], [−2i, 3, 5]], characteristic polynomial x³ − 6x² − 9x + 9 (irreducible, three real roots). (G1), (G2) and (G3) hold, checked by hand in the review; (G4) follows from (G1) at n = 3 and is not tested here | the written (G1)–(G3) tests reject it |
| C2 | (G4) test | {0,1,4,10,12,17} and {0,1,8,11,13,17} | (G2) is not accepted for both, or (G4) is not rejected for **both** (otherwise `congruent_of_triangleGeneric` would make them congruent, contrary to `Main:238`) |
| C3 | Q1(a) branch dependence and n = 3 threshold | the single 3-cycle, n = 3, m = 1. B-REAL gives levels {−2π/3, 0, 2π/3}; a B-ANY branch shifting the top level by 2π gives {−2π/3, 0, 8π/3} | Q1's argument does not predict (G2) failure for B-REAL; or predicts (G2) failure for the shifted branch (gaps 2π/3, 8π/3, 10π/3 are distinct). That (G4) holds for both spectra follows from (G1) at n = 3 and is a consistency check of the written definition, not a test |
| C3b | Q1(a) parity scope | the single 4-cycle, n = 4, m = 1. It is odd, so no B-REAL branch exists; B-PRIN gives {−π/2, 0, π/2, π} | Q1(a) claims spectral symmetry there (it must not). The spectrum is equally spaced, so (G2) fails for a different reason, which the record must name |
| C4 | Q1 scope | O4: one gate e^{iπtP} with P the rank-one real projection onto (1, −1)/√2 in ℂ² ⊗ ℂ^k, and the corpus's own `driveQ` | Q1(a) or Q1(c) is stated so that it applies to O4 |
| C5 | Q3 nontriviality | a real antisymmetric pair A, DAD with D = diag(1, −1, 1) | the Q3 conclusion distinguishes them (it must identify them) |
| C6 | Q2(c) | a null mode of α = 1/d (#1217) | the route claims a positive-frequency restriction there |

C1–C6 are hand-checkable and need no computation.

## 5. Execution order (paper proofs first)

1. **P1 (Q1).** A short note.
   - Q1(a): the spectral-pairing lemma for B-REAL, the parity theorem, inheritance by O2 and
     O1-dil, and the n thresholds, with W7 as its n = 3 instance.
   - Q1(c): the reversal argument and its factorization condition.
   - Controls C1–C4 and C3b.
   - Stop and report if Q1(a) is NEGATIVE.
2. **P2 (Q2).** Routes (a), (b), (d) and (e) on paper; route (c) against #1217's recorded status.
   Control C6.
3. **P3 (Q4).** Closed-form spectra of the ring, interval and circulant cases.
4. **P4 (Q3).** The real-class reconstruction attempt, starting from `congruent_of_triangleGeneric`'s
   argument on the positive half. Literature check first (audit §7). Control C5.
5. **P5 (Q5).** The coefficient-route attempt.
6. **P6 (Q6).** Parts (a) and (b) on paper; part (c) only on EMERGENT-LIN's recorded definition.
7. **Record.** One result note giving each question's outcome, the decision rule applied, the
   controls' outcomes, and the consumer map below. One independent review of the result.

P3 and P5 do not depend on P1 and may run alongside it if the owner approves them together.

**Consumer map (part of the record; no edits).** If D-OBS holds, each site in audit §2 is listed
with whether its claim still has support, needs narrowing, or is unaffected. Proposed
corrections go to the owner as a separate package and are propagated under §A.25. They compose
with PR #1702's rewrite of `Main:264` and with the correction of W7 already routed (audit F2,
F5).

## 6. Invariant → checkpoint (§A.41)

| Invariant asserted | Checkpoint |
|-|-|
| every statement names its object, class (𝒦, 𝒦_even, 𝒦_rev) and branch rule | header of each question in P1–P6 |
| the n thresholds ((G2) at n ≥ 3, (G4) at n ≥ 4) are stated wherever symmetry is used | C3 and the review item |
| no premise is adopted; local hypotheses carry three support levels | review item |
| verdicts follow §3's rules | the result note cites the rule applied for each question |
| controls pass before a verdict is recorded | C1–C6 and C3b outcomes in the result note |
| no linearity verdict is drawn here | review item, checked against EMERGENT-LIN's record |

## 7. Computations (listed separately; none authorized; all exact, no floating point)

| Id | Purpose | Size | Control |
|-|-|-|-|
| K1 | Q1(c), Q2(b): (G1), (G2), (G4) for O2 under **B-PRIN on all permutations**, odd ones included, on carriers N = 6 (n = 3, m = 2) and N = 8 (n = 4, m = 2), uniform prior. Exact: Ĥ/π has entries in ℚ(ζ_L), with lcm of cycle lengths at most 15. Whether these conditions hold under the principal branch is open, and it decides W2b's descent with even cycles | First reduce by the relabelling symmetry of the partition: Ĥ_eff is invariant, up to a visible permutation, under conjugating φ by S_m on the hidden factor and S_n on the visible factor. The group has order 12 at N = 6 and 48 at N = 8, so the class count is just above 60 and 840 respectively (Burnside), and never more than 720 and 40,320. Then prefilter in floating point and confirm every (G2)/(G4) failure and a sample of passes by exact resultant (squarefreeness of Res_x(p(x), p(x+z))/zⁿ). Bound: under an hour of single-core time, within §A.40's local limits; otherwise run in CI. The floating-point pass only routes cases and decides no verdict | C3, C3b as fixtures |
| K2 | Q3 candidate search: symmetric integer spectra with r ≤ 5 positive frequencies ≤ 40, with and without a 0 level, grouped by equal gap multisets, then checked for (G2-R) and (G4-R). Equal gap multisets are necessary, not sufficient, for equal T, so K2 yields candidates only, each needing a paper check | about 7.6 × 10⁵ to 1.5 × 10⁶ sets; minutes | C2 adapted to the symmetric class |
| K3 | Q4: cyclotomic (G4) coincidences for the ring with N ≤ 30 and the interval with n ≤ 30; the (G1) and (G2) failures are already proved in closed form | under a minute | C1 |
| K4 | optional Lean lemma: a Hermitian matrix of the form i·(real antisymmetric) of size m ≥ 3 does not have distinct gaps (not (G2)); and for m ≥ 4 with distinct eigenvalues, not `TriangleGeneric`. Only if a manuscript statement will cite it. #1052's governance authorizes no Lean execution, so this needs separate approval and runs in CI (§A.40) | one small module | C3's n = 3 spectrum carried as an example satisfying `TriangleGeneric` |

K1–K3 support only the instances computed. They confirm or refute instances of P1, P3 and P4 and
do not replace the paper proofs.

## 8. Coordination

| Thread | Boundary | What passes |
|-|-|-|
| #914 (highest priority) | G4-SOURCE moves no #914 row. It reports to #914 if D-OBS holds, since the reconstruction's uniqueness statement is consumed there | result note link |
| #914 row 8 (phase source from the stated access, status I, `permTheory_phase_ceiling`) | Q2's routes (a)–(c) are phase-source questions. G4-SOURCE records what each route costs for (G1)–(G4), and does not decide phase sourcing | row 8's recorded status, by commit |
| EMERGENT-LIN, PR #1698 (#1049) | EMERGENT-LIN owns what the observer-level dynamics is for a nonlinear rule, and every linearity target. G4-SOURCE consumes its object definitions in Q6(c) and draws no linearity conclusion | definitions only, by commit |
| #1217 COMPLEX-CARRIER-1 | owns the complex structure J and its sourcing. Q2(c) consumes its recorded status | status, by commit |
| Gauge corrections, PR #1702 (head `da07b60d`; proposal on PR #1695) | owns the F4 edit of `Main:264`. G4-SOURCE edits no manuscript; the W7 correction and any later proposal compose with #1702's text | — |
| #1051 / H-BG sign-aware sub-question (#1052 c.6599621274) | out of scope, except for the relation statements of Q3 and Q5 | — |
| NL-DEPTH (#1699), POSIT-MIN (#1700), O-ACC/O-REC (#1696) | no overlap found (audit §0) | — |

Resource use: one writer session doing paper work, and no agents beyond the reviewer.
Computations run only as §7 approves.

## 9. Non-goals

- No manuscript, Lean, census, ledger or guard change. No correction of F1–F3 here; W7's
  correction is a separate authorization.
- No premise adopted. No decision on whether J, a branch, or any other input is physically
  sourced, and no decision on phase sourcing (#914 row 8).
- No decision on observer-level linearity (EMERGENT-LIN), on H-BG or the sign-aware
  classification, or on the ancilla-marginal rigidity of `Main:256`–`Main:262` beyond its
  (G1)–(G4) input (audit F6 is recorded only).
- No infinite-dimensional or continuous-spectrum extension.
- No change to #1051's conclusions or status.

## 10. Items for the owner

1. The W7 correction of `Main:264`, now on PR #1702 (commit `395ad12a` and its successor);
   this unit makes no edit.
2. Confirm Claude as G4-SOURCE's designated writer on #1052, and update the planning block's
   Authorization entry (audit §0).
3. After the delta review: approve P1–P6 (paper only), or P1 with P3 and P5.
4. Separately: K1–K3; K4 only if a manuscript statement will cite Q1.
5. Whether to open a guiding draft pull request for this unit at its first scoped commit
   (§A.43).

## 11. Disposition of the review of draft 0

| Finding | Disposition in this plan |
|-|-|
| 1. (G4) at n = 3 | Q1(a), D-OBS and K4 state (G2) at n ≥ 3 and (G4) at n ≥ 4; C3 adds the (G4)-holds clause |
| 2. Scope, parity, no branch fixed by Main:276 | B-REAL, B-PRIN and B-ANY defined, with the parity and canonicity conditions; D-OBS carries "𝒦_even under B-REAL" and "Main:276 fixes no branch"; C3b added |
| 3. O4 (`driveQ`) | object O4 added; Q2(e); C4 uses it |
| 4. F2 refuted | Q1(b) closed by W7; routed to the owner now (§10 item 1); consumer map composes with it |
| 5. Time reversal | Q1(c) and Q2(a)–(b); K1 repurposed to test it |
| 6. #914 row 8 | §8 boundary row; §9 non-goal |
| 7. PR #1702 | §8, §5 consumer map, §10 |
| 8. Controls | C1 names its matrix; C2 requires (G4) failure for both spectra; C3 gains a (G4) clause; C4 uses O4; C3b added |
| 9. Computations | K1 repurposed to B-PRIN on all permutations; K2 recounted and marked candidate-only; K3 narrowed to (G4); K4 restated with (G2) and noted as needing separate approval |
| 10. Nits | B-REAL says "real antisymmetric logarithm"; F6 marker in the audit; D-WEAK does not claim criterion 2 as written |
| Delta D-1 (W2b descent with even cycles) | Q1(c) assumes no descent to O2 when φ has an even cycle, and decides it, with K1 |
| Delta N-1 ((G4) at n = 3) | stated in the audit (W2); the (G4) clauses of C1 and C3 are consistency checks, not tests |
| Delta N-2 (K1 cost) | K1 reduces by the partition's relabelling symmetry, prefilters in floating point, confirms exactly, and has a stated bound |
| W7 correction location | recorded as on PR #1702 (commit `395ad12a` and its successor) in the standing note and §10 |
