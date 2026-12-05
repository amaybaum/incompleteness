# GRAV-SRC: result (#873)

**Status.** One independent non-author result review returned REVISE; its findings are applied in this text (result record at #1788 comment 7447334721). Preserved on `main` by owner decision (`amaybaum`, 2026-12-05T23:21Z, recorded at #914 comment 7447534528: "#1788 — Gravity | Merge after its supporting G3 records land"). The review is evidence of review, not independent mathematical verification: the record is a model-reviewed paper derivation, and no statement in it is established (§A.46 items 1 and 8) or used as an established premise (§A.46 item 7). The scientific questions it leaves open are stated in its outcome and stay with #873; a second independent review or a kernel check of a specific lemma would raise the evidence layer for that statement, and neither is authorized or planned. This is the paper-only execution of `PLAN.md`, frozen at `b509f0c9` (freeze record at #1788 comment 7447139847). It is a model-written derivation with no computation, Lean or manuscript change, and no premise is adopted. G3-C stays gated, and no G3 label is issued.

**Authorization.** Owner `amaybaum`, 2026-12-05T22:50:01Z, #914 comment 7447093116. The decision is quoted in part:
- "Retain A5."
- "Admit K-VOL as a comparison or conditional route only."
- "Preserve the distinction between physical vacuum-energy changes and arbitrary representational offsets."
- "Keep G3-C gated."
- "Neither unimodular gravity nor the null-flux coupling should count as a new derivation from OI merely because it removes an arbitrary vacuum-energy offset."

**Goal link (§A.47).** #873. This result decides, for the four frozen P+K pairs, whether (A) and (B) follow from the named conditions without circularity. It decides no OI model, no G3 label and nothing about the value of Λ.

***

## 1. S0: duplicates and data

**Item classification.**
- K-NULL: **CLOSED-ROUTE**. It is g3-scope R-A; the import 𝓘1 (horizon entropy proportional to area, Unruh temperature) is a named condition.
- K-VOL: **CLOSED-ROUTE**. It is g3-scope R-E; the import 𝓘1 (the unimodular constraint) is a named condition. It is a comparison route only.
- P-CONS, P-PART and P-EXCH-ng: **NEW-SCOPE**.
- No item is DUPLICATE. No derivation of (A), including A2 and A5, together with (B) in both forms, from these items was found on `main` or in the literature read.
- The corpus search on `main` covered papers/, book/ and the gravity programme for partition-independent sources, exchangeable-energy sources, trace-free and unimodular couplings, and Clausius couplings. The hits are the Clausius relation for the GR §7.3 entropy displacement, and an unrelated use of "partition-independent" (contextuality, `papers/Methodology.md:401`).
- No candidate was added after S0.

**Data, confirmed from sources** (§A.24 class in brackets).

| Datum | Confirmed value | Source |
| --- | --- | --- |
| Mass–energy, inertial benchmark [raw] | 1 − Δ(mc²)/E = (−1.4 ± 4.4)×10⁻⁷ | Rainville et al., Nature 438, 1096 (2005) |
| η, torsion balance, Be–Ti [raw] | (0.3 ± 1.8)×10⁻¹³ | Schlamminger et al., PRL 100, 041101 (2008) |
| η, torsion balance, Be–Al [raw] | (−0.7 ± 1.3)×10⁻¹³ as cited from Wagner et al. 2012; a 2014 thesis gives (−1.3 ± 1.2)×10⁻¹³; the published figure was not read directly | Wagner et al., CQG 29, 184002 (2012) |
| η, MICROSCOPE, Ti–Pt [raw] | [−1.5 ± 2.3 (stat) ± 1.5 (syst)]×10⁻¹⁵ | Touboul et al., PRL 129, 121102 (2022) |
| LLR, Earth–Moon Δ(m_G/m_I) [raw] | (−0.8 ± 1.3)×10⁻¹³ | Williams, Turyshev and Boggs, CQG 29, 184004 (2012), abstract |
| LLR, Nordtvedt η_N [raw] | (4.4 ± 4.5)×10⁻⁴ | Williams et al., PRL 93, 261101 (2004) |
| Active mass, laboratory [raw] | about 10⁻⁵ as cited by Singh et al. 2023. The plan's "about 5×10⁻⁵" is not confirmed | Kreuzer, Phys. Rev. 169, 1007 (1968) |
| Active mass, LLR [raw] | 4×10⁻¹² | Bartlett and van Buren, PRL 57, 21 (1986) |
| Active mass, LLR, Al–Fe [raw] | 3.9×10⁻¹⁴ | Singh et al., PRL 131, 021401 (2023) |
| Casimir force, parallel plates [raw] | force coefficient (1.22 ± 0.18)×10⁻²⁷ N m², 15% | Bressi et al., PRL 88, 041804 (2002) |
| Gravitational mass of Casimir energy [inferred] | Not measured. Archimedes is in development, with no published result. Theory: inertial and gravitational mass both E_C/c² | Fulling et al., PRD 76, 025004 (2007); Milton et al., arXiv:1401.0784 |
| N_eff, CMB [inferred] | 2.99 ± 0.17 | Planck 2018 VI |
| N_eff, BBN [inferred] | 2.86 ± 0.15, as cited; the original was not read | Fields et al. 2020 |

***

## 2. S1 + S2: formal statement and countercontrols

**Γ.** Γ maps an admissible preparation X, given under a description D, to a symmetric tensor field T[X; D]. D supplies the emergent Hamiltonian of each region, with its origin. The two forms of offset, both fixed by the plan, are:
- *per-region:* an independent C_V for each region V and each D;
- *λN:* a uniform λ per site, which is ρ_C g_μν in the continuum.

(B) is the statement T[X; D + offset] = T[X; D], with the same response.

**Atomic clauses.**

| Item | Clause |
| --- | --- |
| P-CONS | c1: Γ outputs a symmetric energy-momentum tensor field. c2: ∇^μT_μν = 0 on every solution, interfaces included |
| P-PART | c4: T[X; D] is the same for every partition used to form D |
| P-EXCH-ng | c5: ∫(T[X] − T[X₀])₀₀ equals the energy exchanged through non-gravitational interactions in a process X₀ → X |
| every K | k0: all matter couples to one metric g |
| K-NULL | k1: R_μν k^μk^ν = 8πG T_μν k^μk^ν for every null k (𝓘1 named) |
| K-VOL | k2: R_μν − ¼Rg_μν = 8πG(T_μν − ¼Tg_μν) (𝓘1 named) |
| K-MIN | k3: G_μν + Λ_bare g_μν = 8πG T_μν |

**Named imports used in derivations.**
- CM: the Coleman–Mandula restriction. For an interacting, Lorentz-invariant emergent QFT, a conserved symmetric tensor current has charges ∫T₀μ = μP_μ. It is conditional on emergent Lorentz invariance, which is open in the corpus (GR §8.5), and on the theorem's further hypotheses: a nontrivial S-matrix in 3+1 dimensions, a mass gap, and finitely many particles below any mass. The massless sector involved in the Casimir case (A2) lies outside the mass-gap hypothesis.
- The measured Casimir force.

**Integration constants, classified before S3.**
- K-MIN: Λ_bare is a law constant.
- K-NULL and K-VOL: The constant Λ_int in R + 8πG T = 4Λ_int is initial data. At fixed Cauchy data its value is fixed by the constraint and depends on T[X; D]; the D-independent combination is Λ_int + 8πGρ_C.
- CC-FIAT: Λ_* is a law constant fixed by fiat.

**Countercontrols.**

| Control | Derivation | Outcome |
| --- | --- | --- |
| CC-Λ | Γ is the emergent stress tensor read from D. Under λN, T → T − ρ_C g. With Λ_bare fixed, Λ_eff shifts by 8πGρ_C and the response changes. (A) is GR's | (A) holds and (B) fails. **Green** |
| CC-FIAT | G3-CF: G + Λ_*g = 8πG(T^ref + ΔT[X, X₀]). A common offset cancels in ΔT, and A1–A5 hold through ΔT. Invariance rests on X₀, T^ref and Λ_* fixed by fiat | (A) and (B) hold, with (B) ZERO-CHOICE. **Green** |
| CC-FILTER | The source is T − ⟨T⟩ over space. A uniform offset is removed, and so is homogeneous radiation | (B) holds and A5 fails: OVER-DECOUPLES. **Green** |
| CC-BLIND | The response is independent of X | A1–A3 fail. **Green** |
| CC-REST | Coupling to nucleon and electron rest masses, binding excluded. Binding per nucleon differs between Be and Ti by about 2×10⁻³ of the mass | η of order 10⁻³, against bounds of 10⁻¹³ and 10⁻¹⁵: A3 fails. **Green** |
| CC-REF | A reference re-chosen for each comparison | ZERO-CHOICE. **Green** |
| CC-ONE | K-MIN. The cavity interior is shifted by −ρg, and the walls carry the jump in stress, so the total is conserved. The interior trace changes, and with it the metric | The response changes. **Green** |

All controls are green, so the procedure is not VOID.

***

## 3. S3: pairs

**Common steps** for K-NULL and K-VOL.
- From k1, R_μν − 8πG T_μν = f g_μν. The Bianchi identity and c2 then give G_μν + Λ_int g_μν = 8πG T_μν, with Λ_int constant.
- k2 with c2 gives the same equation.
- Both pairs are therefore GR with Λ as an integration constant.

**(A), from c1, c2, k0 and k1 (or k2), with CM:**
- **A1.** In the weak, static field, Laue's theorem (c1, c2) makes the integrated spatial stress vanish, so the monopole is ∫ΔT₀₀/c². CM identifies ∫T₀μ with μP_μ; μ is universal and absorbed into G. Emitted radiation is counted through c2. **Holds**, conditional on CM. In pairs 3 and 4, c5 supplies the identification in place of CM.
- **A2.** The measured force on each plate is balanced, by c2 at the interfaces, by the jump in the field's stress. In a quasi-static change of separation, c2 for the complete system gives a change in field energy equal to minus the work. The coefficient then follows from the field equation, in agreement with Fulling et al. 2007. **Holds.**
- **A3.** k0 and c2 make test bodies move on geodesics, so passive mass equals inertial mass. Active mass is ∫T₀₀ in the same equation. The coefficient is therefore independent of composition, consistent with every η bound and active-mass bound above. **Holds.**
- **A4.** Take the conserved cavity completion. R + 8πG T = 4Λ_int holds pointwise, so R changes by 32πGρ inside, and the wall stresses enter the trace-free part. **Holds.**
- **A5.** The equations are GR with constant Λ_int, so the Friedmann equations hold and homogeneous radiation and matter gravitate with the standard coefficient, consistent with N_eff. In a phase transition, ρ_v(t) varies while the total T is conserved, so Λ_int + 8πGρ_v(t) varies and the change of vacuum energy gravitates. **Holds.** K-NULL and K-VOL absorb a constant physical vacuum density into Λ_int exactly as they absorb the λN offset; they distinguish the two only through changes in time.

**(B), λN form.**
- T → T − ρ_C g, which drops out of every null flux.
- At fixed Cauchy data, the constraint fixes Λ_int + 8πGρ_C, so the geometry is the same for every C.
- Clauses used: k1 and c2, both also used in (A), so G-2 is met.
- (B), λN form: **ZERO-CHOICE** [integration constant re-identified for each C], reported as 'offset absorbed into an undetermined constant (g3-scope R1)'; ELABORATING; not a derivation from OI. Prior art: Jacobson 1995; Henneaux–Teitelboim and Unruh 1989.

**(B), per-region form.** c1 and c2 do not exclude dependence on C_V. A conserved, symmetric counterexample changes the local response for every K:
- Γ adds geodesic dust whose density is set by |C_V| (or by any positive function of C_V).

The only clause that excludes such dependence is c4. Because C_V is chosen independently for each partition and description, a T that is the same for every partition cannot depend on it.

**G-2 on c4.**
- c4 is not used in A1–A5 (above).
- P-PART's stated consequence, "the source of a composite equals the sources of its parts plus interaction terms for every nesting", holds for any Γ once interaction terms are defined as the remainder. It does not use c4.
- c4's only use is (B), and it states invariance under the per-region emergent origin. Under G-2, c4 is **CIRCULAR**.
- Under a non-vacuous reading of P-PART's consequence, in which interaction terms are fixed independently of the nesting, the consequence would use c4. CIRCULAR rests in any case on G-2's second disjunct: c4 states invariance under the emergent origin.
- c5 does not replace c4. It fixes differences between preparations given under one description, in which C_V is common to X and X₀ and cancels; it does not constrain the absolute T.

**Labels** (rule walk: VOID no; CIRCULAR yes; first match).

| Pair | Label |
| --- | --- |
| 1. P-CONS + P-PART, K-NULL | **CIRCULAR** [c4; (B) per-region] |
| 2. P-CONS + P-PART, K-VOL | **CIRCULAR** [c4; (B) per-region]. Comparison route only |
| 3. P-CONS + P-PART + P-EXCH-ng, K-NULL | **CIRCULAR** [c4; c5 does not replace it] |
| 4. P-CONS + P-PART + P-EXCH-ng, K-VOL | **CIRCULAR** [c4; c5 does not replace it]. Comparison route only |

Neither stop condition is met: no CONDITIONAL-THEOREM was reached, and no pair is OPEN. All four pairs were evaluated.

**P-EXCH-ng's consequences**, recorded without a label.
- Gravitational binding energy carries no source. The matter tensor of GR excludes it as well, and GR's strong equivalence principle comes from the nonlinearity of the field equation. Under K-NULL or K-VOL, η_N = 0, consistent with LLR, so this consequence does not discriminate.
- A sector coupled only gravitationally would not gravitate. This stays undecided while OI's dark-sector reading (GR §7.3) is conditional.

**Pressure tests on the favourable sub-results.**
- (A) reproduces GR and adds nothing beyond it; it is ELABORATING.
- CC-FILTER is separated, because A5 holds in every pair.

## 4. S4

S4 is not engaged: it applies only to a CONDITIONAL-THEOREM.

The following note carries no label. Dropping c4 leaves (B) underivable in the per-region form under every K, by the counterexample of §3. So c4 is necessary for that form, and no weaker clause in the frozen list replaces it.

## 5. Generated verdict

No P+K pair reaches CONDITIONAL-THEOREM. All four pairs are CIRCULAR, because the per-region form of (B) is derived only from P-PART's clause c4, which does no other work.

Under P-CONS together with K-NULL or K-VOL, with the imports 𝓘1 and CM, A1–A5 hold. (B), λN form: **ZERO-CHOICE** [integration constant re-identified for each C], reported as 'offset absorbed into an undetermined constant (g3-scope R1)'; ELABORATING; not a derivation from OI. A1–A5 are likewise known results (ELABORATING). GRAV-SRC does not establish OI's dissolution of the cosmological-constant fine-tuning problem, conditionally or otherwise.

**Hidden assumption (NEW, assumption-watch AW-GS1).** For the offset that GR §6.2 and App. A Cor. A.3 establish, an independent constant for each region and description, the coupling law plays no role. Whether that offset gravitates is decided entirely by whether the source map reads description data. c1, c2 and every K in the frozen list leave it free. For the frozen items, no clause other than c4 excludes it, and c4 is CIRCULAR under G-2. A principle that excludes it by fixing Γ below the description, while deriving A2, A4 and A5 through the same Γ (G-6's NEW route), is not ruled out here. Only the uniform λN part is constrained by a coupling principle, and there the known integration-constant mechanism applies.

## 6. Open

- Whether there is a physical principle, with work outside (B), that makes the source independent of description data. Any such principle is a new item, needing a new plan under §A.29's Layer-0 test.
- The physical justification of P-CONS. It is unmet by every OI class on record: MOD-Q-ONLY; G3-W1 (WIP); C-Q2R, which has no momentum.
- The CM import, and emergent Lorentz invariance.
- The value of Λ.
- P-EXCH-ng's dark-sector consequence.
- G3-C stays gated. No class has reached G3-B label 4 or 5.

## 7. §A.42 item 8 trace

| Reference | Claim it is attached to | Class |
| --- | --- | --- |
| `PLAN.md` at `b509f0c9` (branch `research/grav-src-873-20261205`) | Rules, items and controls used throughout | Support on `main`: lands with this record, in the same pull request (#1788) |
| CRITERIA-REV1, B1-B2-RESULT, PLAN rev4 (`verification/programmes/gravity/g3-abc-873-20261205/`, landed through #1783 at `3ddf8acf`) | C-EMG cap, G3-C gate, OI status of P-CONS | Support on `main` |
| G3-COUPLING-FEASIBILITY; g3-scope REPORT (R-A, R-E, R1, C-OFF) | CC-FIAT, closed-route mapping, R1 wording | Support on `main` |
| papers/GR.md §6.2, §8.3, App. A | The offset forms; the A5 sources | Support on `main` |
| papers/GR.md §8.5 | Emergent Lorentz invariance open (CM import) | Support on `main` |
| `papers/Methodology.md:401` | S0 corpus-search hit (unrelated) | Support on `main` |
| MOD-Q-ONLY (`verification/programmes/gravity/energy-inv-873-20261130/VERDICT-S5.md`) | OI status of P-CONS | Support on `main` |
| G3-W1 (`verification/programmes/gravity/drafts/g3-w1-20261120/RESULT.md`) | OI status of P-CONS | Support on `main` |
| #914 comments 7446188258 and 7447093116; #1788 comment 7447139847 | Owner decisions and freeze, quoted | Provenance |
| External literature (§1 table) | Data and prior art | External support, cited by reference |
