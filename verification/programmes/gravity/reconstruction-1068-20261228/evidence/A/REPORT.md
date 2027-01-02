# Stream A: origin of the horizon first law
Start 15:34 UTC. Processor time 1.0 s. Proofs: `PROOFS.md` (P1–P7). Sheets: `SEALED.txt`. No review yet. **Honest note:** I had estimated the box, the walled sphere and the round case on paper before sealing sheets 1, 2 and 4. All programs ran after sealing. "Relation" = dE − work = K·κ·dA with one constant K; "price" = dE/dA at fixed charges.

## Answer
**No world was found that gives the relation without a supplied input.** Three classes are restricted by proof. Otherwise the question shrinks to one measurable number: *what a flat boundary with κ → 0 charges for one more contact, and how that price rises with κ.*

**The early question is decided: no,** if cells have finitely many states. A falling price then exists only as an average over about R cells. With continuous values it is possible only if the state at the boundary itself carries κ.

## Results
**1. Finitely many states: impossible for local changes** *(proved, P1; negative class: any graph of bounded degree, E and A of finite range, any law, bounded below or not)*. A change inside a fixed radius has finitely many possible values of (dE, dA). So a price that tends to 0 with size is out of reach. For all large horizons the relative error of a neutral local transfer is at least 100%. A transfer with dE ≠ 0 that obeys the relation must change about R contacts at once.
*Objection:* averages over many cells aren't covered. Result 2 covers part of them.

**2. A price can't know a distant size** *(proved, P2; any values)*. If two horizons look the same near one exchange place but have different κ, the relation fails at one of them. The errors add up to at least K|Δκ||dA|. Necessary condition: **κ must be readable in the state at every place of neutral exchange.** If long tails do the job instead, the price must feel changes at distance *s* at least like 1/*s*.
A corollary *(proved)*: a uniform settled surface without long-range fields has E = KκA + ΣΦQ, so κ depends on charge per area only. The uncharged black-hole pattern κ ∝ A^(−1/2), with E = 2KκA, is excluded there.
*Objection:* it needs two horizons with a common patch. For finitely many states that is automatic for long families; otherwise it is an assumption of richness.

**3. Fixed flat space: the relation *is* an inverse-distance law, and only round boundaries obey it** *(proved, P3; the shape formula also checked numerically)*. Let the causal boundary be where the net outward signal speed *c* is zero. For any law, κ·dA = −∫H·δc dS (H = sum of principal curvatures).
- Round boundaries of all radii: the relation holds with one K **if and only if** energy *e* slows signals by e/(8πKr). It then holds for energy anywhere inside, any background and any number of charges. So this gives a family with two or more parameters and one K. In *d* > 2 dimensions the power is that of a massless field, r^(2−d).
- For a boundary distorted by ε·P_l the relation fails in first order by ε·l(l−1)t^l/(2(2l+1)), with *t* the relative distance of the energy from the centre. It is zero only for a change of radius or a shift.

*Level:* compatibility, **conditional on F2**: the 1/r influence is supplied and is Newton's law in another form. *Negative class:* fixed Euclidean space, one isotropic influence, all shapes. Area is exactly Euclidean here, so the direction problem of record 10 isn't the cause.
*Objection:* the influence could depend on the background, or space could respond. In GR space does respond.

**4. When a local rule gives one K** *(proved under stated hypotheses, P5)*. Hypotheses: conserved E that generates the clock; settled boundaries labelled only by area and charges; area responds linearly to weak energy flux P by a rule local in time; the boundary is defined by its final state.
- The relation holds **if and only if** the first coefficient of that rule is proportional to κ. This is equivalent to the conclusion; it's a translation, not an explanation.
- *All kinds of signals must share one K.* This follows from conservation plus "no other label".
- *Uniqueness.* Use the clock λ = e^(κt) that signals have at the boundary. If the rule has constant coefficients in λ and doesn't contain κ, only K·d²A/dλ² = −P is possible. Then K is the same for every κ.
- *A generic lattice rule* knows its own tick. It gives **price = τ₀ + Kκ + O(κ²)**, if it is analytic in κ. The relation then needs τ₀ = 0. Otherwise its relative error grows like τ₀R/K.

*Level:* natural mechanism, **conditional**. The rule in λ is the linear focusing law. In GR it comes from one component of Einstein's equations (F2), and it uses a piece of boost symmetry (F5). K may still depend on a background field value (world 2).
*Objection:* "the boundary's own clock doesn't know κ" is close to the equivalence principle. On a lattice with a fixed tick it's exactly what must be shown.

**5. The cheap part and the hard part** *(proved, P7)*. If area and charges are protected and a settled boundary extremises E, then dE = λdA + ΣΦdQ holds for every small change, with one λ over the whole surface. So the *form* of a first law costs almost nothing. All content is in λ = Kκ. Without protection of the area, the price of a settled boundary is 0.

## Test worlds
| World | Result | Status |
|---|---|---|
| **1. Curvature count** (A1): number of bent lattice edges | Single flips: values never between 0 and 1 per contact, at every size. A layer on a box face b×c: 2/(b+c), a true 1/size. But a 4×8×16 box has three prices: 1/12, 1/10, 1/6. No single κ | computed exactly |
| **2. Threshold world** (A2, static): cells freeze when a massless field reaches φ₀; signals stop there. The harmonic outside field is declared (F2 form) | Isolated round boundary: K = φ₀/4γ, finite range, positive energy, no rim. One parameter only. With a wall at L: K = φ₀/(4γ(1−R/L)). **Counterexample** | exact, under the static reading |
| **3a. Surface medium**, energy written in a_i + D_i/K | K found as 1.990 to 2.000 (put in: 2) over six random (area, charge) pairs, κ measured from signals. Second-order loss is positive | computed; the coupling is equivalent to the conclusion, so compatibility only |
| **3b. The same without that coupling** | K_eff from 0.67 to 1.32. **Counterexample:** locality, conservation, positive energy, one clock and uniform κ together don't give the relation | computed |
| **4. Linear influence** | see result 3 | exact, conditional |

World 3a's area is a number of contacts per site, not a surface in the lattice.

## Failed attempts
- *Locality alone makes K universal,* because all large horizons look alike nearby. Wrong: world 2's price is a ratio of two small numbers, field slope² and curvature. That ratio stays free when both go to zero.
- *Freeze-out:* on a lattice with signal speed κx, a wave of frequency ω stops about ω/κ cells before the boundary. If it sealed a column of that length, dA ∝ ω/κ. The relation then follows only if energy/frequency is universal (F8). A classical amplitude is free, so K isn't constant. Also, such a wave turns back on a static lattice instead of crossing *(argued)*.
- *A3:* not built. Result 2 shows that such readability is needed; it doesn't supply it.

## The six points of the question
1. **Shape:** 1/size is possible on average (world 1) or through a carried field (world 2).
2. **One K:** only with a supplied input (worlds 3a, 4).
3. **Value of K:** free in every case.
4. **Entropy:** if the count depends on area alone, one slope for all exchanges follows from the relation. Which weights on hidden states are physical wasn't touched.
5. **Weaker condition of record 05:** on round boundaries in flat space, a 1/r influence gives exactly "wherever the energy goes" inside (result 3). For distorted boundaries it fails in first order.
6. **Order:** in world 4 the relation is exact along the round family. In world 3a it's first order; the second-order remainder is heat ≥ 0.

*Inputs:* F2 form in worlds 2 and 4; F2/F5 in the uniqueness theorem; continuous values in 2–4. F1, F3, F4, F7 and F8 were not used, except F8 in the failed freeze-out idea.
*Not tested:* back-reaction of measuring devices, reference bodies and records.
*What is discarded:* states of stuck cells and the heat store. So only settled states are compared.

## What this means for OI
*If* OI's cells have finitely many states, the relation can't hold for each neutral local transfer. In fixed flat space it can't hold for all shapes either. So OI would need contacts that can be stretched or inserted, a carrier of κ at the boundary, and a zero flat price. None is shown to follow from OI. This isn't a refutation: coarse averages with responding geometry stay open.

## Recommended question
**Is there a local law with changeable contacts whose *flat* causal boundary costs nothing (τ₀ = 0) for a reason, while its price rises linearly with κ?**
*Test:* send the same weak pulse through boundaries with κ, κ/2 and κ/4 and count the new contacts. The relation needs the count to double each time.
*It would be shown wrong* if a general argument gives τ₀ ≠ 0 for each such law with a fixed tick, or if the count levels off as κ → 0.
