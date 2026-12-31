# A4: one speed with unequal couplings
Proofs: `PROOFS.md` (T1–T8). Lean: `A4.lean` (algebra only). Clashes: `CLASHES.md`. My own work is unreviewed.

## 1. Answer
**No, one speed isn't impossible, and unequal couplings are not the cause.** The cause is three things together: the network treats time and space differently, matter interacts through loops, and species have different *charge factors*. For a stated class (section 3) the link is now explicit: without tuning, the speeds differ. **Equal couplings alone would not repair it.** For OI itself the verdict stays **open**: it has no complete interacting law.

## 2. Five things kept apart
| Notion | Relation to one speed |
|---|---|
| Equal propagation speeds | the question |
| Equal kinetic normalisations | irrelevant: rescaling a field, or changing the gauge parameter, changes them and not the speed *(proved)* |
| Equal gauge couplings | neither needed (four-way symmetric lattice) nor enough (section 3, point 4) *(proved in the class)* |
| Equal interaction strengths (coupling × charge factor, summed) | gives equal shifts for one field type *(proved in the class)*; not needed if κ = 0 |
| Universal effective geometry | gives one speed; the converse fails, since corrections growing with energy can still differ |

## 3. The missing link
**Class.** Matter species of one field type have the same free wave operator. They meet only through link fields, whose covariance has one common shape for all forces and strength g_a². Leading order in g². No own bare speed per species.

1. **Factorisation** *(proved, T1)*. Relative shift = κ × Σ_a α_aC_a(s). C_a is the charge factor. κ depends on the field type and lattice only, not on species, couplings or lattice spacing. No quantum premise is used, only an averaging rule of this form.
2. **The breaking term** *(proved, T2)*. κ measures the part of the loop correction that treats time unlike space. A symmetry exchanging the time axis with a space axis makes κ = 0 for all couplings. So ordinary Lorentz-symmetric theories have unequal couplings and one speed.
3. **κ isn't zero at OI's step ratio, for charged scalars** *(proved, T3)*. Euclidean lattice, ξ = space step over time step:
   κ = −πξ[T_s(1−3/ξ²) + T_t(1+1/ξ²)], T_ν = zone average of w_νk̂_ν²/K².
   It is strictly negative for every ξ² ≥ 3. OI's ratio is ξ² = 3, and κ = −0.2895 there. Continued to the full real-time step it reproduces the recorded −0.699 (R-SOF P6), also non-zero. For fermions κ = −0.800(1) *(computed with my own formula, agrees with the record; not proved)*.
   So charges **slow** a scalar species. For 1 < ξ² < 3 the sign is only computed.
4. **Charge factors decide, not couplings** *(proved, Lean)*. With all three couplings equal, Q, u, d, L, e still get 2.1, 1.6, 1.4, 0.9, 0.6 times κα.
5. **u against d** *(proved in the class, given κ ≠ 0)*. They differ in hypercharge only: δ_u − δ_d = κα_Y/3. **No positive values of the couplings remove this**, however α₂ and α₃ are chosen. Without hypercharge an exact symmetry exchanges the two, so higher orders are also proportional to α_Y *(argued)*.
6. **Force carriers** *(proved for charged scalar loops, T5)*. Their shift has another number: −0.0076 per charge squared, strictly negative for ξ > 1. In the full real-time step light isn't shifted, but charged matter is *(recorded)*.

**Sizes with the recorded values.** 33.3 is 1/α₁ in the unified normalisation; 1/α_Y = 55.45. With κ = −0.80 the differences run from 1.3×10⁻³ (L–e) to 1.8×10⁻² (Q–e); u–d 4.8×10⁻³. *(Estimate, not OI's law.)* Limits: 5×10⁻¹⁵ (photon–electron), about 10⁻²¹ (quark–lepton).

## 4. How many conditions?
| Setting | Conditions for five species | Free numbers | Result |
|---|---|---|---|
| κ ≠ 0, couplings only | 4, of rank 3 | 3 | only zero couplings (FLD4) |
| κ ≠ 0, Q, u, L only | 2 | 3 | one ratio, 3:10:18; recorded 3:3.2:2.8 |
| one bare speed per species | 4 | 4 up to a common one | exactly one solution for small coupling *(proved, T7)* |
| κ tuned to zero | **1** at leading order | one lattice number, not in OI's printed rule | all matter fermions agree at that order; the next order remains |
| symmetry | 0 | – | equal for all couplings iff equal charge factors *(leading order)*; at every order if all sit in one irreducible multiplet |

Rows two to four are tuning. New is that one number can serve all matter of one type.

## 5. Attempts to refute: protected cases
| Case | Needs | Does OI supply it? | What remains |
|---|---|---|---|
| Four-way symmetric weight | the symmetry, for the weight and vacuum | no; conflicts with the wave rule of §4.1 | gravity; terms growing with energy |
| Equal steps in a real-time rule | neighbour coefficient 1 | no; stability needs ≤ 1/3 in three dimensions *(recorded)* | – |
| Gravity acting on all energy | massless spin-two wave, conserved energy, exchange between species | no; GR.md:162 takes one cone as input | leading order only *(published, 1704.05071)* |
| One constituent | one irreducible multiplet, late binding | in part; gauge field stays separate | about 10⁻³ between quarks and leptons *(recorded)* |
| Proportional charges | charges must be **equal**; a factor λ gives λ times the shift | no | works only for charge ∝ energy, a common change of units |
| Couplings unified above a scale | one coupling **and** one multiplet for all species, with its extra force fields | no | below |
| Strong flow | strong fixed point, no elementary photon | no | power κ_flow must exceed about 1.2 for 10⁻²¹ *(recorded)* |
| Common rescaling of time | same factor for all | harmless | cancels in every difference |

**Unification in numbers.** For charge factors differing by one, the couplings must agree to 3×10⁻¹³ (limit 5×10⁻¹⁵) or 6×10⁻²⁰ (limit 10⁻²¹). On record α₂ and α₃ differ by 5.6 per cent, and hypercharge has 83.2 against 49.4 and 52.4. SU(5) wouldn't suffice: its two multiplets have 12/5 and 18/5. The 16 of Spin(10) would, with a neutral extra member. In OI's V⊗V* only Q, L and u are placed; d and e are not. The recorded heavy remainder, 3×10⁻²³ at M_X = 10⁸ GeV, presupposes the equality that fails there.

## 6. Verdicts under the sealed rule
- **Incompatible without tuning:** the class of section 3, for charged scalars at ξ² ≥ 3 *(proved)*. For fermions the same statement rests on a computed κ.
- **Compatible:** four-way symmetry, one full multiplet, or tuning.
- **OI: open.**

## 7. Exactly what is missing for OI
1. A joint law for links and matter with an averaging rule. T1 then needs only its covariance.
2. Its κ for fermions. A computed −0.80 on a Euclidean lattice is not OI's number; the fermion's real-time limit is singular *(recorded)*.
3. Charge factors for d and e, which SM.md:132 leaves open.
4. The self-interaction shifts of gluons and W at OI's ratio. Only values at ratio 2 are on record.

**What this does not say.** It gives no splitting for OI, refutes no OI premise, and excludes no strong-coupling repair.

**Correction suggested to the record.** "Unequal couplings block one speed" should read: "Different charge factors split the speeds. Unequal couplings block only one repair, a common multiplet."

**Shrinking the cell** doesn't help: κ contains no lattice spacing; only the running of the couplings enters.

## 8. Controls
Equal charges give equal shifts ✓. Normalisation and gauge parameter leave speeds alone ✓. Four-way symmetric case: unequal couplings, κ = 0 ✓ (0 to six digits). Closed form against direct sum ✓. CPU: 4.5 s Python, 3.8 s Lean. Exposure: none.
