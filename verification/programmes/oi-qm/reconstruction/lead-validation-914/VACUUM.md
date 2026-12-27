# 2 · What can operate on one background?

**Goal link (§A.47).** For #914 and #868, can the same physical medium carry a disturbance, retain a localized distinction and let another system acquire it? A common update alone leaves the preparation, detector and accessible records to explain.

**Decision.** Blank rounded Q supports a local spreading response, a confined interacting pair and an arranged recorder in separate exact comparisons. All transfer to the same range of constant backgrounds on the checked windows. **Exact additivity at unit and double amplitude is incompatible with the drive that makes the pair and recorder work.** Physical wave propagation, a common source and separated Bell correlations remain unresolved.

## Fixing the microscopic comparison

Use [centered rounded Q][rule] on $\mathbb Z^3$ with six face neighbours. Each site at cut $t$ holds $(y_{t-1},y_t)$ with entries reduced by $\rho$ modulo 65536 to $[-32768,32767]$. Time is in update ticks.

$$
y_{t+1}(i)=\rho\left(G\left(\sum_{j\sim i}y_t(j)\right)-y_{t-1}(i)\right),
\qquad G(s)=\left\lfloor\frac{s+1}{3}\right\rfloor .
$$

Choose both slots blank, $b=0$, to supply no matter or directional stock. Check robustness only on constant pairs $(b,b)$ for integers $-32766\le b\le32765$, with **one** $b$ for all components. Since $G(6b)=2b$, the clean state stays fixed. Exchanging the outer slices recovers the old one by the same modular subtraction, so the clean past is fixed too. No finite apparatus appears by waiting on the clean orbit.

An ordered orbit, uniform counting on a finite periodic phase space and an infinite-volume probability law represent different inputs. The finite pair update is a permutation. An infinite-volume law would need specification, with invariance under pushforward if asserted stationary. An ensemble conditioned on an actual preparation can evolve. None of these distinctions selects a vacuum or supplies an apparatus law.

**Common response.** For current excesses $d_j$ and lag excess $m$, the actual inputs are $\rho(b+d_j)$ and $\rho(b+m)$. Subtract the clean output and reduce again. By $G(6b+s)=2b+G(s)$ the resulting excess is

$$
\rho\left(G\left(\sum_{j\sim i}[\rho(b+d_j)-b]\right)-m\right).
$$

When every current input fits without wrap the bracket equals $d_j$. A boundary crossing changes a summand by a multiple of 65536 **before** division by three. The excesses checked below have magnitudes at most two on their stated windows. Even $b-2$ at the lower endpoint and $b+2$ at the upper endpoint are legal representatives. Thus by induction the same excess histories hold with reduction at each step. This is a restricted transfer, with no full-alphabet shift symmetry assumed.

## Single and joint inputs

For $\sigma=\pm1$ and blank excess lag, the drive at a receiver from one neighbouring unit is zero. Two equal units give $G(2\sigma)=\sigma$. Opposite units cancel. A single doubled input gives the same drive as the two equal units. Additivity would instead give $2G(\sigma)=0$ in both equal-sign tests. The opposite-sign control also holds for two opposite doubled inputs.

Start with a single current impulse at the origin and zero excess elsewhere. At tick 1 every site except the six neighbours has zero current excess.

| Impulse | Each of six neighbours at 1 | Free lag return at origin at 2 | Actual origin at 2 | Other currents at 2 |
|---|---|---|---|---|
| $\sigma$ | 0 | $-\sigma$ | $-\sigma$ | all zero |
| $2\sigma$ | $\sigma$ | $-2\sigma$ | $G(6\sigma)-2\sigma=0$ | $\sigma$ at each of the twelve face diagonals |

Each site $\pm e_j\pm e_l$ for $j<l$ has two live parents in the second case. Each $\pm 2e_j$ has just one and remains silent. This distinguishes actual spread from a return in the lag. Opposite unit currents initially on two distinct sites drive nothing anywhere at the first step, so at the second only their separate negated lag returns remain.

The response to a localized unit contradicts a nonzero proportional first-step gain on this scale. It does not decide a long-wavelength limit. A transfer of the [real linear dispersion][lift] would need a specified band of amplitudes and wavelengths much longer than one spacing, an implemented phase or arrival read, and bounds on rounding, wrapping and accumulated measurement error over the flight. The impulse table supplies none of that control.

## Confined interaction

In excess coordinates write $A=\delta_0+\delta_{e_1+e_2}$ and $C=\delta_{e_1}+\delta_{e_2}$. At either sign $\sigma$, the drive of $\sigma A$ is $\sigma C$ and conversely. Only the opposite corners have two contributing neighbours. At the occupied corners the sum vanishes and every exterior site has at most one contributing unit. The zero slice drives zero. Subtracting the lag gives the full [K2 cycle][k2].

| Tick | −1 | 0 | 1 | 2 | 3 | 4 | 5 | 6 |
|---|---|---|---|---|---|---|---|---|
| Excess slice | $\sigma A$ | 0 | $-\sigma A$ | $-\sigma C$ | 0 | $\sigma C$ | $\sigma A$ | 0 |

For example tick 3 cancels $-\sigma A$ against the identical lag at tick 1. At tick 6 both slots match the starting pair. Each cut differs from blank and the opposite signs remain distinct at equal phase. Replacing $A$ at the start by $\delta_0-\delta_{e_1+e_2}$ makes both joint sums vanish. The two sites then follow the independent lag recurrence throughout. The same containing square admits both behaviours. Confinement by itself gives no test of interaction. Persistence on this isolated orbit leaves identity through collisions, translation and actual detection open.

## What the existing contact experiment supplies

Use the [delayed recorder][arrange] at $E=22$. Denote the reader polarity by $\eta=\pm1$ to distinguish it from the background $b$. In the following, pairs and currents are excesses. Write $H(n)=(-1)^{n/2}$ for even $n$ and zero for odd $n$. At $t=-1,0$ supply

* a writer line $(x,0,0)$ with $H(t-x)$ for $|x|\le100$ and seed $(0,2,0)$ with pair $(0,1)$,
* the target $O=(9,3,0)$ with pair $(0,f)$ for $f=\pm1$,
* a perpendicular reader line $(13,5,z)$ with $\eta H(t-j)$ for $j=z+22$, $|j|\le100$, and seed $(13,3,-22)$ with pair $(0,\eta)$.

Charge both 201-site lines with one occupied slot per site, both seeds, target, spacing, phase, timing, clear surroundings and all trailing copies. Reversing polarity changes the entire second line and its seed together. The target comparison varies just $f$. Both inputs are present from the start. There is no fresh late switch. The [checked finite margins and histories][write] cover the contact through cut 27 without an outside feed.

The first row has a common precursor at $(8,1,0)$ at 9. At tick 10 the blank cell $(9,2,0)$ reads $1-f$ with blank lag. It writes one only when $f=-1$. In that case the new row reaches $M=(13,2,0)$ at 15 from two units at 14. Put $u=\mathbf{1}_{f=-1}$. The pair at $M$ at 15 is $(0,u)$ and thereafter through 23 it follows the free lag recurrence. Axial terms cancel and the remaining single input rounds to zero. One slot retains magnitude one on the marked branch even when the current vanishes.

The reader front first reaches $(13,4,0)$ at 23 with pair $(0,\eta)$. Then $M=(0,u)$. The blank bridge $B=(13,3,0)$ gives $B(24)=G(u+\eta)=h$. At $D=(13,3,1)$ only the bridge and the next reader unit contribute, giving $D(25)=G(h+\eta)=h$. Both lag terms vanish. The [parent comparison][use] excludes a second target-dependent input to either update.

| $f$ | $\eta$ | $M$ at 23 | Pair at $B$ at 25 | Pair at $D$ at 25 | What the reader distinguishes |
|---|---|---|---|---|---|
| +1 | +1 | (0,0) | (0,0) | (0,0) | silent, conditional on trusted preparation |
| −1 | +1 | (0,1) | (1,0) | (0,1) | marked |
| +1 | −1 | (0,0) | (0,0) | (0,0) | signs indistinguishable |
| −1 | −1 | (0,1) | (0,0) | (0,0) | signs indistinguishable |

The target itself retains $(f,0)$ at 25. At positive polarity its sign determines the second record and can be recovered from it for these two preparations. Any weighting giving both signs positive mass would correlate them. Contact physically uses the mark. Negative polarity reaches the same place on time but fails to use it. The [controls and feedback][feedback] retain failed cases. Reversing only the writer seed or omitting the target prevents the mark. Reversing only the reader seed removes the arrival while preserving a written mark. Silence alone does not certify readiness. The adjacent reader site $(13,4,1)$ carries $(\eta,0)$ at 25 but cannot certify target or writer. No separate failure flag, calibrated clock or report is supplied.

Through 27 the target keeps its free phase and the holder and reader strip match their corresponding controls. Each active front leaves 27 occupied pairs on its growing row. The marked branch adds 17 and successful use adds ten more in a triangle. On that success at 24 and 26 the bridge changes the raw sums at the two meeting cells from $-1,+1$ respectively to zero, with no change in rounded drive. This finite check leaves later feedback and the disturbance attributable to information alone unresolved.

## Intersection and physical limit

| Requirement | Support on the common comparison |
|---|---|
| Local spreading response, K2 and prepared ordinary relay | Every allowed $b$ for the separate checks above. The shared threshold makes each effect possible. |
| Also exact additive response for these single and joint units | Empty. The pair and the initial writes require the nonzero two-unit drive. |
| W2 pulse | [The translating difference][wire] uses an extended phased line. The full pair shifts with sign reversal at three ticks. This background cannot be silently substituted for blank. |
| Real linear wave | [SM §4.1][lift] uses a real operator with coefficient $1/3$ for the gapless cubic case. Its phase speed limit is conditional on the lift. |
| SM selector | [The ring][ring] uses different feedback, dimension and address selection. |

The recorder is one documented joint history of growth, a resting oscillator and a later read. It does not demonstrate passage of the impulse or K2 through the device. Disjoint backward cones allow a common extension of compatible initial data for those observations by locality. At first mixed input the full rule must be checked. The two-unit response already refutes unrestricted addition of solutions.

The [arranged native criterion][native] permits the finite stock. The weakest missing source condition is independent physical access to the requisite joint initial pairs and phases on one selected background, including the alternatives, with an interface that can recognize an opportunity. Even separate experiments need a common preparation rule and support. A first discriminator would be a locally retained opportunity and outcome record across **all** starts under that rule, resolving on-time positive reads, failed negative reads and absent arrivals. The clean orbit supplies none. The arranged table supplies conditional behaviours without occurrence weights. It cannot select $b$.

Ordinary contact and shared past do not establish a changed response to a fresh separated setting. A Bell interpretation additionally needs a common pre-setting law, independent delivered choices, remote dependence at a fixed start and balanced accessible histories through subsequent uses. There is no such preparation here. No empirical calibration, identification of mass or energy, or exclusion of other vacua, nonlinear waves or coarse limits follows.

[rule]: https://github.com/amaybaum/incompleteness/blob/dc23da1e1cc60331c635f98effdfec77c8f9fdd0/verification/programmes/oi-qm/reconstruction/propagation-gain-1913-20261213/RESULT.md#L11-L23
[lift]: https://github.com/amaybaum/incompleteness/blob/dc23da1e1cc60331c635f98effdfec77c8f9fdd0/papers/SM.md#L220-L232
[k2]: https://github.com/amaybaum/incompleteness/blob/dc23da1e1cc60331c635f98effdfec77c8f9fdd0/verification/programmes/oi-qm/reconstruction/k2-closure-1913-20261213/RESULT.md#L24-L33
[arrange]: https://github.com/amaybaum/incompleteness/blob/dc23da1e1cc60331c635f98effdfec77c8f9fdd0/verification/programmes/oi-qm/reconstruction/native-recorder-914-20261213/PLAN.md#L11-L17
[write]: https://github.com/amaybaum/incompleteness/blob/dc23da1e1cc60331c635f98effdfec77c8f9fdd0/verification/programmes/oi-qm/reconstruction/native-recorder-914-20261213/RESULT.md#L18-L64
[use]: https://github.com/amaybaum/incompleteness/blob/dc23da1e1cc60331c635f98effdfec77c8f9fdd0/verification/programmes/oi-qm/reconstruction/native-recorder-914-20261213/RESULT.md#L66-L92
[feedback]: https://github.com/amaybaum/incompleteness/blob/dc23da1e1cc60331c635f98effdfec77c8f9fdd0/verification/programmes/oi-qm/reconstruction/native-recorder-914-20261213/RESULT.md#L94-L147
[wire]: https://github.com/amaybaum/incompleteness/blob/dc23da1e1cc60331c635f98effdfec77c8f9fdd0/verification/programmes/oi-qm/reconstruction/particle-velocity-1913-20261212/RESULT.md#L31-L44
[ring]: https://github.com/amaybaum/incompleteness/blob/dc23da1e1cc60331c635f98effdfec77c8f9fdd0/papers/SM.md#L104-L112
[native]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7463632907
