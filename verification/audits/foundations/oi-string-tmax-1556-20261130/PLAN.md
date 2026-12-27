# #1556 OI-STRING T_max unit: plan (rev2.1)

## Status

- **Stage.** Plan for independent non-author acceptance, revised (rev1) after the independent plan review of rev0 at `2e47c161` (verdict REVISE), and again (rev2) after the delta check of rev1 at `63008b6d` (verdict REVISE). The rev2 RESPONSE.md maps that check's items to their edits. Rev2.1 applies the three non-blocking nits of the plan's acceptance (the source of the sumset form in N1 and N2 × Π-V, the time reading of Π-M, and the scope of the Π-V containment condition) and changes nothing else. No argument has been made and no computation has been run. The argument starts only after the plan is accepted and execution is separately approved by the owner.
- **Authorization.** Planning only, under #1556 comment 7275954043 (`amaybaum`, 2026-11-30T10:41:55Z). The comment quotes the owner's decision of 2026-11-30; its OI-STRING part reads:

  > Approved: bounded planning for OI-AOP-1 (#1641) and OI-STRING (#1556). Execution requires separate approval. … For OI-STRING, independently assess the existing confinement obstruction and investigate its finite-time extension T_max(r,q). Distinguish native excitations from emergent effective strings. Use separate branches, obtain independent plan acceptance and respect the applicable concurrency limits. Do not introduce new physical premises or modify manuscripts.

  The full quotation is in EVIDENCE §0. Writer: Claude, as recorded in the same comment.
- **Concurrency.** The authorization asks that "the applicable concurrency limits" be respected.
  - The unit writes only its own directory, on its own branch.
  - The OI-AOP-1 unit (#1641) has a separate branch and directory, so no item with a different writer writes the same branch, file or artifact (§A.45 rule 3).
  - The planning stage runs no computation and no agent-heavy work.
  - Execution, when separately approved, observes §A.40's resource limits, including its disk thresholds for starting agents.
- **Pin and home.** `main` at `73341899b6b1d65c7ca9b60b763b18e5c9c93102`. Directory `verification/audits/foundations/oi-string-tmax-1556-20261130/`, branch `research/oi-string-tmax-1556-20261130`, guiding draft PR #1666. The evidence is in EVIDENCE.md (rev1), whose labels E1–E20, O1–O9 and X1–X11 are used below.
- **Scope.** Bounded and paper-only: hand derivation and source reading. Excluded: computation, Lean, manuscript, ledger or premise changes, new physical premises, CI dispatch, freeze and merge.

## Goal link (§A.47)

- **Item served.** #1556, tier Exploratory (owner, 2026-11-25, #1556 comment 7163940263), whose stated reason is that the work "must not displace existing higher-tier active work".
- **What this work decides for it.**
  - (i) Whether the landed native confinement obstruction (REPORT-r3 §5) survives an independent re-derivation, and on what scope.
  - (ii) The value and scaling of T_max for the record's native rule class, and which data classes it covers.
  - (iii) Which native statements bear on effective-level descriptions, so that the S1/S1′ boundary of the bridge map is stated precisely.
- **What it cannot decide.** Whether observer-level or effective strings exist (S1′, E20). The link names no expected outcome; expectations are disclosed separately below.

## Which requirement each verdict addresses

The owner distinguishes mathematical possibility, physical selection and operational realization.

- **Mathematical possibility within the stated rule class.** Every verdict of this unit is of this kind: a statement about solutions of E1 under stated hypotheses, or, in Part C, about a named description of them.
- **Physical selection.** No verdict addresses it, that is, whether nature's update is E1, which alpha it carries, or at which level alpha = 1/d belongs. Linearity is "a further restriction imposed on the selected lattice model" (SM:240), and the level of alpha is undetermined (SM:232).
- **Operational realization.** No verdict addresses it, that is, whether an embedded observer can prepare or register a native excitation. #1558 found the observer interface operationally classical (X8).

## No new physical premise

- The unit adopts no premise, mechanism or selection principle.
- Its inputs are:
  - the rule E1 with its hypotheses, as the record states them;
  - the corpus results listed in EVIDENCE §4–§5, cited with their status;
  - standard algebra over Z/q and Laurent rings.
- An effective description enters only as an object the corpus already names (D11), at the status the corpus gives it. No coarse-graining is introduced.
- A step that would need anything else stops the affected item (Stop condition).

## Symbols

| Symbol | Meaning |
|---|---|
| L_z | A period in the coordinate a_d (class (P_{L_z})) |
| L_T | The side of a torus (Z/L_T)^d |
| T_lo(r), T_up(r) | Proved lower and upper bounds on T_max |
| K(λ) | The record's splitting field; it appears only in references to the record's Steps 3–5 |

## Definitions, fixed in advance

- **D1. Rule class 𝓛.** E1 on Z^d, with q ≥ 2 and alpha ∈ (Z/q)^×, that is, alpha a unit modulo every prime factor of q.
  - The record's class is d ≥ 2.
  - d = 1 is admitted only for the separate question QB8.
  - The selected update of Main:298 is the member (d, q, alpha) = (3, 2, 1).
- **D2. Data and solution.**
  - Data are a pair (x(0), x(1)) of configurations Z^d → Z/q, not both zero.
  - x(t) for t ≥ 2 is given by E1. E1 has range 1, so it is defined for data of any support.
- **D3. Support.** supp f = {a : f(a) ≠ 0}. A zero slice has empty support and is contained in every set. Intermediate zero slices are allowed (E12 passes through one).
- **D4. Tubes.** For an integer r ≥ 0:
  - Tube_r = {a : |a_1| ≤ r}, the record's tube, a slab;
  - Cyl_r = {a : |a_1| ≤ r, |a_2| ≤ r} for d ≥ 2, a tube around a line when d = 3 (O3).
- **D5. Data classes.**
  - (F) finitely supported: the record's class.
  - (P_{L_z}) periodic in a_d with period L_z, and finitely supported in the other coordinates: Corollary 3's class, with no condition on gcd(L_z, q).
  - (X) any data supported in the tube, with no finiteness or periodicity in a_2, …, a_d.
  - (F) and (P_{L_z}) are subclasses of (X). O1 is resolved by stating (X) explicitly.
- **D6. Stay time.** For data with D ⊆ S:
  - τ(x; S) = sup{t ≥ 0 : supp x(s) ⊆ S for every 0 ≤ s ≤ t};
  - the value ∞ is allowed.
- **D7. T_max.**
  - **Primary quantity.** T_max(r; d, q, alpha) is the supremum of τ(x; Tube_r) over nonzero data of class (F) with D ⊆ Tube_r, for fixed (d, q, alpha) ∈ 𝓛 with d ≥ 2. This is E17's quantity, which the record defines for fixed d and admissible (q, alpha).
  - **Derived quantity.** T_max^sup(r, q) := sup over alpha ∈ (Z/q)^× and d ≥ 2 of T_max(r; d, q, alpha). It is the derived reading of the owner's "T_max(r,q)", named separately and reported only through the primary quantity.
  - **Secondary quantities.** T_max(r; d, q, alpha, class, S) for the other classes and for S = Cyl_r, each reported separately.
- **D8. Settings.**
  - **The infinite lattice Z^d.**
  - **The torus (Z/L_T)^d (finite representative, Main:62).** A torus stay time is defined only when the no-wrap window contains the exit time T_up(r) + 1 for the proved upper bound T_up.
    - For tube statements, in every data class, the window is the a_1 condition (2r + 1) + 2t ≤ L_T at t = T_up(r) + 1. That is L_T ≥ 10r + 9 under the record's T_up = 4r + 3, and L_T ≥ 6r + 7 if T_up = 2r + 2 is proved. The a_1 condition suffices because route D1 treats the transverse coordinates as part of the coefficient ring, so it applies on the torus directly, with transversally periodic data of class (X), as long as the a_1 coordinate does not wrap. Transverse wrap-around needs no separate condition.
    - E15's every-coordinate condition (the extent of D plus 2t + 1 at most L_T in each coordinate) is used only where an infinite-lattice statement is transferred to the torus by periodization: A-tor, and any statement proved only on Z^d.
    - Below the window no torus T_max is stated. "For all time" has no content on the torus, since every orbit is periodic.
- **D9. Native excitation.** A solution, in the sense of D2, of a rule in 𝓛 on the substratum lattice itself. By linearity, the difference of two solutions of the same rule is again a solution (*N-diff*). A native statement about data in a tube is therefore a statement about tube-localized differences against any background solution.
- **D10. Effective structure.** A feature of a description Π(history) for an admitted Π (D11), not of the native configuration. There are two kinds:
  - **E-diff:** a difference between Π of two histories that differ by an N-diff;
  - **E-def:** a localized feature of Π of a single history that need not come from a localized native difference, for example a defect of a nonlinear readout of an extended configuration.
- **D11. Admitted coarse-grainings.** These are admitted for classification only. Nothing is assumed about them beyond what the corpus states.
  - **Π-V:** restriction to a finite visible region V ((D1) of GR App. B), under the hidden prior (Main §3.2; GR §3.2 lemma (a); App. B under (D1)–(D5)).
  - **Π-L:** the observer-level linear operator L_obs (SM:232, "the map φ→L_obs→Δ_g is not proved").
  - **Π-M:** the nonlinear readout M = exp(2πi Lie[dφ]/q) and its induced measure (SM §6.5; SM:809, "under-determined").

  Block averaging, renormalization maps and other coarse-grainings are not admitted, since admitting them would introduce a new premise.
- **Level labels.** Every verdict carries one level label: **NATIVE** (about D9 objects) or **EFFECTIVE** (about D10 objects of a named Π). A NATIVE no-go is never restated as an EFFECTIVE no-go.

## Part A: independent assessment of the landed obstruction

### Statements under assessment (quoted in EVIDENCE §2)

| Id | Statement | Hypotheses as landed | Core |
|---|---|---|---|
| A-a | Light cone (E4) | E7 | yes |
| A-b | Eventual growth with transient T*_u (E5) | E7 | yes |
| A-c | Exact increment for prime q (E6) | E7, q prime | no |
| A-C1 | No bounded-for-all-time solution (E8) | E7, class (F) | yes |
| A-C2 | supp x(t) ⊄ Tube_r for **every** integer t ≥ 4r + 4, hence T_max ≤ 4r + 3 (E9, E18) | E7, class (F), Tube_r | yes |
| A-C3 | Transverse (a), (b) and tube exit for z-periodic data (E10) | d ≥ 3, class (P_{L_z}), gcd(L_z, q) = 1 | no |
| A-sc | Scope: E1's class, the SM citations, and Main:298 as a member (E2, EVIDENCE §4) | — | no |
| A-tor | Torus agreement window (E15) | — | no |
| A-d1 | d = 1 glider at alpha = 1 (E13) | d = 1 | no |

**Support layer and standing (EVIDENCE §3).** The statements are a paper proof checked by hand by one independent non-author model review at r2. They are accepted and preserved under §A.46 item 8, and not kernel-verified.

### Method for each statement

Every step carries an independence mark:
- **D:** a different route, sharing no step with §5.3;
- **H:** a hand re-derivation of the record's own step, written out in full without copying the record's text;
- **S:** a step shared with the record, re-derived by hand and marked as not independent in method.

| Id | Primary route | Fallback |
|---|---|---|
| A-a | **D.** The Main §3.3 coupling-graph cone (Main:370), in its clause for a site set of any cardinality with finite reading sets N_i (EVIDENCE §5), applied to the phase-space map (x(t−1), x(t)) ↦ (x(t), x(t+1)), whose coupling graph is the ℓ1 nearest-neighbour graph. The kernel covers the pointwise step (`iterate_dependsOnlyOn_ball`). The cone is a dependence statement; the step to a support bound is linearity, since the zero data give the zero solution | **H:** the record's induction h_{x(t)} ≤ max(h_{x(t−1)} + c, h_{x(t−2)}) |
| A-C1, A-C2 | **D1, the front route.** A leading-slice recursion along ±e_1, written over Z/q directly. Its injectivity step is the only use of the unit hypothesis: multiplication by alpha is injective on Z/q and on configurations. It needs no CRT reduction, no field extension and no irreducibility. This is the R-tri kind of leading-term argument (EVIDENCE §5), used as a pattern only, not as a premise. Target statements, all unproved: **(L-F1)** with e_t := max{a_1 : a ∈ supp x(t)} (−∞ on a zero slice), e_{t−1} ≤ e_t implies e_{t+1} = e_t + 1, and symmetrically for the lower front; **(L-F2)** an exit bound for Tube_r derived from L-F1 and nonzeroness, together with **persistence**: once a front has passed ±r it advances at every later step, so the solution does not re-enter Tube_r. A-C2 is checked in its every-t form | **H:** the record's derivation of Corollary 2 from (b) (the arithmetic of E9, including its every-t clause) |
| A-b | **D2.** The norm N(x(t), x(t+1)) = x(t)² − P x(t) x(t+1) + x(t+1)² is conserved in t. This is two lines of Laurent-ring algebra, written out in the report. The route combines it with front monotonicity in a general direction u, using initial forms in the domain F_p[x^±], and reduces composite q to prime q by Step 1 (H; its injectivity step is where the unit hypothesis enters). **Where d ≥ 2 must enter:** front monotonicity alone shows only that one of the ±u fronts eventually advances. K5 shows that in d = 1 the u-front can retreat forever while the −u front translates. D2 must exclude that through N: if h_{x(t)}(u) → −∞, the bound h_N(u) ≤ max(2h_t, c + h_t + h_{t+1}, 2h_{t+1}) (h_t := h_{x(t)}(u)) forces N = 0, so N ≠ 0 is the step at which d ≥ 2 is used (for d = 1 and alpha² ≡ 1 the glider has N = 0, E13). N ≠ 0 is attempted by a Newton-polytope argument; if that is not completed, Step 3 is re-derived by hand and marked **S**. The N ≠ 0 step gives eventual growth in every direction, but not the explicit transient T*_u | **H** of Steps 4–6. This is what checks (b)'s constant T*_u and its lower bound as stated, whatever D2 yields |
| A-c | **H** of Step 5 | — |
| A-C3 | **D1** for the tube-exit part: D1 is indifferent to the transverse coefficient ring, and so to gcd(L_z, q). **H** of Step 7 for (a) and (b) in transverse directions | — |
| A-sc | Hand check of the reduction of Main:298 to E1 at (3, 2, 1). Check that SM:92, 106, 224, 232 and 240 say what EVIDENCE §4 quotes | — |
| A-tor | **D.** The periodization of the infinite-lattice solution, combined with A-a | **H** of E15 |
| A-d1 | Hand evaluation (control K5) | — |

**Theorem recovery before concession.** If a statement's re-derivation fails at a step, the report records, before any label is given:
- the strongest result that is re-derived;
- its hypotheses;
- its dependencies: every corpus result and record step it uses, each with its own D/H/S mark;
- the verification performed: which steps were checked by hand and how, and which controls bear on them;
- the attempted repair;
- the precise remaining gap.

A failed re-derivation is not a refutation (AGENTS, Code Review Rules).

## Part B: the finite-time extension of T_max

### Questions, each with its own verdict

- **QB1.** Is T_max(r; d, q, alpha) finite for every r ≥ 0 and every member of 𝓛 with d ≥ 2?
- **QB2.** What explicit bounds T_lo and T_up hold, each proved?
- **QB3.** How does T_max scale in r, and is a bound sharp?
- **QB4.** Does T_max depend on q, alpha or d within 𝓛? This question decides whether T_max^sup equals the common value.
- **QB5.** Do the answers extend to classes (P_{L_z}) with p | L_z for some prime p | q, and to (X)?
- **QB6.** What are the answers for Cyl_r (d ≥ 2; string-like for d = 3)?
- **QB7.** On the torus, which statements hold within the no-wrap window (D8)?
- **QB8.** For d = 1, outside the record's class: what is T_max? This is reported separately and has no bearing on QB1–QB4.

### Routes, fixed in advance

1. **B-R1 (upper bound, with persistence).** The front route D1 of Part A, applied to Tube_r. Because it works over any coefficient ring on which multiplication by alpha is injective, it is applied unchanged to (P_{L_z}) for every L_z and to (X) (QB5). Cyl_r ⊆ Tube_r transfers the upper bound to QB6.
2. **B-R2 (lower bound).** The explicit time-reversed point source of E12 (control K2). This bound is known before the argument (Outcomes, below); B-R2 only writes it out.
3. **B-R3 (fallback for the upper bound only).** Used if B-R1 fails at a named step: the record's Step 6, applied jointly to u = e_1 and u = −e_1, to sharpen 4r + 3.

**Not opened.**
- Tubes about non-coordinate directions.
- Rules outside 𝓛: a centre term, anisotropic or non-unit coefficients, non-cyclic finite abelian groups, affine, nonlinear, rounded or state-dependent F.
- Any statement about Π-M beyond Part C.

### What would need computation (each needs separate owner authorization; none is run here)

- **C-1.** Exact stay-map computations for small r, q and d. For class (P_{L_z}) on transverse tori, T_max is the largest t for which the linear map from tube data to the out-of-tube parts of x(2), …, x(t) has a nonzero kernel. Composite q needs module (Howell or Smith form) computations.
- **C-2.** An exhaustive search over small finitely supported data, as a countercontrol for any exact value claimed.
- **C-3.** Kernel formalization of L-F1, L-F2 and the exit bound. This needs a Lean authorization.
- **C-4.** Anything about Π-M. This first needs the readout map and the induced measure fixed, which is an owner decision (SM:809).

A computation authorized later carries its own preregistered decision rule. It does not change a verdict of this unit after the fact.

## Part C: native excitations and emergent effective strings

### The effective statement assessed in each cell, fixed in advance

In every cell:
- the native object is an N-diff x_Δ, the solution with data Δ;
- the two histories are h and h + x_Δ, with h an arbitrary background solution;
- the effective object is the E-diff of the named Π.

"Support" and "exit" are fixed per column as follows.

- **Π-V.**
  - The E-diff is the visible difference δ_V(t) = (h + x_Δ)(t)|_V − h(t)|_V = x_Δ(t)|_V, for two histories that share their hidden initial configuration. Its support is supp δ_V(t) = supp x_Δ(t) ∩ V.
  - "δ_V exits Tube_r at t" means supp δ_V(t) ⊄ Tube_r.
  - δ_V is defined for any data. The Π-V statement for N2 requires V to contain the native solution's light cone up to the time assessed (D + t·oct). That containment needs D bounded, so that statement is made for class (F) data only. The N3 cell is conditioned on the native u-front lying in V.
  - A law-level object, the difference of visible transition laws, is not assessed beyond N1, where GR §3.2 lemma (a) already states it.
- **Π-M.** The E-diff is the set of links at which M(h + x_Δ)(t) ≠ M(h)(t). "Exits Tube_r" means that this set contains a link with an endpoint outside Tube_r. M is built from φ(n + e_j) − φ(n) at one configuration (SM:811), and the map from native data to φ is under-determined (SM:809). The cell therefore stipulates, as the object it assesses and not as a corpus statement (D11), that M at time t is read from the native phase-space state (x(t−1), x(t)) at time t. The assessed time is fixed at t = T_up(r) + 1. The readout's reading radius affects only where the exit link may lie, not the time.
- **Π-L.** The E-diff is defined as for Π-M, with L_obs in place of M. All three Π-L cells are fixed **UNDETERMINED in advance**, for the reason SM:232 gives: "the map φ→L_obs→Δ_g is not proved anywhere in this framework". No relation between native histories and Π-L histories is available to carry any statement across.

| Native result (NATIVE) | Π-V: statement assessed | Π-L | Π-M: statement assessed |
|---|---|---|---|
| N1: light cone (A-a) | supp δ_V(t) ⊆ (supp Δ + t·oct) ∩ V for all t, with t·oct the lattice ℓ1 ball of radius t. The sumset form is that of route D of A-a (the Main:370 dependence cone); the hull form of E4 gives only conv(supp Δ) + t·oct | UNDETERMINED (fixed) | The E-diff links lie within the readout's reading radius of supp x_Δ(t) ∪ supp x_Δ(t−1) |
| N2: tube exit with persistence (A-C2, Part B) | For class (F) data Δ ⊆ Tube_r and V ⊇ D + (T_up(r) + 1)·oct (lattice sumset, by route D of A-a): δ_V exits Tube_r at t = T_up(r) + 1 (by N1, δ_V(t) = x_Δ(t) at that time) | UNDETERMINED (fixed) | For Δ ⊆ Tube_r: for every background h, the Π-M E-diff exits Tube_r at t = T_up(r) + 1 |
| N3: eventual growth in every direction (A-b) | The u-front of δ_V equals the native u-front of x_Δ while the latter lies in V | UNDETERMINED (fixed) | The Π-M E-diff grows in every direction u |
| E-def objects (EFFECTIVE) | NOT-COVERED (fixed) | NOT-COVERED (fixed) | NOT-COVERED (fixed) |

### Cell labels

Each cell not fixed above gets exactly one label, at the EFFECTIVE level:
- **TRANSFERS:** a written one-direction derivation of the cell's stated effective statement from the native result and corpus statements about Π, with Π's corpus status carried into the conclusion;
- **DOES-NOT-TRANSFER:** an explicit witness, meaning a Π instance, a datum Δ and a background h for which the stated effective statement fails;
- **UNDETERMINED:** neither of the above;
- **NOT-COVERED:** the effective object is not an N-diff of any kind the native result treats. This is fixed for the E-def row.

### What Part C may state

The only effective statements this unit makes are the cell labels, each with its written derivation or witness.
- A TRANSFERS label on N2 × Π-V is a scoped statement about E-diff objects of Π-V for class (F) data, under the cell's condition V ⊇ D + (T_up(r) + 1)·oct.
- It is not, and is never restated as, a no-go for effective or observer-level strings, and not a statement about E-def objects.
- S1′ (E20) stays "unsupported; the earliest unsupported OI → strings step" under every outcome.
- No label is a statement about physical selection or operational realization.

## Controls with known answers (hand-computed; answers disclosed)

Each control is reproduced by hand in the report before any verdict.

| Control | System | Known answer | Role |
|---|---|---|---|
| **K0.** Zero configuration | Data (0, 0) | x(t) = 0 for all t, so τ = ∞ for every S. Excluded by "nonzero" (D2). Every route names the step where nonzeroness is used | Trivially confined; excluded |
| **K1.** Point source (known spreading) | Any member of 𝓛, d ≥ 1; x(0) = 0, x(1) = δ_0 | The coefficient of x(t) at ±(t−1)e_j is alpha^{t−1} (one walk), a unit, so h_{x(t)}(e_1) = t − 1 for t ≥ 1. D = {0} ⊆ Tube_r. It stays through t = r + 1 and first exits at t = r + 2 | Positive control for spreading |
| **K2.** Time-reversed point source (record §5.4; r3 F3 convention) | Any member of 𝓛, d ≥ 1; T0 ≥ 0; y(0) = x(T0+1), y(1) = x(T0) with x from K1 | width_{e_1}(D) = 2T0, so D ⊆ Tube_{T0}, and D ⊆ Cyl_{T0} for d ≥ 2. By time reversal (SM:1227), y(s) = x(T0+1−s) for 0 ≤ s ≤ T0+1, so y(T0+1) = 0. Then y(T0+1+k) = −x(k). It stays in Tube_{T0}, and in Cyl_{T0} for d ≥ 2, through s = 2T0 + 2 and first exits at s = 2T0 + 3. At d = 2, q = 3, alpha = 1 and T0 = 5, 8, 11 the widths are 10, 16 and 22, as the r3 delta review reports | Lower-bound witness, T_lo(r) = 2r + 2; the record's own control |
| **K3.** alpha ≡ 0 (record countercontrol) | d = 2, q = 7, alpha = 0 | x(t+1) = −x(t−1): period 4, τ = ∞ for every tube containing D | Countercontrol |
| **K4.** Mixed components (record countercontrol) | d = 2, q = 10, alpha = 5 | Data valued in 2Z/10Z ≅ Z/5, where alpha ≡ 0: period 4, confined. Data valued in 5Z/10Z ≅ Z/2, where alpha ≡ 1: spreads as in K1 | Countercontrol for composite-q handling |
| **K5.** d = 1 glider (record countercontrol) | d = 1, alpha = 1, any q; x(0) = δ_0, x(1) = δ_1 | x(t) = δ_t. h(e_1) = t and h(−e_1) = −t, so (b) fails in direction −e_1. D ⊆ Tube_r for r ≥ 1; it stays through t = r and exits at t = r + 1 ≤ 2r + 2 | Countercontrol for A-b; consistency check for D1 |
| **K6.** Selected update (Main:298) | d = 3, q = 2, alpha = 1; x(0) = 0, x(1) = δ_0 | x(2) = Σ_j (δ_{e_j} + δ_{−e_j}). x(3) = P²δ_0 − δ_0 = δ_0 + Σ_j (δ_{2e_j} + δ_{−2e_j}): the twelve mixed sites ±e_i ± e_j (i < j) each have P² coefficient 2 ≡ 0, and the origin's P² coefficient 6 ≡ 0, so the origin carries −1 ≡ 1. So \|supp x(3)\| = 7 and h_{x(3)}(e_1) = 2 | Native instance; the interior is thinned while the extreme points survive |
| **K7.** Leading-term structure (#1245 K7) | d = 1, q = 2, alpha = 1; P_0 = I, P_1 = A, P_{t+1} = AP_t + P_{t−1} | P_5 = A⁵ + A (mod 2); entry (x, y) is 1 exactly when \|y − x\| ∈ {1, 3, 5}; the leading coefficient is 1 | Checks the leading-coefficient principle D1 uses |

### What each countercontrol must defeat

| Control | Route and step it must defeat | Consistency it must show |
|---|---|---|
| K3 | The injectivity step of D1 (multiplication by alpha injective), of D2, and of Step 1 (alpha a unit mod p). With alpha ≡ 0 each of these steps fails, and the route must not conclude exit | — |
| K4 | The same injectivity steps, on the mod-5 component. On the mod-2 component the routes must apply, and the stated bounds must hold | — |
| K5 | A-b and D2 only: the every-direction growth must fail in −e_1, at the step that uses d ≥ 2 (N ≠ 0) | D1 is not defeated by K5. Its exit at t = r + 1 must be consistent with D1's bound, and its +e_1 front must advance at every step as L-F1 states |
| K0 | The nonzeroness step of every route | — |

The record also used two kinds of control that are not reproducible by hand: random and sparse data, and the z-periodic runs (REPORT-r3 §5.7). They are listed as provenance (X6) and not used. Its d = 1, alpha = 2, q = 5 run was "reported only" by the record and is not a control here.

**Effect of a failed control.**
- A failure of K0, K1, K2, K3 or K5 makes Parts A and B VOID.
- A failure of K4 voids every composite-q statement.
- A failure of K6 voids A-sc.
- A failure of K7 voids route D1, and the fallbacks are used.

## Decision rules (first match; not relaxed after results)

### Part A, for each statement

1. **VOID.** A control governing the statement fails, or a corpus input is mis-cited.
2. **REFUTED.** An explicit datum within the statement's hypotheses is shown by hand to violate its conclusion. For A-C2 this includes a datum whose support lies inside Tube_r at **some** t ≥ 4r + 4. A broken proof step alone does not reach this label.
3. **CONFIRMED-NARROWER.** The conclusion is re-derived only under strictly narrower hypotheses or with a weaker constant, and no counterexample to the stated form is found. The narrowing and the recovery note are recorded.
4. **INCONCLUSIVE.** The conclusion is neither re-derived nor refuted. INCONCLUSIVE leaves the landed record's standing unchanged: a paper proof checked by one independent review, preserved, not kernel-verified.
5. **CONFIRMED.** The conclusion is re-derived as stated, with each step marked D, H or S.

**Aggregate verdict (core: A-a, A-b, A-C1, A-C2).** The worst label among the core statements, in the order VOID > REFUTED > INCONCLUSIVE > CONFIRMED-NARROWER > CONFIRMED. The statements outside the core are reported with their own labels and do not enter the aggregate. Every Part A verdict carries the label NATIVE.

**§A.31 class of each Part A label.**

| Label | §A.31 class | Propagation |
|---|---|---|
| CONFIRMED | CONFIRMING | Record-only |
| CONFIRMED-NARROWER | ELABORATING; NEW if the narrowing exposes a hypothesis the record does not state | Reported to the owner as a possible correction of the preserved record |
| REFUTED | NEW | Reported to the owner without delay |
| INCONCLUSIVE | BORDERLINE (non-gem) | Record-only |
| VOID | BORDERLINE (non-gem) | Record-only |

### Part B, for the primary quantity T_max(r; d, q, alpha): QB1–QB4

Known before the argument: T_up(r) = 4r + 3 (the record, under re-derivation in A-C2) and T_lo(r) = 2r + 2 (K2).

1. **VOID.** A Part B control fails, or Part A is VOID.
2. **REFUTES-RECORD.** Part A is REFUTED at A-C2: a datum in the hypotheses has support inside Tube_r at some t ≥ 4r + 4. The datum is reported. QB1 is answered by it only if its τ is ∞, or if a new upper bound on T_max is proved in the same report; otherwise QB1 stays open.
3. **T-OPEN.** A-C2 is INCONCLUSIVE: the upper bound is not re-derived. T_lo = 2r + 2 is still reported.
4. **T-NARROWER(scope).** A-C2 is CONFIRMED-NARROWER. The upper bound is re-derived only under narrower hypotheses or with a weaker constant than 4r + 3. The label states that narrowed scope (the members of 𝓛, data class and constant for which an upper bound is proved), reports that bound as T_up on that scope, and reports T_lo = 2r + 2.
5. **T-EXACT(f).** A-C2 is CONFIRMED, and T_up(r) = T_lo(r) = f(r; d, q, alpha) is proved for every r ≥ 0 and every member of a named set 𝓜 ⊆ 𝓛 with d ≥ 2. T_up is proved by an argument with persistence (L-F2), and T_lo by an explicit datum: each direction has its own witness (§A.34). QB4 reads "independent of q, alpha and d" only if f does not involve them and 𝓜 is the whole of 𝓛 with d ≥ 2, and only then is T_max^sup(r, q) = f(r) stated.
6. **T-BRACKET(T_lo, T_up).** A-C2 is CONFIRMED, both bounds are proved on a named set 𝓜, T_lo < T_up for some r, and T_up(r) < 4r + 3 for some r. An improvement must go beyond what is known before the argument; T_lo = 2r + 2 from K2 does not count.
7. **T-KNOWN.** A-C2 is CONFIRMED, and only the known bracket [2r + 2, 4r + 3] is re-derived.

**Mapping from A-C2.** Each Part A outcome for A-C2 maps to exactly one group of Part B labels:

| A-C2 | Part B label |
|---|---|
| VOID | VOID |
| REFUTED | REFUTES-RECORD |
| INCONCLUSIVE | T-OPEN |
| CONFIRMED-NARROWER | T-NARROWER |
| CONFIRMED | T-EXACT, T-BRACKET or T-KNOWN, by first match |

**Partial coverage.** If T-EXACT, T-BRACKET or T-KNOWN holds only on a proper subset 𝓜 of 𝓛 (d ≥ 2), the label carries the scope fields of the scope rule (rule, d, q, alpha, data class, tube, setting). The members outside 𝓜 receive their own label, by applying the same list to them.

While K2 passes, there is no outcome with an unproved lower bound.

**QB5–QB8.** For each class, tube and setting, the sub-verdict is one of:
- **EXTENDS(T_lo, T_up):** the bounds are proved for that case;
- **NOT-EXTENDED(step):** the route fails at the named step;
- **NOT-REACHED:** the stop condition applied.

Every Part B verdict carries the label NATIVE.

### Part C, for each cell

The labels are defined above. A cell not fixed in advance is TRANSFERS or DOES-NOT-TRANSFER only with its written derivation or witness; otherwise it is UNDETERMINED. Every Part C label carries the label EFFECTIVE and names its Π.

### Scope of negative results (Code Review Rules, "Bridge and no-go scope")

- Each REFUTED, T-NARROWER, T-EXACT, T-BRACKET, T-KNOWN or EXTENDS verdict names the class it covers: rule, d, q, alpha, data class, tube and setting.
- No verdict is stated for a rule outside 𝓛 or for an effective description other than through a Part C cell.

## Productivity test (§A.31), fixed before the argument

**Part A.** The classes are as tabulated above.

**Part B.** Facts known before the argument are excluded from the test: the record's T_up = 4r + 3, its "of order r", and K2's T_lo = 2r + 2. Part B is a gem only if both of the following hold:
- **It yields a fact strictly stronger than the known bracket [2r + 2, 4r + 3].** That is, an upper bound below 4r + 3 for some r, an exact value, or a proved bound for (P_{L_z}) with p | L_z or for (X).
- **The fact constrains the S1 row of the bridge map or exposes a hidden assumption.** Concretely, one of the following:
  - **(i)** the tube-exit statement is proved without the condition d ≥ 2, or without gcd(L_z, q) = 1. This exposes that the S1 row's stated conditions (E20, E10) are needed for the every-direction growth (A-b), not for tube exit.
  - **(ii)** the tube-exit statement is proved for class (X). The S1 row's exclusion then covers native excitations extended without bound along the tube, which is the string-like case, rather than only finitely supported or coprime-periodic ones.

Otherwise Part B is ELABORATING. An outcome of T-KNOWN or T-OPEN is record-only, and T-NARROWER takes the §A.31 class of A-C2's CONFIRMED-NARROWER label. Before any novelty claim, a bounded literature check is made on the polynomial treatment of additive cellular automata ([background], Martin-Odlyzko-Wolfram 1984). Every literature statement is marked verified or [background], as in the record. A novelty claim not checked against the literature is limited to "new to the corpus".

## Outcomes fixed in advance (disclosure)

**Known before the argument.**
- E1–E20, the two delta reviews, and the answers of K0–K7.
- In particular, K2 gives T_lo(r) = 2r + 2 for Tube_r, and for Cyl_r when d ≥ 2, for every member of 𝓛 and every d ≥ 1. The record states only "of order r" (EVIDENCE O2).

**Expected (planning-time sketch, not evidence).**
- **Part A:** CONFIRMED for the core.
- **Part B:** the front route D1 suggests that T_up meets K2's value. The expected verdict is T-EXACT(2r + 2) for the primary quantity, with f independent of q, alpha and d. EXTENDS(2r + 2, 2r + 2) is expected for (P_{L_z}) with any L_z, for (X) and for Cyl_r. QB8 is expected to give the same value for d = 1, where the record makes no claim.
- **Part C:** N1 × Π-V TRANSFERS. N2 × Π-V TRANSFERS under the cell's condition V ⊇ D + (T_up(r) + 1)·oct. The Π-M cells are UNDETERMINED. The Π-L cells are fixed UNDETERMINED, and the E-def row is fixed NOT-COVERED.

**Favourable-branch scrutiny (§A.31).** The expected Part B outcome is stronger than the record in constant and in scope, and it comes from a simpler route. That route is therefore pressure-tested at each of these points, and each check is recorded in the report:
- (i) zero slices (D3);
- (ii) composite q, where only injectivity of multiplication by alpha is available;
- (iii) data with infinite transverse support (class (X));
- (iv) the torus window (D8);
- (v) the countercontrols:
  - K3 and K4 must defeat the injectivity step of D1, D2 and Step 1;
  - K5 must defeat A-b and D2 at the step that uses d ≥ 2, and must be consistent with D1 (exit at r + 1 ≤ 2r + 2, with the +e_1 front advancing as L-F1 states);
- (vi) the upper bound, including persistence, must be consistent with K2's exact stay time.

**Reachable verdicts.** Every label in the decision rules is reachable. In every Part B outcome other than VOID, the lower bound is the value 2r + 2 that K2 fixes in advance. The rules do not depend on which upper value is found.

## Three-way distinction

| Requirement | Addressed here? | Why |
|---|---|---|
| Mathematical possibility | Yes, for 𝓛 only | All Part A and Part B verdicts, and the Part C cells as statements about named descriptions |
| Physical selection | No | That nature's update lies in 𝓛 is the posit ledger's (vii) and (xiii) and SM:240. Nothing here supports or weakens it |
| Operational realization | No | No preparation, registration or observer statistics are treated. #1558's classical interface stands (X8) |

## Invariants and checkpoints (§A.41)

| # | Invariant asserted | Checkpoint that measures it |
|---|---|---|
| I1 | The unit adds no computational artifact and cites no computational output of its own as evidence | The branch diff against the pin (`git diff --stat`) contains only `.md` files in the unit directory. The report cites no script, digest or output produced by the unit |
| I2 | No manuscript, ledger, Lean or premise change | The same diff touches no path outside `verification/audits/foundations/oi-string-tmax-1556-20261130/` |
| I3 | No new physical premise | The report's premise table lists every input of every step, with its corpus anchor (EVIDENCE §4–§5) or "standard algebra". The reviewer checks each row |
| I4 | Every verdict carries one level label | The verdict table has a non-empty NATIVE/EFFECTIVE column in every row. No NATIVE no-go row is restated with an EFFECTIVE label, and every EFFECTIVE row names its Π and Part C cell |
| I5 | Controls precede verdicts, with the disclosed answers | Report §1 reproduces K0–K7 and the countercontrol table, and the reviewer compares them with this plan |
| I6 | The decision rules are not relaxed | The report records PLAN.md's SHA-256 at acceptance; the PLAN blob at the report commit has the same hash |
| I7 | Each step's independence is marked | The Part A table has a D/H/S column for every step |
| I8 | Equivalences have both directions | Every "exactly", "=" for T_max or "iff" in a verdict names its upper-bound witness (with persistence) and its lower-bound witness separately (§A.34) |
| I9 | Negative results name their class | Each no-go row has the scope fields of the scope rule |
| I10 | Off-`main` references are classified | The report carries a trace table in the form below, and no row is "support off `main`" unless closed |
| I11 | The pin is fixed | The report states pin `73341899`, and its line citations resolve at it |
| I12 | No push beyond the branch, no launch | The guiding draft PR #1666 stays a draft. Its timeline shows no `workflow_dispatch`, freeze or merge |
| I13 | The stop condition is honoured | The report's last section lists each stop trigger met and the label it caused |
| I14 | Every Part A label has a §A.31 class | The Part A verdict table has a class column filled from the class table |

## Off-`main` reference trace (§A.42 item 8)

| Reference | Claim in this plan | Classification |
|---|---|---|
| #1556 comment 7275954043 (`amaybaum`, 2026-11-30T10:41:55Z) | This unit's authorization and writer | An owner decision this record relies on, quoted with author and time here and in full in EVIDENCE §0 (§A.42 item 7) |
| PR #1666 | Guiding draft PR | Provenance |
| PR #1563 comments 7166923987, 7169921558, 7169922464 | Review standing of the record | Provenance. REPORT-r3 §0 on `main` states the standing. No verdict uses the reviews' mathematics or computations |
| PR #1563 comment 7186144944; #1169 comments 7184808247 and 7185991140 | The record's acceptance and preservation | Provenance; no verdict depends on it |
| #1556 comment 7163940263 | Tier and the owner's reason (Goal link) | Provenance. The tier is planning data (§A.45 rule 1) |
| #1556 comments 7166997452 and 7188019554 | Scope history | Provenance |
| REPORT-r3 §5.7 scratch scripts | Not used (Controls) | Provenance |
| #1245 record (R-tri, B-up, K7) | Analogue for D1 and control K7 | Support on `main` (preserved record). Used as a pattern and a control, not as a premise (§A.46 item 7) |
| #1558 findings | Operational-realization row | Context; the kernel identifiers are on `main` |
| #1641 (OI-AOP-1) | Branch separation and concurrency (PLAN Status) | Provenance |

## Does not establish

- That nature's update is E1, or any physical-selection or operational claim. No correctness band moves.
- Anything about rules outside 𝓛, including the general linear rules of ledger (xiii) with a centre term, anisotropy, non-unit coefficients or non-cyclic groups, and nonlinear, rounded or state-dependent rules.
- The existence or absence of effective, observer-level or emergent strings (S1′), flux tubes, or gauge confinement in the SM §6.5 sense (O4). A Part C label concerns only the E-diff objects of its named Π.
- Effective string dynamics, quantization, or anything in the holography ladder (H1–H6) or the reverse direction (R1–R4).
- Kernel verification of the record's §5 or of this unit's results.
- Any correction of the landed record. A REFUTED or CONFIRMED-NARROWER verdict is reported to the owner. A preserved record is corrected only as §A.42 item 6 and §A.46 provide.
- Any manuscript change. Findings that bear on manuscripts are listed for a separate owner decision (§A.25, §A.27).

## Stop condition

The unit stops in any of these cases:
- at the first failed control, with the VOID scope stated under "Effect of a failed control";
- at any step that would need a computation, a new premise, a rule outside 𝓛, a fixed choice of Π-M or its measure, a relation between φ and L_obs, or kernel work. The step is recorded, and the affected item is labelled INCONCLUSIVE (Part A), T-OPEN or NOT-REACHED (Part B), or UNDETERMINED (Part C);
- once every Part A statement has a label and a §A.31 class, Part B has a verdict for QB1–QB4 and a sub-verdict or NOT-REACHED for QB5–QB8, and every Part C cell has a label. Nothing beyond these is opened.

**Output.** One REPORT.md in the unit directory, with the controls first, then Part A, Part B and Part C, the premise table, the trace table and the stop record. It goes to independent non-author result review, and then to the owner. Landing, if any, is a separate owner decision under §A.46 item 8.
