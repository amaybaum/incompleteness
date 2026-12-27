# SUBSTATE-1 (#1014): checkpoint CK-3 (scoring)

## 0. Standing

- **What this is.** Checkpoint CK-3 of the plan frozen at `3c1cc1befb1e8845b88e48a8a787251f646724c5`. It follows:
  - CK-1 at `f293f3252decdc7ce34562149a6272c35a62d270`;
  - CK-2 at `3c31f9a0fe1cbaa7dda35e28776ed7f0dcb51c0a`;
  - amendment A1 at `78f5a5f7ab811184a18e1b880d308042cc49ecf2`, whose corrected witness schemas govern.

  It scores Q1, Q2, Q3, Q-HC, HS-1 to HS-4, K3 and leakage. The labels in §9 are computed by the frozen rules. They
  are generated, and may only be corrected for a recorded scoring error, at CK-4, after the skepticism pass.
- **Authorization.** `amaybaum`, #914 c.7286622061 (2026-11-30T17:38:24Z), which also authorizes bounded local exact
  computations.
- **Writer.** Claude, as designated with the execution approval relayed by the coordinating session.
- **Pin.** `main` at `dac20314b45e5470e736f2ffa21fc9207cc31bb3`.
- **Result review.** The independent result review of `074cb7db` returned ACCEPT-WITH-NITS. Only its wording
  nits were applied here; no label, score or verdict changed.
- **Computation.**
  - A fresh temporary directory, Python 3.13, standard library only, run with `-I`.
  - Command: `python3 -I ck3_probe.py > out.json`. Exit 0.
  - Script sha256 `da7cf1b02f6a97cf9b3d95d1207871c810b1c917a28046336124891a0a4e57a7`; output sha256
    `d6bd4ab742b729566f5c54d3cd75a4507857e16694fb01e695989d8e5f227d50`.
  - Internal checks pass: symplecticity of F for L = 3…8; M ≠ 0 and M² = 0 for L = 3…8; invariance of every shell
    found; equal visible cell masses.
  - Solver controls with known answers (identity map; permutation of B coordinates only) both find a solution.

## 1. Objects (CK-1 §3 as corrected by amendment A1)

- **W-R.**
  - V∪B carrier (R/Z)^{2L}, with F(a, b) = (b, Ab − a), where a = u_{t−1}, b = u_t and (Ab)_n = b_{n+1} + b_{n−1}.
  - Deep sector (R/Z)^ℤ with product Haar measure and the two-sided shift.
  - φ = F × χ.
- **W-p.** As W-R with Z_p.
- **Readouts.** v · x for an integer form v, read through the two half-interval cells (W-R) or through the lowest
  digit (W-p). Tested: u0 = u_t(0); u0 − u1; u0 − u2; and the time-even u0 + u0prev = u_t(0) + u_{t−1}(0).
- **V and B.** The V coordinates contain supp(v). B is the rest of the V∪B carrier.
- **𝓔.** e = e_V∘π_V + E_B, with e_V constant on visible cells and E_B continuous (W-R) or locally constant (W-p),
  invariant under F. The default character energy of CK-1 reads every coordinate. It is not of this additive form
  unless B is empty.

## 2. Q3: detector (PLAN §5, CK-1 §5)

| Candidate | T-TXT | (e) law support | T-MOD | T-DEP | Verdict |
|---|---|---|---|---|---|
| H-DEC | no clause bounds M, selects counting on S, uses H-count's finite clause or states E3 content | ν = product Haar on (R/Z)^ℤ or Z_p^ℤ; its support is the whole space, which contains infinite orbits | witness: W-R (and W-p), \|S\| uncountable (M) | no finite-representative result used; no E3 step | not flagged |
| H-HAAR-SHELL | λ_E's role is a shell law, not a bound on a region's count or entropy (E3-REOPEN (c) does not match) | level sets have positive-dimensional or clopen support containing infinite orbits | witness: W-R with a member of 𝓔 (§4) | none | not flagged |
| H-ACC | horizon restriction only | no law | witness: W-R | none | not flagged |
| H-DEC + H-HAAR-SHELL | as its members | as its members | witness: W-R | none | not flagged |

No E3-ADJ item arises: no bulk count or entropy bound of order the area is derived. No candidate is
GUARD-UNDETERMINED.

## 3. Theorems obtained

**Theorem NG-R (W-R, every L ≥ 3).** Let v be a nonzero integer readout, read through the two half-interval cells,
and let the V coordinates contain supp(v). If (i) fails, then (ii) holds:
- (i) vF = ±v. The visible cell then evolves deterministically almost everywhere, so V has no hidden influence.
- (ii) Every e ∈ 𝓔 has constant e_V.

The two can hold together. For v = (u, u) with u alternating, vF = −v at even L; with B empty, invariance under the
a.e. cell swap forces e_V(0) = e_V(1), so (ii) holds as well.

*Proof.*
- *The dichotomy.* F is block-diagonal over the ring's Fourier modes. Each block [[0, 1], [−1, 2cos(2πk/L)]] has
  eigenvalues of modulus 1, so the only rational eigenvalues of F are ±1. If vF^s ∈ Qv for every s, then
  vF = λv with λ = ±1, which is case (i).
- *Setting up case (ii).* Otherwise take s with w = vF^s ∉ Qv, and write w = g·w₀ with w₀ primitive. Let
  e = h(v·x) + E_B(x_B), where h is the step function with values e_V on the two cells.
- *Fourier coefficients.* Write c_m for e's Fourier coefficients. Invariance e∘F = e gives c_{mF} = c_m, so
  c_{jw} = c_{jv}. Since jv is not B-supported (supp(v) ⊆ V), c_{jv} = ĥ(j).
- *The averaging operator.* Let P be the average over the cosets of ker(w₀·), so that P(e) is a function of
  τ = w₀·x.
  - P(h∘v) is constant: no jv ≠ 0 lies in ℤw₀, because w ∉ Qv.
  - P(E_B) is continuous, because averaging over cosets of a closed subgroup preserves uniform continuity.
  - Hence P(e) is continuous, and so is the average of its g translates by r/g. That average has Fourier series
    R(τ) = Σ_j c_{jw} e^{2πijgτ} = h(gτ) + const almost everywhere, since c_{jw} = ĥ(j) for j ≠ 0 and only the
    j = 0 term can differ.
- *Conclusion.* A two-valued step function equal almost everywhere to a continuous function is constant. So e_V is
  constant. ∎

The statement concerns invariant functions only and holds whatever the reference measure. Haar measure enters the
proof only as a tool for Fourier analysis.

**Extension to square-integrable E_B, for the readouts computed (`orbit_supports`, `part_R`):**
- For v ∉ Λ_fin = {m : mM = 0}, the orbit of v is infinite. Square-summability then forces c_{jv} = 0, so e_V is
  constant for every L² boundary energy. This is the case for u0 and u0 + u0prev at all L = 3…8, and for u0 − u1 at
  even L.
- For v ∈ Λ_fin, the F-orbit images of v that are not multiples of v are not B-supported. Their coefficients are
  therefore 0, which again forces ĥ = 0. This holds for L = 3…8, except u0 − u2 at L = 4.
- At L = 4, u0 − u2 has vF² = −v, which forces h to be even, and an even half-interval step function is constant.

All tested readouts have hidden influence for L = 3…8.

**Lemma AV (W-p averaging).** If e ∈ 𝓔 factors through (Z/p^J)^{2L}, then its average over the kernel of the
reduction to (Z/p)^{2L} is again in 𝓔, with the same e_V.
- *Proof.* F permutes kernel cosets and preserves Haar measure on them, so averaging commutes with F. π_V factors
  through mod p. The kernel's Haar measure is a product over coordinates, so the average of E_B is a function of x_B
  mod p. ∎

**Result NG-p (W-p, p = 2).** No member of 𝓔 has nonconstant e_V for:
- L = 3, 4, 5, readout u0, V = {u_t(0)};
- L = 3, readout u0, V = {u_t(0), u_{t−1}(0)};
- L = 3, 4, 5, readout u0 + u0prev, V = {u_t(0), u_{t−1}(0)}, with Θ-invariance also required.

The evidence is exact elimination at J = 1, confirmed at J = 2 for L = 3, extended to every J by Lemma AV. Other p,
other L and other readouts are open.

**Result COR-132 (Σ-C, independent of any candidate).** GR:132's statements that do not use H-BD hold for continuum
per-site carriers. Two replacements are made:
- (D4) becomes: π_V is a measurable map into finitely many cells, each of positive mass.
- (D5) becomes: any fixed normalized law on V ∪ B_n, taken in product with a normalized law on the deep sector.

*Proof.* Each component's update reads finitely many components, independently of the alphabet. So for t ≤ n the
readout π_V(φ^t(y, d)) depends only on y ∈ 𝒞_{V∪B_n}, through a measurable map G fixed by the update on V ∪ B_{n−1}.
The visible history on [0, n] is then the push-forward under G of the fixed y-marginal. Hence every T_ij(t), and every
function of the transition data, is independent of the deep sector and its cardinality. ∎

## 4. HS-1 to HS-4 (H-HAAR-SHELL)

| Question | Status | Basis |
|---|---|---|
| HS-1 | motivated (W-R and W-p) | (a) holds. F is an automorphism with det ±1, so it preserves Haar measure on (R/Z)^{2L}, and F ∈ GL(2L, Z_p) preserves Haar measure on Z_p^{2L}. On W-R, F is symplectic (checked exactly for L = 3…8, and for every symmetric A by F^T J F = J), so Haar measure equals Liouville measure and λ_E is the microcanonical law: a symmetry argument. (b) No observational source was read first-hand for either carrier, and W-p has no Liouville analogue. Bearing record: `yangmills-substate-bridge.md`:25–56 |
| HS-2 (0) | no | A level set of a nonconstant member is in general not a subgroup. On W-R, for character-type E_B, it is a finite union of cosets of a closed subgroup. On W-p it is a finite union of cosets of an open subgroup. Either carries a normalized measure invariant under that subgroup, but not group structure |
| HS-2 (a) | W-p: yes; W-R: open | W-p: e factors through a finite quotient, so λ_E is μ conditioned on a clopen event of positive mass, defined at every attained E. W-R: for continuous E_B, it is defined for almost every E; at a specific E, not decided |
| HS-2 (b) | W-p: yes; W-R: open | W-p: Ω(E) is a positive Haar mass. W-R: not needed after NG-R |
| HS-2 (c) | yes (W-p); yes for almost every E (W-R) | μ is invariant and e is invariant, so the conditioned law, or the disintegration for almost every E, is invariant |
| HS-2 (d) | nonconstant e_V: no (W-R by NG-R; W-p by NG-p, in its scope). Nonconstant e with e_V constant: yes on W-R for u0 | B-only F-invariant character lattice of dimension 2, 2, 4, 4, 6, 6 for L = 3…8 (`part_R`); e_V-constant members on W-p: not decided |
| HS-3 | none | frozen at CK-1 §4 |
| HS-4 | W1 with a product reference measure | P7B 6.1–6.3 re-run in Σ-C, given an e ∈ 𝓔 with nonconstant e_V: 6.1 uses an invariant law and Θ (H8) only; 6.2 uses a product reference measure across the V and B coordinates and conditioning; 6.3 uses invariance of μ and e. No step uses the group operation, and invariance is used, so W1 suffices, with the product form also used. The antecedent fails in the instances tested (NG-R, NG-p) |

## 5. Q-HC (B; decoupled branch, Σ-C)

**Answer: no with countermodel.**
- **W-R.** By NG-R, every e ∈ 𝓔 has constant e_V for every readout with hidden influence, at every L. There is no
  visible energy gap, so the P7B formula p_i = Ω_B(E − e_i)/Z carries no slope. The only shells in 𝓔 give equal
  weights.
- **W-p.** The same conclusion holds by NG-p within its scope.

Replacements (i) to (v) are not reached, because the antecedent energy does not exist. The obstruction is a property
of the conserved-energy class and of the linear wave dynamics, not of Haar measure.

**Coupled branch.** X-71 / C1, not attempted.

## 6. K3 (B) and leakage (B)

- **K3 (H-HAAR-SHELL and the combination).** For members of 𝓔 that exist (e_V constant, E_B B-only), λ_E conditions
  only the B coordinates. So X_V is independent of X_{V^c} under λ_E ⊗ ν, and I(X_V; X_{V^c}) = 0. Answer: yes. It
  was obtained by independence, not through R-H, but it is trivial. The area-law form is not obtained (rows 28 and
  29 below).
- **Leakage.**
  - No candidate excludes C-LEAK. Under Haar measure a k-bit readout of a continuum mode has entropy k bits, and no
    candidate bounds the readout resolution.
  - H-ACC excludes C-LEAK-acc at each fixed K (O): at most (K+1)·log₂|𝒞_V| bits by counting records.
  - The extra condition that would exclude C-LEAK: the accessible boundary degrees of freedom are read through finite
    partitions. R-σ then bounds B by the logarithm of the partition size. That condition is observational (O-type)
    at the boundary and is supplied by no candidate.

## 7. Q1 (consistency)

| Candidate | W-R | W-p |
|---|---|---|
| H-DEC | model for K1 (two cells, O) and K4 (finite records on a window, O); K2 and K3 are not supplied by H-DEC (no shell law) | as W-R |
| H-HAAR-SHELL / combination | K1, K3 (I = 0), K4 and K2 with e_V-constant shells; the K2 gap content is a NO-GO (NG-R) | K1 and K4; K2 gap content is a NO-GO (NG-p scope) |
| H-ACC | K1, K4 | K1, K4 |

M is uncountable in every model.

## 8. Q2 (survival ledger, Σ-C; rows of CK-1 §1)

The labels are the same for all candidates unless a column is shown. A consumer takes the label of its weakest part.

| Rows | Tag | Label | Note |
|---|---|---|---|
| 1, 3, 5 | O | survives unchanged | K1 by (xv); 𝒞_V = 2 cells |
| 2, 4, 19, 20, 33 | M, B, O | not applicable | |
| 6 | M | survives unchanged | the lower bound holds for infinite carriers |
| 7, 9, 10, 13, 16 | O | survives unchanged | visible process on finite cells; Main:133 is stated for measurable carriers |
| 8, 11, 12, 18 | O | not applicable (finite representative) | H-ACC: these trigger its rejection (§9) |
| 14, 17 | O | not applicable | |
| 15 | O | survives unchanged | already horizon-scoped |
| 21 (GR:58) | M, B | H-DEC, H-ACC: needs new proof; combination: fails in candidate | NG-R, NG-p |
| 22, 27 | M, B | IMP-𝓘2; not scored | |
| 23 | B | not applicable | cited at existing status |
| 24 | B | not applicable (vacuous) | R-σ with q = ∞ |
| 25 (GR:112–130) | O | needs new proof | part (a) holds by COR-132's argument; part (b) uses H-BD and is not attempted |
| 26 (GR:132, statements without H-BD) | O | completed new proof | COR-132. Its proof uses no candidate clause |
| 28, 29 | B | needs new proof | the area-law form is not obtained; K3 finiteness is trivial |
| 30 (P7B items 1–2) | B | H-DEC, H-ACC: needs new proof; combination: fails in candidate (gap content) | NG-R, NG-p |
| 31, 32 | O | survives unchanged | replayed at CK-2; kernel-checked |

**Upward moves.** Row 26 moves from "needs new proof" to "completed new proof" under every candidate. K3 "yes" holds
for H-HAAR-SHELL and the combination.

## 9. Rejection criteria and computed labels (provisional until CK-4)

| Candidate | Rejection | Computed label | Results listed under it |
|---|---|---|---|
| H-DEC | (a) no: ν is Haar measure, normalized, with no support finiteness. (b) no: no U* clause. (c) no: u0 has hidden influence in W-R and W-p | PARTIAL (row 26) | COR-132; NG-R and NG-p as facts about the instances |
| H-HAAR-SHELL | (a) no: under a monotone reparametrization the level sets, and so the weights, are fixed. (b) no. (c) yes: HS-4 = W1 with a product reference measure | REJECTED | NG-R, NG-p, K3 = 0, HS statuses |
| H-ACC | yes: restricting Main:115, :139, :145 and :652 (rows 8, 11, 12, 18) to accessible horizons changes their displayed statements | REJECTED | C-LEAK-acc excluded at fixed K |
| H-DEC + H-HAAR-SHELL | its member H-HAAR-SHELL is REJECTED | REJECTED | Q-HC: no with countermodel |

**Cross-check against CK-2.** No flagged candidate carries a label other than EXCLUDED; none is flagged.
**COEXIST.** Unreachable, as recorded at CK-1 §4. Under the owner's instruction, an unreachable favourable verdict is
not a general impossibility.

**For the CK-4 skepticism pass.**
1. **H-DEC's PARTIAL rests on row 26.** COR-132 uses no H-DEC clause and holds in every candidate's models. The
   literal rule awards PARTIAL; whether that attribution stands is put to CK-4.
2. **NG-R and NG-p are scoped** to 𝓔 and to the half-interval (or lowest-digit) two-cell readouts. Another readout
   partition or energy class is not tested.
3. **H-ACC's rejection** rests on the frozen operational rule, not on any K4 failure.

## 10. Quantity tags and T-DEP (QTY-SUBST)

| Step | Tag | Relation used | QTY-SUBST |
|---|---|---|---|
| T-MOD witnesses | M | none | no |
| NG-R, NG-p, Lemma AV | B (energy and shell) with O (hidden influence) | proved here | no |
| COR-132 | O | none | no |
| HS-1 (Liouville identification) | B | symplecticity, proved | no |
| K3 = 0 | B | independence under λ_E ⊗ ν; R-H not used | no |
| Leakage | B, O | R-σ for a finite-alphabet readout; record counting for C-LEAK-acc | no |

No step bounds B by O, or bandwidth by a readout alphabet, without a cited relation. No step uses a finite-representative
result outside its scope, and none uses E3 or holography.

## 11. Open items

- NG-p for other p, other L, and other readouts.
- HS-2 (a) and (b) on W-R at specific E.
- Readout partitions other than the half-interval cells.
- Energy classes outside 𝓔.
- GR:112–130 part (b) under H-BD.
- The coupled branch (X-71 / C1).
