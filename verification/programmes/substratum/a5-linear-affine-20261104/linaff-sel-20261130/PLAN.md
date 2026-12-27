# LINAFF-SEL-1 (#1049): what does stationarity of the observer-level lift select, on which carrier, and is it more than a relocation? Plan, revision r3

**Standing: WIP / UNVERIFIED. Paper-only plan; no argument has been run.** Independent plan
acceptance is required before any argument. Authorization: #1049 comment 7272955482 (amaybaum,
2026-11-30T08:28:40Z), paper-only, no new physical postulates, no computation, no manuscript
change, no automatic merge. Branch `research/linaff-1049-20261130`; directory
`verification/programmes/substratum/a5-linear-affine-20261104/linaff-sel-20261130/`. Pin `main` =
`bfb66ac35435cb89bcb898167a103d3132d641a9`. Sources and their layers: EVIDENCE.md (E1–E20, loci
L-a to L-d).

**Revision r3.** Applies the three wording nits of the acceptance of r2 at `e4f191f3`; no statement, rule or control changes.

**Revision r2.** Applies R1–R3 and the nits of the re-review of rev1 at `fa80f522`: the criterion
(d) ruling and D7's RC case (§4, §7), the run-all-then-classify order (§4, §8), the RC readout
condition (§3), the S3b wording and the D3 wording. Nothing else changes. Revision r1 applied
review items 1–10 and the nits of the plan review of r0 at `980b3f98`, and the owner's direction
relayed with it. RESPONSE.md maps each item to its change.

**Goal link (§A.47).** #1049 (tier Foundational). The unit decides three things:
- which carrier the corpus physically warrants for an invariant-law requirement on the lift;
- whether stationarity there is more than a relocation of linearity to fixed-point existence;
- whether E-4 supplies an independent physical consequence.

The result is classified into one of the owner's four outcomes (§4). No expected outcome is part of
the link.

**Labels.** Support: [K] kernel; [P-main] paper derivation in a record on `main`; [P-here] paper
derivation in this unit; [O] standard external result. Provenance: *prior corpus*; *standard
external* [O]; *new to the corpus*. P-STAT is a candidate under evaluation. It is not adopted:
adoption needs a separate owner decision (§A.29). No carrier assumption is introduced to rescue
it.

## 1. Question and reason

The affine form rests on base-point independence of first differences (E1, E3), not on
amplitude-scale covariance. Linearity (A5) is the further condition b = 0 (E1, E4). EVIDENCE.md §4
lists the loci where b has non-coordinate content, without merging them:
- L-a: D5, the single-component lift;
- L-b: E12/E15, the six-link A₁ sector at μ = 1, conditional on Q4c;
- L-c: D3/D16, on the rule carrier, Q4b-dependent;
- L-d: the q = 2 edges.

On L-a and L-b the content of b is the absence of an invariant law on the real lift. `main` holds
one lift-level condition that forces b_A1 = 0, stationarity (E12), and it is not stated as a premise
(E16). The question is whether that condition is physically warranted, on which carrier, and
whether it explains anything beyond restating "a fixed point exists".

**Scope of every result.** Everything below concerns the real lift as a representation. Even a
full result shows only that stationarity on the lift selects the class "P_0 b = 0", equivalently
"linearizable by a translation". It does not establish that the original affine offset vanishes,
A5, linearity of the substratum rule, or b = 0 on ℤ/q. Whether stationarity is physically justified
is a separate question (Q-M).

## 2. Setting and candidate principle (fixed in advance)

- n ≥ 1; A real symmetric n × n; b ∈ ℝ^n; Φ(u, v) = (v, Av − u + b). P_0 is the orthogonal projector
  onto Ker(A − 2I). For the lift at α = 1/d, A = α Σ_j (T_j + T_j⁻¹) ⊗ M has entries 1/d.
- **Carrier readings.**
  - *cov*: ℝ^{2n}, the real lift of SM:292 and SM:312. E12's "T" is the spatial lattice torus
    carrying real values, which is this reading.
  - *Tq*: the field-value torus (ℝ/qℤ)^{2n}. It is defined only when A has integer entries, and is
    distinct from the spatial torus T.
  - *fin*: (ℤ/q)^{2n}, defined only when every entry of A lies in ℤ/q (for α = 1/d, d invertible
    mod q; SM:232).
- **P-STAT(X).** Φ admits an invariant Borel probability measure on X. This is bare existence: no
  step uses any content of a Haar, Gaussian, shell or maximal-entropy law beyond existence (#1059
  boundary).
- **Motivation candidates** (to be checked, not assumed):
  - M1: Main:738 (iv);
  - M2: SM:292 and SM:811;
  - M3: SM:340–342 through L-SDS;
  - M4: Main:738 (iii), REV, offered there as an alternative.
- **Variants for the (g) test.**
  - V-all: every orbit bounded.
  - V-Tq and V-fin: P-STAT on Tq or fin.
  - V-zm-L0: quotient by the static zero modes L_0 = {(x, x) : x ∈ Ker(A − 2I)} only
    (complex-carrier Proposition 5).
  - V-zm-null: quotient by the whole sector Ker(A − 2I) × Ker(A − 2I).

## 3. Statements and questions

Existing results are cited rather than re-proved. "Here" marks the general forms, which are short
extensions of them.

**S0, the equivalence chain on cov, one direction at a time.** Write (i) for P-STAT(cov), (ii) for
P_0 b = 0, (iii) for Fix(Φ) ≠ ∅, and (iv) for Φ = τ_c ∘ L ∘ τ_{−c} for some c ∈ ℝ^{2n}.
- (i)⇒(ii). On w = P_0(v − u), Φ acts by w ↦ w + P_0 b. No probability law on Ker(A − 2I) is
  invariant under a nonzero translation [O]. Prior corpus for the uniform A₁ case (E12); here in
  general.
- (ii)⇒(iii). (A − 2I)v = −b is solvable, because Im(A − 2I) = Ker(A − 2I)^⊥ [O]. Then (v, v) is
  fixed. Prior corpus for the uniform case (complex-carrier §2.6).
- (iii)⇒(iv). Take c to be the fixed point. This is the lift analogue of A5-LA B0.2 (prior corpus).
- (iv)⇒(iii). τ_c fixes c under τ_c L τ_{−c}.
- (iii)⇒(i). The point mass at the fixed point is invariant.

No step yields b = 0 except where (ii) forces it (S3). The chain fixed point ⇒ periodic orbit ⇒
bounded orbit ⇒ (i) (Krylov–Bogolyubov [O]) is kept only as a route: on cov a periodic orbit
already forces (ii).

**S1 (test against S1, #1049 criterion 1).**
- On S1's stated carrier (ℤ/5, four sites), P-STAT holds: counting measure, period-5 uniform orbit
  (K3, S4b). So P-STAT does not exclude S1 as #1049 states it.
- It excludes only S1's integer lift on cov (d = 1, κ = 2, b = 1).
- This is reported in every outcome.

**S3 (uniform and block-uniform offsets).** Let A commute with the translations of T, and let b be
translation-invariant.
- S3a: if no eigenvalue of Â(0) equals 2, then (ii) holds for every b.
- S3b: in general, (ii) ⇔ b ⊥ Ker(Â(0) − 2I), which at M = μI₆ with cubic equivariance is the A₁
  component. For K = 1 and row sum κ = 2:
  (ii) ⇒ b = 0, and b = 0 ⇒ (ii), each stated separately.
- Provenance: lift analogue of A5-LA B0.3(c) (prior corpus).

**S4 (other readings).**
- S4a: where Tq is defined, P-STAT(Tq) holds for every b ∈ ℝ^n (Haar [O]).
- S4b: where fin is defined, P-STAT(fin) holds for every b ∈ (ℤ/q)^n (counting measure; SM:292).

**S5 (V-all).** If Ker(A − 2I) ≠ 0, V-all fails for every b, b = 0 included:
- for P_0 b ≠ 0, by w;
- for P_0 b = 0, through the position coordinate x_t = x_0 + tc on the kernel, with c ≠ 0.

Prior corpus at α = 1/d on T (unit C, U1).

**S6 (V-zm).**
- S6a, V-zm-L0: L_0 is invariant under the linear part, and w is a function on the quotient, so
  P-STAT on ℝ^{2n}/L_0 ⇔ (ii).
- S6b, V-zm-null: on the quotient by the null sector, P-STAT holds for every b, because the
  remaining offset lies in Im(A − 2I).

**Q-R (carrier; the first focus).** For the object to which P-STAT is applied, the observer-level
uniform or A₁ mode of L-a and L-b, Q-R decides:
- (a) whether Tq and fin are defined for that object's A, at α = 1/d and per d and q;
- (b) whether any stated premise makes the real lift, rather than the substratum carrier, the
  carrier on which an invariant law is *physically* required, with sources;
- (c) how a ℤ/q offset is carried to a real value. P-STAT(cov) is not invariant under the
  representative change b ↦ b + q𝟙: at resonance the representative q of b ≡ 0 already violates
  it. Q-R records whether a stated premise fixes this carrying map.

The property of the physical dynamics (on its stated carrier) and the property of a representation
are kept apart in every Q-R entry.

**Q-M (motivation).** For each Mi, one verdict:
- R: at its stated scope, Mi asserts or entails P-STAT on the carrier that Q-R(b) warrants, without
  presupposing b = 0, additivity, an origin or a fixed point.
- RH(H): as R, only under a named hypothesis H. Two cases cap a verdict at RH:
  - an Mi whose status is open or "candidate" yields at most RH, with H that status;
  - an Mi that reaches P-STAT only by asserting a named law yields at most RH, with H that law and
    its #1059 status.
- N: Mi does not entail it.
- U: the text admits both readings; both are recorded.

**RC, relocation check (the second focus).** By S0, P-STAT on cov has the same mathematical content
as N6 ("a fixed point exists") on cov. RC asks whether any justification of P-STAT is independent
of a justification for fixed-point existence. A5-LA recorded N6 as failing (b), (c), (e) and (g),
and N8 and N9/E1 as relocations.
- RC passes only if a justification is found that refers to stationary statistics of the lift, not
  to a vacuum or fixed point, and that neither presupposes nor is equivalent by definition to N6.
  In addition, the statistics it invokes must be of a readout that separates b from 0, which is the
  absolute interface (E9; owner Q1 baseline).
- A justification resting on relational readouts is recorded as not bearing on b, because those
  laws are identical for affine and linear rules at every time (E8). RC does not pass on it.
- RC fails if every justification found reduces to "a fixed point exists". The finding is then
  recorded as: "stationarity replaces linearity by fixed-point existence; not a deeper
  explanation".

**Q-E (consequence; E-4 is the third focus).** All four candidates are fixed, as the owner
requires:
- E-1: non-uniform offsets in massless sectors;
- E-2: joint exclusion of b ≠ 0 with α = 1/d;
- E-3: per-block constraint on the six-link carrier against Q4c;
- E-4: whether any map on `main` carries a scalar or uniform offset to a gauge-sector source,
  giving a neutrality analogue.

Before E-4 is assessed, the hits for "source term", "constant source", "uniform source" and "Gauss
law" (EVIDENCE §5) are classified. An E-i passes only if:
- (i) it follows from P-STAT without using b = 0;
- (ii) it bears on a statement on `main`, or on a measurement, not used to motivate P-STAT;
- (iii) it is not in the same sector.

"Same sector" means: any specialization of S0, S3 or S6 to a subspace, a block or a choice of
(A, b) is in the same sector and fails (iii).

## 4. Decision rule (first match; not relaxable) and the owner's four outcomes

**Order of work.** The controls of §6, S0 and S3–S6, Q-R, Q-M, RC and Q-E are all run first,
including the classification of the E-4 hits. Only then is the rule applied, once, in order. The
first match selects the verdict; it does not end the work. The node-level stops of §8 still apply,
node by node.

**Criterion (d) for this candidate, fixed now.** A5-LA criterion (d), "P excludes S1", is assessed
as written, against S1 on its stated carrier ℤ/5. P-STAT holds there (S1 above), so (d) fails, and
outcome (b) cannot be reached for P-STAT. The reading "excludes S1's integer lift" is not adopted.
Adopting it now, after it is known that the as-written clause fails, would relax a criterion in
the candidate's favour, contrary to the principle of §A.29 (cf. "never chosen once the outcome is known") and to
#1049's requirement that the principle be tested "against S1's counterexample". Whether a
lift-level principle may be tested against a lift of S1 is an owner question. The unit does not
decide it, and an owner re-scoping before the argument would be recorded as an amendment.

Applied once, in order, after the work above. No clause is reinterpreted after results. Any
change needs a recorded owner decision before the argument resumes. Outcomes: **(a)** entailed by
an existing premise; **(b)** independently justified but not entailed (candidate additional
principle); **(c)** conditional mathematical result; **(d)** representation-dependent.

| Clause | Condition | Outcome |
|---|---|---|
| D0 | a control of §6 fails | VOID: no verdict printed |
| D1 | a direction of S0 or S3–S6 fails by counterexample | REFUTED: recorded; stop |
| D2 | Q-R(a)/(b) finds no carrier reading stated for the object | (d): no stated representation; P-STAT undetermined |
| D3 | Q-R finds only Tq or fin readings stated for the object | (d): no selection on the stated carrier; P-STAT is automatic there (S4) |
| D4 | cov is stated, but Q-R(b) finds no premise making the real lift the physically required carrier, or Q-R(c) finds the ℤ/q-to-ℝ carrying map unfixed | (d): "representation-dependent / conditional on SM:232"; P-STAT is not reported as a physical selection |
| D5 | Q-R(b) finds such a premise; some Mi = R on that carrier; RC passes | (a): potential derivation of P_0 b = 0 on the lift from Mi. This is not a derivation of A5 or of the original offset vanishing. S1 is not excluded on ℤ/5 (S1 above). #1049 criterion 1 is met only if some E-i also passes; otherwise "criterion 1 not met" |
| D6 | some Mi = R only under a reading Q-R finds *not* stated for the object | (c): conditional on that reading |
| D7 | otherwise (that is, every Mi is RH, N or U, or some Mi = R but RC fails). Assess P-STAT as a candidate against A5-LA (a)–(g), with (d) as fixed above, RC, and Q-E | (b) if all of (a)–(g) pass, RC passes and some E-i passes: "candidate additional principle; not adopted; adoption requires a separate owner decision under §A.29". This branch is unreachable for P-STAT, because (d) fails as fixed above. (c) otherwise, including the case Mi = R with RC failing: "P_0 b = 0 ⇔ stationarity on the lift", with the RH conditions, the failing clauses and the RC finding |

In every outcome the unit also reports Q-M, RC, the (b)/(e)/(g) clause results, E-4, and S1's
status on ℤ/5.

## 5. Preserved results (they serve as controls)

The following must not be contradicted:
- A5-LA C1–C8, R2, R3, R6;
- the qbeta classes (E11);
- complex-carrier Propositions 4 and 5 (E12, E13);
- unit A Proposition D (E15);
- unit C U1–U3 (E14);
- owner rulings Q1 and Q2 (E20);
- S1's status (E2).

A step that would contradict one of them stops at that node.

## 6. Controls with known answers

- **K1.** S1 over 𝔽₅ has no fixed point: 0 ≡ 4 (mod 5) (SM:240).
- **K2.** S1 is not linearizable by a time-independent relabelling (SM:240; A5-LA B0.2).
- **K3.** S1's integer lift: the uniform zero orbit g(t) = t(t − 1)/2 reduces mod 5 to 0, 0, 1, 3,
  1, 0, 0, 1 (A5-LA §3.0). Known answers: P-STAT(cov) fails, P-STAT(fin) holds.
- **K4.** The real-cover analogue of A5-LA B0.3(f) (κ = 4, b = 1). There the uniform value
  b/(2 − κ) = −1/2 is fixed, matching v = 2 ≡ −1/2 over 𝔽₅. Known answer: P-STAT(cov) holds with
  b ≠ 0.
- **K5.** N = 3, q = 3, A = T + T⁻¹, b = 1: fixed point (2, 0, 0) on fin, none on cov (0 = −3). Its
  known answer is A5-LA C3/B0.3(e), which A5-LA itself calls "an internal check, not an independent
  control".
- **K6.** Linear massless lift (b = 0, κ = 2): P-STAT(cov) holds, and V-all fails (unit C U1).
- **K7.** Reproduce complex-carrier Proposition 4(b): w_A ↦ w_A + N b_A1.
- **K8 (countercontrol).** Run S0's step (i)⇒(ii) on Tq (for S1, d = 1) and on fin (S1 on ℤ/5), and
  name the failing step. The known answer: "no probability law is invariant under a nonzero
  translation" fails, because on a compact or finite group the Haar or counting law is
  translation-invariant. No constraint on b follows. If the transplanted proof appears to succeed,
  it proves a falsehood (S1 on ℤ/5 is a counterexample), and the step of S0 is void.

## 7. Outcomes known or expected before the argument (disclosure)

- **Already on `main` or checked by hand while planning.** S0, S3–S6 and K1–K7 were checked by hand
  while planning (the plan review confirmed S0's directions, S3, S4a, S5 and K1, K3–K5), or are on
  `main` (E12, E14, complex-carrier §2.6, A5-LA B0.2–B0.3). They fix scope and are not the decisive
  content. S1's status on ℤ/5 (not excluded) is known.
- **Expected Q-M verdicts.**
  - M1: N on the lift. It is stated "on a finite representative", where P-STAT is automatic, and it
    names a law.
  - M2: at most RH. SM:811 calls its law "a candidate" on an "open" stationary-law hypothesis, and
    it names a law.
  - M3: N or U. L-SDS is recorded as not stated (E16).
  - M4: N. REV holds for S1's integer lift (K3), which has no invariant law.
- **Outcome (b) is unreachable.** A5-LA criterion (d), assessed as written, fails for P-STAT (S1
  is not excluded on ℤ/5; §4). The other option, reading (d) against S1's integer lift, was not
  taken, because choosing it after the as-written result is known would tilt the assessment toward
  the candidate. The realistic verdicts are (d), or (c) if D4 does not fire; (a) remains reachable under the rule but is not expected.
- **Expected first match.** D5 and D6 are effectively unreachable on present knowledge. Q-R(a) is
  expected to find Tq undefined at d ≥ 2 (entries 1/d) and fin defined only when d is invertible mod
  q. Q-R(c) is expected to find the carrying map unfixed, because SM:232 is unproved. D4 is
  therefore the expected first match. It is not assumed.
- **Expected Q-E results.** E-1 is S0 restated, E-2 is S3b on the same sector, and E-3 is the
  per-block S3 whose comparison with Q4c reaches an owner-reading stop. E-1 to E-3 are therefore
  expected to fail (ii) or (iii) by construction. They are kept, as the owner requires; their
  expected failure is not a reason to drop the unit. E-4 is open.
- **Where the informative content lies.** Q-R(b) and Q-R(c) (which carrier is physically warranted),
  RC (relocation), the (b)/(e)/(g) clause results, and E-4.

## 8. Productivity test (§A.31) and stop condition

**Gem** iff at least one of the following holds, each strictly stronger than restating E12 and E16:
- (1) Q-R identifies, with sources, the carrier assumption on which every "no stationary law at
  b ≠ 0" statement on `main` rests (E12; F-SLICE-HZM C−3; unit A §4.3; unit C U2; qbeta §2.4). This
  is recorded as an assumption-watch marker, and is reachable under D2–D4.
- (2) RC finds a justification independent of fixed-point existence, or establishes that none
  exists among M1–M4 (reachable under every clause).
- (3) E-4 passes.

Otherwise the unit is a non-gem and record-only. Under the expected D4, the reachable routes are (1)
and (2). Branches favourable to the framework (D5; RC passing; E-4 passing) receive an explicit
pressure test. The walk is depth-first.

**Stop.** The rule of §4 is applied once, after Q-R, Q-M, RC and Q-E (including the E-4 hit
classification) have all run. Reaching a first match does not stop the work. A node stops in
either of these cases:
- it needs computation, a new premise or carrier assumption, a manuscript change, an
  owner reading (Q1, Q2, Q4b, Q4c, POSIT-MIN D2) or sources beyond EVIDENCE.md and those they cite
  directly (the node is recorded as stopped);
- the walk reaches three consecutive passes with no NEW finding, after the §4 items have run.

## 9. Does not establish

- A5; that the original affine offset vanishes; b = 0 on ℤ/q or on the substratum; b = 0 off
  resonance (S3a); the q = 2 items (L-d).
- That S1 is excluded on its stated carrier.
- The SM:232 bridge, or that a substratum offset reaches the lift.
- The physical gauge status of amplitude shifts (Q2), or the interface reading (Q1).
- Which invariant law is selected, the Born exponent or typicality (#1059); value or readout
  channels (#1653); operational realization (REPORT-r5 V-7).
- Q-α; non-affine rules; composite q beyond §3.
- No premise or carrier assumption is adopted, no claim is promoted, and no manuscript text is
  proposed. Every verdict carries the layer of its weakest input.
