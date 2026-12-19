# D. Winner, stopping time and prediction

**Goal link (§A.47).** For #914, #1723, #1958 and #1973 M1–M3, determine when competition fixes a winner law and whether calibration still predicts the later direct read when an additional clue is delivered. For #1994, compare a sign with the same sign and an accessible timestamp under matched holding and phase assumptions.

## Two outlets

Let $p$ be the incoming fraction of arm A and $d$ the split contrast, both in $[0,1]$. Split A with fractions $\alpha_r=(1+rd)/2$ and B with $\beta_r=(1-rd)/2$, for $r=\pm1$. An outlet has share $W_r=p\alpha_r+(1-p)\beta_r$. On each occupied outlet let the surviving signal retain its internal fraction $p_r=p\alpha_r/W_r$. An empty outlet has zero winning probability and a zero ratio representative.

**Conditional result.** With winner probabilities $h,1-h$,
$$
E[p_{\rm out}]-p=(h-W_+)(p_+-p_-),\qquad
W_+W_-(p_+-p_-)=p(1-p)d.
$$
The weighted sum $W_+p_+ + W_-p_-$ equals $p$, so the first equation follows by subtracting it. The second follows by multiplication using the two split fractions. For an interior input with $d>0$, both outlets are occupied and zero drift holds exactly when $h=W_+$. For necessity, [`Records.Race.interior`](Competition.lean#L95) excludes equal fractions and the forward implication in [`Records.Race.criterion`](Competition.lean#L85) forces $h=W_+$. For sufficiency, substituting $h=W_+$ in [`Records.Race.drift`](Competition.lean#L70) gives zero drift. At $d=1$ with $0<p<1$ the two fractions are one and zero ([`Records.Race.complete_split`](Competition.lean#L156)). At $d=0$ or either input pole neutrality holds for every legal winner law. Empty outlets still cannot win. In particular the interior conclusion alone does not fix calibration at the poles. With more outlets the single mean constraint may leave freedom. Weights $(1/3,1/3,1/3)$ and $(1/4,1/2,1/4)$ on fractions $0,1/2,1$ have the same mean.

**Control.** Choose the plus winner with probability $W_+^2/(W_+^2+W_-^2)$ instead. For $d=1/2$ the two pole probabilities become $9/10,1/10$, giving $D=4/5$. The balanced launch has $K=1/2$. The joint direct comparison gives $e=0$ and $\delta=3/20$ in [C](C.md). With the aligned readout below, $V^2=3/4$. At $p=3/4$ the share is $5/8$, the winner probability $25/34$ and the internal fractions $9/10,1/2$, giving positive drift $3/68$. Conserving total share alone leaves these different winner probabilities possible.

## Clock law and first hits

Start the plus share at $W=W_+$. At each interior point choose either $W+\min(W,1-W)$ or $W-\min(W,1-W)$ with equal conditional probabilities, using a fresh draw. Stop at 0 or 1. The step preserves the conditional mean of $Wa+(1-W)b$ for any fixed $a,b$, in particular for the two retained fractions. `Race.neutral` iterates this on a bounded stopping tree, retaining the value at unresolved leaves. This assumes an unbiased step and says nothing about a continuous hazard or the origin of the draw.

`timeline` constructs first-hit masses from these two successors. The first column averages their two endpoint indicators. Each later column averages the corresponding successor columns and pads exhausted lists with zeros. An absorbed start has no later hits. `accounting` proves for any terminal payoff that its deadline expectation equals the value of time-zero hits, the sum over first-hit columns and the remaining expectation on active branches. `coverage` specializes this to unit mass. Unresolved mass stays in the denominator.

For $d=1/4$, the A, B and balanced starts are $5/8,3/8,1/2$. The A continuation visits $1/4$ then $1/2$. B exchanges the signs. Here is the full law.

| Input | $+,1$ | $-,1$ | $+,2$ | $-,2$ | $+,3$ | $-,3$ |
|---|---:|---:|---:|---:|---:|---:|
| A | $1/2$ | 0 | 0 | $1/4$ | $1/8$ | $1/8$ |
| B | 0 | $1/2$ | $1/4$ | 0 | $1/8$ | $1/8$ |
| Balanced | $1/2$ | $1/2$ | 0 | 0 | 0 | 0 |

At $d=1/2$ the first A hit is plus with mass $1/2$, then the second tick gives $1/4$ to each sign. These two controls follow directly from the step equations in `Examples`. Their residual masses are zero.

## General dyadic comparison

Write $n=k+1\ge1$ and $d=2^{-n}$. On A the first plus hit has mass $1/2$. Its sole continuing share is $d$. From below half, the continuing share doubles, while the minus hit receives half the incoming mass. Thus ticks $2,\ldots,n$ have only minus hits, of mass $2^{-j}$ at tick $j$. Tick $n+1$ splits the last mass $d$ equally. The B law exchanges signs. A balanced launch always stops at tick one. `history_eq`, `single_side`, `final_split` and `complete` prove the pattern, deadline, unit mass and zero residual. No trajectory enumeration enters.

Pool by winner or by time before taking absolute differences. Joint readout retains both labels. The winner probabilities of plus are $(1\pm d)/2$. The time marginals coincide. At any earlier tick the pole laws have opposite winners, while the last column is common. Hence `comparisons` gives

| Transcript available before the late choice | General pole TV | $n=1$ | $n=2$ |
|---|---:|---:|---:|
| Winner | $d$ | $1/2$ | $1/4$ |
| Time | 0 | 0 | 0 |
| Winner and time | $1-d$ | $1/2$ | $3/4$ |

## Direct and recombined laws at $n=2$

For each marker multiply its actual mass by the retained fractions $p_r,1-p_r$ to obtain the direct table. The pole paths are correct, giving $e=0$. The balanced direct means conditional on the winner are $\pm1/4$, with all weight at tick one. In order of marker plus then minus, the balanced joint rows at that tick are $(5/16,3/16)$ and $(3/16,5/16)$. The pooled pole rows there are $(1/4,0)$ and $(0,1/4)$, with half their total mass at later ticks. Consequently $K=1/4$ and $\delta=1/2$ on the enlarged record. `stamped_laws` derives the six rows per preparation from the recursion and `timed_failure` rules out exact tagged transfer.

For visibility, `Held` requires unit-normalized balanced outlet pairs at the read, unchanged internal fractions, and the same two transverse coordinates $x,y$ for both winners. Use C's matched two-mode direct and harmonic port law with this timing equipment installed. The axial means are $rd$ and `Modes.identity` yields $x^2+y^2=1-d^2$. Real aligned amplitudes $\sqrt{(1+rd)/2},\sqrt{(1-rd)/2}$ are one analytical instance. With common phase and holding, averaging the two identical coefficients gives $V^2=15/16$. `timed_scan` checks the scan extrema under those hypotheses. The joint calibration sum is then $D^2+V^2=3/2$, whereas $K^2+V^2=1$ and the robust bound of C holds. The timing clue changes transfer between preparations. It need not improve prediction on the balanced launch.

## Physical boundary

A mathematical stopping time alone supplies no accessible clock. The reader needs a clock reference, coupling, sufficient resolution, memory and a route that delivers the sign and timestamp before the late choice. Delays require a common hold through the deadline. If acquisition adds a tap, uses energy, introduces noise or changes phases, repeat the direct and unsorted scan calibrations with that coupling in place. Charge phase compensation, storage work, release and reset. Retain losses, late signals and any informative absence of a record. Coarser timing means a different observable alphabet. Longer dyadic comparisons require correspondingly longer holding and finer share control. No duty to lose interference, free access to timing or physical selection of the winner law follows.

For a single clean check of the entire comparison, use the module order of [A](A.md#kernel-check), [B](B.md#kernel-check), [C](C.md#kernel-check), then D, compiling each source once. B is independent of C and D given A.

## Kernel check

Use the distribution, clean directory and commands in [A](A.md#kernel-check) and [C](C.md#kernel-check). Add the following sources from the same revision and continue there.

```sh
LEAN_PATH=. lean -DwarningAsError=true -j1 -M3000 -o Competition.olean Competition.lean
LEAN_PATH=. lean -DwarningAsError=true -j1 -M3000 -o Retained.olean Retained.lean
LEAN_PATH=. lean -DwarningAsError=true -j1 -M3000 -o Clock.olean Clock.lean
LEAN_PATH=. lean -DwarningAsError=true -j1 -M3000 -o FirstHits.olean FirstHits.lean
LEAN_PATH=. lean -DwarningAsError=true -j1 -M3000 -o Examples.olean Examples.lean
LEAN_PATH=. lean -DwarningAsError=true -j1 -M3000 -o Dyadic.olean Dyadic.lean
LEAN_PATH=. lean -DwarningAsError=true -j1 -M3000 -o ReadTimes.olean ReadTimes.lean
LEAN_PATH=. lean -DwarningAsError=true -j1 -M3000 -o TimedRead.olean TimedRead.lean
LEAN_PATH=. lean -DwarningAsError=true -j1 -M3000 -o Comparison.olean Comparison.lean
```

| File | Source SHA-256 | Combined output SHA-256 |
|---|---|---|
| [Competition](Competition.lean) | `d27b3aad89e0b1b6384b9aef7d8b6b8a11155044aa29fa32ea1c238eabe7401c` | `917d1935c08e216b0f0e49b23e9f82da18accaed6678bf77ee4821ee3726e081` |
| [Retained](Retained.lean) | `d44d39e46b863c30d1b0ae37aaca9fa4550c217be109dde7022da67a0abfb97c` | `14e64049f6f4dc95b02602e802b6bdffa4940fee28c97b4e3cbd2e68fb0d7b1c` |
| [Clock](Clock.lean) | `5d1657da605059741975e81363007ca30927422541a3335d71d9e1c525f08f39` | `a2f6e7ae6f0fffaf28e208c57ef0f21ac9c1cd15e9ef3cd7a08c1de7e050353e` |
| [FirstHits](FirstHits.lean) | `35d760732374f3e9aeff23d03fe119496858e8e7a285c23be41b0d6e53acde0a` | `bd8e868842b0025eab892f0d8ff9e6cf34dbd32d65587299ade372a152e6e620` |
| [Examples](Examples.lean) | `8611fca80ee2b16fa2b0f4f1ed85fc017a470a250f4ef55ee157e83c8d6eedb8` | `a72794a9b297902324b4b14b990a078b9206fb70bf1db469c95b51e39123bd2c` |
| [Dyadic](Dyadic.lean) | `d6732d90b8be37c06ec23897d2462ff35b1b791dc5bb91e8c9d1b32d181ef5b9` | `d8fa71ab7ec90a70eb8ced8621f607bbebbe1832e96a19e1ef0bf86446a86af7` |
| [ReadTimes](ReadTimes.lean) | `83ffabf94e3fcc6865b640b6a1885bbca023137980bdf790435f8fa92adcb686` | `fb8affddfc2d3d83a098f6ac15a167ac7b4aa69bdae26ef0acd7a1319b3275ef` |
| [TimedRead](TimedRead.lean) | `68032f429dd1dab317c758e26d18bf232cad2afd31079bc6907a639479024c18` | `936586e306ded2a04eecb5da07bb3794324d0eba3f8c7cfa87de100e49fe4bf9` |
| [Comparison](Comparison.lean) | `eb9fe89bf1823e3ae8a2e217318eb347d99c29a093ea0fd43ae39780c93c30da` | `8ab9c5c30e35dc62271dea5e0ae815d70f570ea350578242203e6706fd2a63d9` |

Each final command exited with status 0. The `#print axioms` commands name the principal declarations.
The reports list exactly `propext`, `Classical.choice` and `Quot.sound` for `Records.Race.ratio`, `Records.Race.drift`, `Records.Race.ratio_difference`, `Records.Race.criterion`, `Records.Race.interior`, `Records.Race.neutral_cases`, `Records.Race.empty`, `Records.Race.complete_split`, `Records.Race.readout_normal`, `Records.Race.balanced_direct`, `Records.Race.Held.axial`, `Records.Race.Held.circle`, `Records.Race.Held.visibility`, `Records.Race.squared_normal`, `Records.Race.bias`, `Records.Race.biased_normal`, `Records.Race.biased_laws`, `Records.Race.biased_control`, `Records.Race.biased_visibility`, `Records.Race.tick_bounds`, `Records.Race.tick_mean`, `Records.Race.neutral`, `Records.Race.blend_pay`, `Records.Race.accounting`, `Records.Race.coverage`, `Records.Race.residual_bounds`, `Records.Race.first_column`, `Records.Race.later_column`, `Records.Race.column_nonneg`, `Records.Race.lower_half`, `Records.Race.upper_half`, `Records.Race.midpoint`, `Records.Race.midpoint_done`, `Records.Race.launch`, `Records.Race.endpoint_table`, `Records.Race.quarter_table`, `Records.Race.controls_stop`, `Records.Race.continuing`, `Records.Race.history_eq`, `Records.Race.complete`, `Records.Race.single_side`, `Records.Race.final_split`, `Records.Race.winner_law`, `Records.Race.pair_tail`, `Records.Race.joint_law`, `Records.Race.comparisons`, `Records.Race.endpoint_read`, `Records.Race.quarter_read`, `Records.Race.stamped_laws`, `Records.Race.stamped_normal`, `Records.Race.calibrated_pair`, `Records.Race.distance_pair`, `Records.Race.timed_visibility`, `Records.Race.timed_axial`, `Records.Race.timed_failure`, `Records.Race.timed_test`, `Records.Race.timed_scan`.

These are local checks of the displayed implications. Independent review and clean replay are separate checks.
