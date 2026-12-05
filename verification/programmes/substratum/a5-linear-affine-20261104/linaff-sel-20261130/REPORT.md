# LINAFF-SEL-1 (#1049): stationarity of the observer-level lift. Report, r2

**Standing: WIP / UNVERIFIED. Model-written paper-only research record; pending independent result review.** Source reading and hand algebra only. No computation, search for examples or Lean build was run; no manuscript, premise or carrier assumption was added or changed. Stationarity is not adopted. A5 remains a posit.

**Revision r2.** Applies nits N1–N9 of the independent result review of REPORT.md at `72298a04` (ACCEPT-WITH-NITS, no blocking findings): wording, attribution, scope and classification only. No verdict, control or decision changes.

- **Plan:** PLAN.md r3 at `adfb71c15df4834f4afc47f567003c2e6e35aa5c` (sha256 3da29ae8…6658) on `research/linaff-1049-20261130`; EVIDENCE.md unchanged (f018b81d…4bc9).
- **Pin:** `main` = `bfb66ac35435cb89bcb898167a103d3132d641a9`. `Main:n`, `SM:n`, `Sub:n` are lines at the pin.
- **Authorization:** #1049 comment 7272955482 (amaybaum, 2026-11-30T08:28:40Z), paper-only, no new physical postulates. Criterion (d) is run as written; the owner question on testing against a lift of S1 is undecided (PLAN §4).

**Goal link (§A.47).** #1049 (tier Foundational). As in PLAN.md: the unit decides which carrier the corpus physically warrants for an invariant-law requirement on the lift, whether stationarity there is more than a relocation of linearity to fixed-point existence, and whether E-4 supplies an independent physical consequence.

**Labels.** Support: [K] kernel; [P] manuscript text at the pin; [P-main] paper derivation in a model-reviewed record on `main`; [P-here] hand algebra or reading in this report, unreviewed; [O] standard external result. Provenance: *prior corpus*, *standard external*, *new to the corpus*.

**Notation.** As in PLAN.md §2: Φ(u, v) = (v, Av − u + b), A real symmetric; P_0 the orthogonal projector onto Ker(A − 2I); carriers cov = ℝ^{2n}, Tq = (ℝ/qℤ)^{2n}, fin = (ℤ/q)^{2n}; P-STAT(X): an invariant Borel probability measure exists on X (bare existence; no law-specific content is used).

## 0. Summary

- **Verdict: first match D4, outcome (d), "representation-dependent / conditional on SM:232".** The corpus states the real cover for the lift (SM:292, SM:312, SM:811), but no stated premise makes the real cover the carrier on which an invariant law is *physically* required (Q-R(b)), and no stated premise fixes how a ℤ/q offset is carried to a real one (Q-R(c)). P-STAT is not reported as a physical selection.
- **Mathematical content on cov, preserved as a conditional result:** P-STAT(cov) ⟺ P_0 b = 0 ⟺ Fix(Φ) ≠ ∅ ⟺ Φ is conjugate to its linear part by a translation. This does not establish that the original affine offset vanishes.
- **Relocation check (RC): fails.** None of M1–M4 justifies stationarity on the lift independently of fixed-point existence through a readout that separates b from 0. On the record searched, stationarity replaces linearity by fixed-point existence and is not a deeper explanation.
- **Q-E: E-1 to E-4 fail.** E-4: the only map from scalar data to the gauge sector found on `main` under the recorded searches reads link differences; a uniform offset gives no source, and the net source of a non-uniform offset in the link-difference sector vanishes identically by telescoping, so P-STAT adds nothing there.
- **S1:** P-STAT holds for S1 on its stated carrier ℤ/5 (four sites); S1 is not excluded. Only its integer lift is.
- **Assumption-watch marker AW-LINAFF-1 (§10):** each "no stationary law at b ≠ 0" statement found on `main` under the recorded searches is a statement about the real cover; on Tq (where defined), on fin and on an infinite lattice read via φ's ℤ/q alphabet an invariant law exists for every offset, and P-STAT(cov) is not a function of the ℤ/q offset class.
- **Productivity: gem** through PLAN §8 routes (1) and (2) (§10). Correctness bands unchanged (consistency-axis work, §A.23).

## 1. Order of work and deviations

The PLAN §4 order was followed: controls; S0 and S3–S6; Q-R; Q-M; RC; Q-E with the E-4 hits classified first; then the rule was applied once.

**Deviations.**
1. **Supplementary source outside the fixed M1–M4 list.** SM:252 (Lemma 1c) names an invariant law "on ℤ^d" as hypothesis H-μ(φ, Θ), "assumed as a hypothesis and not adopted". It was met while checking Q-R and is recorded as M5 in §5, outside the decision rule; it does not change the first match. SM is a source EVIDENCE.md cites.
2. **Further sources read,** each cited directly by an EVIDENCE source (within PLAN §8's scope): Main:60 (the "§1.2 Remark" Main:738 (iv) cites), Main:66 (the "remark following Lemma 3" Main:738 (iii) cites), SM:338 (cited by unit A), Sub:169 (cited by qbeta §7).
3. **Cited rather than re-proved.** Per the owner's direction, S0 and S3–S6 are cited to the plan (hand checks confirmed by the plan reviews of `980b3f98` and `fa80f522`) and to records on `main`; only the steps the decision needs are written out.

## 2. Controls (all green; evidence is hand algebra or the cited record)

| Control | Known answer | Result | Support |
|---|---|---|---|
| K1 | S1 over 𝔽₅ has no fixed point | summing 2x_i − x_{i−1} − x_{i+1} = 1 over the ring gives 0 ≡ 4 (mod 5): green | [P] SM:240 |
| K2 | S1 not linearizable by a time-independent relabelling | relabellings carry fixed points to fixed points; a linear map fixes 0: green | [P] SM:240; [P-main] A5-LA B0.2 |
| K3 | P-STAT(cov) fails for S1's integer lift; P-STAT(fin) holds | lift zero orbit t(t − 1)/2 = 0, 0, 1, 3, 6, 10, 15, 21 ≡ 0, 0, 1, 3, 1, 0, 0, 1 (mod 5); on cov, w ↦ w + 1 on the uniform mode; on fin the counting measure is invariant: green | [P-main] A5-LA §3.0; [P-here] |
| K4 | P-STAT(cov) holds with b ≠ 0 off resonance | κ = 4, b = 1: uniform fixed value b/(2 − κ) = −1/2, the real analogue of v = 2 ≡ −1/2 over 𝔽₅: green | [P-main] A5-LA B0.3(f); [P-here] |
| K5 | N = 3, q = 3, A = T + T⁻¹, b = 1: fixed point on fin, none on cov | fin: A = J − I, v = (2, 0, 0) gives (Σv)𝟙 − 2v + 𝟙 = (−1, 3, 3) ≡ (2, 0, 0); cov: summing Δv = −𝟙 gives 0 = −3: green. A5-LA's internal check C3/B0.3(e), not an independent control | [P-main]; [P-here] |
| K6 | linear massless lift: P-STAT(cov) holds, V-all fails | 0 is fixed; the kernel coordinate x_t = x_0 + tc is unbounded for c ≠ 0: green | [P-main] unit C U1 |
| K7 | reproduce complex-carrier Proposition 4(b) | w_A = Σ_n (v_n − u_n)·e_A1 ↦ w_A + N b_A1, which is S0's w ↦ w + P_0 b with P_0 the A₁ uniform projector, up to the factor N: green | [P-main] complex-carrier Prop. 4(b) |
| K8 | countercontrol: S0 (i)⇒(ii) fails on Tq and fin, no constraint on b follows | fin, S1: Ker(A − 2I) is the constants (A5-LA B0.3(d)) and 4⁻¹ exists in 𝔽₅, so w = mean(v − u) moves by +b; the step "no probability law is invariant under a nonzero translation" fails, since the uniform law on ℤ/5 is translation-invariant. Tq, S1 (d = 1, A integer): Haar measure on ℝ/5ℤ is translation-invariant. The failing step is named, and no constraint results: green | [P-here]; [O] Haar |

D0 does not apply.

## 3. Statements S0 and S3–S6 (cited; status unchanged)

| Statement | Content (PLAN §3) | Support | Provenance |
|---|---|---|---|
| S0 (i)⇒(ii) | P-STAT(cov) ⇒ P_0 b = 0, via w = P_0(v − u) ↦ w + P_0 b | [P-main] uniform A₁ case (E12); [P-here] general; [O] no translation-invariant probability on ℝ^k | prior corpus (uniform); new (general) |
| S0 (ii)⇒(iii) | P_0 b = 0 ⇒ fixed point (v, v) with (A − 2I)v = −b | [P-main] complex-carrier §2.6 (uniform); [O] Im = Ker^⊥ | prior corpus (uniform); new (general) |
| S0 (iii)⇔(iv) | fixed point ⟺ Φ = τ_c L τ_{−c} | [P-main] A5-LA B0.2, lift analogue | prior corpus |
| S0 (iii)⇒(i) | the point mass at the fixed point is invariant | [P-here] | new, immediate |
| S3 | b ⊥ Ker(Â(0) − 2I), which at M = μI₆ with cubic equivariance is the A₁ component; K = 1, κ = 2: (ii) ⟺ b = 0 | [P-main] A5-LA B0.3(c), lift analogue | prior corpus |
| S4 | P-STAT(Tq) where defined, and P-STAT(fin), for every offset | [O] Haar; [P] SM:292 | new as stated |
| S5 | V-all fails whenever Ker(A − 2I) ≠ 0, for every b | [P-main] unit C U1 | prior corpus |
| S6a | P-STAT on ℝ^{2n}/L_0 ⟺ (ii); L(x, x) = (x, x) for x ∈ Ker(A − 2I), and w is constant on cosets | [P-here] | new |
| S6b | on the quotient by Ker(A − 2I) × Ker(A − 2I) (preserved: L(x, y) = (y, 2y − x)), P-STAT for every b; the residual offset (I − P_0)b lies in Im(A − 2I) | [P-here] | new |

D1 does not apply.

## 4. Q-R, the carrier

The object: the observer-level uniform mode (L-a, single component) and A₁ mode (L-b, six-link at μ = 1).

**Q-R(a), are Tq and fin defined for the object's A?**
- At α = 1/d, A = (1/d) Σ_j (T_j + T_j⁻¹) ⊗ M has entries 1/d. The induced map on Tq exists iff A(qℤ^n) ⊆ qℤ^n, that is, iff the entries are integers: for d = 1 with M integer (μ = 1) yes, for every d ≥ 2 (the physical d = 3 included) no [P-here].
- fin is defined iff d is invertible mod q (SM:232: "$1/3$ does not when $3\mid q$"). More decisively, the corpus does not state fin for this object. SM:232 places the normalization on "an OBSERVER-LEVEL operator $L_{\rm obs}$ obtained after the trace-out, not to the substratum update — which also removes an arithmetic obstruction, since $1/d$ need not exist in $\mathbb Z/q\mathbb Z$ ... if it never acts there"; Sub:169: "The microscopic coefficient $\alpha$ is undetermined at step (b). The normalized coefficient $1/d$ belongs to the conditional observer kernel."
- The resonance κ = 2 that creates the content of b is a property of the α = 1/d normalization, which the corpus states only for the observer-level real object.

**Readings stated for the object.** cov: SM:312 ("its components are observer-level field values, not the $\mathbb{Z}/q\mathbb{Z}$ alphabet of the substratum"), SM:292 ("a specified real positive-definite quadratic shell"), SM:811 ("a real-valued conserved energy"). Tq: stated nowhere. fin: stated for the substratum (SM:298; SM:811's ℤ/q matter data), another object. D2 and D3 therefore do not apply.

**Q-R(b), does a stated premise make the real cover the physically required carrier for an invariant law?** None found. Each source read states it as a proposal, a candidate or an open hypothesis, or places it on a finite representative:
- SM:292: "The proposed scalar Gaussian description uses a covariance proportional to $\Box_{\mathrm{lat}}^{-1}$ on a sector where the inverse exists"; its sphere-Gaussian limit sentence adds that such a limit "requires an energy, a limiting regime and treatment of zero modes".
- SM:298: "Whether one realized map supports both the structural chain and the required stationary law remains open."
- SM:811: the shell measure is "set down here as a candidate"; "the stationary-law hypothesis of §4.2, which is open".
- Main:738 (iv) and Main:60: the selected measure is on "a finite representative".
- SM:252 (supplementary, deviation 1): H-μ(φ, Θ) on ℤ^d, "assumed as a hypothesis and not adopted".

**Q-R(c), the carrying map from a ℤ/q offset to a real offset: unfixed.** SM:232: "the map $\varphi\to L_{\rm obs}\to\Delta_g$ is not proved anywhere in this framework". The only stated representative convention concerns the rounded rule's floor ("evaluated on the chosen representatives $0,\ldots,q-1$", SM:298), a different operation on a different object. P-STAT(cov) is not a function of the ℤ/q class [P-here]: at κ = 2, K = 1, the class b ≡ 0 has representatives 0 and q𝟙; P_0(0) = 0 while P_0(q𝟙) = q𝟙 ≠ 0, so P-STAT holds for one representative and fails for the other.

**Property of the dynamics versus property of a representation.** On the stated substratum carrier, and on the infinite ℤ/q-valued lattice of SM:252 (read via φ's ℤ/q alphabet; SM:252 does not state the value set), an invariant law exists for every offset: finite case S4 (SM:292); infinite case, the second-order map is a continuous automorphism of the compact group ((ℤ/q)^{ℤ^d})² composed with a translation, so Haar measure is invariant ([O]; [P-here]). The absence of an invariant law at b ≠ 0 is a property of the real cover only.

## 5. Q-M, the motivation candidates

| Mi | Source (quoted) | Verdict | Reason |
|---|---|---|---|
| M1 | Main:738 (iv): "the maximal-entropy invariant measure compatible with the observer's records ... on a finite representative"; Main:60 | **N** | stated scope is a finite representative, where P-STAT holds for every offset (S4); it names a law (#1059); Main:60 concerns the declared prior on a finite representative, not the choice of carrier |
| M2 | SM:292, SM:811 (quoted in §4) | **U** between N and RH(H) | sector reading: SM:292's law is "on a sector where the inverse exists". Read as a marginal or quotient law on that sector, this is V-zm-null, where P-STAT holds for every b (S6b): N. Read as a support condition (a law on cov supported on Ker^⊥ × Ker^⊥), invariance requires that set to be preserved by Φ_b, hence P_0 b = 0, which is the RH branch below. Full-space reading: the law forces P_0 b = 0 only if the zero-mode treatment keeps w (V-zm-L0, S6a), which SM leaves "to be specified" and unit C found unsourced (E14): RH with H = {open stationary-law hypothesis; zero-mode treatment retaining w; the named law, open under #1059}. In either case capped at RH, since SM:811 calls it "a candidate" on an "open" hypothesis |
| M3 | SM:340–342 (Theorem 5's physical reading) via L-SDS (unit A) | **N** | SM:312 states the branch's update as "the general second-order linear update", with no constant term; L-SDS is stationarity "under the same scalar linear map" (unit A REPORT-r3 §0, P2b; the custodial wording is complex-carrier's), so it presupposes the offset-free update, which R excludes. Without that, it would be at most RH: L-SDS is "not stated" (E16). Theorem 5's layer-M statement uses no dynamics (unit A §0 item 1) |
| M4 | Main:738 (iii): "a reader who declines the recovery may instead adopt reversibility (REV), $\varphi$ a bimeasurable bijection of a measurable carrier"; Main:66 | **N** | REV holds for S1's integer lift, which has no invariant law (K3). Main:66's Liouville clause (volume conservation) holds for Φ on cov for every b (the linear part has determinant 1), so it constrains nothing |
| M5 (supplementary) | SM:252, H-μ(φ, Θ) on ℤ^d, "not adopted" | at most RH; N on a ℤ/q-valued carrier | a hypothesis; read via φ's ℤ/q alphabet (§4), an invariant law exists on that lattice for every offset; the verdict inherits that reading |

No Mi is R; D5 and D6 do not apply.

## 6. RC, the relocation check

By S0, P-STAT(cov) has the same mathematical content as N6 restricted to cov. RC asks whether any justification of P-STAT on the lift is independent of fixed-point existence and rests on stationary statistics of a readout that separates b from 0, the absolute interface (E9; owner Q1).

- **M1:** its statistics are absolute readouts on a finite representative, where an invariant law exists for every offset; no justification bearing on b.
- **M2:** the statistics invoked are a covariance ∝ □_lat⁻¹ on the sector where the inverse exists. A covariance is a centred second moment and is invariant under translation of the state, so it does not separate a fixed point x*(b) from 0 [P-here]; and the resonant part P_0 b lies in the excluded null sector. The shell alternative requires "a real-valued conserved energy", which at resonance with b ≠ 0 no stated source specifies (unit C §7.3). Recorded as not bearing on b; RC does not pass on M2. If SM:292's Gaussian is read as centred (mean 0), invariance under Φ_b forces β = 0 even off resonance, since the pushforward mean is β; that would be a stronger selector than P-STAT, but only by presupposing an origin, which R and RC exclude, and only by using law-specific content (#1059). The RC result is unchanged.
- **M3:** the justification is stated for the offset-free linear map (§5); it presupposes the conclusion's setting and is not independent.
- **M4:** no statistics are invoked.
- **Relational readouts:** none of the sources grounds stationarity on relational statistics; such a justification would not bear on b in any case (E8).

**RC result: fails.** Among M1–M4 (and M5), no justification of stationarity on the lift is independent of fixed-point existence and bears on b through an absolute readout. On the record searched, stationarity replaces linearity by fixed-point existence; it is not a deeper explanation. This joins N6, N8 and N9/E1 in A5-LA's list of relocations.

**Pressure test (§A.31).** RC failing is unfavourable to the framework. The step most open to doubt is that M2's statistics do not separate b. The mean of an invariant law does separate b off resonance (a Dirac law at x*(b) has mean x*(b)), but SM:292 and SM:811 invoke a covariance and a shell law, not a mean; and at resonance no invariant law exists from which to form a mean. The finding is scoped to the statistics the sources invoke.

## 7. Q-E, the consequences

**E-4 hits, classified before E-4 was assessed** (`git grep`, scope as EVIDENCE §5, run 2026-11-30T08:59Z):
- "Gauss's law": GR:478, ch07:266, FULL:2133 (horizon-entropy surface density); r1-l8 PREREG:102 (external GR inputs).
- "source term": qa-selection INVENTORY (search terms); g3-hom RESULT and unified-ledger QUEUE-PROPOSAL (gravity source terms); O-ACC (protocol sources); qbeta REPORT and REPORT-r2 ("An offset is a source term, not a kinetic term").
- "constant source": native-y-continuation records (decoder input sources).
- "uniform source": physical-source-hypotheses LEDGER and prep-min PROOF/REVIEW (uniform random sources); A5-LA:226, :457 (the offset as a constant uniform source of the scalar wave equation, "invisible to 𝒜_C").
- "background charge": 0. None maps a scalar or uniform offset to a gauge-sector source.

| E-i | Assessment | (i) | (ii) | (iii) | Result |
|---|---|---|---|---|---|
| E-1 | non-uniform offsets in massless sectors: P_0 b = 0 | yes | no independent statement | S0 specialized | fail |
| E-2 | b ≠ 0 excluded jointly with α = 1/d | yes | object SM:811 is M2's source | S3b specialized | fail |
| E-3 | per-block constraint on the six-link carrier | yes | comparison with Q4c reaches the owner-reading stop (node stopped) | S3 specialized | fail |
| E-4 | does a scalar offset give a gauge-sector source, with a neutrality analogue? | no | — | — | fail |

**E-4 derivation [P-here].** The only map from scalar data to the gauge sector found on `main` under the recorded searches is SM:811's exponential of link differences φ(n + ê_j) − φ(n). With A translation-commuting, y_j(n) = x(n + ê_j) − x(n) obeys y(t + 1) = A y(t) − y(t − 1) + ∇_j b, with ∇_j b(n) = b(n + ê_j) − b(n). A uniform offset gives ∇_j b = 0 (prior corpus: A5-LA D4; qbeta D4 class (a)). For a non-uniform offset on T, Σ_n ∇_j b(n) = 0 by telescoping; for A = (1/d) Σ (T_j + T_j⁻¹), Ker(A − 2I) on cov is the constants (the symbol equals 2 only at k = 0), so P_0 ∇_j b = 0 identically. The link sector therefore always has a fixed point: P-STAT imposes nothing in the gauge sector, and the "neutrality" there is a telescoping identity that holds whether or not P-STAT holds. E-4 yields no consequence of P-STAT; it fails (i).

E-1 to E-3 failed as disclosed in PLAN §7; E-4 was open and fails.

## 8. Criteria (a)–(g) for P-STAT as a candidate (A5-LA §1.3; (d) as fixed in PLAN §4)

| Criterion | Result |
|---|---|
| (a) stated precisely | pass |
| (b) justified without presupposing additivity, a distinguished zero or the conclusion | fail (RC; M3 presupposes the offset-free update) |
| (c) with named hypotheses implies b = 0 | partial: b = 0 only for uniform or A₁ offsets at κ = 2 on cov (S3); in general only P_0 b = 0, linearizability (S0) |
| (d) excludes S1 (as written) | fail: P-STAT holds for S1 on ℤ/5 (K3, S4) |
| (e) a consequence beyond excluding S1 | fail (E-1 to E-4) |
| (f) preserves C1–C8 | pass: no step contradicts C1–C8, the qbeta classes, complex-carrier Propositions 4 and 5, unit A Proposition D, unit C U1–U3, Q1 or Q2 |
| (g) no adjustable variant fitting either outcome | fail: the verdict changes with the carrier (cov against Tq and fin: S0 against S4), with the zero-mode treatment (V-zm-L0 against V-zm-null: S6a against S6b), and with the offset representative (§4); V-all overshoots, excluding b = 0 (S5) |

## 9. Decision (PLAN §4, applied once)

D0: no control failed. D1: no direction failed. D2: a reading is stated for the object (cov). D3: cov is stated, so "only Tq or fin" does not arise. **D4: matches.** cov is stated; Q-R(b) finds no premise making the real cover the physically required carrier; Q-R(c) finds the carrying map unfixed.

**Outcome (d): "representation-dependent / conditional on SM:232"; P-STAT is not reported as a physical selection.**

Reported in every outcome (PLAN §4): Q-M: M1 N, M2 U (N or RH as in §5), M3 N, M4 N; supplementary M5 at most RH. RC: fails. (b)/(e)/(g): all fail. E-4: fails. S1: not excluded on ℤ/5; only its integer lift is excluded.

**Against #1049's acceptance criteria:** a criterion-3 entry. Candidate: stationarity of the observer-level lift. Scope of failure: representation-dependent (D4); a relocation to fixed-point existence (RC); no independent consequence (E-1 to E-4); does not exclude S1 on its stated carrier. Preserved: the conditional mathematical equivalence S0 on cov. A negative for the candidate examined, not an impossibility result for every principle.

## 10. Assumption-watch marker AW-LINAFF-1 and productivity

**AW-LINAFF-1.** Each statement found under the recorded searches that an offset excludes stationary or invariant laws is a statement about the noncompact real cover of the field values. It does not transfer to the substratum carrier (S4), to an infinite lattice read via φ's ℤ/q alphabet (§4), or to Tq where defined; and on cov it depends on the unfixed carrying map from ℤ/q offsets (§4 Q-R(c)). Statements carrying it: complex-carrier Proposition 4(b); F-SLICE-HZM control C−3; unit A §4.3 ("no stationary state exists on T"); unit C U2; qbeta §2.4; A5-LA Proposition 2.5's secular term. Each is correct as a statement about cov; each bears on the substratum only through SM:232 and a carrying map. When any of them is cited for a physical conclusion about b = 0, the citation carries both conditions.

**Classification (§A.31).** NEW: the representative non-invariance of P-STAT(cov), and the sourced list of statements carrying AW-LINAFF-1 with the two citation conditions; and RC's finding over M1–M5. ELABORATING: S0 in general form; S6a/S6b; the E-4 telescoping identity. CONFIRMING: the existence of invariant laws for every offset on ℤ/q-valued carriers (nearest prior: A5-LA Proposition 2.5 and its mod-q periodic uniform mode, A5-LA §3.3; qbeta §2.4), and A5-LA's "secular term with no ℤ/q analogue". Correctness bands unchanged.

**Productivity test (PLAN §8).** Met through route (1) (the marker, with sources) and route (2) (RC over M1–M4); each is strictly stronger than restating E12 (the condition forces b_A1 = 0) and E16 (L-SDS unstated). Route (3) is not met. **Verdict: gem** (modest; hand algebra and reading). Pressure test of the favourable classification: the marker's mathematical parts (S4, the representative change, the Haar argument) are elementary; its novelty lies in setting them against the corpus's stated reading of the object. Reduced to the mathematics alone it would be ELABORATING.

**Passes.** Pass 1 (controls, S0, S3–S6): no NEW. Pass 2 (Q-R): marker parts. Pass 3 (Q-M, M5): RC input. Pass 4 (RC): NEW (relocation over M1–M5). Pass 5 (Q-E with hit classification): no NEW. Pass 6 (pressure tests of §6 and §10): no NEW. Pass 7 (re-check of the D-clauses against §§4–8): no NEW. The stopping rule is met.

## 11. Novelty record (§A.19)

- **Scope:** `papers/*.md`, `book/*.md`, `verification/**/*.md` at the pin. EVIDENCE §5 search (2026-11-30T08:34Z), plus the E-4 patterns and "linearizable", "representative" and "Neutrality" (2026-11-30T08:59Z).
- **"linearizable":** hits only in the reassess-1049 records (the A5-LA linearization usage). **"representative" in SM:** finite-representative usages and the rounded rule's representatives (SM:294, SM:298); no statement about carrying an offset.
- **No record found under the recorded searches** states the representative non-invariance of P-STAT(cov), a relocation check for stationarity, or the E-4 telescoping identity.
- **Prior corpus used:** E12, complex-carrier §2.6 and Proposition 5, A5-LA B0.2, B0.3, D4, unit C U1–U3, qbeta D4.
- **Limits:** a text search; absence under the patterns searched does not establish absence under other wording.

## 12. Does not establish

- A5; that the original affine offset vanishes; b = 0 on ℤ/q, on the substratum or off resonance; the q = 2 items.
- That S1 is excluded on its stated carrier (it is not).
- That stationarity is physically required, or that it is not required on some carrier the corpus might later state; the result concerns stated premises at the pin.
- The SM:232 bridge, or any carrying map from ℤ/q offsets to real offsets.
- The gauge status of amplitude shifts (Q2) or the interface reading (Q1); the E8/E9 readout distinction is used only as fixed in PLAN.
- Which invariant law is selected (#1059); readout or value channels (#1653); operational realization.
- Q-α; non-affine rules; Q4b; Q4c (E-3 node stopped).
- That no principle selects b = 0. This is a scoped negative for one candidate.
- Nothing is adopted, promoted or proposed for the manuscripts. Every verdict carries the layer of its weakest input.

## 13. Verification status and remediation (§A.46 item 4)

| Claim class | Status | Missing verification | Accountable Issue | What would resolve it |
|---|---|---|---|---|
| [P-here] steps (S0 general form, S6, K5/K8 algebra, Q-R(a) integrality, the representative change, the Haar argument on ℤ/q lattices, E-4) | partially verified: hand algebra; S0 directions, S3–S5 and K1, K3–K5 also confirmed by the plan reviews | independent result review; exact finite checks under a separate authorization | #1049 | a recorded independent review |
| Q-R, Q-M, RC readings | partially verified: source reading with verbatim quotes | independent re-extraction of the quotes | #1049 | the result review |
| Decision and outcome (d) | follows from the above by the fixed rule | as above | #1049 | as above |
| AW-LINAFF-1 | exploratory marker | review; propagation to citing records is an owner decision | #1049 | an owner decision on routing |

**Off-`main` references (§A.42 item 8).**

| Reference | Classification |
|---|---|
| PLAN.md and EVIDENCE.md at `adfb71c1` on `research/linaff-1049-20261130` | support for the rule, the controls and S0/S3–S6, which rest on PLAN §3's text; both files land in the same directory with this report, and the commit order is reachable from `main` only if the unit lands by a merge commit |
| plan reviews at `980b3f98`, `fa80f522`, `e4f191f3` | provenance only: evidence of review; not committed, and no statement rests on them |
| #1049 comment 7272955482 | provenance: authorization, quoted with author and time |

Support off `main` other than this unit's own plan: none.
