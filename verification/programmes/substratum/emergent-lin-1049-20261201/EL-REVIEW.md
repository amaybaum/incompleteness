# Independent review: EMERGENT-LIN (#1049) plan and audit, draft 0

**Reviewer.** Independent, non-author agent. I wrote none of `EL-AUDIT.md` or `EL-PLAN.md`.
Read-only: source reading on `origin/main` at `29e3f44b1e624b66fa7e289b5e11afb80cd2019d` (the
plans' pin, which is current `main`), `gh api` GET reads, and hand checks. No computation was run.
**Rules read from `main`'s `AGENTS.md`**, not the stale working copy. The difference matters here:
`main`'s §A.29 "Introduce, then challenge" has the physical-first rule and the three support levels.
The local copy does not.

**Authorization checked.** #1049 comment 7310539318 (`amaybaum`, 2026-12-01T12:01:55Z). It is
automation-written and quotes the owner's "Ok let's proceed as suggested." The plan's quotations
match the comment's text. Owner framing comments 7306540086, 7302596688 and 7292348801 were also
checked, and the quotations match.

## Verdict: REJECT in the present form (revise and resubmit; targeted changes only)

The audit is accurate, and the scientific design is sound and well ordered: paper first, depth
first, controls fixed in advance, and the writer's own sketches disclosed. Four defects need
changes before the owner's execution decision, though none needs restructuring:
- The new hypotheses do not meet `main`'s §A.29 (F1).
- The approximate-emergence definition makes Q2's verdict trivial at every finite q (F2).
- Q2's favourable outcome claims more than its proof would give (F3).
- Q4 is underdefined and duplicates NL-DEPTH Q2b (F4; see `OVERLAP.md`).

Under §A.41 a re-review can be confined to the diff that addresses F1 to F6.

## Spot-checked anchors (all at the pin)

| Anchor | Plan's claim | Check |
|-|-|-|
| SM:94, :96, :224, :232, :242, :252 (i)–(iii), :258/:264, :268, :270, :276, :278, :294, :298, :312, :338, :428, :511, :1432 | as quoted or paraphrased in audit §3–§4 | correct; line numbers exact |
| Sub:50, :100, :159 | A5 is a named conditional assumption; the wave equation needs A5 | correct |
| Main:370 ("requires a non-linear update"), Main:740 (iv), (vi), (viii), (x), (xi), (xiii); A5 cited only in "(x) … under A5, for G_φ" | as stated | correct |
| GR:699 "emergent boundary modes are harmonic (the [SM] wave equation)" | NL5 consumed | correct |
| UNIV-1 Lemma 2.1 (one direction, `c = 2^15`, `|y| < 2^15`), Prop. 1.4 (196 606 fixed points), explosive vacuum | as stated | correct |
| A5-PHYS §5.1 (integer increments give L̂(0) = 2d·a), §5.4 ("over times short against A"), nodes N-a, N-b, AW-A5PHYS-1 | as stated | correct |
| A5-FEAS S5 verdict and S6 C1 (K4 → UNDETERMINED); F1, F3, F6, F7, F10; S3 RECOVERED-LO-FLAGGED / MS3 | as stated | correct; K4's status follows S6, as the audit says |
| A5-SELECTION-LIST S2 = max + min | as stated | correct; its recorded motivation is **reflection covariance** (relevant to F5) |

## Hand checks of the [W] derivations (all correctly labelled unreviewed and not used as established)

- **W-1: correct.** The exact law with L real forces n(y + e_k) − n(y) = ℓ_ik ∈ ℤ (in units
  of h) for every y in the box. Centre-freedom gives ℓ_ii = 0. Nearest-neighbour range and O_h give
  ℓ = a·1[k ∼ i]. So L̂(0) = 2d·a, and a = 1/d is impossible at d ≥ 2.
  - The argument shows something stronger, which the plan should state: on the box, exact NL5
    under R-SITE forces F to be integer-affine. The negative result follows from that fact.
  - Hypotheses actually used: A ≥ h (so that a unit single-site step stays in the box) and a
    stationary uniform background (F(c·1) = 2c).
- **W-2: correct.** Each residue class of Σ mod 3 leaves exactly one integer within distance below
  2/3 of Σ/3, and that integer is ⌊(Σ + 1)/3⌋ (checked for Σ = 3m, 3m + 1, 3m + 2). The minimum
  defect is 1/3. The scope caveat is in F3.
- **Stationarity of R_q: correct.** With equal slices, ⌊(6y + Δ + 1)/3⌋ = 2y + ⌊(Δ + 1)/3⌋, which
  is 0 for Δ ∈ {−1, 0, 1}. So y(t + 1) = y, and Δ = −2 moves.
  - UNIV-1 already records the property it rests on: "G(s) = 0 iff |s| ≤ 1". The audit's §A.19
    "not stated anywhere" holds for the lemma itself, but it should cite that line as its source.
- **W-3: correct to leading order.** For each axis j the two neighbour values are
  Ag ± A∂_j g/ℓ + A∂²_jj g/(2ℓ²). Ordering by |∂_j g| gives x_(k) + x_(7−k) = 2Ag + A∂²_a g/ℓ².
  The plan correctly asks P3b to treat ties, and also needs |∂_j g| gaps ≫ 1/ℓ and A/ℓ² ≫ 1
  (rounding of the preparation).
  - An axis plane wave decides SC-1 by hand. k = 1 gives speed 1 against the target's 1/√3, and
    k = 2, 3 give no propagation.
- **R_q defect bound: correct.** ⌊(s + 1)/3⌋ − s/3 ∈ {0, −1/3, +1/3}. So δ_abs = 1/3 on any
  generic class, and η = ℓ²/(3A) exactly, not only ≤.
- **Duhamel step (P3.3): plausible but unproved, and correctly listed as an obligation.**
  τ ≲ δ_abs T²/A needs the ℓ∞ → ℓ∞ norm of the lattice propagator sin(tω)/sin ω to be O(t). In
  the continuum at d = 3 it is t. On the lattice, the kernel of U_{t−1}((1/3)Σ cos k_j) is
  oscillatory, and its ℓ¹ norm may grow faster than t. See F9.
- **Q5b sketch over ℤ: correct.** F(0) = 0 from the zero state, and 6F({A, 0, …}) = 2A gives
  F = A/3, which is not an integer at A = 1. So COND is empty over ℤ.
- **T_os covariance (i): correct.** F(x + c·1) = F(x) + 2c is exactly invariance of the (xiii)
  step under x ↦ x + c. Over ℤ/q it fails at representative wrap-around for order statistics. See F5.

## Findings

**F1 (major; §A.29 on `main`). The new hypotheses are not stated physical-first and carry no
support levels.**
- Evidence: EL-PLAN §3's table has the columns Statement / Why introduced / Status / Used by /
  Challenge. Neither file mentions mathematical, physical or empirical support. `main`'s §A.29
  requires a physical assumption to begin "from the physical property it describes, stated before
  its mathematical representation", with "a stated level of support at each of three levels".
- Which hypotheses this covers:
  - H-DITHER and H-ARCH are physical assumptions: a law of sub-resolution structure, and an
    unbounded alphabet.
  - H-WIN and H-READ are modelling choices of preparation and observation. They still need either
    the same treatment or an explicit statement that they are not physical assumptions.
- Specific weakness in H-DITHER's motivation. Its motivation cites the maximal-entropy measure
  selection (Main:740 (iv)), which selects a stationary measure. H-DITHER asserts something
  different: uniform, site-independent residuals conditional on the coarse field *at every step*.
  That is a dynamical property which (iv) does not imply. State it as physically provisional
  (physical: none beyond the stationary selection; empirical: none). Its ability to make Q4a hold
  is not support (§A.29).
- H-ARCH's motivation ("OI's target allows a deeper dynamics that is not finite") is a
  permission, not physical support. Record it as such.
- Required change: rewrite §3 physical-first, with three support levels per hypothesis, and state
  how each is carried into Q2, Q4 and the productivity test.

**F2 (major; decision rule cannot discriminate). AE is false for every rule at every finite q, by
definition.**
- Evidence: §2.6 defines AE through a family with ℓ_n → ∞ and η → 0, with every state inside the
  representatives' window. Under R-SITE the readout is integer-valued and L = (1/3)Σ, so the
  defect D lies in (1/3)ℤ.
- D ≡ 0 would need Σ ≡ 0 mod 3 at every site and time, which N1-preparable classes exclude. So
  δ_abs ≥ 1/3.
- With A < q/2 fixed, η ≥ ℓ²/(3A) ≥ 2ℓ²/(3q) → ∞. Q2's AE verdict is therefore NEGATIVE for R_q
  and for every rule at finite q, and POSITIVE-FORCED can occur only along q_n → ∞.
- That limit is H-ARCH (or a family of alphabets, which touches SM:94's alphabet-size hypothesis).
  §3 confines H-ARCH to "Q2c only".
- Required change:
  - either make the primary Q2 object a finite-q regime statement (explicit bounds on η and τ in
    (A, ℓ, T, q));
  - or define AE along families with q_n → ∞, list H-ARCH as used by Q2a and Q2b, and carry it
    into Q2's verdict text.

**F3 (moderate; claim/evidence boundary). POSITIVE-FORCED claims more than P2 can prove.**
- Evidence: Q2 states that under POSITIVE-FORCED "no rule meeting the target under R-SITE can be
  'not built from the linear formula': the MS3 question becomes a property of the target and the
  readout".
- Only W-2's pointwise statement forces equality with R_q's deviation rule: absolute defect below
  2/3 on 𝒫_box.
- The scale version, n = Σ/3 + o(A/ℓ²) on 𝒫_smooth, is nearly the definition of AE. It constrains
  values on smooth configurations only. Arbitrary nonlinear rules with bounded ρ (for example
  ⌊Σ/3⌋ plus a bounded local term) satisfy it, and so may rules that differ off the smooth class.
- Agreement in value to o(A/ℓ²) says nothing about how a rule is built. MS3 is a provenance flag
  (A5-PHYS §5.4: "chosen knowing the outcome"), and A5-PHYS's own (L1) criterion allows defect up
  to εA ≫ 2/3. So N-b is not emptied under the criteria on which it was posed.
- Gem item (iii) of the productivity test can therefore be met by a near-definitional statement,
  which §A.31 counts as coherence relabelling.
- Required change:
  - confine POSITIVE-FORCED's reading to the < 2/3 pointwise characterization;
  - state the scale version as "AE implies agreement with the linear formula to o(A/ℓ²) on
    𝒫_smooth" with no MS3 consequence;
  - narrow gem item (iii) to match.

**F4 (moderate; definition gap and duplication). Q4 (R-MEAN, 𝒫_dither, H-DITHER) is
underspecified, and overlaps NL-DEPTH Q2b.**
- Evidence: R-MEAN conditions on "the coarse data that define 𝒫", and H-DITHER's residuals are
  "uniform on their residue classes". Neither names the coarse variable or the modulus.
- Under R-SITE the residues mod 3 are part of φ, so a dither exists only for a readout that does
  not see them. That means a digit coarse-graining ⌊x/b⌋ (NL-DEPTH's L-amp levels) or a block
  readout.
- Q4a/Q4b and C2/C3 then compute the same object as NL-DEPTH Q2b/EL-MEAN and C-N3: the one-step
  Hermite identity, then persistence over K steps.
- Required change: name the coarse variable and modulus. Settle ownership as `OVERLAP.md`
  proposes. The P5a one-step claim is a standard identity (Σ_{r=0}^{2} ⌊(s + r)/3⌋ = s), so record
  it as [O]/[EA] and not as a proof task.

**F5 (moderate; tuning risk in a member list). T_os's stated motivation does not select its
members.**
- Evidence: the definition says "T_os is the set of rules that are sums of two order statistics
  and meet (i) to (iii)". Every sum x_(j) + x_(k), 1 ≤ j ≤ k ≤ 6, meets (i) (shift adds 2c),
  (ii) (monotone) and (iii). That is 21 rules, not the three symmetric pairs.
- The restriction k ↔ 7 − k is reflection covariance, which is S2's recorded motivation in
  A5-SELECTION-LIST.
- Two further points:
  - Covariance (i) holds over ℤ, or within the window, but not across representative wrap-around
    on ℤ/q.
  - Condition (iii) "no division" excludes R_q and reads as chosen after MS3 was known.
- Required change: add reflection covariance as condition (iv) with its source, or else admit all
  21 members. State that (i) is meant on the window or under H-ARCH. Give (iii) a motivation that
  does not refer to R_q, or say plainly that it is there to exclude roundings.

**F6 (moderate; §A.19). Two on-`main` records bear on the readout questions and are not cited, and
audit §8.3's "not examined on record" is partly false.**
- Round H-A (`verification/programmes/hydrodynamics/round-h-a-source-audit/`) has kernel
  statements on block readouts of the modular wave family:
  - `h3a_block_state_not_closed`, `h3a_no_closure`: block state not closed at d = 1, L = 6, b = 3
    for every q ≥ 2;
  - `h3a_control_L4_closes`: the L = 4, b = 2 control closes;
  - H0-a and H0-b on ℤ/q-linear coarse maps.
  These bear directly on PC-1b's "known answer" and on Q4c.
- A1-08 (`verification/audits/foundations/a1-08-observer-field/FIELD-SOURCE.md`) records a SOURCE
  GAP for the physical source of a real scalar observer field. Its disposition is "Physical source
  remains NOT PASSED". This is the on-`main` status of what H-READ posits, and H-READ's physical
  support level (F1) should cite it.
- Required change: cite both, and correct §8.3. Use H-A's witness to fix PC-1b's known answer, or
  mark PC-1b as a paper obligation and not a known-answer control (F8).

**F7 (minor; §A.34). Two equivalences are stated without directional support.**
- Audit I2's bearing says "under the value readout, exact NL5 is equivalent to linearity of F over
  the reals on the prepared class", tagged [P]. Lemma 1c (iii) supplies only "linear visible
  update ⇒ memoryless closure". The converse is W-1's argument, which is [W].
- Q2a says "AE(R-SITE) holds iff n(y) = Σ_j y_j/3 + ρ(y) with sup|ρ| = o(A/ℓ²)". The ⇐ direction
  needs P3's trajectory bound τ as well as the defect. The ⇒ direction holds only on states that
  stay in 𝒫_smooth, and trajectories may leave it.
- Required change: state each direction with its own proof obligation, or state only the proved
  direction.

**F8 (minor; controls).**
- PC-1b's "known answer" (REAL under R-BLOCK: no EE, AE as b/ℓ → 0) is not on record. Use H-A's
  witness (F6), or reclassify it.
- SC-1 is conditional on W-3 ("must fail η if W-3 holds"). Fix its known answer independently with
  the axis plane-wave hand calculation above, so that the control does not depend on the plan's own
  unreviewed derivation.
- NC-1 to NC-3, PC-2 to PC-4, TC-1, TC-2 and KA-1 are non-vacuous and can fail. Good.
- EE's horizon "T ≥ ℓ√d" is undefined on 𝒫_box, which has no ℓ, and Q1 uses T ≥ 2. Harmonize them.

**F9 (minor; P3.3).** Note the lattice-propagator risk under the hand checks above. If the ℓ¹ norm
of the d = 3 kernel grows faster than t, τ(ℓ√d) is not ≲ η. The regime statement then needs the
measured growth exponent, or an ℓ² trajectory norm, where the spectral bound ‖sin(tω)/sin ω‖ ≤ t
is immediate.

**F10 (minor; proportionality and consistency of §8 C1).**
- C1 lists ℓ ∈ {4, 8, 16}, but 𝒫_smooth requires ℓ ≥ 8.
- "Exact integer or rational arithmetic only" for REAL's φ^lin over T up to 56 steps means
  denominators up to 3^56, beyond int64. That is hours in pure Python, not "minutes to an hour".
- η and τ are regime diagnostics, not exact zeros, so floating point is acceptable for φ^lin under
  the Code Review exactness rule. Say so, and keep exact integers for the rules themselves.
- Recomputed load: 32³ sites × Σ_ℓ T(ℓ) ≈ 98 steps × 13 amplitudes × 4 profiles × 9 rules ≈
  1.5 × 10⁹, plus about 1.9 × 10⁸ at L = 16. That is slightly above the stated bound.
- Since C1 gives instance support only, L = 16 alone, or half the amplitudes, would serve.
- C4 does not say how O_h acts on the K components. Fix it before any approval.

**F11 (minor; process).**
- The authorization is "subject to existing writer-ownership checks". EL records none. NL-DEPTH
  records one.
- The proposed record directory sits inside the A5 programme, beside the frozen A5-FEAS, A5-PHYS
  and A5-RETIRE records. Among the open PRs that `gh api` lists (#1513, #1574, #1636 nearby), I
  found none writing that directory. The plan should record the check.
- Off-`main` items the plan might cite as adjacent provenance: #1636 (Approximate LIFT; a scoped
  robustness bound against a real-wave defect) and #1574 (SM Corollary 1a nondegeneracy wording,
  which touches b_A ≠ 0 in §2.3).

**F12 (nit; literature for P6).** At k = 0 the Q5a symbol is an integer symmetric matrix that
needs spectrum in [−2, 2] with eigenvalue 2. Stability at k = (π, π, π) also needs eigenvalue
≥ −2. Integer symmetric matrices with all eigenvalues in [−2, 2] are classified as the cyclotomic
matrices of McKee and Smyth (2007), extending Smith's classification of graphs of spectral radius
≤ 2. Add this to P0. It may decide most of N-a on paper and remove C4.

## Per-check summary

1. **Audit accuracy:** high. More than twenty anchors are exact. The negative claims were checked
   by corpus search. The stationarity lemma is new as stated but should cite UNIV-1's "G(s) = 0 iff
   |s| ≤ 1". §8.3 misses H-A and A1-08 (F6).
2. **Outcomes and decision rules:** every question has positive, negative and inconclusive
   outcomes, fixed in advance. Q2's rule is degenerate at finite q (F2).
3. **Hypotheses:** not physical-first and without support levels (F1). T_os's member selection
   does not follow from its stated motivation (F5). Hypotheses are carried in Q4. In Q2, H-ARCH
   must be added (F2).
4. **Controls:** non-vacuous and able to fail, except that PC-1b and SC-1 need independent known
   answers (F8).
5. **[W] derivations:** W-1, W-2, stationarity and W-3 check out by hand. All are labelled
   unreviewed, carried as proof obligations, and not used as established (§1.4, §9). The claimed
   consequences of W-2 overreach (F3).
6. **Claim/evidence and direction:** F3, F7.
7. **Proportionality:** the computations are listed separately with sizes and none is authorized.
   C1 is oversized and inconsistent (F10). C4 may be replaceable by the literature (F12).

***

# Re-review: draft 1 (plan §15 and audit §11 as the disposition)

**Scope.** Under §A.41 this re-review covers only the changes made against F1–F12, the hand-check
adoptions and the overlap resolution. It uses the same limits as before: read-only, `main` at
`29e3f44b`, no computation. The claim about #1049's planning block (writers only for units A and C
of the 2026-11-26 wave) was checked by a GET read and is correct.

## Verdict: ACCEPT WITH NITS

Every finding is resolved in substance. One new definitional inconsistency in Q4 (R1) should be
fixed before execution. It is a one-line change and does not need another review cycle. The rest
are nits.

## Disposition check

| Finding | Resolved? | Evidence in draft 1 |
|-|-|-|
| F1 | yes | Plan §3 states each hypothesis physical-first, with mathematical, physical and empirical support. H-WIN and H-READ are marked as modelling choices; H-READ is "NOT PASSED on record" (A1-08). H-DITHER's physical support is "none", and its Hermite consequence is explicitly not counted as support. H-ARCH is recorded as a permission, with the Layer-0 test. Carrying rules and a checkpoint row are added (§9). |
| F2 | yes | §2.6 makes finite-q regimes R(q) the primary object. Q2-F records the floor as a stated negative. I checked η ≥ ℓ²/(3A) > 4ℓ²/(3q) for A < q/4 by hand. Asymptotic AE is confined to Q2-A under H-ARCH, carried, and SM:94 is named. |
| F3 | yes | POSITIVE-FORCED is removed. Q2-C is PROVED-POINTWISE, with "no provenance consequence: MS3 and node N-b … are not decided by it". Audit §9 W-2's scope is narrowed the same way. Gem item (iii) requires extension beyond W-2. |
| F4 and overlap | yes, with R1 | R-MEAN(m) now names the coarse variable z = ⌊X/m⌋, the modulus m and the residual ρ. Q4a is a recorded identity [O/EA]. Q4b persistence is the proof task. The boundary "linearity targets / level-structure targets" is adopted in plan §11 and audit §7, and NL-DEPTH Q2b is absorbed. Whether NL-DEPTH's draft matches is for its own re-review. |
| F5 | yes | Class T has conditions (i)–(iv). Reflection covariance comes from A5-SELECTION-LIST. Covariance is scoped to the window or H-ARCH. "No division" is dropped, and R_q is T's reference member. I checked the reduction from 21 pairs to 3 by hand: (−x)_(j) = −x_(7−j), so oddness forces k = 7 − j. R_q's deviation rule is in T: covariant (6c shifts Σ), monotone, and odd, because s/3 is never a half-integer. |
| F6 | yes | Audit I11 (H-A [K]) and I12 (A1-08). §8.3 is corrected. LB-1 uses H-A's `h3a_no_closure` and `h3a_control_L4_closes` as a kernel-backed known answer. |
| F7 | yes | I2 states one direction, and the converse is assigned to W-1 [W]. Q2-D splits (⇒) and (⇐), each with its own obligation. A general §A.34 rule is added in §5. |
| F8 | yes | PC-1b becomes paper obligation P7. SC-1's known answer is now an independent hand calculation. It is correct: with the transverse neighbours equal to the centre, max + min equals the sum of the two axial neighbours wherever the centre lies between them, an exact 1-D wave of speed 1. EE's horizon is T = 2 for Q1. |
| F9 | yes | τ now uses the RMS norm. The ℓ² Duhamel bound checks: Σ_{s<T}(T − s)δ ≤ δT²/2, so τ(T) ≤ δ_abs T²/(2A) and τ(ℓ√3) ≤ (3/2)η. τ_∞ is reported only if proved. |
| F10 | yes | C1: ℓ ∈ {8, 16}, so ℓ ≥ 8 holds. I recomputed 32³ × 84 × 7 × 4 × 9 ≈ 6.9 × 10⁸ (T ∈ {28, 56}; nine rules). Floating point is confined to φ^lin and the diagnostics, with the reason stated. C2 and C4 are dropped. C3 sizes check: (a) 2^18 × 16 × 6 × 9 ≈ 2.3 × 10⁸; (b) 12³ × 10⁴ × 4 × 8 ≈ 5.5 × 10⁸. |
| F11 | yes | The writer-ownership and directory checks are recorded in §0. #1636 and #1574 are noted, and #1636 is read at P0. |
| F12 | yes | The McKee–Smyth/Smith classification is in P0, and P6 is based on it. The k = (π, π, π) condition is included. |
| Hand-check adoptions | yes | W-1's integer-affine form, η = ℓ²/(3A) exactly, the stationarity lemma sourced to UNIV-1's G(s) property, and Q5b over ℤ. Each is cited as hand-checked, not as reviewed derivations (audit §9 heading, plan §1.5). |

## New findings in draft 1

**R1 (moderate, definitional; fix before execution). R-MEAN's residual law and ME's residual law
differ, and Q4a's identity holds for only one of them.**
- Evidence:
  - §2.2 defines φ_i = E[X_i ∣ z]/m − X_c/m "under a stated residual law".
  - §2.6 defines ME through E[φ(t+1) ∣ coarse history] "under the residual law that the dynamics
    itself produces from ν".
  - Q4a states Hermite's identity for E[X(t+1) ∣ z(t), z(t−1)].
- Hermite gives exact one-step mean-linearity of the fine amplitude X(t+1). It carries over to φ(t+1)
  only through the tower property, that is, only if φ(t+1) is the conditional mean under the law the
  dynamics produces.
- If φ(t+1) is computed under a fixed stated ν, the difference is
  (E[ρ(t+1) ∣ history] − E_ν[ρ])/m. That can be as large as (m − 1)/(2m) coarse units, larger than
  the 1/(3m) floor Q4 is meant to remove. In that case ε₁ = 0 does not follow.
- Fix: define R-MEAN's φ through the dynamically produced conditional law (ν at the initial steps
  only), as ME already does. Then the one-step claim follows from the tower property, and Q4b's
  question, whether that law stays uniform, is exactly what decides whether φ stays a simple coarse
  readout.

**R2 (nit).** MC-1's source is given as "Q4a identity". For the real linear update, exact one-step
mean-linearity holds by linearity of expectation, whatever the residual law. Correct the source.
The control remains non-vacuous (MC-2 is its contrast).

**R3 (nit).** ME-POSITIVE reads "ε_K → 0, or ε_K = 0, for K ≥ ℓ√d". State the limiting variable,
for example ε_K → 0 as ℓ → ∞ with K = ⌈ℓ√d⌉, or a fixed bound on ε_K.

**R4 (nit).** The RMS in τ needs a finite site set. State "on the torus, or over the support of the
prepared deviation" for statements on ℤ^d.

**R5 (nit; disclosure is adequate).** C3(a)'s d = 2 rounding ⌊(Σ + 1)/2⌋ rounds ties upward, so it
is not reflection covariant (Σ = 1 gives 1, Σ = −1 gives 0). It is not in class T. The plan already
discloses that it is not a §4 member. Add that it fails (iii), so that no Q3 or class-T inference
draws on it. Under m = 2 uniform residuals, Hermite with n = 2 still gives exact one-step
mean-linearity, so C3(a) remains a valid persistence instance.

No other change introduces a defect. The overlap note's proposed resolution is adopted as written
on EMERGENT-LIN's side, and no computation listed here is duplicated on that side.
