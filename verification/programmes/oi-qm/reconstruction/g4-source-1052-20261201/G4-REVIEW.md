# G4-REVIEW: independent review of G4-AUDIT.md and G4-PLAN.md (G4-SOURCE, #1052), draft 0

**Reviewer.** Independent; wrote none of the reviewed files. Read-only: no commit, push or GitHub write. GitHub reads were GET calls only. The only computations were hand checks.
**Inputs.**
- `G4-AUDIT.md` (250 lines) and `G4-PLAN.md` (222 lines).
- `main` at `2bfc567198786d1b881d2963946e176d51e5a86f`, AGENTS.md read from `main`.
- PR #1702 head `da07b60d` (gauge corrections F1–F6, open).
- #1052 body and comments 6588449082 and 7311652634; #914 body (row 8).

**Authority.** #1052 c.7311652634 (`amaybaum`, 2026-12-01T12:47:31Z) is quoted correctly, and the plan adds nothing beyond planning.

## Verdict: REJECT (revise; text-only, and a delta review is enough)

- **W2's core lemma is correct.** An i·(real antisymmetric) Hermitian matrix has a spectrum symmetric about 0. That kills (G2) for n ≥ 3, and the symmetry survives the reduction to Ĥ_eff under any real prior.
- **Its (G4) half is wrong at n = 3.** It holds only for n ≥ 4 (finding 1).
- **Its scope is overstated.** A real Hermitian generator exists only for even permutations. Main:276 fixes no branch, so W2 is a statement about one family of choices, not about OI's Ĥ (finding 2).
- **The corpus has a derived continuous path that is non-real by construction.** The audit does not say so (finding 3).
- **F2 is not open.** For n = 3 it is refuted by hand under the principal branch (finding 4).

The plan's structure is sound, and Q3 and Q5 are the substantive mathematics. The decisive question's outcome definitions, the D-OBS wording and K4 must be corrected before execution.

## W2: does it hold, and on which objects?

### Q-a. Does a real continuous generator exist for the relevant permutations at all? (the eigenvalue −1)

- **Existence.**
  - A Hermitian Ĥ with `e^{−iĤ} = U_φ` and `KĤK = −Ĥ` is the same as `Ĥ = iA` with A real antisymmetric and `e^{A} = U_φ`.
  - This exists iff `U_φ ∈ exp(so(N)) = SO(N)`, that is, iff φ is an even permutation: an even number of even-length cycles.
  - This agrees with the audit's Culver condition. That condition concerns general real logarithms, which can also be non-normal. The plan's B-REAL must say "real **antisymmetric** logarithm"; nit N-1.
- **Why odd permutations admit none.**
  - The −1 eigenspace W of `U_φ` has dimension equal to the number of even cycles. It is invariant under K and under Ĥ.
  - On W the eigenvalues of Ĥ are `π(2k+1)`, never 0. So `KĤK = −Ĥ` would pair them without fixed points, forcing dim W to be even.
  - For an odd permutation, therefore, **every** Hermitian generator is non-real, and W2 does not apply.
  - Toy case: one site, q = 2, `F ≡ 0`. Then `φ(u, v) = (v, u)` has one 2-cycle and is odd.
- **The principal branch.** It equals B-REAL exactly when φ has **no** even-length cycles. With even cycles, the principal branch assigns +π to every −1 eigenvalue and is non-real. B-REAL must instead split those eigenvalues into ±π pairs, which is itself a choice.
- **Which permutations are relevant.** Whether the substratum bijections on a finite representative are even or odd depends on the rule and the size. Nothing on `main` decides it.
- **Answer.** A real generator exists only for even permutations. Even then it is canonical (the principal branch) only when there are no even-length cycles.

### What Main:276 actually fixes

- **The discrete dynamics.** The group `{U_φ^k}`.
- **One derived object.** The kernel path `driveQ` (`driveQ_isContinuousPath`): a strongly continuous path of *-automorphisms from the identity to `U_φ`'s Heisenberg action, with "no one-parameter-group law" and "no generator".
- **What it leaves open.** Any one-parameter interpolation, "any branch of log U_φ", is "additional structure, chosen rather than derived". Continuous-time statements are "conditional on that choice".

It fixes neither a branch, nor a generator, nor realness. A real discrete update therefore does not require a real interpolation, and nothing in Main:276 privileges B-REAL. W2 is a theorem about the B-REAL family, and about the principal branch when φ has no even cycles. It is not a theorem about "OI's Ĥ".

### Q-b. Does the symmetry survive the reduction to Ĥ_eff?

**Yes, for every real hidden prior.** Main:348 defines `Ĥ_eff = H_V + Tr_H[V_int(1 ⊗ ρ_H)]`. Up to a scalar shift this equals `Σ_h ρ_h Ĥ_{hh}` for diagonal `ρ_H`, the classical priors of Main:330.

I checked by hand that for any real symmetric `ρ_H`, `Tr_H[(1 ⊗ ρ_H)(iA)]` is i·(real antisymmetric). The `(a, b)` entry is `iΣ_{jk} ρ_{kj} A_{(a,j),(b,k)}`, and transposing it with `ρ` symmetric and `A` antisymmetric gives its negative.

This makes the result robust in four ways:
- **The split.** `H_V + Tr_H[V_int ρ_H]` is the same for every split, up to a shift, and (G2) and (G4) are shift-invariant. Under B-REAL the shift is also 0, because `Tr(ρ_H H_H) = iΣρ_jj A_jj = 0`.
- **The conditioned Hamiltonians.** Each bath-conditioned Hamiltonian `H_V + ⟨h|V_int|h⟩` (Main:348 (i)) is also i·real antisymmetric.
- **The partition mechanism.** `K = K_V ⊗ K_H` preserves the factorization. Main:264's partition mechanism addresses unitary symmetries. PR #1702 rewrites those sentences and keeps (G1) as a hypothesis for factorization-preserving symmetries, but does not address an antiunitary anti-symmetry.
- **What does break it.** A non-real `ρ_H` (not an OI hidden prior) or a non-real branch.

**An additional route (reviewer's sketch, not in W2).** Every member of the (xiii) class is reversible, `RφR = φ⁻¹` with `R(u, v) = (v, u)`, so `U_R U_φ U_R = U_φ⁻¹`.
- Any branch with `log(U⁻¹) = −log U` satisfies `U_R Ĥ U_R = −Ĥ`. The principal branch does, off the −1 eigenspace.
- That is a **unitary** anti-symmetry of Ĥ, so the spectrum is symmetric whether or not the branch is real.
- `R` acts site by site, so it factorizes as `R_V ⊗ R_H`. For an `R_H`-invariant prior (uniform is), `R_V Ĥ_eff R_V = −Ĥ_eff`.

If this survives review, the obstruction reaches beyond B-REAL to the principal branch for every reversible rule, except at the −1 eigenvalue. That would substantially weaken W3's "non-real branch" escape. Add it to Q1 or Q2(a) as a separate obligation; finding 5.

### Q-c. Does (G4) fail independently of (G2), including at three levels?

- **Three levels: no.** With (G1), a symmetric spectrum of three levels is `{−a, 0, a}`. The kernel's (G4) (`TriangleGeneric`, PairIdentification:68) requires three pairwise distinct unordered pairs, and a 3-level system has exactly three: `{−a,0}`, `{0,a}`, `{−a,a}`.
  - I enumerated every relation `(E_b−E_a) + (E_d−E_c) = E_f−E_e` among them: `a + a = 2a`, `2a − a = a` in each orientation.
  - Each satisfies the kernel's conclusion `(b=c ∧ e=a ∧ f=d) ∨ (d=a ∧ e=c ∧ f=b)`. For example, `(2→1)`, `(0→2)`, `(0→1)` matches the second disjunct.
  - So **(G4) holds** for `{−a, 0, a}`. W2's witness `ω_{a,−b} + ω_{a,b} = ω_{a,−a}` needs `b ≠ 0`; with `b = 0` the first two pairs coincide.
- **Four or more levels: yes, independently of (G2).** For n ≥ 4, a symmetric spectrum satisfying (G1) contains two pairs `±a`, `±b` with `a ≠ ±b`, both nonzero. The pairs `{−b,a}`, `{b,a}` and `{−a,a}` are distinct; their directed gaps `(−b→a) + (b→a) = (−a→a)` sum to `2a`; and neither disjunct holds, since `a ≠ b` and `a ≠ −b`. So (G4) fails, by its own witness and not through (G2).
- **The lemma is still blocked at n = 3.** It needs (G2) for **both** Hamiltonians, and the real one fails it. So the decisive obstruction is (G2) on the real Hamiltonian at every n ≥ 3, with (G4) added at n ≥ 4.
- **The same correction applies to W4.** The open-chain spectrum `2cos(πk/(n+1))` is symmetric, so its (G4) failure also needs n ≥ 4.

### Q-d. Does any escape route have independent physical justification, or is it only a convention?

- **A non-real branch.** Convention. Main:276 calls the interpolation "chosen rather than derived". The branch ambiguity is part of the phase-retrieval gauge. And T(t) at non-integer t depends on the branch (C3 shows (G2) restored by a 2π shift).
- **Odd permutations.** Here non-reality is forced, but how the −1 eigenvalues are assigned (`π(2k+1)`) is still a convention. The rest of the spectrum may remain symmetric under the reversal argument above.
- **The kernel's own path.** It is non-real (finding 3), but only through a sign the definition chooses. The conjugate path is equally valid and gives identical T(t).
- **A complex structure J (#1217).** No independent justification on record:
  - COMPLEX-CARRIER-1 makes J_F available off the null modes, conditional on LIN and LIFT, and absent at the null modes at `α = 1/d`;
  - COMPLEX-PHYS records energy-based selection as SEL-NONE at OI's lift, with selection only at Λ-C modulo FP-2 or SF, "not supplied by OI's present access";
  - J also lives on the field-level real lift. No map on record carries it to the configuration-space objects O1 and O2.
- **A non-real reconstructed H′ (O3).** It does not help: (G2) is required of both Hamiltonians.
- **Answer.** No escape route has independent physical justification on `main`. Each is a convention or a conditional candidate. This matches the audit's W3 framing, sharpened by finding 5.

### Bottom line on W2

- **Holds.** For B-REAL objects (φ even), for O1, O1-dil and O2 under every real prior, and for every n ≥ 3 for (G2). This includes the principal branch whenever φ has no even-length cycles. `−Ĥ* = Ĥ` holds there.
- **Holds only from n ≥ 4.** For (G4).
- **Does not hold.** For odd permutations (no real Hermitian generator), for non-real branches, or for the kernel's `driveQ` path.
- **What it is.** A sharpened form of Main:276's conditionality: the natural real choices violate the lemma's hypotheses. It is not a theorem that OI's continuous-time data fail them.

## Findings

### 1. MAJOR: W2's (G4) claim is false at n = 3 (audit W2, W4; plan Q1, D-OBS, K4)
- **Evidence.** Q-c above.
- **Fix.** Restate W2, Q1(a), D-OBS and K4 as: (G2) fails for n ≥ 3; (G4) fails for n ≥ 4, by the explicit non-triangle relation; at n = 3, (G4) holds.
- **Control.** Add to C3 a (G4) check that `{−2π/3, 0, 2π/3}` satisfies (G4). As written, C3 tests (G2) only.

### 2. MAJOR: W2's scope is overstated, and Main:276 fixes no real branch (audit W2 "decisive", F2, F3; plan Q1, D-OBS)
- **What is missing.** The audit treats B-REAL as "the" real interpolation. It does not state that:
  - B-REAL exists only for even φ;
  - B-REAL coincides with the canonical principal branch only when φ has no even-length cycles;
  - Main:276 fixes no branch or realness.
- **Consequence.** D-OBS's report sentence ("(G2) and (G4) fail for O1, O1-dil and O2") must carry "for even φ, under B-REAL" and "(G4) for n ≥ 4". Criterion 3's "OI supplies no selecting principle" is then Main:276's own statement, sharpened.
- **Eigenvalue −1.** The odd-permutation and even-cycle cases are listed in W3, but as a convention "at that eigenvalue". For odd φ a real Hermitian generator is impossible, not merely conventional. State the parity theorem (Q-a) in Q1 and add a control:
  - a single 4-cycle, n = 4, m = 1;
  - principal levels `{−π/2, 0, π/2, π}`: not symmetric, yet equally spaced, so (G2) still fails, for a different reason;
  - Q1's argument must not claim symmetry there.

### 3. MAJOR: a corpus object that is non-real by construction is missed (audit §3 O1; plan §1)
- **The construction.** The kernel path cited at Main:276 is `driveQ = layerQ ∘ swapQ`. Its gates are `unit g t = 1 + (e^{iπt} − 1)·proj g` with `proj g = (1 − g)/2` (SecondOrderCircuit.lean:352–357).
  - Each gate is `e^{iπtP}` with a **real symmetric** generator `−πP`. That generator commutes with K rather than anticommuting, so the path is non-real for non-integer t.
  - Each layer is a one-parameter group whose generator `−πΣP_i` has spectrum in `πℤ`: highly degenerate, so (G1) fails.
- **Why it matters.** This is OI's only derived interpolation. It is outside O1 (it has no group law), and W2 does not apply to it. Its non-reality comes from the sign in the definition of `unit`; the conjugate path gives identical T(t).
- **Fix.** Record it in audit §3 as a fifth object with this status. Have Q1 state that W2 does not cover it, and use it in C4 as the corpus's own non-real fixture.

### 4. MAJOR: F2 is a hand-checkable refutation, not an open question (audit F2; plan Q1(b), §5 consumer map)
- **The example.** Take a single cycle of odd length N = n·m, for example N = 9 with n = m = 3, and the uniform prior. There are no even cycles, so the principal branch is B-REAL.
  - `Ĥ_eff` is then i·(real antisymmetric) 3×3, with spectrum `{0, ±a}`.
  - That spectrum is equally spaced and fails (G2), or fails (G1) if a = 0.
  - More generally: for n = 3 and any φ without even cycles, under the principal branch and a real prior, the same holds.
- **What it refutes.** Main:264's supporting sentence, "Ĥ_eff has real eigenvalues that are not equally spaced, and retains non-degenerate gaps", is false as stated for the canonical branch. Its conclusion ("does not force such failure") could survive only through a branch choice, which makes (G2) a convention (W1).
- **Process.** Under the Code Review Rules, a valid counterexample requires correction or withdrawal without delay. The plan should report this to the owner now, as a correction candidate composed with PR #1702, not hold it behind P1. This unit makes no edit; correction is a separate authorization.
- **F3 ("not aware of a structural feature") follows.** The real structure of the classical dynamics, and plausibly time reversal (finding 5), is such a feature for the natural branches.

### 5. MEDIUM: a second route to the symmetry, through time reversal, is not considered (plan Q1, Q2(a))
- See Q-b. Reversibility (`RφR = φ⁻¹`, `R` factorizing site by site) gives a unitary anti-symmetry for the principal branch off the −1 eigenspace, whether or not the branch is real. It descends to Ĥ_eff for `R_H`-invariant priors.
- This is my sketch and needs the same scrutiny as W2. Add it as Q1(c), and test in Q2(a) whether non-real branches escape it.

### 6. MEDIUM: coordination with #914 row 8 is missing (plan §8)
- **Row 8.** #914 row 8 is "Phase source from the stated access", status I, `permTheory_phase_ceiling`.
- **Overlap.** Q2's routes (a)–(c) are phase-source questions. Add a boundary: G4-SOURCE records what each route costs for (G1)–(G4), and does not decide phase sourcing (#914 row 8) or J's sourcing (#1217).
- **Related records.** The audit correctly cites `permTheory_phase_ceiling` and SL9 as related real-structure results that do not state W2.
- **What is correct.** The statement that #914's matrix has no row for the phase-locking lemma is correct (body searched).

### 7. MEDIUM: the gauge edit is cited on the wrong PR (audit §0, F5; plan §5, §8)
- F4 is now applied on PR #1702 (`fix/gauge-corrections-1694-20261201`, head `da07b60d`, open), not on #1695.
- I checked its diff of Main.md. It rewrites the factorization-preserving-symmetry sentences of Main:264, and keeps "(G1) remains a hypothesis of the lemma" for the degeneracies those symmetries protect. It leaves the single-cycle parenthetical (F2) unchanged.
- Cite #1702 and its head, and note that the F2 correction composes with that text.
- EMERGENT-LIN coordination holds: definitions only, Q6(c) gated on its record, and no linearity verdict.

### 8. LOW: controls (plan §4)
- **C2.** The homometric pair `{0,1,4,10,12,17}` / `{0,1,8,11,13,17}` must fail (G4) for **both** spectra. If either satisfied it, `congruent_of_triangleGeneric` (distinct gaps on the source, (G4) on the target) would make them congruent, contrary to Main:238. "(G4) not rejected for one" is too weak; require both.
- **C1.** Name the explicit matrix, so that (G1)–(G4) can be hand-checked as true for it. Otherwise the fixture is not fixed in advance.
- **C3.** Checked by hand. B-REAL gives `{−2π/3, 0, 2π/3}`, where (G2) fails. The 2π-shifted branch gives `{−2π/3, 0, 8π/3}`, with gaps 2π/3, 8π/3 and 10π/3: (G2) holds, and the one relation, 2 + 8 = 10, is a triangle, so (G4) holds. The control can fail and is correct. Add the (G4) clause of finding 1, and the 4-cycle control of finding 2.
- **C4 to C6** can fail. Use C4 with the kernel's path (finding 3).

### 9. LOW: computations are mis-sized (plan §7)
- **K1** enumerates 720 and 40,320 permutations to test the symmetry under B-REAL. Under B-REAL that is a three-line lemma, so K1 can only confirm it. And B-REAL exists only for the even half (360 and 20,160), with a ±π pairing choice where there are even cycles.
  - Repurpose K1 to the **principal branch on all permutations**, odd ones included. Whether (G2) and (G4) hold there for O2 is open and informative, and the case bears on finding 5. Or drop K1.
- **K2.** "About 6.6 × 10⁵" is roughly C(40, 5) = 658,008. Including r ≤ 4 and spectra with or without a 0 level gives about 7.6 × 10⁵ to 1.5 × 10⁶ sets: still minutes. Equal gap multisets are necessary, not sufficient, for equal T, so K2 yields candidates only. State that.
- **K3.** The (G1) and (G2) failures are already proved in closed form (W4). K3 adds only cyclotomic (G4) coincidences. It is fine and small.
- **K4 (Lean).** #1052's governance authorizes no Lean execution. Listing it for separate approval is correct. Its statement must use (G2) for n ≥ 3, not (G4) (finding 1).

### 10. NIT: audit details and outcome criteria
- **N-1.** B-REAL must say "real antisymmetric logarithm" (plan §1).
- **Inventory spot checks.** I checked:
  - Main:232, :238, :262, :264, :276, :348;
  - `TriangleGeneric` (PairIdentification:68), `congruent_of_triangleGeneric` (m ≥ 2), `twoBranch_*` (m ≥ 3), `twoBranch_of_BGSignedClassification`, and "not a consequence of anything here";
  - GR:589 "hold for all but a measure-zero set" (F1 is correct);
  - LEDGER.json "posited genericity, not derived";
  - AppB:425 and FULL:6104 (Lemma B.7.5);
  - #1052's three test-case and acceptance items.

  All are accurate.
- **Hamiltonian objects.** O1–O3 and L_obs are correct apart from finding 3.
- **Main:256.** It records that "a real Hadamard V degenerates" the projector-constraint genericity of the dilated reconstruction. Real-structured Ĥ has eigenvectors in conjugate pairs. Add an assumption-watch marker: W2's structure may also bear on Main:256–262's generic-V hypothesis.
- **Criterion 2.** Q3's (G4-R) lives on a class disjoint from (G4)'s, as Q3 itself notes. It does not satisfy #1052 criterion 2 ("strictly weaker than (G4)") unless that relation is proved. Say "adapted", as the plan does, and let D-WEAK not claim criterion 2 as written.
- **Writer and concurrency.** The finding is correct: no writer is recorded, the block reads "not authorized", and no conflicting PR exists. That the authorization names no writer is rightly put to the owner.

## Questions, rules and proportionality
- **Outcome spaces.** Q1–Q6 each admit positive, negative and open or inconclusive outcomes. The decision rules are fixed in advance and mapped to #1052's three criteria.
- **Favourable outcomes.** They need a second route.
- **Q1's positive outcome.** It must pass C3 and C4. With findings 1–2 it becomes a short, nearly settled lemma; with findings 3–5 a scoping exercise.
- **Proportionality.** The real mathematics is Q3 (reconstruction on the real class) and Q5 (the coefficient route, the owner's candidate). The plan is proportionate if P1 shrinks to a note and K1 is repurposed or dropped. Six controls and one result review suit a paper unit.

## Required for acceptance
- Findings 1–7.
- Finding 4's counterexample routed to the owner now.
- Findings 8–10 are nits. A delta review is enough.

## Re-review (delta): G4-AUDIT.md and G4-PLAN.md, draft 1

**Scope.** This delta review covers findings 1–10 only, against audit §8 and plan §11. The same limits apply: read-only, hand checks only.

### Verdict: ACCEPT WITH NITS

All ten findings are resolved in substance. One overreach remains in W2b's consequence sentence, and it originates in my own sketch (D-1). Everything else is a nit.

### The four checks requested

**W7, the 9-cycle counterexample (hand-checked): correct.**
- **Eigenvectors.** `U: s_k ↦ s_{k+1}` has Fourier eigenvectors `f_j(k) = e^{2πijk/9}/3` with eigenvalue `e^{−2πij/9}`. So `e^{−iĤ} = U` gives principal levels `θ_j = 2πj/9`, `j = −4, …, 4`. There are no even cycles, so the principal branch is B-REAL.
- **The generator.**
  - `Ĥ_{kl} = g(k−l)` with `g(d) = (1/9)Σ_j θ_j e^{2πijd/9}`.
  - Pairing `j` with `−j` gives `g(d) = i·(4π/81)Σ_{j=1}^{4} j sin(2πjd/9) = i c_d`, with `c_d` real and odd, and `c₀ = 0`.
- **The effective generator.**
  - With `k = a + 3h`, the uniform prior and the diagonal hidden blocks (Main:348's definition, up to a shift), `Ĥ_eff(a, b) = (1/3)Σ_h g(a − b) = g(a − b)`.
  - So `Ĥ_eff = iA′`, with `A′₀₁ = A′₁₂ = −c₁` and `A′₀₂ = −c₂`.
- **The spectrum.**
  - A 3×3 real antisymmetric matrix has eigenvalues `0, ±i‖(x, y, z)‖`, so `Ĥ_eff` has `{0, ±√(2c₁² + c₂²)}`.
  - `c₁ ∝ sin 40° + 2 sin 80° + 3 sin 120° + 4 sin 160° > 0`, so `λ > 0`.
  - Hence (G1) holds and (G2) fails, since `ω_{λ,0} = ω_{0,−λ}`.
- **Reading.** The example reads "single-cycle hidden dynamics" as the whole map being one cycle. Under other readings, W2's generalization (any φ without even cycles, n = 3, real prior) covers it.

**W2b's factorization condition: correct, but the descent to O2 overreaches (D-1).**
- **Correct.**
  - `R(a, b) = (b, a)` swaps a site's two slices. It factorizes as `R_V ⊗ R_H` iff both slices of every site lie in one sector.
  - `RφR = φ⁻¹` checks: `RφR(a, b) = (F(a) − b, a) = φ⁻¹(a, b)`.
- **D-1 (low–medium).** Under B-PRIN with a non-empty −1 eigenspace `W` (any even cycle), `Ĥ = Ĥ_s + πP_W`. Here `U_R Ĥ_s U_R = −Ĥ_s`, but `P_W` **commutes** with `U_R`. The trace-out mixes the two terms, so:
  - `R_V Ĥ_eff R_V = −(Ĥ_s)_eff + π(P_W)_eff ≠ −Ĥ_eff`, because `(P_W)_eff ≥ 0` and is nonzero;
  - for O2, W2b therefore yields nothing for odd φ, or for any φ with even cycles;
  - with no even cycles, B-PRIN = B-REAL, and W2 already covers O2 under any real prior, which is wider than W2b's `R_H`-invariant priors;
  - W2b's genuine extra reach is O1's spectrum off `W`, and non-real branches that pair conjugate eigenvalues through `U_R` rather than K. For non-degenerate eigenvalues the two pairings coincide.
- **Fix.** The audit's sentence "the obstruction reaches the principal branch for every reversible rule, odd φ included, except at the −1 eigenvalue and for partitions that split a site's slices" should restrict the O2 claim to φ without even cycles, or leave it to Q1(c). The plan's Q1(c) already asks the descent question, and K1 will test it.
- **The gap was mine.** My draft-0 sketch had the same gap: "descends to Ĥ_eff" without the −1 block.

**C1's matrix: valid, checked by hand.** `H = [[0, 1, 2i], [1, 1, 3], [−2i, 3, 5]]` is Hermitian.
- **Characteristic polynomial.** Trace 6, principal minors summing to `−1 − 4 − 4 = −9`, determinant `−9`. So `p(x) = x³ − 6x² − 9x + 9`.
- **(G1).** `p(−2) = −5`, `p(−1) = 11`, `p(0) = 9`, `p(1) = −5`, `p(7) = −5`, `p(8) = 65`: three distinct real roots. None is rational (±1, ±3, ±9 all fail), so `p` is irreducible.
- **(G2).** At n = 3, (G2) fails only if one level is the mean of the other two, which forces it to equal `6/3 = 2`. But `p(2) = −25`, so (G2) holds.
- **(G3).** Take the null vector `r₂ × r₃ = (x² − 6x − 4, (x − 5) − 6i, 3 + 2i − 2ix)`.
  - Its second component has imaginary part −6 and its third has real part 3, so neither vanishes.
  - The first vanishes only at `x = 3 ± √13`. There `p = −5x + 9 ≠ 0`, so those are not levels.
  - So (G3) holds.
- **(G4) at n = 3 is automatic under (G1).** For levels `u = E₂ − E₁`, `v = E₃ − E₂`, `w = u + v`, every relation `±x ± y = ±z` among the three pairs is either the triangle or forces a zero gap. So C1's (G4) check, C3's "(G4) holds at n = 3" clause and W2's n = 3 statement are all instances of this general fact. That is correct, but note it (N-1).

**K1, repurposed: correct target, optimistic cost (N-2).**
- **Target.** B-PRIN on all 720 and 40,320 permutations, including odd ones, with uniform prior. This is the informative case and directly tests D-1.
- **Exactness.** It is achievable: `Ĥ/π` has entries in `ℚ(ζ_L)`, and for N ≤ 8 the lcm of cycle lengths is at most 15.
- **Cost.** An exact (G2) test needs squarefreeness of the difference polynomial `Res_x(p(x), p(x + z))/zⁿ` over those fields. For 40,320 cases, "seconds to minutes" is optimistic.
  - Reduce first by the symmetry group of the partition (relabellings within the visible and hidden factors).
  - Or prefilter numerically and confirm exactly. State a realistic bound.

### Other findings
- **1.** Applied, with C3's (G4) clause (trivial at n = 3, N-1).
- **2.** Applied. B-REAL, B-PRIN and B-ANY are defined, with parity and canonicity. C3b (the 4-cycle) is correct: odd, levels `{−π/2, 0, π/2, π}`, equally spaced, not symmetric.
- **3.** Applied. O4 is added, and C4's single gate `e^{iπtP}` is non-real for non-integer t.
- **4.** Applied. W7 is routed to the owner now, and the consumer map composes with #1702.
- **5.** Applied, with D-1 above.
- **6, 7.** Applied (#914 row 8 boundary; PR #1702 at head `da07b60d`).
- **8.** C2 now requires (G4) failure for both spectra. Correct.
- **9.** K2 is recounted and candidate-only. K4 is stated with (G2), and with (G4) only for m ≥ 4 and distinct eigenvalues. Correct.
- **10.** Applied. D-WEAK no longer claims criterion 2 as written.

### Nits
- **N-1.** State once that at n = 3, (G4) follows from (G1).
- **N-2.** Give K1 a realistic cost, and reduce it by symmetry first.
