Unit plan for the double-slit family of QPHEN (OI-DS, first unit DS-1), drafted under the owner's planning-only authorization (#914 comment 7461487579) and following the owner's direction recorded at #914 comments 7462337159 and 7462634252. A prior-art map was made before planning (§A.19). It finds that no corpus result has the native update produce a double-slit record law; what is established comes from a supplied classical coherent wave. Independent non-author review: REVISE, then ACCEPT on a delta check. The revision added condition SPAN, without which the distinct-arm form fails (a counterexample on (ℤ/3)³). It rescoped verdict N to every setting-dependent law, the cause being wrap-around, not interference. It placed the unit inside QPHEN with its A/B typing, ablations and ladder, and framed the third-order test as fragment elimination, not a quantum discriminator (#1169 comment 6733711272, item 2). The delta check confirmed the SPAN-form bound by exact tests; its five small fixes are applied below. DS-1 is complementary to QX-0 and Q-C2-1 and reopens neither. Not executed. Proposed accountable Issue: this one, as a new row for DS-1; the row, its readiness and its tier are owner decisions. No posit-ledger entry changes, so §A.50 items 2 and 6 do not apply.

***

# OI-DS unit plan: the QPHEN double-slit family, and finite-alphabet higher-order interference as its first unit (DS-1)

Planning only (#914 comment 7461487579); nothing is executed, adopted or authorized. Pin: `main` at `2f8544bb`. Prior-art map: the companion `DS-PRIOR-ART.md` (cited as PA).

## 1. Goal link (§A.47)

Serves #914 (Foundational) through QPHEN (#1210), as its double-slit family, and gives L1 (#1794, #1147), L2 (#1059), L3 (#1049) and L4 (#1741) a common experimental target. DS-1 decides whether the additive fixed-rest fragment at odd prime q can produce any setting-dependent record law whose distinct-arm third-order contrast vanishes, or which named condition is missing. No outcome is expected.

## 2. Place in QPHEN (#1210): the double-slit family

OI-DS is the double-slit family of the QPHEN programme (#1210), not a separate programme. Its six behaviours map onto QPHEN's experiments: B1, B2, B4 → QX-0 (which-path transition, Q-C2-1 test P); B5 → QX-2 (eraser); B3 → QX-3 (single-quantum statistics); B4's complementarity and disturbance → QX-4; B6 → QX-3 and QX-0's detector records. DS-1 is a named sub-unit of the double-slit family that QX-0, QX-2 and QX-4 do not cover: an elimination result for the additive fixed-rest fragment at odd prime q. It does not reopen Q-C2-1 or its obligations.

The benchmark scores the six behaviours against three models: classical mixture (M0), classical coherent wave (M1), quantum single particle (M2):

| Behaviour | M0 | M1 | M2 |
|-|-|-|-|
| B1 fringes | no | yes | yes |
| B2 phase dependence | no | yes | yes |
| B3 intrinsic exclusivity | yes | no (independent detectors) | yes |
| B4 which-path suppression | n/a | yes | yes |
| B5 conditional recovery | n/a | partial | yes |
| B6 Born detection probabilities | n/a | no event law | yes |

No single behaviour is a quantum signature; the target is their joint realization by one mechanism. Admissibility rules: A1 one fixed underlying dynamics; A2 one physically justified preparation family; A3 native path manipulation and recording; A4 one detection mechanism across all settings; A5 no probability law fitted to quantum predictions; A6 no exclusion of failed detections. The same construction must account for interference and for its disappearance when path information becomes distinguishable.

## 3. Smallest decisive missing mechanism

PA §2: B1, B2, B4, B5 and I₃ = 0 exist only in the supplied classical fixture (M1, energy level); B3 only with a supplied shared resource; B6 nowhere. The gap common to every row is native: no corpus result has the item (xiii) update, with settings realized in the substratum, produce or constrain a double-slit record law. The cheapest decisive entry is the native Sorkin hierarchy, used as a fragment-elimination test, not as a quantum discriminator (owner, #1169 c.6733711272 item 2): the third-order zero is shared by M1 and M2, and DS-1 asks whether the additive fixed-rest fragment can produce any setting-dependent law with that zero.

## 4. Question (DS-1)

Objects: the update of ledger item (xiii) with additive F over ℤ/q (Main §4.5; SM §4.1.2; kernel `waveHom`, `lin_prep_native`); a fixed-rest preparation (SM §4.1.2) with free region X (source and detector resources, any law μ on X); a detector region R, disjoint from X and from the arm regions; a record r, any function of R's configurations at finitely many times t₁, …, t_k (any decoder, failure and multiple-write outcomes included).

**H-OFF (settings as fixed rest).** Physical property: an aperture or phase element is a region whose initial pairs are fixed by the preparation (SM §4.1.2 fixed rest) and then evolve under the same update; a region clamped at every step is an external control and lies outside H-OFF. Form: each arm i has a region Aᵢ, pairwise disjoint and disjoint from X; arm i open or closed fixes Aᵢ to one of two configurations. Support: mathematical, consistent; physical, that of SM §4.1.2's fixed rest, not sourced (L1); empirical, none.

**Lemma DS-0 (imprint additivity).** Under H-OFF, with R disjoint from X and from every Aᵢ, R's configurations at t₁, …, t_k are M x + g(D), with M independent of the setting and g(D) = g_∅ + Σ_{i∈D} βᵢ in G = (ℤ/q)^{k × pairs of R}. Hence P(r | D) = π_μ(g(D)) for a function π_μ : G → [0,1] fixed by μ, the times and the decoder. Several times change only the size of G; the argument is the one for a single time.

**H-CLOSE (closed menu).** Physical property: the apparatus can add arm imprints at every base point it reaches. Form: the realizable imprints contain a coset g₀ + Γ, Γ generated by a set S of arm imprints, with every three-arm experiment of imprints in S performable at every base point of the coset. Support: mathematical, consistent; physical, an idealization of adjustable phase elements, weak; empirical, motivated by multi-setting experiments, not confirmed.

**Theorem DS-T3 (target).** Write I₃(a,b,c;x) = Δ_aΔ_bΔ_c π(x) for distinct arms. (a) If I₃(a,b,c;·) = 0 on g₀ + Γ for all distinct a, b, c ∈ S, and every b ∈ S lies in ⟨S ∖ {a, b}⟩ for every a ≠ b in S (condition SPAN), then π is constant on g₀ + Γ, so every two-path contrast I₂ vanishes. Without SPAN the conclusion fails: on (ℤ/3)³ with three independent imprints, π(x) = f(x₁, x₂) has I₃ ≡ 0 and I₂ ≠ 0. (b) If |Δ_aΔ_bΔ_b π| ≤ ε on the b-cycles through x, then |Δ_aΔ_b π(x)| ≤ κ(q)ε with κ(q) = (q² − 1)/(4q) (sharp). Since G is an elementary abelian q-group, ord(b) = q for every nonzero imprint.

**SPAN form of (b).** Under SPAN write b = c₁ + … + c_ℓ with every c_j ∈ S ∖ {a, b}, repetition allowed, ℓ = ℓ_{a}(b) minimal (ℓ ≤ (q − 1)(|S| − 2)). Telescoping, Δ_b f(y) = Σ_j Δ_{c_j} f(y + c₁ + … + c_{j−1}); with f = Δ_aΔ_b π, Δ_aΔ_bΔ_b π(y) is a sum of ℓ distinct-arm values I₃(a, b, c_j; y + s_j), all base points in g₀ + Γ. Hence, with ε₃ the maximum of |I₃| over distinct arms on g₀ + Γ, |I₂(a,b;x)| ≤ κ(q)·ℓ_{a}(b)·ε₃. Derived here by this telescoping identity; it is part of the unit's target and not yet kernel-checked.

DS-T3 is pure mathematics (torsion forces real quadratic functions on a finite abelian group to be constant). Its OI content is the decisive question: **DQ: do the selected rule's native arm imprints satisfy H-CLOSE together with SPAN, and for which arm geometries?** On the ring (q odd prime, L even), with arm regions placed by the half-turn and copy constructions of SM §4.1.2, the unit computes the realizable imprint set and decides, for each arm geometry examined, whether it contains a coset on which SPAN holds.

**QPHEN typing (#1210 requirement 2).** Construction A: the item (xiii) update alone. Construction B adds H-OFF (candidate strengthened; state restriction; no dynamics credit) and H-CLOSE with SPAN (candidate strengthened; apparatus idealization; no dynamics credit). No imported quantum assumption enters the derivation; K-QM is the separately labelled benchmark. Ablations: K-OPEN and K-SPAN ablate H-CLOSE and SPAN; the H-OFF ablation is the escape class of §10 (a setting that changes which step or which sites apply), reported as outside DS-0, not computed. Ladder: no outcome awards a QPHEN level; verdict N is a necessary-condition finding bearing on level 1 in that fragment, and P awards nothing.

## 5. Starting point and preserved results (controls)

Reused (PA): `two-path-interference-914-20261202/6-BOUNDARIES-RESULT.md` (I₃ᴱ = 0); the √2 − 1 detection bound; SM §4.1.2 (`lin_prep_native`, `leap_cheb`, `ring_half_turn_swap`, `ring_copy_cur`). Preserved: Main §3.1, §3.4, §4.1; SM §4.1.2–§4.1.3; L2's T1. A contradiction stops the unit.

Relation to Q-C2-1. Q-C2-1's construction B switches couplings per tick (P3 arming, typed in r14d as a dynamics ingredient), so its settings are not fixed-rest offsets and DS-0 does not reach it; its construction A is the q = 2 step, where SM §4.1.2 prepares nothing (`wave_noslice`). DS-1 neither confirms nor constrains test P's verdict.

Controls, exact and green before any verdict:
- K-QM (M2, known answer): P(D) = |Σ_{i∈D} aᵢ|² over ℂ gives I₃ = 0 with I₂ ≠ 0, from `Complex.normSq_add`. DS-T3 must not apply: ℂ is torsion-free. A proof that never uses finiteness of G fails this control.
- K-WAVE (M1): real amplitudes with square-law energy reproduce the fixture table (I₂ ≠ 0, I₃ = 0), and with independent local detectors miss the exclusive target at the equal split by TV ≥ √2 − 1 (recorded bound). Shows B1, B2 and I₃ = 0 are not quantum signatures.
- K-MIX (M0, countercontrol): P(D) = Σ_{i∈D} pᵢ gives I₂ = I₃ = 0, a zero cross term.
- K-NAT (positive): a native decoder at q = 3 with I₂ ≠ 0, so DS-T3 is not a disguised "no interference" claim.
- K-OPEN (hypothesis load): drop H-CLOSE to the eight points of one experiment; exhibit π with I₃ = 0 and I₂ ≠ 0 there.
- K-SPAN (hypothesis load): three independent imprints on (ℤ/3)³ with π = f(x₁, x₂) give I₃ ≡ 0 and I₂ ≠ 0 on the whole group.

## 6. Decision rule (preregistered)

Verdict text is generated from the proofs and enumerations, over green controls only.
- **N (no-go applies).** DS-T3 proved, and native H-CLOSE with SPAN established at the decided (L, q, arm geometry). Establishes: in the additive fixed-rest fragment, under H-CLOSE and SPAN, every record law of any decoder, source law or failure ledger whose distinct-arm third-order contrast vanishes on the whole realizable coset is independent of the settings; this excludes the M2 pattern and equally the M0 and M1 patterns. The operative condition is that realizable imprints wrap around (q-fold repetition of an arm imprint is the identity); the elimination therefore bears on that class of setting realizations, not on interference as such. Quantitatively |I₂(a,b;x)| ≤ κ(q)·ℓ_{a}(b)·ε₃ (§4). Missing condition named, one of: a torsion-free effective amplitude group at observer level (L3), non-additive dynamics, or settings that are not fixed-rest offsets. Does not establish an empirical bound on q: mapping imprint steps to laboratory phases is L3's open question.
- **P (escape).** H-CLOSE or SPAN fails natively at the decided (L, q, arm geometry): realizable imprints contain no coset on which SPAN holds. The no-go does not reach the selected rule there; the largest realizable family is reported, and no interference claim follows.
- **U.** Named gap, with the decided (L, q, arm geometry) listed.

## 7. Method

Lean-first: DS-T3 on a `Fintype` `AddCommGroup` (sums over `Equiv.addRight`; 100–200 lines); DS-0 from `lin_prep_native`. Step 1 (cheap, decisive): exact enumeration of realizable imprints at q ∈ {3, 5}, L ≤ 10, with all controls. Step 2: paper characterization of H-CLOSE through the Chebyshev form. Step 3: kernel statement of the native instance only if Step 2 closes. Lean is not the route for the physical mapping. Literature before freeze: Sorkin 1994; Ududec–Barnum–Emerson 2011; Barnum–Müller–Ududec 2014; Leibman on polynomial maps of groups; finite-field and modal quantum theory. The repeated-arm form of DS-T3(a) is folklore (Leibman) and its distinct-arm SPAN form a short corollary; no novelty is claimed for either; novelty of the native instance is provisional until the reading is done.

**Stops:** a control fails; a needed hypothesis lies outside §4; a premise adoption is needed; budget exceeded.

## 8. Lane connections (no duplication)

- L1: DS-1 takes the fixed-rest class as given; if L1 finds it non-native, H-OFF lapses.
- L2: π_μ is arbitrary in μ, so DS-1 needs no probability selection.
- L3: verdict N turns L3's open question into a quantitative requirement: an effectively torsion-free amplitude scale, κ(q)·ℓ_{a}(b) ≥ |I₂|/ε₃, in imprint units, not laboratory phase units.
- L4: DS-T3 uses additivity only, not bijectivity, uses additivity only, not bijectivity.

## 9. Scope and non-claims

Additive F, fixed-rest settings on disjoint regions, finite carriers. Not established: B3 and B6, Englert's bound, erasure, any native interference construction, the Born rule. No premise is added or weakened; the posit ledger is untouched. Verification: the prior-art map, the classical controls and one independent plan review; no new tools, CI or checkers.

## 10. Resources, readiness, risks

One writer, one independent non-author reviewer; local enumeration; ordinary CI. Readiness: ready pending owner execution approval; Accountable Issue: proposed #1210 (QPHEN), as a new row for DS-1 with its own readiness; its tier, and whether it inherits #1210's exploratory tier, are owner questions. Hidden assumption most likely wrong: that a native setting is a fixed-rest offset; a setting that changes which sites are free, or a non-additive F, escapes DS-0. An escape verdict P gets maximum skepticism.
