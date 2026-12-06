# Relating-evolution freedom of Main §3.4 against the existing corpus

**Status.** Paper-only audit under #914; model-written; adopts no premise; changes no manuscript or status; nothing here is established (§A.46 item 1). Revision r2. One independent non-author reviewer reviewed r0 (REVISE: blocking findings B1–B6, nits 1–15) and r1 (REVISE: blocking findings R1–R4, nits 1–4, each with exact replacement wording). That wording is applied here; r2 is not separately re-reviewed. The new derivations D1–D3 are hand derivations, not kernel-checked.

**Authorization.** Owner `amaybaum`, 2026-12-06T05:03Z, recorded at #914 comment 7451973148, quoted verbatim: "Authorize the primary paper-only investigation of whether the existing OI corpus constrains the freedom of relative coherent evolution identified in Main §3.4. Investigate its possible consequences for accessible operations, phase structure and Born exponent selection separately. Do not assume that restricting coherent evolution resolves any of these problems without demonstrating the connection. Keep the approximate and stochastic observer-level linear lifts as the alternate direction, not yet authorized for execution. If the primary investigation identifies a genuinely missing physical principle, state precisely what that principle would need to accomplish, without adopting it. Preserve gravity as an independent research direction. Do not make its progress dependent on QM reconstruction. No new premises, simulations, manuscript changes or additional verification infrastructure. Use minimum-sufficient verification."

**Goal link (§A.47).** #914. Decides whether the corpus constrains the relating evolution of Main §3.4 beyond the visible law, and what this does or does not imply separately for operations, phase structure and exponent selection. It does not fix the outcome expected.

**Sources.** Read at `origin/main` `ccf3e77c34f80879ecad05b2d48c466a1a14f9be`. It differs from `9ca97f03` only by the file JR below. Short names:
- TB = `verification/programmes/oi-qm/track-b/`;
- MIX = `verification/programmes/oi-qm/born/born-mix-1059-20261205/RESULT.md`;
- RW = `verification/programmes/oi-qm/born/bs-nl-1059-20261201/c1/RECONCILE-18-2.md`;
- JR = `verification/audits/physical-realization/joint-gaps-914-20261206/JOINT-REASSESS.md`, on `main` at `ccf3e77c` (merge of #1790), used as frame only.

Kernel modules are under `verification/lean-mathlib/OIBridge/`.

**Evidence tags.**
- [M] manuscript statement on `main`.
- [K] kernel declaration on `main`, at its stated scope; [K-doc] module documentation prose.
- [R] frozen or preserved record on `main`. The Track B records carry kernel modules; their prose is model-written.
- [E] exact finite computation on `main`.
- [P] paper reasoning in this record, checked by hand, not kernel-checked.

***

## 1. The freedom, stated

**Object at one time.**
- A visible slice is a column-stochastic matrix Γ on a finite visible set V. Γ(i,j) is the probability of output i from input j.
- A lift of Γ at one time is a unitary U on the carrier V × A with a fixed anchor a₀ ∈ A such that Γ(i,j) = Σ_a ‖U((i,a),(j,a₀))‖² (`AdmissibleDilationAt`, `DilationChoice.lean:134-136`) [K].
- The fibre-Gram data of U is, for each output i, G⁽ⁱ⁾_{jk}(U) = Σ_a conj(U((i,a),(j,a₀))) U((i,a),(k,a₀)) (`FibreGram`, `TwoSidedGauge.lean:95-97`; `fibreGram_apply`, `:115`) [K]. Its diagonal is Γ (`fibreGram_diag_of_admissible`, `:134`) [K].

**Equivalence quotiented out at one time.**
- The two-sided uniform action is U ↦ L U K. Here L is block-diagonal across visible fibres (`LeftFibreGroup`, `TwoSidedGauge.lean:78`) and K is a unitary preserving each anchored line (`WeakAnchorStabilizer`, `CoherentLiftGauge.lean:114`) [K].
- Two lifts are related by it exactly when their fibre-Gram tuples agree up to one diagonal phase matrix (`twoSided_slice_iff`, `TwoSidedGauge.lean:826`; `GramPhaseEquiv`, `:102`) [K].
- The realizable tuples are exactly the positive semidefinite, rank ≤ |A|, identity-summing tuples with diagonal Γ (`sh1_shape`, `:1136`) [K].
- So the one-time freedom is the off-diagonal fibre-Gram data, modulo anchored phases [M `papers/Main.md:660`; `book/ch19-open-problems.md:275-285`].

**Object across times.**
- A coherent lift of a visible family Γ: ℕ → slices is a family U: ℕ → U(V × A) with each U_t admissible for Γ_t. It carries no cross-time conjunct (`CoherentLift`, `CoherentLiftGauge.lean:124-125`) [K].
- The relating evolution from s to t is U_t U_sᴴ [K-doc `CoherentLiftGauge.lean:67-68`]. It is determined exactly by the lift modulo a constant right unitary (`ct1_relative_iff_constRight`, `CrossTimeInvariants.lean:305`) [K; R TB `act-13-cross-time-invariants/result.md:47-53`].
- Γ_t is the rooted one-time kernel. The finite-horizon multi-time law of S ⇔ D ⇔ Q_fb, and C4, are more data [M `papers/Main.md:560-566`, `:18`], and `CoherentLift` is not required to reproduce them.

**The two-part freedom.**
- (Part 1) The trajectory t ↦ [G(U_t)], in the product over t of the per-time realizable sets modulo phases.
- (Part 2) The relating evolution within a fixed trajectory.
  - A time-dependent move in the strong class fixes every anchored column (`StrongAnchorStabilizer`, `CoherentLiftGauge.lean:101`) [K], hence every Gram block (`pq0c_crossFibreGram_mul_strong`, `ThreadingObservability.lean:322`) [K].
  - Such a move can change the relating evolution (`gl2_strong_gauge_moves_relative_candidate`, `CoherentLiftGauge.lean:537`) [K; M `papers/Main.md:660`; `book/ch19-open-problems.md:293-300`].
- The fibre-Gram data is a coordinate on the space of lifts, not a physical quantity [M `papers/Main.md:660`; `book/ch19-open-problems.md:306-307`].

**Baseline already on record.**
- The coherent-lift notion imposes no cross-time coupling. Its Gram trajectories are exactly the pointwise realizable assignments, and any property that holds of every coherent lift holds of every pointwise realizable trajectory (`tj1_trajectory_set`, `tj1_no_universal_cross_time_constraint`, `GramTrajectorySelection.lean:249`, `:269`) [K; R TB `act-17-gram-trajectory-selection/result.md:117-118`, `:159-164`].
- A bounded search of the verification record found no statement constraining the trajectory across time [R TB `act-17-gram-trajectory-selection/result.md:50-58`]. That search did not cover `papers/` or `book/`; the item audit below does.

***

## 2. Item audit

Two rules apply. An item that constrains only through a choice made after its consequences are seen counts as not constraining. An item that fixes a lift is recorded as fixing it, with physical-versus-gauge status left open [M `book/ch19-open-problems.md:302-306`], and is not scored in §3.

**Derivation D1 [P] (the native realization as a point of the lift space).** Main's realization is a bijection φ on C_V × C_H with a fixed hidden prior μ_H. Its permutation unitary U_φ reproduces the rooted law with a diagonal (mixed) ancilla state [M `papers/Main.md:544-546`, `:286`]. That is the form of Main's Definition (i), with ρ_anc diagonal [M `papers/Main.md:538`]. It is not the anchored form of §1, which uses one anchor basis state.

It becomes an anchored lift after a preparation:
- Take A = C_H × R, with R a copy of C_H, and an anchor a₀.
- Take any unitary P on V × A with P|j,a₀⟩ = Σ_h √μ(h|j) |j,h,h⟩. μ may depend on j, which covers the correlated initial law of `S_imp_D` [M `papers/Main.md:566`].
- Set U_t = (U_φᵗ ⊗ 1_R) P.

Then:
- (i) U_t|j,a₀⟩ = Σ_h √μ(h|j) |φᵗ(j,h)⟩|h⟩. So Σ_a ‖U_t((i,a),(j,a₀))‖² = Σ_h μ(h|j)·1[π_V φᵗ(j,h) = i], the rooted law, and U is a coherent lift of the native visible family.
- (ii) For j ≠ k the supports {φᵗ(j,h)} and {φᵗ(k,h)} are disjoint because φᵗ is injective. So G⁽ⁱ⁾_{jk}(U_t) = 0 for every i and every t; the same holds without R. Every native lift of one family on one carrier therefore has the same fibre-Gram tuple at every time, and by `twoSided_slice_iff` all of them lie in one two-sided class at each time.
- (iii) For every P with the stated anchored columns, U_t U_sᴴ = U_φ^{t−s} ⊗ 1_R. The relating evolution is time-homogeneous, a permutation, and independent of the preparation.
- (iv) For an input-independent prior, the anchored channel Tr_A[U_t(ρ ⊗ |a₀⟩⟨a₀|)U_tᴴ] equals Σ_h μ(h) Tr_H[U_φᵗ(ρ ⊗ |h⟩⟨h|)U_φ⁻ᵗ], which is Main's channel Φ_t [M `papers/Main.md:286`, `:330`]. For an input-dependent prior this identity is not claimed.
- (v) The visible family does not fix φ.
  - Witness: C_V = C_H = {0,1}, φ(x,h) = (h,x), uniform μ, σ the flip of C_H, and φ' = (1×σ)φ(1×σ)⁻¹. Then φ' has the same rooted law (μ is σ-invariant). Since φ(0,0) = (0,0) and φ'(0,0) = (1,1), U_φ ≠ U_φ'.
  - This witness is a fibre-independent hidden relabelling, which Substratum Theorem 24 (i) lists in 𝒢_sub [M `papers/Substratum.md:251-253`].
  - In the anchored form U′ = L U, with L = Π ⊗ σ_R constant in `LeftFibreGroup`. So the relating evolutions differ by the constant-left conjugation of CT4 (`ct4_constant_left_obstruction`, `CrossTimeInvariants.lean:958-965`) [K].
  - Whether realizations of one visible family exist that are not related by 𝒢_sub and have different relating evolutions is not checked here.

This answers the check JR left open (JR §7, third bullet). U_φ fixes a point of the lift space only after a preparation choice, and every such choice gives the same Gram trajectory and the same relating evolution. A search of `papers/`, `book/` and `verification/` found no prior statement of (ii).

**Derivation D2 [P] (trivial ancilla).** At |A| = 1, G⁽ⁱ⁾_{jk} = conj(U(i,j)) U(i,k), so G⁽ⁱ⁾ = x̄_i x_iᵀ with (x_i)_j = U(i,j). The off-diagonal entries vanish for every i exactly when each row of U has at most one nonzero entry, that is, exactly when the unitary U is monomial; Γ is then deterministic. This agrees with `fibreGram_of_deterministic` (`TwoSidedGauge.lean:426`) [K].

**Derivation D3 [P] (one pair not separated by configuration-basis records).**
- *Setup.* Act 12's Hadamard dilations H(1), H(i) of Γ ≡ ¼ at |V| = 4, |A| = 1 have every entry of modulus ½ (`TwoSidedGauge.lean:907-916`) [K]. They lie in different two-sided classes (`hadamard_slices_not_twoSided`, `:907`): the invariant G⁽⁰⁾₁₀G⁽¹⁾₀₁ is 1/16 against i/16 (docstring `:900-903`), equivalently C = 1 against i (`hadamard_cross_ratio`, `:885`) [K]. Their constant lifts are coherent lifts of one constant family with inequivalent Gram trajectories (`hadamard_constant_lifts`, `GramTrajectorySelection.lean:378`) [K].
- *Readout model.* This model is supplied here, not taken from the record: projective configuration-basis readout at chosen times, from basis inputs, with the relating evolution applied between readouts.
- *Argument.* At |A| = 1 the record probabilities are products of squared moduli of entries of U_t and of U_t U_sᴴ. For both lifts every U_t has all squared moduli ¼ and every U_t U_sᴴ is the identity, so their record laws coincide.
- *Scope.* One pair of lifts whose relating evolutions coincide (both 1), under a readout model supplied here, which the record does not contain [R TB `act-14-threading-observability/result.md:137-140`].
- *What it does not show.* At the same configuration the lift H(1), H(i), H(i), … (the witness built in the proof of `tj2a_sp1l_add`, `GramTrajectorySelection.lean:296`) has relating evolution H(i)H(1)ᴴ. Its squared-modulus rows are (1,0,0,0), (0,½,0,½), (0,0,1,0), (0,½,0,½) [P]: H(1) is real symmetric with H(1)² = 1, so H(1)ᴴ = H(1); rows 0 and 2 of H(i) equal those of H(1), giving e₀ and e₂; row 1 of H(i) is ½[(1+i)·row₁ + (1−i)·row₃] of H(1) and row 3 is ½[(1−i)·row₁ + (1+i)·row₃], so rows 1 and 3 of H(i)H(1)ᴴ are ½[(1±i)e₁ + (1∓i)e₃], with squared moduli ½ at positions 1 and 3. Its two-time configuration-basis law differs from the constant lifts' law. So configuration-basis multi-time data are not phase-blind there. D3 shows only that they do not separate every pair of two-sided classes.

| Item | Verdict | Scope | Evidence |
|-|-|-|-|
| (a) Native dynamics φ and U_φ; posit (iii) (bijectivity) | Fixes lifts; does not constrain the freedom across the lift space | Within native lifts (D1): Part 1 is fixed at the fibre-orthogonal point (off-diagonal ≡ 0 at every t). Part 2 is restricted to U_φ^{t−s}, with φ fixed by the visible family at most up to 𝒢_sub, and possibly not even that (D1 (v), unchecked beyond 𝒢_sub). The corpus does not identify native lifts as the physical lifts: the Gram data is a coordinate, and physical versus gauge is left open | M `papers/Main.md:544-546`, `:286`, `:560-566`, `:660`, `:740` (iii); M `book/ch19-open-problems.md:302-306`; M `papers/Substratum.md:251-253`; K `permMatrix_mem_unitaryGroup`, `EquivalenceChain.lean:179`; P D1 |
| (b) Record and read-write interface; C2; C4 readback | Not shown to constrain | C2 is a physical-regime premise on hidden persistence [M `papers/Main.md:76`]. Observer operations preserve nonnegative entries and execute no layer flow [K `obsTheory_nonnegBounded`, `FrozenSourcing.lean:84`; `obs_not_layerFlowExecutable`, `ExecSource.lean:129`]; that constrains operations, not lifts. C4 and the multi-time law [M `papers/Main.md:644`, `:18`] constrain a lift only through a multi-time readout of the lift. Under Q_fb's readout (projective at every step [M `papers/Main.md:564`]), reproducing the multi-time law would bind the moduli of U_{t+1}U_tᴴ (Part 2), and native lifts satisfy it [M `papers/Main.md:566`]. No corpus statement attaches such a readout to coherent lifts [R TB `act-14-threading-observability/result.md:137-140`] | as cited |
| (c) Recurrence (posit (i)) and finiteness | Does not constrain across time | Finiteness enters as the pointwise rank bound ≤ abs(A) [K `sh1_shape`], a per-slice narrowing [R TB `act-17-gram-trajectory-selection/result.md:145-149`]. Recurrence is a property of the visible law [M `papers/Main.md:18`, `:740` (i)]. No universal cross-time constraint follows from coherence [K `tj1_no_universal_cross_time_constraint`]. Stationarity and homogeneity conditions are additional structure [K `tj2c_sp2_add`, `tj2d_sp3_add`, `GramTrajectorySelection.lean:319`, `:353`]. Cross-time laws that propagate from an initial orbit exist as candidates (act 18: `LC3`, `L-PROP`, with intermediate datum `DF2`, `D-MID`); they are recorded as additional structure, not endorsed [R TB `act-18-intermediate-cross-time-structure/result.md:13`, `:248-257`, `:434-444`]. Native lifts are periodic because U_φ has finite order [P]; that is item (a) | as cited |
| (d) Causal cones and locality; posits (vi), (viii)–(xiii) | Does not constrain | Exact cones are a property of spatial OI dynamics [M `papers/Main.md:20`]. Posits (vi) and (viii)–(xiii) restrict the form of φ [M `papers/Main.md:740`]. They bear on which φ realize a family, but they place no condition on the lift carrier V × A, which has no spatial structure in the definition [K `CoherentLiftGauge.lean:124-125`]. Composition and factorization conditions (L5) were studied as candidate additional structure, with verdicts at frozen configurations only [R TB `act-19-orbit-law-rigidity/preregistration.md:573-580`; `act-22-orbit-law-naturality-factorization/result.md:10`] | as cited |
| (e) Posits (iv), (v); W3, W6 | Does not constrain | (iv) selects the hidden measure [M `papers/Main.md:740`, `:60`]. In a lift it fixes the moduli √μ of the preparation column, and so the diagonal Γ, and nothing off-diagonal (D1 (i)) [P]. (v) and W3 are mixing conditions on hidden conditionals and control the record law [R MIX:50-53, :99; R RW:274]. W6 is an identification with an operational ψ; it is not on record as derived and is excluded as an input here [R RW:325-331; R MIX:158-162]. Posit (xiv) enters only the Bell analysis and does not bear [M `papers/Main.md:740`]. The ledger has no items (ii) or (vii) | as cited |
| (f) Operational characterization (OI⁺, layer flow, ExecSource, LiftSource) | Undetermined | Given complete operational data, completions agree up to gauge and one orientation [M `papers/Main.md:596`; K `sameData_unitary_or_transpose`, `JordanClassification.lean:1109`]. That would fix an evolution on the operational side, but bare OI does not supply OI⁺ [M `papers/Main.md:602`], and no formal map from such operational data to the anchored lift space of a visible family is on record. Main keeps the two statuses apart [M `papers/Main.md:660`]. LiftSource's "coherent lift of a permutation" is the operator D·P_g [K `coherentLiftClass`, `LiftSource.lean:143-145`], a different object from `CoherentLift` | as cited |
| (g) Observational equivalence; factoring argument | Undetermined | Structure Def. 9.3 and Substratum §4 compare observers by their coherent channel Φ [M `papers/Structure.md:618-621`; `papers/Substratum.md:249`]. Requiring a lift's anchored channel to equal the observer's Φ_t (input-independent prior) would fix its raw fibre-Gram trajectory at the native value, by D1 (iv), and leave Part 2 free. This uses [K `anchoredChannel_eq_trace`, `ThreadingObservability.lean:221`] with the converse step [P]: the map from cross-fibre Gram blocks to the channel is injective, since 𝔇(ρ)_{ii'} = Tr(ρ Y_{i'i}) for all ρ. No statement on record maps a lift's anchored channel to the observer's Φ_t (§6). Read with the visible carrier alone, the equivalence identifies all lifts [R TB `act-14-threading-observability/result.md:96-104`]. The factoring argument quotients by accessible data [M `papers/Substratum.md:389`; `papers/GR.md:364`] | as cited |
| (h) Ancilla carried across steps | Not shown to constrain | The separation on record concerns single-time lifts iterated as one homogeneous evolution, with configuration-basis readout of the full carrier. Two such lifts sharing every anchored column differ at two steps through their completion columns [M `papers/Main.md:660`; E `verification/lean/fixed_basis_ancilla_probe.py:13-17`, `:131-154`; R TB `act-45-fixed-basis-image/result.md:32-38`]. It binds a time-indexed lift only if homogeneity U_t = U_1ᵗ is required, which Main's definition does not require [M `papers/Main.md:538`]. For non-homogeneous lifts, the Q_fb-readout requirement of item (b) applies with the same standing. A readout of the visible coordinate alone, with a coherent carried ancilla, needs a measurement model the record does not contain [R TB `act-14-threading-observability/result.md:137-140`] | as cited |
| (i) Phase-locking lemma and ancilla-marginal phase-locking | Constrains, conditionally | For fixed generators U(t)=e^{−iĤt} with continuous-time visible data T(t), t ∈ ℝ, the visible law fixes Ĥ, up to energy shift, diagonal phases and antiunitary conjugation, among Hamiltonians that satisfy the hypotheses, and with it the relating evolution and its phases. With a trivial ancilla the hypotheses are n ≥ 3, (G1)–(G3) for both Hamiltonians compared and (G4) for one. With a uniform ancilla the condition is generic Ĥ at the seven certified block structures, and the identifiability is local. A competitor outside these classes is not excluded. It does not apply to ℕ-indexed `CoherentLift` without homogeneity [M `papers/Main.md:656`]. At integer ticks Ĥ is fixed only up to log branches [M `papers/Main.md:276`]. No map from the uniform-ancilla form (ρ_anc = 1/m_a) to the anchored lift space of §1 is on record. Main applies the lemma to Ĥ_eff under its hypotheses [M `papers/Main.md:348`], and GR takes it as a prerequisite [M `papers/GR.md:20`] | M `papers/Main.md:232`, `:254-262`; K `twoBranch_of_triangleGeneric`, `PairIdentification.lean:296`; `twoBranch_of_triangleGeneric_source`, `:320`; ancilla form certified by exact arithmetic (`phaselock_probes.py`) [M `papers/Main.md:256`] |

**Item (i), read in §1's terms [P].** At |A| = 1, for two autonomous lifts whose Hamiltonians both satisfy n ≥ 3 and (G1)–(G3), one of them (G4), and which have equal T(t) for all real t, the reconstructed Ĥ' is D Ĥ Dᴴ + E₀ or −D Ĥ̄ Dᴴ + E₀ (`twoBranch_of_triangleGeneric`, `PairIdentification.lean:296`) [K].
- In the first branch, U'_t = e^{−iE₀t} D U_t Dᴴ. Here D is in `LeftFibreGroup`, and Dᴴ times a scalar phase is in `WeakAnchorStabilizer`. So Part 1 is fixed at every t, and Part 2 is fixed up to conjugation by D and the scalar e^{−iE₀(t−s)}.
- In the second branch, U'_t is conjugate to Ū_t, which complex-conjugates the fibre-Gram data. That branch is not in general in the same two-sided class: the cross invariant G⁽ⁱ⁰⁾_{i₁i₀}G⁽ⁱ¹⁾_{i₀i₁} is preserved by `GramPhaseEquiv` and goes to its conjugate, so the branches differ whenever it is non-real (`gramPhaseEquiv_cross_invariant`, `TwoSidedGauge.lean:870`) [K].
- So under item (i) the freedom reduces to the gauge and the one global orientation.

**Productivity test (§A.31), fixed before the walk.** A finding counts only if it is stronger than restating Main:660 and either constrains something or exposes a hidden assumption.
- **N1, NEW [P].** D1 (i)–(iv): the native realization lands at the fibre-orthogonal point at every time, with relating evolution U_φ^{t−s} independent of the preparation. Exposed assumption: reading U_φ as the relating evolution silently selects Part 1 at that point.
- **CONFIRMING (Substratum Theorem 24).** D1 (v): that reading fixes Part 2 only up to the choice of realization. The witness given is a 𝒢_sub relabelling, which the corpus classifies as gauge [M `papers/Substratum.md:251-253`].
- **N2, ELABORATING [P].** D3 extends the one-time, trivial-ancilla statement of Main:660 (`bridge_traj`, `TrackBQfbBridge.lean:276`; `rooted_eq_iff_slice_eq`, `:180`) to the multi-time configuration-basis laws of one pair of constant lifts, under the readout model of D3.
- **N3, ELABORATING [P].** D2: at |A| = 1, vanishing off-diagonal fibre-Gram data and monomiality coincide. Monomiality is a shared ingredient with the negative results on accessible operations (`exists_nonMonomial_of_layerFlowExecutable`, `ExecSource.lean:52`) [K]. Under the bridge rule this is recorded as a shared ingredient only; no map identifies the two questions.
- **BORDERLINE.** "Coherent lift" names two objects: `CoherentLift` (`CoherentLiftGauge.lean:124`) and `coherentLiftClass` (`LiftSource.lean:143`). Assumption-watch marker: a result about one is not a result about the other without a map.

***

## 3. Consequences A/B/C

Two constraints come out of §2:
- the lift-fixing by native lifts (item (a), D1), which is not scored and is examined only to test whether a transfer would exist if it were adopted;
- the conditional constraint of item (i).

Both are read sceptically. A conditional constraint is not a resolution: item (i)'s conditions (a fixed generator, continuous-time data, genericity) are not supplied by integer-tick OI dynamics [M `papers/Main.md:276`, `:544`, `:656`].

**(A) Accessible operations** (the set of observer-available operations at the interface; G1 in JR §1).

*Native reading: no transfer shown, and that route is closed at this scope.*
- If native lifts fixed the relating evolution, it would be a permutation matrix, a member of `coherentLiftClass` with d ≡ 1 [K `LiftSource.lean:143-145`].
- That class equals the substratum class and executes no layer flow of an involution that moves a configuration (`coherentLiftClass_eq_substratumClass`, `:164`; `coherentLiftClass_not_layerFlowExecutable`, `:187`) [K]. So the reading would add no operation beyond the substratum class.

*Item (i): no transfer shown.*
- A reconstructed Ĥ fixes a continuous relating flow. It does not make that flow available at intermediate times, which is the missing item for operations [K `obs_not_layerFlowExecutable`; M `papers/Main.md:602`].
- Both presuppose a continuous-time extension of integer-tick dynamics: item (i) as visible data T(t) at real t, the layer-flow form as operations executing the flow at real t [K `LayerFlowExecutable`, `LiftAudit.lean:112`]. Data at intermediate times is not availability of operations at those times, and the continuous interpolation of a finite permutation is chosen, not derived [M `papers/Main.md:276`]. This is a shared ingredient, not a map.

*Records.* D3 shows that configuration-basis records do not separate every pair of two-sided classes. They do separate some lifts by their relating evolutions [R TB `act-14-threading-observability/result.md:112-118` (𝒪₂); K `gl2_strong_gauge_moves_relative_candidate`, `ct4_constant_left_obstruction`], under a readout model the record does not contain.

**(B) Phase structure.**

*Item (i): a conditional transfer is on record under autonomy and continuous-time data; none without them.*
- Under item (i)'s conditions, including the hypotheses on both Hamiltonians compared, the relating evolution's phases are fixed up to diagonal phases, an energy origin and one global antiunitary conjugation.
- At |A| = 1 this fixes the fibre-Gram trajectory and its phase invariants up to complex conjugation [P].
- The uniform-ancilla form has no map to the anchored lift space.
- For ℕ-indexed lifts without homogeneity, the lemma does not apply.

*Native reading: no transfer shown.* At the native point every fibre-Gram phase invariant is zero (D1 (ii)) [P]. Adopting native lifts would fix the phase structure to the trivial value, not supply a nontrivial one.

*Records and carriers.*
- Configuration-basis records do not separate the two constant Hadamard lifts (D3).
- Act 14 records the anchored channel as the carrier that sees coherences, and its observational standing is not established [R TB `act-14-threading-observability/result.md:103-113`]. Item (g)'s channel conditional holds only for an input-independent prior.
- Nothing on record maps the fibre-Gram data to W6's operational ψ (no such map in MIX:158-162 or RW:325-331).

**(C) Born exponent.** No transfer shown, from either constraint. The object presupposes the exponent.
- Admissibility and the fibre-Gram diagonal are squared moduli by definition [K `DilationChoice.lean:134-136`; `fibreGram_diag`, `TwoSidedGauge.lean:127-129`].
- The Born dictionary is part of the definition of Q_fb [M `papers/Main.md:568`].
- Item (i) takes T_ij(t) = |⟨i|e^{−iHt}|j⟩|² as its input [M `papers/Main.md:232`], so it presupposes p = 2.
- A constraint stated on fibre-Gram data acts on the off-diagonal part while the diagonal is quadratic by construction [P]. With a readout Σ_a ‖U‖ᵖ, p ≠ 2, the diagonal is not the diagonal of a Gram matrix [P], and the classification of §1 no longer applies.
- Main's permutation unitaries with a diagonal ancilla state give the same table for every p > 0 [M `papers/Main.md:568`]. In the anchored form of D1, the preparation amplitudes √μ enter with exponent p.

***

## 4. Missing principle: requirements

For time-indexed lifts with integer-tick data, no item on record is shown to constrain either part beyond the visible law (§2: (b), (h) not shown; (f), (g) undetermined; (c)–(e) do not constrain). Item (i) constrains both only under conditions that this dynamics does not supply. A principle that constrained them would need to accomplish the following. None is adopted, named as a posit, or given a mathematical form here.

**Object.** Time-indexed anchored lifts of one fixed visible family (`CoherentLift`), with the relating evolution read modulo constant right unitaries (CT1).

**What it must fix.**
1. A coupling of the fibre-Gram trajectory across times. TJ1 excludes anything universal over coherent lifts, so the coupling must enter as additional structure [K `tj1_no_universal_cross_time_constraint`].
2. Within a trajectory, the relating evolution, against two kinds of move:
   - time-dependent strong right moves [K `gl2_strong_gauge_moves_relative_candidate`];
   - constant in-fibre left moves. Against these it must depend on the dilation's rows, not only its anchored columns [K `ct4_constant_left_obstruction`, `CrossTimeInvariants.lean:965`; bounded reading at `:958-962`].
3. If it is to carry empirical content, it must name the readout through which the selected relating evolution is seen. Configuration-basis records do not separate all two-sided classes (D3), and any readout of relating evolutions needs a measurement model not in the record [R TB `act-14-threading-observability/result.md:137-140`].
4. If it refers to the substratum realization, it must fix the realization up to the representative freedoms the corpus classifies as gauge (Substratum Theorem 24), or state why relating evolutions differing by them are distinct.

**What it must not presuppose.**
- Born weights or a chosen exponent. The object already carries p = 2, so it cannot be used to select p (§3 (C)).
- W6.
- A condition chosen to reproduce quantum statistics, such as selecting the lift whose evolution matches a target interference pattern or a quantum Hamiltonian.
- That a gauge fixing is physical, or that it is not [M `book/ch19-open-problems.md:302-306`].
- That the native point is physical because it exists. D1 shows that this reading fixes the phase structure to the trivial value.
- That a continuous generator exists. At integer ticks it is chosen, not derived [M `papers/Main.md:276`].

**Physical property first (§A.29).** It must state, before any representation, which physical property of the substratum and observer the selected relating evolution describes.

**Support on record for candidate directions (§A.29, three levels).**
- *Autonomy with continuous-time data (item (i)).*
  - Mathematical: proved for the trivial ancilla [K `twoBranch_of_triangleGeneric`]; locally certified for the ancilla form [M `papers/Main.md:254-256`].
  - Physical: the fixed bijection gives a fixed generator only at integer ticks [M `papers/Main.md:544`, `:656`]. The interpolation and its log branch are chosen [M `papers/Main.md:276`].
  - Empirical: none.
- *Multi-time readout requirement (items (b), (h)): a lift reproduces the finite-horizon multi-time law under Q_fb's readout.*
  - Mathematical: well-defined once the readout is fixed [P]. It binds only moduli of relating evolutions, so it cannot fix their phases [P]. Native lifts satisfy it [M `papers/Main.md:566`], which concerns U_φ with a diagonal initial law; for D1's anchored lift [P]: the full-carrier readout at t = 0 collapses P|j,a₀⟩ to |j,h,h⟩ with probability μ(h|j), after which U_φ ⊗ 1 acts deterministically.
  - Physical: the readout is the corpus's own for Q_fb [M `papers/Main.md:564`], but no record attaches it to coherent lifts [R TB `act-14-threading-observability/result.md:137-140`].
  - Empirical: reproducing the observed multi-time law is consistency with data, not a confirmed distinctive prediction.
- *Native realization as the selector (item (a)).*
  - Mathematical: consistent and explicit (D1) [P].
  - Physical: motivated by the premise that (S, φ) is the underlying object [M `papers/Substratum.md:389`], and by OI's own (H_H, ρ_H, U_φ) being a unitary realization [M `papers/Structure.md:616`]. Against this, Main states that the Gram data is a coordinate, not a physical quantity [M `papers/Main.md:660`]. It fixes neither the preparation nor φ beyond 𝒢_sub.
  - Empirical: none.
- *Coherent-channel matching (item (g)).*
  - Mathematical: fixes Part 1 at the native value for an input-independent prior [K with P].
  - Physical: the corpus compares observers by coherent channels [M `papers/Substratum.md:249`], but no map from a lift's anchored channel to Φ_t is on record. Act 14 records the presupposition and does not establish it [R TB `act-14-threading-observability/result.md:103-113`].
  - Empirical: none.
- *Cross-time laws and orbit-law conditions (act 18 `LC3`; L0–L5; SP1–SP5).*
  - Mathematical: studied at frozen configurations. `LC3` propagates uniquely from an initial orbit at its configuration [R TB `act-18-intermediate-cross-time-structure/result.md:434-444`]. SP1–SP5 are additional structure and do not select at the Hadamard configuration [K `tj2a_sp1l_nosel`].
  - Physical: L5 has a stated composition motivation [R TB `act-19-orbit-law-rigidity/preregistration.md:573-580`]; none is endorsed.
  - Empirical: none.

***

## 5. Verdict (generated from §2 and §3)

- **Items.** (a) fixes lifts but does not constrain the freedom. (b) and (h) are not shown to constrain. (c), (d) and (e) do not constrain. (f) and (g) are undetermined. (i) constrains conditionally.
- **Parts 1 and 2.** They remain open in the corpus for time-indexed lifts beyond the visible law. Under a fixed generator with continuous-time data and genericity, Main's phase-locking results fix the relating evolution up to gauge (item (i)). Integer-tick OI dynamics does not by itself supply that condition. The native lift-fixing holds only within native lifts and fixes φ at most up to 𝒢_sub.
- **(A) Accessible operations.** No transfer shown from either constraint. The native reading adds no operation beyond the substratum class. Item (i) fixes a flow without making it available at intermediate times.
- **(B) Phase structure.** A conditional transfer is on record under autonomy, continuous-time data and the genericity hypotheses on every competitor compared (item (i)); there is none without them. The native reading fixes the fibre-Gram phase invariants to zero. Configuration-basis records do not separate the two constant Hadamard lifts (D3).
- **(C) Born exponent.** No transfer shown. The object, and item (i)'s input, presuppose p = 2.
- **Overall.** No item on record resolves (A), (B) or (C) without a condition the corpus does not supply for integer-tick lifts: item (i)'s autonomy, continuous-time data and genericity, or a readout attached to lifts.
- **Gravity.** This audit does not bear on #873.

***

## 6. Limits

- D1–D3, the converse step in (g), the reading of item (i) in §1's terms, and the readings in §3 are [P]. They are checked by hand, not kernel-checked. D3 concerns one pair at one configuration.
- No map from a lift's anchored channel to the observer's Φ_t (Structure Def. 9.3; Substratum §4) is on record. Its absence was established only by the searches named in §2.
- Readout of the visible coordinate alone, with a coherent carried ancilla at |A| ≥ 2, is not analysed.
- Whether realizations of one visible family exist that are not related by 𝒢_sub and differ in relating evolution is not checked.
- Track B acts 19–42 were read at headline level, except act 18 at the cited lines. Act 17's search was relied on for the verification record.
- Not traced: the `book/` mirrors of Main:232, :254 and :660 (`book/ch01-observation.md:187`, `FULL.md`); Substratum Theorem 24 beyond (i).
- On B1, the review cites Main:658 for the all-real-time scope. The scope remark is at Main:656 ("Remark (scope: integer ticks and continuous time)"); Main:658 is the summary paragraph that follows it. Main:656 is cited here.
- Every [R] record is model-written prose over its kernel content and establishes nothing beyond its kernel statements (§A.46).

***

## 7. §A.42 item 8 trace

| Reference | Claim it is attached to | Classification |
|-|-|-|
| `papers/Main.md`, `papers/Methodology.md`, `papers/Structure.md`, `papers/Substratum.md`, `papers/GR.md`, `book/ch19-open-problems.md` at `ccf3e77c` | §1–§5 | support on `main` |
| Kernel declarations cited [K] under `verification/lean-mathlib/OIBridge/` | §1–§4 | support on `main` |
| TB act records 13, 14, 17, 18, 19, 22, 45; MIX; RW; `verification/lean/fixed_basis_ancilla_probe.py`; `papers/oi_lattice_code/foundations/phaselock_probes.py` as cited by Main:256 | §1–§4 | support on `main`, at their own standing |
| JR, on `main` at `ccf3e77c` | frame, and the open check answered in D1 | support on `main`, used as frame; no claim rests on it |
| #914 comment 7451973148 | Authorization | provenance; quoted with author and time |
| #873 | §5, last line | provenance |

No claim in this record rests on content off `main`.
