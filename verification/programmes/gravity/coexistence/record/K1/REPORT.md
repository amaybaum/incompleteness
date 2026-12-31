# K1 – Error containment and isotropic waves at one fixed alphabet size

Rule unchanged: X(t+1) = R(neighbour sum) − X(t−1) mod q on Z³. No premise added. A1 is not used.
Tags: [Lean], [proof] on paper, [finite] exact finite computation, [numerical], [reading].

## 1. Answer
1. **Strong containment and isotropic waves exclude each other, in every background, at every q.** If the number of cells changed by one error stays bounded on average, no local observable can carry an isotropic wave over many wavelengths. No period or homogeneity is needed.
2. The price is explicit: over a distance of n (in units of wavelength/2π) at least about n/(8(q−1)) cells per error; for a one-slice kick at least t/(q−1) cells after t ticks.
3. **Weak containment is not excluded**: linear growth, and errors that leave every window. No example is known. It is the only grade left.
4. Below that price both do meet. An exact q = 2 background has runners along all three axes, never more than two wrong cells per single error, and a mean response that is isotropic to second order in k. It is a gas of free runners, not a wave: it fails after about a fifth of a wavelength.
5. Sound in a gas is no way out. An added particle is an error too, and point 1 applies to its density.

## 2. The two notions at fixed q
**Wave.** Take any ensemble of histories (one periodic background with random shift, or anything else) and a local observable f. Change one cell at the start. G_t(r) is the mean change of f at r. This is the linear response per unit density of independent edits: first density → 0, then long times, q fixed throughout. "Isotropic wave on scale κ up to time t with error ε" means: the mean of Σ_r G_t(r)cos(k·r) over all directions of k equals a·cos(ckt) (displacement) or b·sin(ckt)/(ck) (kick), with error at most εa (or εb/k), for all |k| ≤ κ. Nothing goes to infinity.
**What cannot survive at fixed q.** One history has integer values, so only averages (over runs or blocks) can obey the law (Theorem A of #2122). A level field lies in 0..q−1. So a kick of density δ needs δ ≤ about q·c·k: long waves must be weak.
**Containment grades.** (i) stays in a box; (ii) number of changed cells N_t bounded; (iii) N_t grows at most linearly; (iv) every fixed window becomes clean again. Known q = 2 stripes: (ii), (iii), (iv) for single errors, not (i).

## 3. Results
| # | Statement | Tag | Weakest point |
|---|---|---|---|
| 1 | Isotropic displacement wave on scale κ to distance T = ct, error ε: (q−1)·E N_t ≥ (κT)(1−2ε)/8 − 1/8 − 1/(8κT) | [Lean] `Price.cells`, with the mean over directions written as sin(kr)/(kr) | constant not sharp; that mean is a paper step |
| 2 | So for ε < 1/2 and unlimited range, E N_t is unbounded | [Lean] `Price.unbounded` | same |
| 3 | Kick: E N_t ≥ b·t/(q−1) | [Lean] `Price.kick` | needs the k = 0 part of the wave law |
| 4 | The same for any local observable, e.g. a particle density, and at finite amplitude | [proof] 4.3 | the wave must be cheap to prepare (4.4) |
| 5 | Any cone of directions gets unboundedly many changed cells: no walls, tubes, slabs or layers | [proof] 4.2 | uses the law tested with smooth functions |
| 6 | "Crossed tracks", q = 2: exact background; single errors on tracks leave as two cells | [Lean] `bg_rule`, `single_x`, `single_z`; any errors in one track `track_x`, `track_z` | prepared, fills all space |
| 7 | All 80 classes of single errors there: at most 2 cells; second moments 0.4·n²·(unit matrix) | [finite]; for ever by 6 and 4.5 | isotropy only to order k²; made from two parity classes |
| 8 | All 4 960 close pairs there (same or next slice) occupy at most 8 places on two slices after 300 ticks | [finite] | groups fail: 29 of 400 triples, 346 of 400 groups of ten grow |
| 9 | One parity class never has tracks in all three axes: periods dividing 8 (also 10 without inert cells) | [finite], one SAT solver, no certificate | other periods open |
| 10 | Scan of backgrounds f(t, ax+by+cz mod N), q = 2..5: every background in which *all* single errors leave has runners in one axis only (49 found, all q = 2). Linear growth occurs too, e.g. a = (1,2,3), slices 11010010, 11000000: the worst error changes 120, 240 cells at ticks 120, 240, the mean response has one axis | [finite], 60 ticks, at most 60 cells | samples only for large periods |
| 11 | Glider gas, q = 8, value 3: of 317 random contacts of two gliders 308 end in more than 150 changed cells, 8 in two gliders and nothing else | [finite] 160 ticks | one background value |
| 12 | Fully random state: no conserved quantity of range one for q = 2..5; at q = 2 and 3 every one-cell memory fades at a rate independent of wavelength (q = 2: 0.57, 0.28, 0.14, 0.08 at ticks 2, 10, 20, 30) | [numerical] | longer-ranged quantities untested |

## 4. Statements and proofs
### 4.1 The price of isotropy
Let m_i be finitely many weights at distances r_i, W = Σ|m_i|. The mean of cos(k·r) over directions is sin(kr)/(kr). Suppose |Σ m_i sin(kr_i)/(kr_i) − cos(kT)| ≤ ε for 0 ≤ k ≤ κ. Then W ≥ (κT)(1−2ε)/8 − 1/8 − 1/(8κT).
*Proof.* Multiply by k·cos(kT) and integrate over [0,κ].
One cell gives ∫cos(kT)·sin(kr)/r dk. Integrate by parts. The derivative of sin(kr)/r in k is cos(kr). So the value is at most κ/T + κ/T = 2κ/T, wherever the cell is.
The wave gives ∫k·cos²(kT) ≥ κ²/4 − κ/(4T) − 1/(4T²). The error costs at most εκ²/2. Divide by 2κ/T. ∎ [Lean]
Every changed cell changes the level by at most q−1, so W ≤ (q−1)·E N_t. A wave of size a multiplies the bound by a. In words: a pure displacement wave is a derivative of a spherical shell. It needs cancelling plus and minus cells, ever more the finer the shell is compared with its radius.
**Kick.** At k = 0 the response is the total change b·t. So W ≥ b·t. ∎ A one-slice unit error in a medium with the standard law X_tt = c²ΔX is a kick with b = 1. So it must change at least t/(q−1) cells.

### 4.2 Theorem B, exactly, and what carried the weight
*Old statement (#2122):* periodic background, one-cell edits, isotropic limit under k ~ K/t ⇒ the damage of some phase has unbounded **diameter**.
*Correction.* It does not say "ever more cells". The stripes have unbounded diameter with two cells. The step to numbers is Theorem 1.
*New qualitative form.* Any sequence of ensembles, d ≥ 2. If E N_t ≤ M, the limit under k = K/t is never a·cos(c|K|) with a ≠ 0.
*Proof.* The rescaled mean responses are signed measures in a fixed ball with total weight ≤ (q−1)M. A limit measure μ exists and its transform is a·cos(c|K|). Average over directions, multiply by cos(cK), average over 0 < K < L, let L → ∞. The right side tends to a/2. On the left each r > 0 gives 0, because the direction mean of a plane wave decays for d ≥ 2, and r = 0 also gives 0. So a = 0. ∎
| Assumption | Needed? |
|---|---|
| periodic background | no |
| single-cell errors | no, see 4.3 |
| weak field | no for bounded numbers in all states met; yes if only the bare background is contained |
| dimension d ≥ 2 | **yes**. In d = 1 two runners give cos(ckt) exactly. This is what the stripes do |
| wave with growing kick, or displacement | yes. A constant shell sin(ckt)/(ckt), one runner in a random direction, is isotropic with N = 1, but obeys no wave equation |
*Cones (row 5).* Test the law with smooth functions supported in one cone. The limit there is still a derivative of a shell, or t times a shell. Neither is a bounded measure. So the changed cells in the cone are unbounded in number. ∎

### 4.3 Any observable, any amplitude, collective waves
Let X, X′ be two coupled random starts (without and with the wave), n₀ the mean number of cells in which they differ. Turn X into X′ one cell at a time. If in every state met one changed cell leads to at most M changed cells at tick t, then the mean number of differences at t is at most M·n₀.
Let f look at w cells, |f| ≤ F, and u_t(r) = E f(X′_t) − E f(X_t). Then Σ|u_t| ≤ 2FwM·n₀.
Take a wave that starts at rest as a ball of radius ℓ. The exact 3-D solution gives Σ|u_t| = (3ct/2ℓ)·Σ|u_0| for ct ≥ ℓ: a shell of area ~(ct)² and height ~ℓ/(ct). If the start costs n₀ ≤ β·Σ|u_0| changed cells, then **M ≥ 3ct/(4Fwβℓ)**. ∎ (continuum formula; a relative L1 error δ lowers the factor by 1−δ)
Density waves in a gas are the case f = "particle here". Free runners do not evade it: they never form cos(ckt). Collisions that make sound must make ever more changed cells.

### 4.4 Ways around the no-go, named
(a) Observables that are not local or not bounded. (b) Waves dear to prepare: arrangements such as crystal displacements, where a small signal means changing most cells (β large). (c) The bare background is contained, but the states that carry waves are not. (d) A finite range: a sealed box of finite size only needs n/8 ≤ (q−1)·volume. (e) Only an average over few wavelengths is asked for, as in 4.5.

### 4.5 Crossed tracks (q = 2)
Slices by phase n = (3y+5z) mod 10: 0010111010, 1101000101, then the complements, period 4. All neighbour sums are 2, 3 or 4, so R = 1 and X(t+2) = 1 − X(t).
Rows of phase 1, 4, 6, 9 carry signals along x. Columns of phase 0, 5 carry signals along z. The other cells are inert: a wrong one blinks alone.
On a track the errors obey w(t+2,x) = w(t,x) xor (w(t+1,x−1) or w(t+1,x+1)), the known soluble line rule [Lean].
Use this pattern on cells with x+y+z+t even, and the pattern with x and y exchanged on the others. The two classes never influence each other, so the result is exact.
Mean response after n steps, n divisible by 4: **0.4 + 0.4·(cos k₁n + cos k₂n + cos k₃n)**. The second-order term is −0.2·n²·|k|², isotropic. The moving part divided by its size agrees with cos(|k|n/√3) exactly on body diagonals and within 0.1 up to |k|n = 1.9 on the axes. Beyond that it is a cube, not a sphere, as Theorem 1 requires.

## 5. Controls and negative results
* Exact lattice wave: true weight 89, 160, 244 at ticks 20, 30, 40; bound 0.7, 1.0, 1.4. The bound holds and is far from sharp there. If the law holds down to the lattice scale the kick weight grows like 0.48·t^1.5 [numerical].
* Two runners fail the hypothesis in 3-D and fulfil it in 1-D.
* The scan program finds the stripes again. The crossed background was replayed with a second program on the raw rule in a 40³ box, both parity classes. The SAT program finds x- and z-tracks when asked for these only.
* q = 3, 4, 5: no background was found in which all single errors leave. Runners were seen at q = 3 (period 4, along one axis, some errors stay), none at q = 4, 5 in this family.
* Containers (route d): confinement is known only at q = 2 and 3. A random interior forgets at the same rate for every wavelength there, so it carries no wave. Ordered interiors were not searched.
* A first control for dense groups used too short a time and was replaced by the rule already used in `groups.py`.

## 6. Prepared, maintained, errors, information
* Prepared: the whole crossed background, both slices and phase. It does not arise by itself.
* Maintained: the pattern after one error on a track (it leaves) and after one inert error (it blinks for ever, does not leave).
* Errors on tracks go out along x, y or z and never vanish. Signals and errors are the same thing there. The window heals; a message hit by an error is not corrected.
* Several close errors can grow. The background is not fault-tolerant.

## 7. Meaning for the central question [reading]
* "Contained" must be given up in its strong form in any world with isotropic waves. Every small disturbance is itself a source whose mean effect is the wave. Bounded damage and sound or light in more than one dimension are contradictory, whatever carries them.
* The open question becomes: is there a medium at fixed q where one error changes about t cells and not t³, and where windows become clean again? In all wave media seen so far (code vacuum, melted space) the number grows like a volume, far above the necessary amount.
* Slow, wavelength-dependent memory needs a conserved density. The random state showed none here. So a lasting wave at fixed q needs an ordered or otherwise special state.

## 8. Best next step
Search q = 2 patterns with all neighbour sums in {2,3,4} (period-4 media, static error rule) for single-error growth ~t with damage in all directions, and test the mean response at fourth order in k. Or prove that growth ~t together with isotropy is impossible for a deterministic periodic background. That would close the last grade.

## Files
`Price.lean` (Mathlib), `Crossed.lean` (core), `check.py` (about 15 s, log in `check.log`), `cross.py`, `pairs.py`, `groups.py`, `tracks.py` (SAT), `scan.cpp`, `scan.log`, `follow.cpp`, `gas.cpp`, `memory.cpp`, `disorder.py`.
