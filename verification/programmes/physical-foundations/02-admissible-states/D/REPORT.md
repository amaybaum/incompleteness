# D: matter and light, equal limiting speeds
Proofs T1–T7: PROOFS.md. Lean: D.lean (2 theorems, 1 control). Unreviewed.

## Answer
**None of the three candidates deserves computation.** Time-like-space falls as a class for local real-time laws. The larger link matrix with a separate order field falls: one polarisation keeps its own speed. Only the link law with four equal axes protects moving matter. That matter is charged and *spin-one*, not ordinary; with interaction only in special states.

## Law cards
| | C1 four equal axes | C2 larger link matrix, three axes | C3 time like space |
|---|---|---|---|
| Variables | U ∈ SU(K), E Hermitian (traceless), Z³ × ring of N | the same on Z³, plus an order field Φ | scalar φ, phases U on Z⁴ |
| Step | E′ = E − κΣ₆im(U·staple†), U′ = e^{iE′}U; stable small waves: κ ≤ ¼ | four staples, strength κ; Φ with strength α | **none**: a statistical weight only |
| Light | diagonal links, two polarisations, massless | same | same |
| Matter | off-diagonal links, mass from the constant fourth link θ | off-diagonal links, mass from Φ | charged scalar |
| Mutual, adjustable | yes: amplitude, or κ with an averaging rule | yes | yes, inside the weight |
| Protection | permutation of axes, one group | one group | permutation of four axes |
| Pulse speeds | not measured | not measured | no motion |
| Tags | [A]; own value on links | [A] | [X] |

Control R3: matter strength α, link strength κ.

## Findings
**F1. An exchange needs non-commuting charges** *(proved, Lean; [A])*. Let link fields transform like the charges they couple to. Let a one-to-one linear symmetry of the law turn the photon of Q into a wave carrying Q. Let it send charges to charges. Then some charge does not commute with Q.
- *So:* with an abelian force field alone there is no such protection. Partners are off-diagonal parts of a larger link matrix. Their charges are differences.
- If the symmetry also respects rotations, the partner has spin one. If it is exact, the partner is massless. Ordinary massive charged matter beside a massless photon therefore needs a *broken* symmetry.
- *Drop "one-to-one":* a supercharge escapes.
- Charges aren't the obstacle: large groups contain all family charges *(published)*. **Spin is.**

**F2. C2 has a p = 0 remainder already in the free limit** *(proved)*. With 4sin²(ω/2) = X and K = Σ(2−2cos kᵢ): light X = κK; massive partner, two polarisations X = κK+μ², the third X = αK+μ². The third moves at the order field's speed. α = κ is set by a number. *Drop "separate field"* → C1.

**F3. C1: exact free result** *(proved)*. All three polarisations of the massive partner obey X = κ(K+2−2cos(θ/N)). With m its rest frequency per tick, c²_matter/c²_light = m/sin m. So δc/c ≈ m²/12: **p = 2, no p = 0 term**.
*Correction to the record:* massive charged waves are full spin-one triplets, never separate scalars. There is also a tree-level difference.

**F4. When p = 0 is absent below M** *(proved for the linear flow; use argued)*. If all speeds agree at M up to (Ma)^p, they stay so. If two symmetry classes with different speeds remain at M, a p = 0 term remains. That is the recorded gap. A fermion reopens it.

**F5. C1's protection depends on the state** *(scalar loop computed; general use argued; [X])*. The recorded N⁻² assumes noise ∝ 1/ω per mode, which looks the same to moving observers. I reproduce it: D·N² = −0.00585. With **equal energy per mode**, c₄²−c_A² = 0.0026·g₀²T, *independent of N*: p = 0. Classical interacting fields are expected to drift towards equal energies *(published, not re-proved)*.

**F6. Mechanism (iii) falls** *(proved; swap also in Lean)*. Finite range, d ≥ 2, real time: the lattice symmetries that keep one cone form a finite group. It fixes a time direction. So an own speed for a second field is always allowed. *Drop d ≥ 2:* in one dimension the swap works. *Drop finite range:* infinite groups are possible. *Drop real time:* C3.

**F7. Common k⁴ term can't vanish in C1** *(proved)*. Stability gives κ ≤ ¼; a direction gives Σnᵢ⁴ ≥ ⅓. Light is always slower, by at least (ka)²/288 in speed.

## Test 2 (free, average over directions)
ω² = c²k²[1 − A(ka)²], a² = 6σ l_P² (GR.md:104, H-link).

| | Difference of A, matter − light | Common A | In (E/M_Pl)² | σ from flight times | σ, cosmic rays |
|---|---|---|---|---|---|
| R3, κ = α = ⅓ | 0 | 1/45 | 2σ/15 | < 7×10¹⁶ | < 1 |
| C1, κ = ¼ | O(m²) | 7/240 | 7σ/40 | < 5×10¹⁶ | < 0.76 |
| C1/C2, κ → 0 | O(m²) | 1/20 | 3σ/10 | < 3×10¹⁶ | < 0.44 |
| C3 scalar | O(m²) | 2/15 | 4σ/5 | < 10¹⁶ | < 0.17 |
| C3 naive fermion | **2/5** | light 2/15, fermion 8/15 | 4σ/5, 16σ/5 | < 10¹⁶ | < 0.04 |

C2 at κ = ⅓ equals the first row. Cosmic rays: the record only says that 2σ/15 conflicts at σ = 1; I found no open number. So these are upper ends, under its assumptions.
Last row: **equal speeds don't give equal corrections**. No mechanism suppresses the common one.
Limit 5×10⁻¹⁵ on δc/c for C1: M ≲ 2×10¹²/√σ GeV, N ≳ 2×10⁶·θ. The recorded weak-coupling window is N ≲ 10.

## Test 1
| | Interaction | Coupling | Breaking |
|---|---|---|---|
| C1 | kept, only with F5's noise | same; dilution α₄ = α₀/N as recorded | p = 2 |
| C2 | lost | lost | p = 0 |
| C3 | kept | kept | p = 2 |
| R3 | lost, recorded | splits | – |

## Boundedness
*Known:* links can't leave the group; linear waves are stable. *Not known:* whether and how long waves survive interaction. No run for C1, none enough for R3.

## Restricted states
C1 needs L (calm, fixed θ, start symmetric in four axes) and F5's noise, which is nearest to K but is not implied by it. E and S aren't used. C3's weight contains its state.

## Labels
C1 axes and ring: symmetry put in. Diagonal against off-diagonal links: follows from local SU(K) symmetry with one link variable, no speed mentioned; for U(K) the overall phase has its own number. C2 third polarisation: number. C3: symmetry put in. R3: number.

## Verdict
C2 and real-time (iii): **class falls**. C1: no go; it passes only for spin-one bosons in special states. Cheapest decisive test, if ever wanted: does noise ∝ 1/ω stay stationary under C1's law? Even "yes" gives no fermions, so I don't propose it.

**Lean:** `exchange_needs_noncommuting`, `no_time_space_swap` (done); next F4.
**Weakest point:** F5 uses a scalar loop and an equal-energy response formula, not C1's own loop.
