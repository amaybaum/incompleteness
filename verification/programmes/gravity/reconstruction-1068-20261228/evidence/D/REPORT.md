# Packet D: boundary entropy in every direction

Proofs: `PROOFS.md` (P1–P9). Sheets 1–4 and `count.py` were sealed before any run; `worlds.py` and `floor.py` were not. Lattice spacing is 1; n is the unit normal; η is density per lattice area; δ = (max η − min η)/(max η + min η).

## Verdict
- **The impossibility extends.** It covers all correlated states whose correlations fade fast enough, and it covers local response, even approximate, for finite-range counts.
- **Critical states escape the proof, but criticality doesn't give isotropy.** I give an example and a general reason.
- **One addition works approximately:** count what is *carried* across the surface over a time t. The direction error is O(1/t). It is never exact at a fixed t, and local response fails for very flat bumps.

## Baseline
Record 10 proved that no finite-range inside/outside count is isotropic. Its floor on δ fell like N⁻², with N the number of link lines.

## Results

**1. Sharp range floor.** *Hypotheses:* translation-invariant pattern count, any real function, largest coordinate difference W in the pattern. *Statement:* δ ≥ tan²(¼ arctan(1/W)) ≈ 1/(16W²).
- *Status:* proved on paper (P1).
- *Check:* best link weights found, W = 1, 2, 3, 5: 0.0446, 0.0136, 0.0065, 0.0024. Floor: 0.0396, 0.0136, 0.0065, 0.0024. The floor appears to be reached or nearly reached (numerical, on a grid of normals).
- *Class:* impossibility for a stated class.
- *Objection:* the range may be huge, so δ may be unobservable. Result 2 answers this.

**2. No local response at any finite range.** *Hypotheses:* as in 1, for a large flat patch with any normal and a bump λh. *Statement:* for small λ the change in count is exactly linear in λ at leading order. The area change is quadratic. So δN/δA goes to 0 or ±∞ as λ→0, never to η.
- *Status:* proved on paper (P2). *Class:* impossibility.
- A very small δ doesn't help. A count that is 99.99% isotropic still fails for slopes below 1/W.
- *Objection:* slopes that small may never matter physically. But "every small deformation" in the question includes them.

**3. Correlated states (first theorem target).** *Hypotheses:* translation-invariant field with a finite alphabet. ε(r) is the largest information that one cell shares with everything farther than r, given any set of nearer cells (all in a fixed ordering). ε(r) = o(r⁻³). *Statement:* the information shared between inside and outside does not have an isotropic density. It also fails to follow area for small tilts of an axis plane.
- *Status:* proved on paper (P3, P4). *Class:* impossibility.
- *Why it works:* the chain rule makes boundary information *exactly* a sum of local terms, without any assumption about energy. The tail then has to beat the floor of result 1.
- *Necessary condition:* isotropy needs an influence tail T(D) of at least about η/(64D²) for every large D. So long-range conditional dependence is necessary.
- *Covers:* all finite-range Gibbs states in Dobrushin's uniqueness region, where ε falls exponentially.
- *Objection:* ε is a worst case over conditioning sets. Some states with exponentially decaying pair correlations may not satisfy it.

**4. Criticality is not enough.** *World (sheet 1):* free Gaussian field.

| Inverse correlation length m | η(110)/η(100) | η(111)/η(100) |
|---|---|---|
| 20 | 1.414 | 1.732 |
| 1 | 1.364 | 1.621 |
| 0 (critical) | 1.287 | 1.478 |

- *Status:* numerical, from closed integrals; two grids agree to seven digits. *Class:* counterexample to "critical, so isotropic".
- The part of η that depends singularly on m (m² ln m²) does become isotropic: (1/16π) per area by a small-momentum argument (argued). At m = 0.1–0.05 the fitted coefficients are 0.95–0.97 of that and rise as m falls.
- *General reason (proved, P5):* add an independent layer where each link gives one shared random bit to its two cells. All its correlations end at distance 1. It adds ln 2·(|n₁|+|n₂|+|n₃|). So **no premise about long distances that survives such a layer can force an isotropic static density.** Static boundary information is dominated by the shortest scale.

**5. Transport count: what works, and how far.** *World (sheet 2):* independent carriers, ρ per cell, finite-variance steps with covariance C, count of carriers that moved from inside to outside in t steps. *Statement:* density = ρ√(t nᵀCn/2π)·(1+O(1/t)), uniformly in n.
- *Status:* proved on paper for planes (P6); smooth curved surfaces with radius ≫ √t: argued.
- *Mechanism:* the count is dominated by its longest scale, √t, not by single links. Repeated steps forget all but C. The result is proportional to area **in the metric C⁻¹ that the spreading itself defines**, for every step law of the class. Cubic symmetry then makes that metric Euclidean up to scale.
- *Computed:* t·δ = 0.41, 0.36, 0.33, 0.33 at t = 4, 16, 64, 256.
- *Response:* follows area only for slopes ≫ t^(−1/2). Computed at slopes well below: the response at an axis plane is 12 times the area value, as P6 predicts.
- *Never exact:* at fixed t the walk has finite range, so δ ≥ constant/(t log t).
- *Supplied:* a random law, carrier number, ρ, t, and an entropy per carrier. Of F1–F9 none is used, but the test compares with lattice Euclidean area. The density grows as √t, so t or ρ would have to be fixed by something else. The inside is discarded.
- *Level:* 2 at most, approximate only, not yet checked by a non-author. Not level 3: nothing chooses t.
- *Strongest objection:* this is an emergent metric. If the metric were put in by hand it would be the "metric in disguise" of the stop rule. Here it is computed from the steps, but the observer must still count over a long time instead of at a moment.

**6. Wave carriers with OI's cubic dispersion** *(sheet 3; linear and reversible as restrictions).* With all waves equally filled, η(110)/η(100) = 0.906 and η(111)/η(100) = 0.913. If only waves of frequency below about w₀ are filled, the ratios are 0.970 and 0.967 at w₀ = 0.2, and 0.988 and 0.990 at 0.1. *Status:* numerical. So waves isotropise only for a long-wave start, which is a special preparation. Unlike wandering, waiting longer doesn't help: free waves keep their directions.

**7. Cell or link?** The dynamics decides, once a rule is given: the boundary entropy received per step is ln q × the rank of the block through which the outside reads the inside.
- One component sent along each link: |n₁|+|n₂|+|n₃|, largest on diagonals (√3).
- One value per cell, updated by the sum of neighbours: max|nⱼ|, **smallest** on diagonals (1/√3).
- *Status:* proved for additive rules with a prime alphabet, uniform independent inside state, one step (P8).
- So OI's link reading is not a convention. It is an assumption about the rule, and the other choice reverses the direction dependence.

**8. The gated count.** Controls held exactly: 6N₂(R²) at four sizes; planes 1, √2, √3. At R = 160:

| Body | Links | Links / prediction | Links / area |
|---|---|---|---|
| Sphere, centre (½,½,½) | 482712 | 1.0003 | 1.5005 |
| Sphere, centre (¼,⅓,⅕) | 482554 | 1.0000 | 1.5000 |
| Spheroid ½, axis 001 | 321470 | 0.9993 | 1.448 |
| Spheroid ½, axis 111 | 341130 | 0.9998 | 1.537 |

*Status:* leading term proved (P9), counts exact. The value 3/2 doesn't need a centre on a cell. The same spheroid differs by 6% between orientations. Hence a flattened horizon has no single coefficient.

## The five candidates

| Candidate | Outcome |
|---|---|
| Correlated states | impossible for fast-fading influence (3) |
| Correlated blocks (D2) | blocks of fixed finite shape are finite-range patterns: impossible (1, 2) |
| Fluctuating boundary | If the surface-tension shape comes from an algebraic lattice equation, tension is never exactly isotropic (proved, P7). For the free-field decay rate δ ≈ m²/72. This concerns free energy, not entropy (known type) |
| Critical point (D1) | allowed, not sufficient (4) |
| Scale growing with size | √t ≪ R with t→∞ makes δ→0 (5). A different rule for each size, with a density that grows unless ρ is tuned |
| Irregular networks (D3) | Isotropic random law: crossing links per area are isotropic in *each* large world, not only on average (argued: ergodicity). Isotropy is supplied through the Euclidean law. A bump of height h and width w gains ~h² in area against noise ~w, so response needs h ≫ √w (argued). Randomly removing cubic links keeps |n₁|+|n₂|+|n₃| |

## Failed attempts
- Criticality as a reason for isotropy: stopped by 4 and P5.
- Transport with full local response: fails at small slopes.
- A match for r⁻³ (a natural, exactly isotropic state just above the threshold): only sketches with tuned weights, no proof; open.

## Consequence for OI
The link count can't support Jacobson's patch-by-patch argument, even approximately, for arbitrarily small deformations. Static correlations don't repair it. A repair needs an entropy that is collected over many steps.

## One recommended question
**Does a deterministic local law, with the inside discarded, produce a boundary entropy whose size is fixed by a long scale that the law itself selects, so that density and response become isotropic in the carriers' own metric?** A concrete start: information that crosses the cut over a memory time, in one interacting reversible rule whose conserved quantity spreads diffusively.

*What would show it wrong:* the crossing information per step stays rank-limited by the boundary's link or cell count at all times; or the memory time has no value independent of the horizon's size; or adding a short-range sector (P5) changes the leading term.
