# Unit plan DIST-1: the shape and source of native discrimination limits

Planning only (#914 comment 7461487579; #1210 authorizes planning, not execution). Nothing is executed, adopted or authorized. Pin: `main` at `2f8544bb`. Prior-art map: `COPY-DIST-PRIOR-ART.md` (PA).

## 1. Goal link (§A.47)

Serves #1210 (QPHEN): QX-4 (incompatibility; Q4-O9) and the distinguishability D of QX-0 and QX-2 (Englert's relation, unevaluated for OI); through it #914. Uses L1 (#1794, #1147) and L2 (#1059) objects and COPY-1's lemma C1. Owner question: "Two physically different preparations may not be perfectly distinguishable by any available observer operation. Can OI derive the precise limits on distinguishability from its physical observer interface?" The unit decides, for the additive fragment, the shape of every native discrimination region, and whether the interface itself limits discrimination (with a single sufficient readout, or with incompatible readouts, and of which kind). It names no expected outcome.

## 2. Question

**Objects.** As in COPY-1 §2: the additive update of ledger item (xiii) over ℤ/q, q an odd prime (Main §4.5; SM §4.1.2), constraint laws uniform on cosets (Q-CON §2) with fixed functionals J, records of ready holders decoded by any decoder (SM §4.1.2). A *native protocol* is a holder region disjoint from R ∪ E and ready under the readiness law (SM §4.1.2's record notion), a time, a decoder and randomization drawn from a native constraint law. Preparations c, c′ are coset laws on R ∪ E; 'free' means the readiness law's fixed functionals are supported off R ∪ E. For preparations c, c′ its two error probabilities are α (deciding c′ on c) and β (deciding c on c′); the *native region* E(c, c′) is the closure of the convex hull of the achievable pairs (α, β).

**D0 (lemma, Lean target; high prior, not the uncertain part).** For every pair of coset laws, every readiness class, every horizon, and for laws whose restriction to every finite backward cone is uniform on a coset (a finite-time record depends on a finite cone), the lower boundary of E(c, c′) is a single cut α/a* + β/b* = 1 (E is the region between it and its point reflection through (½, ½)), with a*, b* ∈ {0} ∪ {q^(−k) : k ≥ 0}, minimized separately and possibly by different records, each the minimum over native affine records of the image cosets' overlap ratio. Reason: affine images of uniform coset laws are uniform on cosets; two uniform laws have a single-cut Neyman–Pearson region; decoders garble; the hull of axis-cornered cuts is a single cut. At equal priors and a* = b* = r the optimal success is 1 − r/2. A quantum pure pair of overlap s has the strictly convex boundary √(α(1 − β)) + √(β(1 − α)) = √s, which no single cut matches for 0 < s < 1, whatever identification of r with s is made; the value comparison at s = r (Helstrom ½(1 + √(1 − s)), strictly larger) depends on that identification and is illustrative only.

**D1 (decisive, either way).** *Trace-out preparations*: the system region R and a hidden region E are free, no holder lies in E, and the rest is fixed as SM §4.1.2 supplies (arm A), or isotropically (arm B, H-ISO of COPY-1). Let A_nat be the span, modulo J, of the functionals of R ∪ E that some native record determines. Decide, on the ring (L even) and on the torus with q | 2d − 1:
- (i) *transparency*: does A_nat contain R's full pair space, so that native limits equal the classical overlaps of the laws on R?
- (ii) *sufficiency*: does one native record determine all of A_nat, so that one protocol is optimal for every finite family (Blackwell sufficiency)? If not, is the obstruction a symplectic pairing (C1) or holder capacity and geometry?

D1 gives the precise native limit: a* is the overlap ratio of the laws projected onto what one record reaches.

## 3. Starting point

Reused: SM §4.1.2–§4.1.3 (`rec_char`, `torus_copy_three`, `cone_budget`); symplecticity of the native step (AW-MR5, on `main`; re-checked as K-symp); apparatus-1 Lemma 3; Q-CON's rank criterion (executing; re-derived before use); COPY-1's C1; AOP-QDIST-1 (on `main`, independently accepted): a classical incomplete-access model reproduces every single-system quantum statistic, so a Helstrom value match is no evidence; L5's P-1 and P-4 (curvature needs an unbounded carrier). Within the additive coset class D0 excludes curvature at any carrier size. The corpus has no native discrimination limit (PA §4).

## 4. Preserved results and controls

Preserved: SM §4.1.2–§4.1.3, Main §3.1, §3.4, L2 T1, AOP-QDIST-1's node 0. A contradiction stops the unit. Controls, exact and green before any verdict:
- **K-HEL (quantum, Mathlib where feasible, else exact algebra in ℚ(√6)).** For unit vectors of ℂ² with |⟨ψ, φ⟩|² = 1/3, the Helstrom projective test attains ½(1 + √6/3), and the boundary is strictly convex.
- **K-SPEK (epistemically restricted, must not be credited).** The q = 3 toy pair with one common ontic point in three gives a single cut with r = 1/3 and success 5/6, below Helstrom's ≈ 0.908 at the same overlap. D0 must classify it as a single cut.
- **K-CONT (classical countercontrol).** Two Gaussian laws with full readout give a curved boundary, so curvature alone is never credited; D0's conclusion is used only inside the additive coset class.
- **K-NONLIN (countercontrol for D0).** An exact instance of a non-additive rule with a coset pair whose region is not a single cut: first SM §4.1.2's rule F_i = c_{i−1}c_{i+1} over ℤ/2 on a ring with L = 5, else R_q at small q. The control is green only when such an instance is exhibited; a proof of D0 that never uses additivity fails it.
- **K-BB.** The Beltrametti–Bugajski model matches Helstrom with a supplied response kernel; a value match is not credited.
- **K-SITE (positive, D1).** Fixed-rest single site with E empty: `torus_copy_three` gives `sufficient` with A_nat the full pair.

## 5. Hypotheses

No premise is added or weakened; the posit ledger is untouched.

**H-TR (trace-out preparation).** Physical property: the system's preparation is correlated with degrees of freedom the observer cannot couple to. Form: E free, no holder in E. Support: mathematical, consistent; physical, motivated by OI's reading of measurement as trace-out projection, but which sites are inaccessible is not derived; empirical, none. **H-ISO** (COPY-1 §5) enters arm B only.

A/B and ablation: arm A (substratum, SM's pair-ready rest) and arm B (with H-ISO) are both run; the ablation reports whether H-ISO changes (i), (ii) or a*. No imported quantum assumption enters; quantum objects appear only in K-HEL and K-BB. H-ISO restricts admissible states, not dynamics, and is credited with no new dynamics.

## 6. Decision rule (preregistered)

Verdict text is generated from results, only over green controls.
- **D0:** `proved`, or `refuted` by an exact native protocol whose region is not a single cut (then the hidden assumption of §10 has failed and is named).
- **D1, per arm and decided size:**
  - `sufficient`: one native record determines A_nat. Establishes: the interface is Blackwell-classical on that class, with limits the classical overlaps on A_nat; with D0, the class is eliminated as a mechanism for incompatibility-based or Helstrom-shaped limits.
  - `incompatible-pairing`: some family's native limits need records that no single record combines, no record over the whole complement of R ∪ E at any one time within the horizon determines the family, and a C1-type derivation shows that the failure follows from ω(f, g) ≠ 0 for a failing pair f, g. A failure without such a derivation is `incompatible-capacity`. Establishes: native incompatibility of the epistemic-restriction type, without H-ISO in arm A, or conditional on H-ISO in arm B; a candidate native route toward Q4-O9's question, with physical support still to be assessed. At most QPHEN level 2, and only against the class of models with a sufficient readout, never against K-SPEK.
  - `incompatible-capacity`: the obstruction is holder number or geometry alone; classical, not credited.
  - `open`, with the remaining step named.

Every outcome leaves Helstrom's continuous structure unreached in the additive coset class (D0), so this unit cannot deliver the quantitative quantum distinguishability structure the owner names; it can deliver the exact native limit and the elimination of the class, and this is stated to the owner with the execution request. The missing condition is named in the verdict: non-uniform native preparation laws, hence non-additive dynamics (L3's class) or non-coset boundary laws (beyond Q-CON's linear class).

## 7. Method

Lean-first for D0 (finite laws as `Finset` sums; Neyman–Pearson for two uniform laws; garbling; hull of axis-cornered cuts; uniform fibres of an additive homomorphism; about 200–300 lines) and K-HEL. D1 is exact linear algebra over F_q, with Chebyshev blocks (`slice_prep_iff_cheb`, `region_prep_iff_cheb`); Lean only for a closed classification. COPY-1's C1 is used, not reproved.
1. **First decisive check (cheap).** All controls; D0 checked exhaustively at q = 3 on rings with L ≤ 6; D1 by enumeration at q ∈ {3, 5}, rings L ≤ 8, |R| = 1, |E| ∈ {1, 2}, both arms.
2. Paper characterization of A_nat and of single-record reach through Chebyshev divisibility.
3. Kernel statements of D0, and of D1 only if step 2 closes.

Stops: a control fails; a hypothesis beyond §5 is needed; a premise adoption would be needed; budget exceeded.

## 8. Scope and what the unit will not establish

Additive F, odd prime q, coset laws, finite cones, no postselection or later intervention. Not established: non-additive rules or non-uniform laws; Helstrom, Englert or Holevo bounds for OI; a source of H-TR or H-ISO; any Hilbert-space model (L2's DQ is not targeted). A quantum value match is never a derivation; a negative excludes only the stated class.

## 9. Resources

One designated writer (the COPY-1 writer, sharing enumeration code), one independent non-author reviewer; Lean as above; ordinary CI; no new infrastructure. Readiness: blocked on an owner authorization for execution.

## 10. Risks; the hidden assumption most likely wrong

That every native protocol is an affine record followed by a decoder: feed-forward from a record is unavailable in the additive fragment, since the observer is part of the dynamics; a native construction realizing it would break D0 (K-NONLIN shows where). Second, that "no holder in E" is the right inaccessibility. A favourable `incompatible-pairing` gets maximum skepticism: the reviewer re-derives it and excludes a capacity explanation.
