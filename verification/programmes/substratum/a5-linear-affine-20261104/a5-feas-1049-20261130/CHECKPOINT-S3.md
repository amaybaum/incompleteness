# A5-FEAS (#1049): stage S3 checkpoint, Q-B

**Standing: execution of the frozen plan, stage S3. Model-written; not reviewed (the result review is S6).** This checkpoint gives Q-B's per-member labels under each bridge reading. No label is credited toward O3, which is unreachable within the plan (frozen §5). The outcome is generated at S5. Nothing is adopted.

- **Frozen plan.** `A5-FEAS-PLAN.md` at `47964c9d`, sha256 `7a25ee80…`.
- **Earlier stages.** S1 is committed at `68810862` and S2 at `08d23bdf`.
- **Members, as frozen (§7 invariant row).** {R_q, X-NL, S1}.
  - X-NL's §4b and S1's definition (`A5-SELECTION-LIST.md`, `80fc62d0…`) and its interface (`A5-SELECTION-RESULT.md` §4, `39d6c334…`) are used unchanged.
  - No other rule is a member. The linear rule α = 1 is the known-answer control.
- **Target (frozen Q-B).** At the stated background, the rule satisfies Corollary 1b's observer-level hypotheses and Lemma 1c (iii)'s closure:
  - at leading order (NL5-LO), under each bridge reading;
  - or exactly (NL5-EXACT).

  What is checked is the leading-order lift of the rule under the reading, A5-PHYS's formalization (L) as §4a carries it. For a lifted linear second-order rule read in the companion realization (field visible, retarded register hidden), Lemma 1c (iii)'s closure holds by construction. The checked content is therefore Corollary 1b's conditions on L, in particular constant preservation, T = L/2 with T̂(0) = 1, which is equivalent to L̂(0) = 2 and a massless uniform mode.
- **Labels.** [P] paper derivation; [EA] exact algebra; [EC] exact computation, which supports only the instances computed. Per the frozen plan, a RECOVERED-LO label needs a paper derivation.

## 1. Controls (before labels)

**Repeat of the pre-freeze computations (plan §13).**

| Script (sha256) | Pre-freeze output (sha256) | Re-run output (sha256) | Reproduces |
|-|-|-|-|
| `x1_separability.py` (`f62211b7…`) | `0733da87…` | `0733da8726e43af0855cde046f1de1a70664b240449fe5c2332eee93cbcfb432` | yes, byte-identical |
| `x2_qb_and_px.py` (`2a08bcbc…`) | `e312ba6b…` | `e312ba6bb72295514aaa1a206804b22f43f3397840d84c95272d9d2b2f5b9a4e` | yes, byte-identical |

x1 reproduces X-NL's non-separability for n = 2 to 5, with r ∈ {0, 1}, and its three separable controls. x2 reproduces:
- (a) X-NL's q/2 response (−32768 against q/4 = 16384) to a unit deviation and to a smooth B-LW deviation;
- (b) the linear rule's P-X readout ranks;
- (c) X-NL's rank of 27 at t = 1.

One disclosure: x2 (a) uses floating-point `math.sin` to construct the smooth deviation. The quantity it tests, F(c + y) − F(c), is an exact integer.

**Known answers reproduced** (`s3_qb.py`, q = 16 (n = 4), the frozen alphabet bound; exact integers).
- *Linear control α = 1 at c = 0.* n(1·1) = 6, so L̂(0) = 6 within ε, and λ + λ⁻¹ = 6 is unstable at k = 0. At A = 2 the response wraps mod 16 (n(2·1) ≡ −4), which is the window failure S1's C-PHYS found at q = 16. This reproduces A5-PHYS §5.1 (NOT-RECOVERED).
- *R_q at c = q/2 = 8.* The deviation identity n(y) = ⌊(Σy + 1)/3⌋ (UNIV-1 Lemma 2.1) holds on all 5⁶ = 15 625 deviations with |y_j| ≤ 2, with |n(y) − Σy/3| ≤ 1/3. Constant deviations give n(A·1) = 2A, so L̂(0) = 2. This is consistent with A5-PHYS §5.4 (leading order (1/3)Σ, massless).

**Every control reproduces its known answer.**

## 2. Labels

| Member | B-H | B-LW | Flag | Basis and layer |
|-|-|-|-|-|
| R_q (= W4, W3, X1) at c = q/2 | **RECOVERED-LO-FLAGGED** | **RECOVERED-LO-FLAGGED** | MS3 | A5-PHYS §5.4 [P], model-reviewed, on `main`; the identity check above [EC] |
| X-NL at c = 0 | **NOT-RECOVERED** | **NOT-RECOVERED** | — | joint review §3.6 [EA]; x2 (a) reproduced [EC]; a second, independent obstruction in §2.2 [EA] |
| S1 at c = 0 | **NOT-RECOVERED** | **NOT-RECOVERED** | — | §2.3 [P]; instances [EC] |

### 2.1 R_q

**B-H.**
- The deviation dynamics about c = q/2 is exactly y(t + 1) = ⌊(Σ_nn y(t) + 1)/3⌋ − y(t − 1).
- L = (1/3)Σ_nn satisfies (L1) with |n(y) − (Ly)_i| ≤ 1/3 ≤ εA for A ≥ 1 and some ε < 1/2.
- (L3) holds for 2A + εA < q/4.
- L is translation-invariant, nearest-neighbour, O_h-equivariant and centre-free, and T = L/2 is constant-preserving (L̂(0) = 2).
- So Corollary 1b holds at leading order, and Theorem 1 gives the massless isotropic branch with speed 1/√3 (A5-PHYS §5.4).
- MS3 applies: R_q is constructed as a rounding of the linear formula.

**B-LW.**
- Every B-H condition implies the B-LW condition, so the B-H description is admissible under B-LW, and the label carries.
- B-LW's constant deviations fix L̂(0) = 2 on their own.
- **Scope.** B-LW's tolerance εA on smooth deviations does not fix L beyond k = 0. Linear maps with the same L̂(0) whose difference is O(A/ℓ) on smooth deviations are all admissible. The B-LW column for R_q therefore rests on the B-H description, not on B-LW alone.

### 2.2 X-NL

- **Recorded result (joint review §3.6, reproduced).** At c = 0, a unit deviation, or a smooth B-LW deviation with odd neighbour parity, changes F by q/2, whereas (L1) and (L3) bound the change by q/4. NOT-RECOVERED under both readings.
- **Second obstruction, found here [EA].**
  - A constant deviation y = A·1 has neighbour XOR 0 (six equal values), so n(A·1) = 0 for every A. The `s3_qb.py` instances at q = 16 confirm this.
  - Constant deviations are admissible under both readings (B-LW: g ≡ ±1). So every admissible L has |L̂(0)| ≤ ε < 2, and λ + λ⁻¹ = L̂(0) has no root λ = 1: the uniform mode is not massless.
  - This agrees with the recorded result.
- Owner, quoted: "A failed candidate must not be interpreted as evidence against nonlinear dynamics in general."

### 2.3 S1, the neighbour maximum (assessed fresh)

Declared extension: centred representatives, background c = 0, as in `A5-SELECTION-RESULT.md` §4 and plan §4b. For ‖y‖∞ ≤ A ≤ q/8 the response is:
- n(y) = max_j y_j if every neighbour deviation is non-negative;
- n(y) = max{y_j : y_j < 0} otherwise.

**B-H: NOT-RECOVERED [P].** Suppose a translation-invariant real L met (L1) and (L2) at some A ≥ 1.
1. With y = A e_j (a single neighbour), n = A, so |A − Aℓ_{ij}| ≤ εA, and ℓ_{ij} ≥ 1 − ε for each of the six neighbours j.
2. With y = A on all six neighbours and 0 elsewhere, n = A, so |A − AΣ_j ℓ_{ij}| ≤ εA, and Σ_j ℓ_{ij} ≤ 1 + ε.
3. Hence 6(1 − ε) ≤ 1 + ε, so ε ≥ 5/7, which contradicts ε < 1/2.

So no admissible L exists at any amplitude. The `s3_qb.py` instances at q = 16 (A = 1, 2, the amplitudes the window A ≤ q/8 allows) give n(A e_j) = A, n(−A e_j) = −A, n(A(e_j + e_k)) = A and n(A·1) = A, as the argument uses.

**B-LW: NOT-RECOVERED [P].**
1. Constant deviations y = ±A·1 are admissible (g ≡ ±1), and n(±A·1) = ±A exactly, because the maximum of equal values is that value.
2. So every admissible L has L̂(0) ∈ [1 − ε, 1 + ε] ⊂ (1/2, 3/2).
3. The leading-order rule x(t + 1) = Lx(t) − x(t − 1) then has λ + λ⁻¹ = L̂(0) ≠ 2 at k = 0. The uniform mode is gapped (|λ| = 1, λ ≠ 1), not massless.
4. Equivalently, T = L/2 has T̂(0) ∈ (1/4, 3/4), so Corollary 1b's constant preservation fails.

This holds whether or not some L meets (L1-LW).

**Structure of the obstruction.** The argument uses only that the maximum is idempotent, max(a, …, a) = a. It therefore holds at every uniform background whose box avoids the wrap of the canonical representatives, not only at c = 0. A massless uniform mode in the (xiii) form needs F(c + A·1) − F(c) = 2A: the neighbour map must double a uniform shift, and an idempotent order statistic gives A.

**D7 did not exclude this.** D7 is a bound, |n(y)| ≤ K·max|y|, and S1 meets it with K = 1. It does not constrain L̂(0). This is recorded as a finding about the frozen admission criteria. It is not engineered around, and no other list member is evaluated: the members are fixed, and Q-B quantities of non-members are excluded.

## 3. §A.31 skepticism

**On the favourable result (R_q RECOVERED-LO-FLAGGED):**
- the background c = q/2 was chosen knowing UNIV-1's outcome (A5-PHYS §4 disclosure);
- the leading-order form (1/3)Σ is inherited from the linear formula by construction (MS3);
- the description holds over times short against A, and at amplitudes small against q;
- the layer is a paper derivation with model review only;
- under B-LW alone L is fixed only at k = 0.

The label is therefore flagged and not credited. It shows that a rule outside `AFF_*` has a leading-order NL5 description under B-H. It does not show that an independently motivated nonlinear rule does.

**On the unfavourable results (X-NL, S1).**
- Both obstructions follow from the definitions: X-NL from its digit rotation and its XOR of equal values, S1 from the idempotence of the maximum.
- Neither is an artefact of the declared background:
  - S1's argument holds at every wrap-free uniform background;
  - X-NL's constant-deviation obstruction holds for every uniform background, since the XOR of six equal values is 0.
- Per the owner, these failures are not evidence that fundamental linearity is necessary.

## 4. Q-B verdict (frozen rule: the label of each member under each reading, with flags)

| | B-H | B-LW |
|-|-|-|
| R_q | RECOVERED-LO-FLAGGED (MS3) | RECOVERED-LO-FLAGGED (MS3; rests on the B-H description) |
| X-NL | NOT-RECOVERED | NOT-RECOVERED |
| S1 | NOT-RECOVERED | NOT-RECOVERED |

No member is RECOVERED unflagged under either reading, and none is credited toward O3. Each NOT-RECOVERED label rejects only its own member (owner ruling, c.7282352470).

## 5. Scripts, outputs and resources

| File | sha256 |
|-|-|
| `s3_qb.py` | `816f8bf22e1c88c69008903727343f3ea52c89475d5e96c041da1bd253d7b524` |
| `s3_qb.out` | `eb479e2d12499c88840ab3152675da16b95c3e488d001a24cd38aee45c3f68e1` |
| `x1_separability.py` (pre-freeze, unchanged) | `f62211b7868ec80e120868ecf4788dfed45741a6206fd5b5f0b1d81910b081bf` |
| `x1_rerun.out` | `0733da8726e43af0855cde046f1de1a70664b240449fe5c2332eee93cbcfb432` |
| `x2_qb_and_px.py` (pre-freeze, unchanged) | `2a08bcbcc263357ccb09a0e71792fe4b686574995ff3099e6da3cb130d99f27d` |
| `x2_rerun.out` | `e312ba6bb72295514aaa1a206804b22f43f3397840d84c95272d9d2b2f5b9a4e` |

- **Method.** Standard library only, run with `python3 -I`. Exact integers throughout; the exception is x2 (a)'s floating-point construction of the smooth deviation, disclosed above.
- **Resource bound (plan §7: alphabets q ≤ 16).**
  - `s3_qb.py` runs at q = 16. Its largest exhaustive run is 5⁶ = 15 625 deviations.
  - x2 (b) and (c) are rank computations over 𝔽₂ on an 11³ torus, horizon ≤ 4.
- **Deviations from the alphabet bound, disclosed.**
  - x2 (a), repeated because §13 requires it, evaluates X-NL's site map at n = 16 (q = 65 536).
  - Stage S1 (committed at `68810862`) also evaluated single-site maps above q = 16: C-W1 for n up to 16, and C-XNL and the separability witness at n = 16.
  - Each of these is a handful of single-site evaluations, not an enumeration. Each is redundant with a paper argument valid for every n ([EA]: W1 in audit §4.2; X-NL's definitional properties; the joint review's witness).
  - No label rests on them alone: every label above holds at q ≤ 16 instances and by paper argument.
  - They exceed the letter of the bound q ≤ 16, and are recorded here as a deviation for the S6 review.
- **Not computed.** No prediction quantity and no Q-C quantity was computed.
