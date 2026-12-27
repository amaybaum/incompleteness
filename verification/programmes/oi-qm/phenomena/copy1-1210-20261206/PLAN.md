# Unit plan COPY-1: native broadcasting, and the readiness class under which non-commuting families cannot be copied

Planning only (#914 comment 7461487579; #1210 authorizes planning, not execution). Nothing is executed, adopted or authorized. Pin: `main` at `2f8544bb`. Prior-art map: the companion `COPY-DIST-PRIOR-ART.md` (PA).

## 1. Goal link (§A.47)

Serves #1210 (QPHEN), inside QX-4 (disturbance and incompatibility; M3/SA-1(c), M16, open question Q4-O9), and through it #914; reuses L1 (#1794, #1147) and L2 (#1059) machinery. Owner question: "Can the observer copy distinguishable classical records but not arbitrary operational states?" The unit decides, for the additive fragment, which readiness class (if any) makes non-commuting families uncopyable while native copying survives, or that no such class leaves native copying intact. It names no expected outcome. The quantitative distinguishability side is DIST-1's. COPY-1 adds one quantitative copying quantity, C4: for a pair of lines f, g with ω(f, g) ≠ 0, the native copy–disturbance region, the achievable pairs (a*_f on copy 1, a*_g on copy 2) of DIST-1's overlap ratios, compared with the continuous quantum trade-offs (Bruss et al. 1998; Fuchs and Peres 1996). By D0 this region has corners in q^(−k) within the additive coset class, so in this class the quantitative quantum structure the owner names can only be excluded, not reached; this is put to the owner with the execution request, together with the class where it is open (non-uniform native laws: L3's R_q, or non-coset laws).

## 2. Question

**Objects.** The update of ledger item (xiii) with additive F = A over ℤ/q, q an odd prime (Main §4.5; SM §4.1.2; `waveHom`, `leap`); the phase space Σ of all sites' pairs with the native alternating form ω, under which the t-step map is symplectic (L2's control K-symp). A *constraint law* is uniform on a coset x₀ + K (Q-CON §2); its *fixed functionals* are J = K^⊥. A system region R is free: J has support off R. A functional f of R's initial pair is *determined by a part P at time t* if some decoder of P's configuration at t returns f on the whole support (SM §4.1.2's record). A family F is *broadcast* if two disjoint parts each determine every f in F at one time.

**C1 (lemma, Lean target).** If f is determined by P₁ and g by a disjoint P₂ at time t, then ω(f, g) ∈ ω(J, J). Hence under an isotropic J only isotropic families are broadcast, and broadcasting f leaves every g with ω(f, g) ≠ 0 undetermined by any part disjoint from either copy. Conversely every isotropic F is broadcast by some symplectic map with an isotropically ready ancilla. Sketch: on a coset, f is determined by P iff f lies in P's pulled-back span plus J; disjoint parts are ω-orthogonal, the map preserves ω, and the cross terms ω(f, j) vanish because f, g are supported on R and J off R, so ω(f, g) = −ω(j₁, j₂) for some j₁, j₂ ∈ J. A proof that never uses the support condition is incomplete.

**C2 (arm A, check).** SM's fixed rest fixes full pairs, so ω(J, J) ≠ 0 and C1 imposes nothing. The site case is settled by the statement of `torus_copy_three`: with i and j free and every other site fixed, {i} and the sites other than i each determine j's full initial pair at t = 3, a record-level broadcast of every law on j's pair (torus, q | 2d − 1, L ≥ 5). C2 decides only the ring site case and whether a two-site region is broadcast natively.

**C3 (decisive, either way).** `ring_copy_cur` already broadcasts the current-value line c_j on the ring (L even, L ≥ 4) with only p_{j+1} fixed, an isotropic J off R, so on the ring C3 decides between `bound-partial` and `bound-attained` only. Under H-ISO (§5), on the ring (L even) and on the torus with q | 2d − 1: which of the q + 1 Lagrangian lines of a site's pair (c_j, and p_j + λc_j) does the selected rule broadcast, under some H-ISO law with the rest of the readiness from isotropically fixed sites, with no intervention after time 0 and no postselection? Does it record any of them?

## 3. Starting point

Reused: SM §4.1.2–§4.1.3 (`rec_char`, `ready_copy_iff`, `no_copy_unready`, `ring_copy_cur`, `torus_copy_three`, `retained_copies_cost`); apparatus-1 Lemma 3 (isotropy of the determined functionals under SA-1, over F_2, paper; C1 extends its argument to odd q and to disjoint copies); symplecticity of the native step (AW-MR5, on `main`; re-checked exactly as K-symp); Q-CON's rank criterion and L2's T1 (executing, not landed; re-derived before use, §A.46 item 7); `isotropic_iff_commute` (q = 2 only); QPHEN r7c (frozen, off `main`, provenance only): SA-1(c), Q4-P20, Q4-D8, T8 (SA-1(c) yields an epistemically restricted model). No corpus record relates readiness to broadcasting (PA §3).

## 4. Preserved results and controls

Preserved: SM §4.1.2–§4.1.3; Main §3.1, §3.4; L2 T1; Q-CON's results when they land. A contradiction stops the unit. Controls, exact and green before any verdict:
- **K-CLASS.** Copying x ↦ (x, x) broadcasts every law while p ↦ p ⊗ p fails (Daffertshofer et al. 2002); no-cloning of mixtures is never credited.
- **K-SPEK (epistemically restricted, must not be credited).** The odd-q stabilizer toy model (Spekkens 2016; Catani and Browne 2017) broadcasts exactly the isotropic families. Computed independently of C1: at q = 3, one system site and one ancilla site with a Lagrangian ready line, enumerate all of Sp(4, F_3) with translations and list the broadcast families by direct decoder search; the list must equal the isotropic families. Any unit outcome that matches it is labelled epistemic restriction.
- **K-QM (Mathlib).** No unitary on ℂ² ⊗ ℂ² clones both |0⟩ and |+⟩, since ⟨0|+⟩ ≠ ⟨0|+⟩²; the controlled-not clones the computational basis. Matrices over ℂ with `Matrix.unitaryGroup` and the Kronecker product.
- **K-NONSYMP.** Under L2's non-symplectic countermap (c, Ac − Bp), B = diag(1, 2), C1's obstruction fails at q = 3, n = 2. A proof that never uses symplecticity fails this control.

## 5. Hypotheses

No premise is added or weakened; the posit ledger is untouched (§A.50 items 2 and 6 not engaged).

**H-ISO (isotropic readiness; candidate strengthened principle, QPHEN arm B).** Physical property: the environment that supplies readiness is known on at most half of its conjugate data, as a configuration known at one time leaves its predecessor unknown. Form (H-ISO-loc, the arm-B default): J is a direct sum over sites off R of subspaces of each site's pair of dimension at most one (SA-1(c) at every ready site). Variant (H-ISO-glob, reported separately): J is isotropic and supported off R. C1 uses only H-ISO-glob; C3 is decided under H-ISO-loc and re-run under H-ISO-glob. SA-1(c) is its single-site case. Support: mathematical, consistent; physical, motivated only by the one-time reading, not derived; SM's own preparations violate it (L2 T1), and the corpus records SA-1(c)'s support as agreement with QM alone (r7c §9); empirical, none. Agreement of its consequences with quantum no-broadcasting is a consistency check, not support.

A/B: arm A is the substratum with SM's pair-ready rest; arm B adds H-ISO; no imported quantum assumption enters either arm, and quantum objects appear only in K-QM. Ablation: dropping H-ISO returns arm A, and C2 then decides whether the observable copying power changes. H-ISO restricts admissible states and changes no dynamics, so it is credited with no new dynamics (QPHEN requirement 3).

## 6. Decision rule (preregistered)

Verdict text is generated from results, only over green controls.
- **C1:** `proved` or `refuted` (with an exact counterexample in the stated class).
- **C2:** `arm-A-broadcasts` (the reading holds for a site, and the region case is decided either way at the stated sizes) or `arm-A-obstructed` (a native preparation family that no native readout broadcasts, with the obstruction typed as pairing or as capacity).
- **C3:** `bound-attained` (every Lagrangian line of a site is broadcast natively under some H-ISO law): the selected rule with H-ISO realizes exactly the epistemic-restriction copying structure, conditional on H-ISO. `bound-partial` (a named proper subset, such as current values only): native dynamics restricts copying below what H-ISO allows. `native-copy-lost` (no line is broadcast, or nothing is recorded, at the decided sizes; reachable on the torus only, since `ring_copy_cur` excludes it on the ring): H-ISO removes the copying mechanisms themselves, so SA-1(c)-type readiness and native copying are incompatible in this fragment. Otherwise `open`, with the remaining step named.

For the owner's question: `arm-A-broadcasts` means the substratum alone does not explain no-cloning. C1 with `bound-attained` means that, conditional on H-ISO, OI copies records and copies no non-commuting family (the converse, that readiness which is not isotropic copies some non-commuting family, is not established), a structure an epistemically restricted model shares (K-SPEK), so no QPHEN ladder level is awarded. `native-copy-lost` eliminates the additive fragment as a mechanism that both copies records and forbids broadcasting, and names the missing condition: a readiness source neither pair-ready nor isotropic, or non-additive dynamics.

## 7. Method

Lean-first for C1 (alternating forms over `ZMod q`, `Submodule`, `LinearMap.BilinForm`; about 150–250 lines), with `WeylTwirl.lean`'s `ZMod 2` structure as the template and `leap_add_fn` reused; K-QM by exact algebra. External Lean libraries are consulted as references only; no dependency is added. C2 and C3 are exact linear algebra over F_q with Chebyshev blocks (`slice_prep_iff_cheb`); Lean only for a closed C3 classification.
1. **First decisive check (cheap).** All controls; C2's reading at q = 3, d = 2, L = 5; C3 by exhaustive enumeration of isotropic J on the ring at q ∈ {3, 5}, L ≤ 8, per Lagrangian line.
2. Paper characterization of C3 through Chebyshev divisibility.
3. Kernel statement of C3 only if step 2 closes.

Stops: a control fails; a hypothesis beyond §5 is needed; adopting H-ISO would be needed (a premise question for the owner); budget exceeded.

## 8. Scope and what the unit will not establish

Additive F, odd prime q, finite carriers, coset laws, record-level broadcasting. Not established: non-additive rules or non-coset laws, cloning fidelities, a source for H-ISO (Q4-O9 stays open), any Hilbert-space model (L2's DQ is not targeted), quantitative quantum structure. A negative excludes only the stated class.

## 9. Resources

One designated writer, one independent non-author reviewer; Lean as above; enumeration shared with DIST-1 and Q-CON; ordinary CI; no new infrastructure. Readiness: blocked on an owner authorization for execution, since #1210 authorizes planning only.

## 10. Risks; the hidden assumption most likely wrong

That record-level broadcasting with arbitrary decoders is the right notion: if native tests must be dynamics with ready holders, an affine-image copy may not respond like the original. Second, that H-ISO is the linear form of SA-1(c) (r7c is re-read before freeze). A favourable `bound-attained` gets maximum skepticism.
