# MIX-PHYS under #914: which mixing properties OI actually requires (report, r1.2)

**Standing.**
- Execution of the plan `PLAN.md` rev 1.1 at `07d8bac5` in this directory (sha256 `242e16eb610f2b647d3057d45968cb89d0f41b1bb95f60fd06628e249f1c9519`), with `EVIDENCE.md` rev 1 (sha256 `254d2ca9138e5d7fbba019439a8e84697d4face3d6d7c84f2a64bead755072ae`). The plan was accepted with nits at rev 1 (`5ad0e9db`), and rev 1.1 applies them.
- Authority: owner `amaybaum`, recorded at #914 comment 7283685716 (2026-11-30T15:50:36Z), quoting: "Confirmed. Increase the execution cap from five to eight lanes and authorize all five new investigations, with the STRING-2 qualification below." and "No physical premise is adopted through these acceptances." The record lists "MIX-PHYS under plan `07d8bac5` (lane 2)". Writer: Claude.
- Base: `main` at `dac20314b45e5470e736f2ffa21fc9207cc31bb3`, unchanged from the drafting snapshot `D`. No cited passage needed re-pinning (S-8 does not fire).
- Method: reading and paper derivation only. No computation, enumeration, simulation or Lean. No manuscript, Issue, census or registry is changed. No premise is adopted, weakened or proposed.
- Status: a model-written paper derivation awaiting independent non-author review. Nothing here is established on `main`.
- Evidence labels: [K] kernel theorem on `main`; [P-main] paper proof on `main`; [EA] exact algebra; [PD] paper derivation here; [O] standard external result; [C] conjecture; [R] reading of a source's own statement.
- Notation as in PLAN §1: axes T, S, R, H, N, Q; Haar-level means T3, T4 or T5. `Main:n`, `SM:n`, `GR:n`, `Sub:n`, `Str:n` are lines at the base.
- Deviations from the plan are listed in §10.
- Revision r1 answers the independent result review of r0 at `047b5bb8` (REVISE: RC-A to RC-D, N-1, N-2) as a minimal change:
  - E6's R1 FAILS at the consumer's own `q`, so scope E is MODIFICATION-NEEDED (RC-A);
  - E5 stays NONE, now with the trace of Theorem 23 that a separate independent read-only check confirmed. F1 names the proof's clause (`Sub:195`) and `Sub:129`'s last sentence among the over-conditioned sites (RC-B);
  - P4b is UNPLACED under S-6, so scope P is INCONCLUSIVE (RC-C);
  - AW-1 is confirmed by independent review for every `p ≠ 1/2`, and P3 is placed at an unlisted property (RC-D).
  The rows, controls and Stage 3 mapping are otherwise unchanged.
- Revision r1.2 applies the three nits of the re-review of r1.1 at `0ed80103` (ACCEPT-WITH-NITS):
  - E5's trace quotes `Sub:127`;
  - E5 and F1 move from the gem and NEW claims to CONFIRMING, as support for the authorized F6 correction;
  - F1's site list gains `architecture_check.py:1086`.

## 0. Verdict

**Scope E (results stated in `papers/`): MODIFICATION-NEEDED** (§8 rule 2), on row E6.
- E6 is the identification of one occupied orbit's empirical law with the full-shell law, for SM's scalar Gaussianization. Its required property, single-cycle ergodicity on the energy shell (R1), FAILS for the exact linear rule at the consumer's own `q = 2^{16}`, by a witness from the conserved family `Q_B` that SM records (§3, E6). Necessity is WITNESSED.
- The alternatives are the corpus's own: the rounded bijection (way out (i), `SM:294`), whose §A.29 entry has no independent prediction (§5); and narrowing the consumer to the sampled sub-torus (way out (ii), `SM:294`). No modification is proposed for adoption.
- E6 is an open obligation that SM already records (`SM:290`, `SM:1225`), so this is CONFIRMING. It concerns a finite-shell property of the exact rule and is unrelated to Haar convergence.
- No row of scope E is NEEDS-H or USES-H. No scope-E result consumes a property of the native rule acting on laws (axis T). Every mixing property these results use is on axis H (posit (v), the conditional-mixing hypothesis, (EM), uniform erosion), on axis R (single-cycle ergodicity, H-scramble), or is a posited state class (axis Q).
- Open or posited properties of the other rows, named: H1 (E2, E7); the uniform-erosion hypothesis of the fast-bath lemma (E3); H2 at rate (EM), with (IL) on an infinite carrier (E4, E12); SP2 (E6); R2, H-scramble (E7); the state classes H-µ(φ,Θ), the uniform and reference hidden priors, the local equilibrium macrostate and (IP) (E8 to E11).
- Step 5 for the Q rows: E8 "another route cited"; E9 "another route cited"; E10 "another route cited"; E11 "another route cited". In each case the preparation is posited to lie in the class, or the class is reached through axis H, and no axis-T route is consumed.

**Scope P (programme records under #914 and #1059): INCONCLUSIVE, mechanical under §10, provisional** (§8 rule 6). The first unplaced row is P4b (SF-3): its reading is put to the owner under S-6. The label is provisional because row P4 and control K-B rest on RECFORM-2 (#1673), and row P5 and the Stage 3 costs rest on the BSM-2 plan (#1677), both off `main`. **AW-1 is confirmed by independent review: P4a and P4b need diffusivity of `F` at T for every H-PH(2) start, so in substance the label is NEEDS-HAAR** (§7).
- Open properties, named:
  - independence of the two slices in every Cesàro limit point from Bernoulli starts at T, for A3 (P3), an unlisted property that is not Haar-level;
  - T2 (Cesàro convergence along every progression) from H-PH(2) at T, for B-strong (P4a), equivalent to diffusivity for that start class by AW-1;
  - SF-3 (P4b), UNPLACED: on the Cesàro reading T2′, again equivalent to diffusivity by AW-1; on a density reading T3.
- Posit, named: the external-noise hypothesis H-P4 behind BSM-1's selector P4 (P2).
- **AW-1 (§7), reviewed [PD]:** at `q = 2`, for every Bernoulli start with `p ≠ 1/2` on both slices, T2′ on all cylinders ⇔ T3 ⇔ T4. Under §10 of the plan the axis-T reintroduction question may be answered only by citation, so AW-1 is not used by the verdict.
- **Owner question:** may the reviewed composition count as §10's citation? If it may, P4a is NEEDS-H and scope P is NEEDS-HAAR by rule 3. The label is not changed here without that decision.

**Answer to the owner's question, as far as this unit reaches.**
- OI's explanatory results, as the papers state them, do not use Haar convergence of the native rule in any form. What they use is mixing of coarse-grained hidden sectors relative to an observer, plus posited equilibrium or invariant state classes. These are open or posited, and none is supplied by a cited property of `F`.
- Haar convergence enters only through programme records: A3, RECFORM-2's B and SF-3. There the property consumed is of Cesàro type: nominally weaker than the diffusivity P8 and P8⁺ targeted, but equivalent to it for the start class used (AW-1, reviewed). The exception is A3's routing, which needs only independent slices in the limit points (P3).
- The physically operational version of these programme properties, a finite-window, finite-horizon approach (T1), is consumed by no record (§7).

## 1. Controls (evaluated first)

| ID | Scope | Result | Detail |
|---|---|---|---|
| K-NOMIX | E | Green | The five rows were placed NONE by the Stage 1 procedure. Readback lemma (`Main:175` to `:178`): the proof uses Pinsker's inequality and the triangle inequality only. Recurrence theorem (`Main:139`; "uses no form of (C2)", `Main:184`). (C2-structural): "holds by reversibility" (`Main:76`, `:82`). Persistence form: "the contrapositive needs no mixing hypothesis" (`Main:481`). (C3) bound: "with no mixing hypothesis" (`Sub:137`) [R] |
| K-EM | E | Green | Stage 1 locates the consuming step at `Main:766`: "under (EM) its dissipative gap ... bounds the decay of such coarse-grained correlations exponentially at rate 1/τ_mix". E4 is placed at H2r, not NONE |
| K-FIN | E | Green | E1: the orbit measure needs R0 only ([K] `orbit_invariant_unique`; `Main:62`). E6: identifying one orbit's empirical law with the shell law needs R1 (`SM:292`, `SM:1225`) |
| K-PROD | P | Green | P1 placed NONE (T0): "The proof uses less than it: only that the hidden state enters in product with the input ... Uniformity is not used" (δ-conditions REPORT `:306` to `:308`) |
| K-B | P | Green (provisional, off `main`) | RECFORM-2 PLAN at `6796a9c3`, §3.2: B-strong is "the Cesàro mean over `c` of `e_c` tends to 0" for every cylinder and progression, which is T2(all). The route "P8 with Pivato–Yassawi II Theorem 3 gives ... a density-one set" uses T3 as an input. Stage 1 places P4a at T2 |
| K-G | both | NOT-TRIGGERED in E and in P | No Stage 2 route established or attempted an axis-T property. The one axis-T route, R-CITE (§4), returned no property at T or at G, so there was nothing to test against the known answer. The known answer is recorded for review: at G the mover `a_z = c_z + p_{z+1}` (O-ACC2 REPORT `:131`) satisfies `a′_z = a_{z−1}` (`:133`). So `a_0` at tick `t` equals `a_{−t}` at tick 0, that is `c_{−t} + p_{−t+1}`, a sum of two independent Bernoulli(`p`) bits, and `E(−1)^{a_0} = (1 − 2p)²` at every tick, against 0 under Haar [EA]. Nothing in this report contradicts it |
| K-NOISE | both | Green | Every Stage 3 entry on NC-A (§5) states N1 with the unique law product Haar, from O-ACC2 T4 (`:113`) and BSM-1 Q-N1 (`:196`) |
| K-DIR | both | Green | "Conclusion = T3": the conclusion is T3, so NEEDS-H with the trivial witness. "Conclusion = T2′ on one cylinder `E`": PLACED(T2′({E})) is sufficient by definition, and no step needs T3. Not Haar-level |

No control failed or was vacuous in either scope, so §8 rule 1 does not fire.

## 2. Execution-start search

The search of EVIDENCE §3 was repeated at the base (unchanged), with paraphrases: `Cesàro`, `limit law`, `randomi[sz]`, `to Haar`, `Haar`, `(IL)` and `invariant-law condition`, over `papers/*.md`.
- `Cesàro`, `limit law` and `to Haar`: no hit. `randomi[sz]`: unrelated uses only (`Computation.md:242`, `Introduction.md:20`, references in `Medicine.md`). `Haar`: Hilbert-space Haar measure in `GR:809` to `:833`, an unrelated Haar-almost-every statement (`Main:254`), and a literature remark (`Main:222`).
- New consumers found and added, with the next free identifiers:
  - **E11**, the invariant-product condition (IP) (`Main:62`, `Main:282`);
  - **E12**, the invariant-law condition (IL) for the decay estimate of §4.6 (`Main:62`, `Main:772`).
- Considered and not added: the near-return condition (NR) (`Main:62`, `:182`, `:226`; `Sub:137`). It is a recurrence property, not a mixing, ergodicity, typicality or stationary-law property, and none of the hierarchy's levels concerns it.

## 3. Stage 1: the requirement map

Each row gives, in this order: the physical role; the exact use; the placement; the status; and the relation to T3 (and, for a Q row, step 5). "Not determined" in the relation column carries the assumption-watch marker AW-2 (§7).

### Scope E

**E1. Measure selection on a finite representative, ledger (iv).**
- *Role.* Which probability law governs an observer's statistics on a finite representative.
- *Use.* "On the orbit of the actual microstate, the uniform measure is the unique φ-invariant measure; the selection among orbits is fixed by maximal entropy compatible with the observer's records" (`Main:62`). The first clause is R0. The second is a measure-selection principle, not a mixing property.
- *Placement.* PLACED(R0). Necessity WITNESSED: the conclusion "the uniform measure on the orbit is the invariant measure" is R0.
- *Status.* R0 HOLDS ([K] `orbit_invariant_unique`). The selection among orbits is conditional on ledger (iv), which is POSITED and is not a mixing property.
- *Relation to T3.* None: a finite-representative statement.
- *Finding (AW-4).* Ledger (v) calls (v) and the "typicality selection in (iv)" "the same open dynamical question" (`Main:738`). The statement of (iv) at `Main:62` consumes no dynamical property beyond R0. A dynamical question enters only if accessible-window statistics are identified with the selected law, which is an R1-type or finite-horizon equidistribution property that `Main:62` does not state.

**E2. Physical-memory theorem, slow-bath form of (C2)'s necessity; ledger (v).**
- *Role.* Observed conditional memory implies that the environment holding the record is slow.
- *Use.* The theorem at `Main:479` is proved with `ε` the realized maximal TV distance of hidden conditionals from `π_H`. Read that way, "the hypothesis holds by definition, so the contrapositive needs no mixing hypothesis" (`Main:481`). The mixing hypothesis enters only when `ε` is read as the residue of relaxation over the inter-coupling time (`Main:481`, `:477`, `:463`). That is H1 with a time profile, read at accuracy `ε_min(M_k, n_V)` and horizon the inter-coupling time. The quantitative mixing form (`Main:465` to `:475`) uses the same H1 [R, PD].
- *Placement.* PLACED(H1). Necessity WITNESSED against H0 for the timescale conclusion. A shift-register bath "rotating five cells per visible step" has fast hidden dynamics, no relaxation and a maximal order-2 gap (`Main:76`, `:173`, `:463`: "Fast non-mixing hidden dynamics evade the premise, not the theorem"). So without H1 the slow-bath conclusion fails while the persistence conclusion stands.
- *Status.* POSITED (ledger (v); ETH as motivation, `Main:455` to `:463`). "The mixing hypothesis for the realized hidden sector remains open" (`Sub:135`).
- *Physical reading.* Hidden degrees of freedom, conditioned on what the observer has seen, forget it to accuracy `ε` within one coupling interval.
- *Relation to T3.* Not determined.

**E3. Fast-bath erasure lemma and the exclusion arguments that use it.**
- *Role.* A bath that forgets fast suppresses the history readback an observer could measure.
- *Use.* The hypothesis is "erodes the stored record uniformly, by `e^{−τ_S/τ_B}` per step, across the history pairs at issue" (`Main:167`). The display `δ_k ≤ δ_0 e^{−(k−1)τ_S/τ_B}` is that hypothesis iterated `k − 1` times; the clause "mixes fast, `τ_B ≪ τ_S`" only names the regime [PD].
- *Placement.* PLACED(uniform erosion), an H-axis property that is not among the listed levels (deviation D1).
  - It is pairwise: it bounds the distance between the hidden conditionals of two histories, with no reference law.
  - H1 with an exponential residue profile gives the display with `δ_0` replaced by twice the first residue, so H1 reaches only a variant of the conclusion. H2 gives it up to the constant of the spectral bound.
  - Necessity against H0 is WITNESSED by the same shift-register bath as in E2.
- *Status.* POSITED (a named hypothesis of the lemma).
- *Relation to T3.* Not determined.

**E4. Structural observer selection and the anti-Boltzmann-brain corollary.**
- *Role.* Observers cannot exist in regions whose environment equilibrates faster than the observer's own step.
- *Use.* `Main:766`, the consuming step quoted in K-EM. The corollary uses (EM) with `τ_mix ≪ τ_S` (`Main:768`, `:770`).
- *Placement.* PLACED(H2r). The theorem's conclusion `τ_B(V) ≤ τ_mix + O(ε)` names a gap-defined `τ_mix`, so H2 is needed for that conclusion by definition (WITNESSED).
  - Observation [PD]: if `τ_B` is read as the conditional mixing time of `Main:477`, then the failure of (C2-slow) in a region where H1 holds at horizon below `τ_S` is definitional.
  - What (EM) adds is the link from `τ_B` to a gap-defined `τ_mix`, and through (GT) to the thermal scale (`Main:768`). H1 suffices for the exclusion only in that definitional form, so the placement stays H2r for the conclusion as stated.
- *Status.* POSITED: (EM) "is an explicit physical hypothesis ... not derived from φ" (`Main:758`).
- *Relation to T3.* Not determined. `Main:772` (ii) records that "The gap the argument needs belongs to the coarse-grained effective channel `𝒦_Σ`, not to φ itself", and that "The cycle structure of φ does not settle (EM)" [R]. No cited property of `F` supplies it.

**E5. Reconstruction theorem of the substratum paper.**
- *Role.* Observed physics fixes the local lattice/gauge residue.
- *Use.* Theorem 23's statement (`Sub:193`) attaches the mixing hypothesis to the slow-bath form of C2 only: "The slow-bath form of C2 additionally uses the stated mixing hypothesis". The trace of the residue conclusion [R]:
  - Stage 1 (`Sub:121` to `:141`) delivers C1 and C4 from M1-T "without further hypothesis", C3 by the capacity bound, and C2 in its structural and persistence forms without mixing (`Sub:129`, `:135`, `:137`).
  - Stage 1's list states C2 as "record persistence — the slow bath one realization" (`Sub:127`). This is an existence claim: some realization has a slow bath. It needs no mixing hypothesis, because `Sub:129` attaches the hypothesis only to the inference from observed memory to a slow bath (the slow-bath form of C2's necessity), not to the existence of a slow-bath realization.
  - No step of Stage 2 (`Sub:145` to `:173`), Lemma 23.0 (`Sub:191`) or Stage 3 (`Sub:175` to `:185`) consumes slow-bath C2 or a mixing hypothesis.
  - "C2-mixing" is defined nowhere in the corpus; its only referent is the slow-bath hypothesis of Main §3.4 (E2).
  - The proof's clause "and the C2-mixing condition" (`Sub:195`) and `Sub:129`'s last sentence ("The framework's gauge-group derivation through Stage 2 inherits this conditional") attach the condition without a step that uses it.
- *Placement.* NONE for the residue conclusion. The slow-bath clause of the statement is E2's H1.
- *Status.* Not applicable for the residue; the slow-bath clause is POSITED, as in E2.
- *Relation to T3.* None.
- *Propagation flag F1 (§9).* This trace was confirmed by a separate independent read-only check of Theorem 23 at the base.

**E6. Full-shell sampling for the scalar sector, and SM Theorem 5's clustering.**
- *Role.* The observer-level scalar field has the Gaussian statistics the Standard Model sector needs.
- *Use.* "Single-cycle ergodicity is needed to identify the empirical law of one occupied orbit with the uniform law on the whole shell" (`SM:292`); "identifying one occupied orbit's empirical law with that full-shell law requires the orbit to fill the shell" (`SM:1225`). For Theorem 5's sourcing, spatial clustering of the selected law is used (SP2; SMD-SRC-1, SMD-CL-1).
- *Placement.* PLACED(R1) for the identification. Necessity WITNESSED [EA]: an orbit's empirical law over its period is uniform on the orbit, and that equals the uniform law on the shell only if the orbit is the shell. PLACED(SP2) for Theorem 5's sourcing, with necessity OPEN.
- *Status.* R1 FAILS for the exact linear rule, in the row's own setting and at T.
  - At prime `q = p`, `p ∤ L`, `d ≥ 2` (including T on odd `L`): "no energy shell with more than `p(p^{2m}−1)` states is a single cycle" (`SM:296`, proved there).
  - At the scalar sector's `q = 2^{16}` (`SM:294`), with `L ≥ 3` [EA, checked by independent review]. `SM:296` records that `F` conserves `Q_B(u,v) = u·Bu + v·Bv − u·BAv` for every symmetric translation-invariant `B`, at every `q`. Take `B = T_1 + T_1^{−1}` and `u = 0`:
    - `v = e_0` has `E = 1` and `Q_B = 0`;
    - `v = e_0 + 256 e_1` has `E = 1 + 65536 ≡ 1` and `Q_B = 2·256 = 512`.
    The two states lie on one energy shell with different values of a conserved quantity, so that shell is not a single cycle.
  - SP2 is OPEN: SMD-CL-1 records Q1 for the selected counting measure as NOT SOURCED, "the missing property is distinct block values, not clustering".
- *Relation to T3.* None: R1 is a finite-shell property.
- The consumer is an open obligation of SM's measure reduction ("Both are open", `SM:290`), not an established result.

**E7. Cycle typicality, and the Hubble-time mixing input for (C2).**
- *Role.* Black-hole radiation has Page-curve entanglement; cosmological horizons keep records for about a Hubble time.
- *Use.* Theorem A.8 is "conditional on H-scramble" over pure states of `ℋ_B ⊗ ℋ_R` (`GR:801`), that is R2 on the Hilbert sphere. The (C2) input is "a hidden mixing time of order the Hubble time" (`GR:48`), with "A relaxation time of order `H^{−1}` ... would give persistence" (`GR:460` to `:536`), which is H1 with a stated `τ_B`.
- *Placement.* PLACED(R2) for A.8. Necessity WITNESSED against R0 and R1: "every visited state is a product state with `S(ρ_R) = 0`" for one long cycle, and "The same holds for every bijection" (`GR:817`). PLACED(H1) for the horizon input, as in E2.
- *Status.* R2 POSITED (H-scramble); H1 POSITED (a physical input).
- *Relation to T3.* For R2: T3 cannot supply it, since R2 is a property of Hilbert-sphere states, and by `GR:817` configuration dynamics gives `S(ρ_R) = 0` along every orbit [R]. For H1: not determined.

**E8. Mod-`q` area law, Lemma 1c, and the Jacobson input they feed (Q row).**
- *Role.* Entanglement entropy scales with boundary area, the entropy input to the gravitational (Jacobson) chain and so to how vacuum energy gravitates.
- *Use.* "In the uniform state class, for a law invariant under the update and the reversal (H-µ(φ,Θ)), assumed as a hypothesis and not adopted" (`SM:122`). The proof uses "uniform initial conditions" for the spatial Markov property (`SM:124`, `SM:48`). Lemma 1c is under H-µ(φ,Θ) on `ℤ^d` (`SM:252`). The chain uses "the reference state class used by the mod-`q` proof" (`SM:150`).
- *Placement.* PLACED(Q(uniform state class; H-µ(φ,Θ))). No axis-T, S, R, H or N property is used.
- *Status.* POSITED. Product Haar satisfies H-µ(φ,Θ): `F` preserves Haar (NR-1 Lemma 2.1, as cited in BSM-1 `:201`), and the slice exchange preserves a product of equal uniform factors [EA]. Whether the physical state lies in the class is posited.
- *Step 5.* **Another route cited.** The consumer's preparation is the class itself ("uniform initial conditions"), and the class is preserved at every tick by invariance, with no mixing. Assumption-watch AW-3 (§7).

**E9. Common uniform hidden prior and the reference prior (Q row).**
- *Role.* The hidden sector's initial statistics, independent of the visible start, define the one-step law.
- *Use.* "The common uniform prior makes T doubly stochastic" (`Main:449`); "the hidden conditional at the first coupling is `π_H` for each initial visible value" (`Main:465`); GR (D5) (`GR:885`).
- *Placement.* PLACED(Q(uniform or reference hidden prior)).
- *Status.* POSITED: the prior is "carried as part of the realization datum" (`Sub:137`); ledger (iv) on a finite representative.
- *Step 5.* **Another route cited.** The prior is posited at the first coupling. At later couplings the class is reached through relaxation toward `π_H` (`Main:463`), which is H1 (axis H), not axis T.

**E10. Local equilibrium macrostate in the observer-selection bound (Q row).**
- *Role.* A Boltzmann-brain region is a fluctuation in a locally equilibrated environment.
- *Use.* "If `Σ_loc(V)` is in its local equilibrium macrostate in the sense of canonical typicality" (`Main:764`). "Canonical typicality supplies the local-equilibrium *state*, not the temporal mixing" (`Main:766`). The canonical-typicality set is defined by "the unitarily invariant measure", and "For the uniform law on the shell the conclusion holds exactly and needs no typicality" (`Main:770`).
- *Placement.* PLACED(Q(local equilibrium macrostate)). It is used only to identify `τ_mix` with a thermal decorrelation time; the bound `τ_B ≤ τ_mix + O(ε)` does not use it [R].
- *Status.* POSITED.
- *Step 5.* **Another route cited.** The uniform law on the shell gives the local equilibrium exactly (`Main:770`), with no dynamics. Hilbert-sphere typicality is a different measure (PLAN §0), and configuration microstates "lie outside that typical set whenever `λ_max` is small" (`Main:770`).

**E11. Invariant-product condition (IP) (Q row; added in §2).**
- *Role.* The doubly stochastic visible marginal persists at every step on a measurable carrier.
- *Use.* "φ preserves a probability `ν ⊗ ρ` on `𝒞_V × H` with `ν` uniform ... assumed as a hypothesis of this remark and not adopted" (`Main:282`).
- *Placement.* PLACED(Q(IP)), which is S0 for a product law.
- *Status.* POSITED. On the native rule, product Haar is such a law, since `F` preserves product Haar and product Haar restricted to a finite visible window is uniform [EA + cited].
- *Step 5.* **Another route cited.** The law is posited, and ledger (iv) in its A1-free form gives Haar (C-ENV R1, `cenv-screen-20261127/REPORT.md:240`), which satisfies (IP).

**E12. Invariant-law condition (IL) for the decay estimate (added in §2).**
- *Role.* The infinite-carrier version of E4's decay estimate.
- *Use.* "A normalized φ-invariant probability µ ... and (EM) stated for the µ-centred observables of `L²(µ)`" (`Main:772`).
- *Placement.* PLACED(H2 on `L²(µ)`, with Q(IL)).
- *Status.* POSITED.
- *Relation to T3.* As E4: not determined; `Main:772` (ii) applies.

**No-mixing rows (K-NOMIX).** All five were placed NONE (§1).

### Scope P

**P1. The δ-condition V_0 (dynamical reading).** Role: soundness of the observer's readout. Placement NONE (T0), with only P-prod used (K-PROD).

**P2. BSM-1 selectors and typical-orbit readings on S-inf.**
- *Role.* Which stationary law the substratum's statistics follow.
- *Use.*
  - P0∧P2 and P3a select Haar from invariance with an entropy or symmetry principle: S0 plus posits (`:102`, `:104`).
  - P4 selects Haar as the unique stationary law under NC-A noise: N1 (`:106`, `:196`).
  - P3b: "each ergodic law is the typical-orbit law of itself": SP1, and S1 for the law in question (`:105`).
- *Placement.* PLACED(S0), PLACED(N1) and PLACED(SP1) for the three readings.
- *Status.*
  - S0 HOLDS (NR-1 Lemma 2.1, [P-main]).
  - SP1 holds for product Haar [O, ergodicity of product measures under shifts]. P3b's statement is about each ergodic law by hypothesis.
  - N1 is POSITED: as a property of the noisy chain it is proved (O-ACC2 T4), but it is supplied only through the named external-noise hypothesis H-P4.
- *Relation to T3.* None needed.

**P3. A3: the Cesàro limits from Bernoulli starts.**
- *Role.* Whether an unselected low-entropy product start evolves under the closed rule toward a record-bearing law.
- *Use.*
  - C-ENV D1 R3 and LAW-LIFT Q3 ask for "the existence and identity of the Cesàro limits from Bernoulli product laws" (LAW-LIFT `:214`).
  - The route to row C (A3 null) uses O-ACC2 S1⇐: every A3 limit law with independent slices is null (`o-acc2-914-20261130/REPORT.md:111`).
  - The consumed conclusion is "every Cesàro limit point has independent slices".
- *Placement.* PLACED(independent slices in every Cesàro limit point), an unlisted property that is not Haar-level (deviation D9, as D1 for E3) [PD]. Cesàro limit points are invariant under `F` and translations [O, Krylov–Bogolyubov], so they lie in `Inv`, and S1⇐ applies to each.
  - Necessity WITNESSED by the dichotomy at `:111`: a limit point with dependent slices is VR-stat, not null.
  - T2′(all) is sufficient (the limit would be product Haar), but it is not necessary.
- *Status.* OPEN at T: "asymptotic randomization is OPEN" (C-ENV `:247`); "A3: INCONCLUSIVE" (LAW-LIFT `:214`).
- *Relation to T3.* T3 ⇒ T2′ ⇒ the placed property. Whether the placed property implies T3 is not determined.

**P4a. RECFORM-2 Q-B (B-strong).**
- *Role.* The record budget: transient excesses of every cylinder average out, so records are finite in number.
- *Use.* B-strong is T2(all) from H-PH(2) at T (K-B).
- *Placement.* PLACED(T2(all)). Necessity WITNESSED: the conclusion is T2(all) by its definition.
- *Status.* OPEN; RECFORM-2's route through T3 rests on undecided diffusivity (#914 c.7280723092).
- *Relation to T3.* T3 ⇒ T2 ⇒ T2′. By AW-1 (reviewed [PD], not used by the verdict under §10), T2′ ⇔ T3 ⇔ T4 for every H-PH(2) start, so B-strong needs diffusivity in substance.
- *Further observation.* The separation of B from H-A3 ("H-A3 laws fail B by stationarity") holds for every stationary non-Haar law, with no mixing used [R].

**P4b. RECFORM-2 SF-3.**
- *Role.* One probabilistic framework whose late-time sector gives Haar typicality.
- *Use.* "SF-3: H-PH's own late-time sector. Scored at T only as CONDITIONAL-ON-P8 or OPEN ... At G the answer is NO (A3-READ S3)". At G every reading of "late-time sector" gives NO, so G's score does not fix the reading. RECFORM-2 states none.
- *Placement.* UNPLACED (S-6): two readings, with different placements. The reading is put to the owner.
  - **Cesàro reading** (the late-time sector is the set of Cesàro limit points): PLACED(T2′(all)), necessity WITNESSED [PD]. Every Cesàro limit point is Haar exactly when the averages converge to Haar on a compact space.
  - **Density reading** (the late-time laws are Haar along a density-one set of ticks): T3, so NEEDS-H.
  - By AW-1 (reviewed) the two readings coincide in substance for H-PH(2) starts.
- *Status.* OPEN on both readings.

**P5. BSM-2's age question for product starts.**
- *Use.* Product starts are "labelled CONDITIONAL-ON-DIFFUSIVITY and not argued" (BSM-2 PLAN §4.4 at `0680073b`). No stated conclusion consumes a property.
- *Placement.* NONE.
- *Observation for the owner [PD].* On a first-passage reading of "time to approach", T3 would decide the question for product starts, since a noiseless tick within `η` persists to small `ε` at fixed `t`. On a "remains within `η`" reading, T3 does not decide it. So the label's condition fits one reading only.

## 4. Stage 2: routes

Stage 2 runs for the placed properties that are not Haar-level and are OPEN. Two routes ran, which is within the budget of three.

- **R-CITE, axis T (T2′ for P3 and P4b; T2 for P4a).** No record on `main` decides T2′ or T2 at T: C-ENV D1 R3 (`:247`, OPEN), LAW-LIFT Q3 (`:214`, INCONCLUSIVE), O-ACC2 T3 (`:111`, "Not decided"). Result: OPEN. No property was established at T or at G (hence K-G NOT-TRIGGERED, §1).
- **R-H (H1 for E2 and E7; uniform erosion for E3; H2r for E4 and E12).** "The mixing hypothesis for the realized hidden sector remains open"; "Neither statistical isotropy nor bounded coupling degree supplies the missing conditional-distribution mixing bound" (`Sub:135`); "whether it or the rounded bijection satisfies (EM) is open" (`Main:772`). Result: OPEN or POSITED as recorded. No new derivation of (EM) or H1 was attempted (PLAN §4).
- **R-S and R-T1** did not run: no row is placed at an OPEN axis-S level or at T1.
- **R1 and SP2 (E6), R2 (E7) and the Q classes** have no allowed Stage 2 route. They go to Stage 3.

The guard G-P8 held: no separating set, Proposition 8 mechanism, Lucas-type construction or rank bound appears, and no attempt on T3, T4 or T5 was made.

## 5. Stage 3: dynamics modifications (mapping only)

Candidates are the BSM-2 noise classes, the A5-PHYS rule classes and the rounded bijection of SM §4.2, applied to rows whose property is OPEN, POSITED or FAILS. No candidate is proposed for adoption. Definitions, restated so that this record carries them:
- **NC-A:** additive i.i.d. site noise on the current slice, with single-site law not a point mass, tending to `δ_0`.
- **NC-A′:** the same on the previous slice or on both slices.
- **NC-B-mix, NC-C-mix:** spatially dependent mixing noise and temporally dependent mixing noise.
- **NC-D1, NC-D2:** non-degenerate site kernels, doubly stochastic or not.
- **Periphery:** NC-B-gen, NC-C-gen, and NC-Z (state-degenerate kernels).
- **A5-PHYS classes:** W1f (`AFF_V` with a fixed point), W1 (`AFF_V`), W3 (`LIFT`), W4 (`G`, any local bijection), X1 (`G ∖ AFF_*`).
- **RB:** the rounded bijection `x(t+1) = ⌊(Σ_nn x(t) + 1)/3⌋ − x(t−1) mod q` (`SM:294`).

**By axis.**

| Rows | Candidate | Property supplied | Basis |
|---|---|---|---|
| P3, P4a, P4b (axis T) | NC-A, NC-A′ | N1 with product Haar; with the standard fact that Cesàro limit points of a Feller chain on a compact space are stationary [O], Cesàro convergence to Haar of the noisy chain from every start. Not T2′ for `F`; along progressions not established here | O-ACC2 T4 (`:113`); BSM-1 Q-N1 and slice result (`:196` to `:212`) |
| same | NC-B-mix, NC-C-mix, NC-D1, NC-D2 | NOT-ESTABLISHED on `main` | BSM-2 report off `main`: PENDING |
| same | periphery | rejected for these rows by the fixed criterion (periphery only). For NC-Z, `δ_0` is stationary ([K] `phi_fixes_zero`, with a kernel fixing 0), so N1 fails | [K] |
| same | W1f, W1, W3, W4, X1, RB | NOT-ESTABLISHED (no on-`main` result on Cesàro limits for these rules) | none |
| E2, E3, E4, E7 (H1), E12 (axis H) | NC-A, NC-A′ | supplies N1 for the whole carrier; whether it supplies H1, uniform erosion or H2 for a partition's hidden conditionals is NOT-ESTABLISHED. BSM-2 PLAN §2.2 records that fresh hidden influence is in tension with (C2) and the readback lemma | BSM-2 PLAN at `0680073b` (provenance) |
| same | RB | NOT-ESTABLISHED: "these diagnostics concern that candidate map and do not establish mixing" (`Sub:135`) | [R] |
| same | other NC classes; W classes | NOT-ESTABLISHED / PENDING | none |
| E6 (R1, SP2) | RB | R1 NOT-ESTABLISHED: "The rounded rule's numerical chaos establishes neither ... nor full-shell sampling" (`SM:1225`) | [R] |
| same | W1f, W1, W3, W4, X1 | R1 NOT-ESTABLISHED | none |
| same | noise classes | supplies nothing on this axis (R1 concerns orbits of a bijection) | |
| E7 (R2) | every candidate | supplies nothing on this axis: every candidate acts on configurations, and by `GR:817` configuration dynamics gives `S(ρ_R) = 0` along every orbit | [R] |
| E8, E9, E10, E11 (axis Q) | NC-A, NC-A′ | a route from any preparation to the uniform class for the noisy chain (Cesàro sense, as above). This bears on AW-3 | as above |
| same | other candidates | supplies nothing on this axis | |

**§A.29 entries for the candidates that supply something.**

- **NC-A / NC-A′.**
  - *Physical property:* "a system that is not perfectly isolated", perturbed at every site and tick by a weak, local, fresh influence (BSM-2 PLAN §2.1).
  - *Mathematical level:* consistent and productive (T4 and Q-N1 on `main`).
  - *Physical level:* PENDING (the BSM-2 report is not on `main`).
  - *Empirical level:* PENDING.
  - *Preserved results at risk:* under the external reading, ledger (xvi) ("the evolution is the iterate φ^t of one map"), the deterministic-bijection statements and the readback results (BSM-2 PLAN §3). Under the internal reading, (C2) and the readback lemma (BSM-2 PLAN §2.2).
  - *Independent prediction:* BSM-2's age question (PLAN §4.4), PENDING.
  - *Rejection criteria:* the property does not depend on the noise law within NC-A (every non-degenerate law gives Haar), so the free-choice criterion passes. Under the external reading the candidate contradicts a preserved result (ledger (xvi)) and is rejected for every row. Under the internal reading it is PENDING the Layer-0 test.
  - *Changed prediction:* under NC-A no stationary non-Haar law exists, so RECFORM-2's competitor class H-A3 is empty, and B's separation from H-A3 has no object.
- **RB.**
  - *Physical property:* as SM states it, rounding "introduces small but non-zero non-linearity ..., breaking the linear rule's integrability, which full-shell sampling needs" (`SM:294`). Its stated motivation is the sampling property it is introduced to supply; this is recorded, not scored.
  - *Mathematical level:* consistent (a second-order rule, bijective by ledger (xiii)). Productive: no result on `main`.
  - *Physical level and empirical level:* as SM states them, none independent.
  - *Preserved results at risk:* linearity A5 (ledger (vii)); SM's linear-rule results (`SM:298`).
  - *Independent prediction:* NONE-STATED, which fails §A.29's Layer-0 requirement for the rows above.
  - *Rejection criteria:* the rounding offsets and representatives are free choices (`SM:294`); whether the properties depend on them is not established.

## 6. Decision rule (PLAN §8, first match, per scope)

**Scope E.**
1. VOID: no. Every scope-E control is green or NOT-TRIGGERED, and G-P8 held.
2. **MODIFICATION-NEEDED: yes.** E6's placed property R1 FAILS for the native rule in the row's own setting (`q = 2^{16}`; also at T), with necessity WITNESSED. The candidates and the narrowing are named in §0 and §5.

Rules 3 to 5 are not reached. For the record: no scope-E row is NEEDS-H or USES-H; the other rows are PLACED at properties that are not Haar-level and are POSITED or OPEN.

**Scope P.**
1. VOID: no.
2. MODIFICATION-NEEDED: no FAILS.
3. NEEDS-HAAR: no row is NEEDS-H under §10. P4a's implication T2 ⇒ T3 rests on AW-1, which is reviewed but is not a citation; the owner question is in §0.
4. HAAR-FREE-HOLDS: no.
5. HAAR-FREE-OPEN: no, since P4b is UNPLACED.
6. **INCONCLUSIVE: yes**, provisional on #1673 and #1677. The first such row in table order is P4b, and its open step is the owner's choice of reading. There are no Q rows in this scope.

## 7. Skepticism pass (PLAN §10) and assumption-watch markers

**Favourable placements.**
- *E5 NONE.* The placement rests on the trace in §3, step by step through Stages 1 to 3 and Lemma 23.0. The proof's clause at `Sub:195` names the condition but no step consumes it. The residue conclusion, as `Sub:24` states it, is reached without "C2-mixing": no narrowing.
- *E4 placed at H2r, not H1.* Placing it at H1 would have made the exclusion definitional, which counts as silent narrowing of the theorem's conclusion. Kept at H2r.
- *E3 at uniform erosion.* The lemma's display is its hypothesis iterated. No listed level gives it exactly (D1).
- *Object and measure.* Checked for every row:
  - E7's R2 and E10's canonical typicality concern Hilbert-sphere measures and are not read as product Haar.
  - E8 and E11's state classes are product Haar or counting laws.
  - E2 and E4 concern coarse-grained hidden sectors, not `F`.
- *Parameters.* Every accuracy and horizon was read from its source before placement: `ε_min(M_k, n_V)` and the inter-coupling time (E2); `τ_S` (E4); the progressions and cylinders of B-strong (P4a).
- *The competitor.* B's failure for H-A3 laws holds for every stationary non-Haar law and uses no mixing.
- *Countercontrol.* No placement of an axis-T property was obtained by an argument that would apply at G. P3, P4a and P4b are OPEN, and the [PD] traces are sufficiency traces from T2′, which fails at G by K-G's known answer. That is consistent.

**Unfavourable placements.**
- E6's necessity witness is checked in one direction: an equal empirical law forces orbit equals shell. The converse is not used.
- E6's FAILS witness uses only `SM:296`'s conserved `Q_B` and `E`, evaluated on two explicit states.

**Assumption-watch markers.**
- **AW-1 (scope P) [PD, confirmed by independent review; not used by the verdict].** Take `q = 2` and a Bernoulli(`p`) start on both slices, `p ≠ 1/2`.
  - *Case `p < 1/2`.* For a product start, `µ̂_t(χ) = µ̂_0(χ ∘ F^t) = (1 − 2p)^{n_t}`, with `rank[χ ∘ F^t] ≤ n_t ≤ 2 rank[χ ∘ F^t]`; this is nonnegative (single-site values as in A3-READ S2, re-derivable from PY I Proposition 5).
    - T2′ on all cylinders ⇔ Cesàro convergence to 0 of each such coefficient.
    - By the Koopman–von Neumann lemma [O], that holds ⇔ convergence to 0 along a density-one set ⇔ `rank → ∞` along a density-one set for every nontrivial `χ`. That is diffusivity, T4, as Pivato–Yassawi II define it.
    - With PY II Theorem 3: T2′ ⇔ T3 ⇔ T4.
  - *Case `p > 1/2`.* `F` fixes the all-ones state `(𝟙, 𝟙)`, since `A𝟙 = 2d·𝟙 = 0` at `q = 2`. A Bernoulli(`p`) configuration is `(𝟙, 𝟙)` plus a Bernoulli(`1 − p`) configuration, and `F` is linear. So `µ̂_t^{(p)}(χ) = χ(𝟙, 𝟙) µ̂_t^{(1−p)}(χ)`, with a sign independent of `t`, and the case reduces to `1 − p < 1/2`.
  - *Consequence.* For every H-PH(2) start, P4a (T2 ⇒ T2′) and P4b (either reading) need diffusivity of `F` at T, so in substance scope P is NEEDS-HAAR. P3 is the exception: its placed property, independent slices in the limit points, is not shown to be equivalent to T2′.
  - Under §10, the axis-T reintroduction question is answered only by citation. Whether the reviewed composition may count as that citation is put to the owner (§0); no label is changed here.
- **AW-2 (scope E).** Whether H1, uniform erosion or H2 for a partition of the native rule is implied by, or implies, any axis-T or axis-S property of `F`: not determined. `Main:772` (ii) bears on it: the gap belongs to the compression, and the cycle structure of φ does not settle it.
- **AW-3 (scope E; the gravity sector).**
  - E8's entropy input to the Jacobson chain is stated for a posited uniform or invariant state class, prepared as such.
  - The corpus also posits a low-entropy initial condition (RECFORM-2's H-PH; `Sub:407`; book §18.8), which is not in that class.
  - Applying E8 to such a history needs a route from the preparation to the class on the windows concerned. On record there are two:
    - axis T: T2′, open at T and, for product starts, equivalent to diffusivity (AW-1, confirmed by review); or a finite-window form;
    - NC-A noise (§5), at the costs listed there.
  - Which route the gravity sector needs is not determined. This is the one place found where an axis-T property could enter the explanation of how vacuum energy gravitates.
- **AW-4 (scope E).** Ledger (v)'s identification of (v) with a dynamical question in (iv) (`Main:738`) is not consumed by `Main:62`'s statement of (iv) (E1).

**Operational relevance.** The axis-T properties consumed in scope P (T2, T2′) are asymptotic, and for product starts they are diffusivity in substance (AW-1). The property a finite observer can test, approach on stated windows within stated accuracy over a stated duration (T1), is consumed by no row in either scope. The consumers state no T1 parameters, so this report does not substitute one.

## 8. Productivity test (PLAN §11)

The unit is a gem by the fixed test, through two items:
- AW-1 (reviewed) exposes an equivalence no record on `main` names: the Cesàro-type properties that A3's limit identity, B-strong and SF-3 consume are diffusivity itself for the product starts used. This closes the "weaker property" route for those rows.
- The traced finding that scope E consumes no axis-T property.

Classification:
- **NEW:** scope E consumes no axis-T property, with every row traced (E1 to E12); AW-1.
- **ELABORATING:** E2 and E4 (where the mixing hypothesis enters, and what (EM) adds); P3's placement at independent slices; AW-3 and AW-4.
- **CONFIRMING:**
  - E6, where SM itself records the failure of single-orbit sampling for the exact rule; the witness at `q = 2^{16}` uses SM's own conserved family.
  - E5 and F1, as support for the already authorized F6 correction, which names "C2-mixing" as a defect.

## 9. Propagation flags (for owner decision; no text is changed)

- **F1.** The reconstruction's residue conclusion is stated as conditional on "C2-mixing" at sites where no step of its proof uses the condition (E5). This is an over-conditioning, not an overclaim. Theorem 23's statement (`Sub:193`) attaches the mixing hypothesis to the slow-bath form of C2 only. The over-conditioned sites are:
  - the proof's clause "and the C2-mixing condition" (`Sub:195`);
  - `Sub:129`'s last sentence;
  - `Sub:24`, `Sub:367`, `Str:138` and `Methodology:339`;
  - the book mirrors `ch02-substratum.md:88` / FULL `:720` and `ch00-introduction.md:95` / FULL `:320`;
  - the string "reconstruction uniqueness is conditional: C2-mixing, M1, ..." in `papers/oi_lattice_code/architecture_check.py:1086` (flagged only, not edited).
  A separate correction of exactly this defect is already authorized by owner decision, defect F6 ("F6, C2-mixing and Sub:129/135 | AUTHORIZE separate correction preparation and review; no merge yet", quoted at `verification/audits/foundations/a1exit-deletion-20261121/PREREG.md:5643`). F1 is evidence for that correction and adds no new authorization.
- **F2.** `SM:1225` gives as its reason that "The exact modular-linear rule has shells larger than its order". The proof at `SM:296` establishes that reason for prime `q`, `p ∤ L`, only. The conclusion, that single-orbit full-shell sampling fails, holds at the scalar sector's `q = 2^{16}` by the conserved `Q_B` that `SM:296` also records (E6). Only the stated reason is narrower than written.
- **F3.** #914's restatement of RECFORM-2's Q-B and SF-3 and of A3's route to row C as "conditional on diffusivity" (c.7280723092) is correct as a sufficient condition. The properties consumed are T2 and T2′, which are equivalent to diffusivity for the start class used (AW-1, reviewed), so the restatement needs no change for Q-B and SF-3. A3's routing needs only independent slices in the limit points (P3).
- **F4.** BSM-2's label CONDITIONAL-ON-DIFFUSIVITY for product starts (P5) fits only the first-passage reading of its age question.

## 10. Deviations from the plan

- **D1.** E3 is placed at the fast-bath lemma's own uniform-erosion hypothesis, an H-axis property not among the listed levels; no listed level reproduces the lemma's display exactly. The verdict is unaffected (the property is not Haar-level, and its status is POSITED).
- **D2.** Withdrawn in r1: R1 FAILS in E6's own setting (§3), so no setting judgment is needed.
- **D3.** The execution-start search added E11 and E12 and did not add (NR), for the reason stated in §2.
- **D4.** P4 is reported as sub-rows P4a and P4b; no identifier is renumbered or reused. In r1, SF-3's reading goes to the owner under S-6, as the plan provides.
- **D5.** AW-1 is reported as a reviewed paper derivation, outside §10's citation-only rule, and is not used by the verdict. Whether it may count as §10's citation is put to the owner.
- **D6.** K-G is reported NOT-TRIGGERED in both scopes, although R-CITE ran on axis T, because that route established no property to test.
- **D7.** Stage 3's Cesàro statement for NC-A composes O-ACC2 T4 with a standard fact [O]. Along progressions it is not established.
- **D8.** Short sufficiency traces marked [PD] were used in Stage 1 (P3, P4b, E3, E4) as §3 step 3 provides. None proves or refutes T3, T4 or T5.
- **D9.** P3 is placed at an unlisted property, independent slices in every Cesàro limit point, as D1 does for E3. It is not Haar-level.

## 11. What this report does not establish

- It decides nothing new about the native rule's convergence. Diffusivity, convergence in density, Cesàro convergence and convergence to Haar at T remain undecided. The result at G used by K-G is cited from O-ACC2.
- It adopts, weakens or proposes no premise, and it scores no candidate's physical motivation.
- It does not show that OI needs no mixing: scope E's results rest on posited or open mixing hypotheses on axes H and R and on posited state classes.
- It changes no manuscript or record. F1 to F4 are for the owner.
- It is a model-written paper derivation awaiting independent non-author review.

## 12. Invariant → checkpoint, results

| Invariant | Result |
|---|---|
| Hierarchy, rows, parameters, outcomes and rule fixed before argument | Held. Rows E11, E12 added by the search; P4 split into sub-rows (D3, D4); unlisted placements disclosed (D1, D9) |
| P8 and P8⁺ not repeated | Held (G-P8; §4) |
| Use, sufficiency and necessity kept apart | Held. Necessity recorded per row; K-DIR green |
| Objects and measures not conflated | Held (§7) |
| Physical role first | Held (§3) |
| No premise adopted; modifications mapped only | Held (§5) |
| POSITED never counted as HOLDS | Held (§6 rule 4) |
| Controls before verdict | Held (§1) |
| No computation | Held |
| Off-`main` support traced | §13 |
| Size within budget | About eight pages |

## 13. Off-`main` references (§A.42 item 8)

| Reference | Attached to | Classification |
|---|---|---|
| RECFORM-2 PLAN and REPORT at `6796a9c3` (PR #1673) | K-B; rows P4a, P4b | Support off `main`; a gap until #1673 lands. Scope P's label is provisional on it |
| Independent result review of r0 at `047b5bb8` | E6's FAILS witness (checked there); AW-1's confirmation | Provenance: E6's witness is exact algebra written out here from `SM:296` on `main`, and AW-1 is not used by the verdict |
| Separate independent read-only check of Theorem 23 at the base | E5's trace; F1's site list | Provenance: the trace cites `Sub` lines on `main`, and the site list cites lines on `main` |
| A3-READ at `9ee5726e` (PR #1662) | AW-1's single-site values (S2); K-G (S3) | Provenance. AW-1's single-site values are re-derivable from PY I Proposition 5, and AW-1 is not used by the verdict; K-G's known answer is derived above from O-ACC2 on `main` |
| BSM-2 PLAN at `0680073b` (PR #1677) | Row P5; Stage 3 class list, costs and tension | P5's placement reads the plan's own label: support off `main`, a gap until #1677 lands. Stage 3: definitions restated here (provenance); costs quoted as BSM-2 names them (support off `main` for the cost list, a gap until #1677 lands). Scope P's label is provisional on it. The BSM-2 report at `c670a0f7` was not used |
| A5-PHYS PLAN at `952d5ef1` | Stage 3 class list | Definitions restated here: provenance. The report at `c36d498a` was not used |
| P8 at `91165c7b` (PR #1675); P8⁺ at `493bb7f1` | G-P8 | Provenance |
| MIX-PHYS PLAN and EVIDENCE at `07d8bac5`; reviews of `13dcf14d` and `5ad0e9db` | Preregistration; provenance of the revisions | Land with this report |
| #914 comments 7283685716, 7282543616, 7282165377, 7280723092, 7280089613 | Authority; distinctions | Provenance of authority |

Every other source cited is on `main` at the base.
