# Which calibration survives a second reading?

**At six angles, preserving the individual response curves leaves at least 25 percentage points of distinguishability between some nominally equivalent mixtures. Requiring complete equivalence of the two-bit outputs instead costs at least 25 points on some second marginal. Both endpoints occur as actual pairs of scalar lattice readings.**

The first cost measures information about how the source was prepared. The second compares the second output's probability to a separately calibrated single use. A shift in that probability need not be caused by a first interaction disturbing a physical object. Programmed, context-dependent readout can shift it too.

## A test using six orientations

Number the source orientations $s=0,\dots,5$ in steps of 30° modulo 180°. A single read at setting $j$ clicks with probability $p_{s-j}$, where

$$
p=(1,3/4,1/4,0,1/4,3/4).
$$

At each center $i$ compare two preparations. The first chooses $i-1$ or $i+1$ fairly. The second chooses $i$ with probability $3/4$ and $i+3$ otherwise. No record of that choice is supplied to the reader. Every single setting gives identical probabilities on these mixtures. This is the source version of the [offset calibration](choice.md#a-test-with-no-trigonometric-weights), using complementary responses for the antipodal source. Here we ask whether that equality holds for the **whole observed pair**.

Take settings 0 and 2 in that order. Let $Q_s$ be any binary pair law with exact first marginal $p_s$. Define the mixture difference operator, second marginal error and distinguishability by

$$
L_i f=(f_{i-1}+f_{i+1})/2-(3f_i+f_{i+3})/4,
\quad d=\max_s|\Pr_s(Y=1)-p_{s-2}|,
\quad e=\max_i\tfrac12\|L_i Q\|_1 .
$$

Thus $e$ is the largest difference in probability of any event on the two recorded bits between the two mixtures, maximized over the center. No assumption is made about independence of the two readings. Their common joint law for each source is essential.

At center 1, when $d=0$, each source in the first mixture has one certain click and another with probability $1/4$. Disagreement occurs with probability $3/4$. In the second mixture both individual probabilities are $3/4$ for one source and $1/4$ for the other. In either case at most half the pairs can disagree. The resulting gap is at least $1/4$. The [phase scanner](choice.md#two-reads-on-one-run) attains it at this center.

## Exact trade-off

The smallest possible $e$ given an upper budget $d$ on the marginal error is

$$
\boxed{\max\{0,\ 1/4-2d,\ 1/8-3d/4,\ 3/40-3d/10\}.}
$$

**Lower bound.** Average any feasible family with the family obtained by shifting the source by three and flipping both outputs. Convexity cannot increase either cost. Now second click probabilities have the form $(x,y,z,1-x,1-y,1-z)$. Disagreement probabilities repeat $(u,v,w)$ twice. The first marginal entails

$$
u=1-x,\qquad a=5/4-y-v\ge0,\qquad b=w-z+1/4\ge0.
$$

Indeed disagreement is at most the sum of the two miss probabilities and at least the absolute difference between the click probabilities. The mixture differences of a second click at center 0 and of disagreement at centers 1 and 0 are respectively

$$
g=1/4+(y-x-z)/2,\qquad H=(u+w)/2-v,\qquad J=(v+w)/2-u.
$$

Each lies between $-e$ and $e$. Three combinations therefore give

$$
\begin{aligned}
e&\ge H=y+(z-x)/2-7/8+a+b/2,\\
e&\ge (H-g)/2=y/4+z/2-9/16+a/2+b/4,\\
e&\ge (H-J-3g)/5=3(z-3/4+a)/10 .
\end{aligned}
$$

Substitute $x\le1/4+d$, $y\ge3/4-d$ and $z\ge1-d$. This proves all three lines independently of any numerical optimization.

**Attainment.** In the next table each entry in the last three columns gives the counts for outcomes 11 and 01, in that order. Divide by the denominator. The first marginal fixes the remaining entries. Shift by three and flip both outputs to complete the six rows.

| $d$ | $e$ | Denominator | Source 0 | Source 1 | Source 2 |
|---:|---:|---:|---:|---:|---:|
| 0 | 1/4 | 4 | (1,0) | (2,1) | (1,3) |
| 1/10 | 1/20 | 20 | (7,0) | (8,5) | (5,13) |
| 1/9 | 1/24 | 36 | (12,0) | (14,9) | (9,23) |
| 1/4 | 0 | 4 | (2,0) | (2,1) | (1,2) |

The [exact rational replay](bounds.py) verifies both costs at every vertex and checks the affine identities on a basis. Mix neighbouring protocols independently of the source. Convexity and the lower bounds give equality on every segment. The intermediate witnesses are probability laws. Direct lattice checks below cover the two endpoints.

## Two echoes at the endpoints

The [echo replay](echo.py) uses the [previous count construction](../physical/table.md#reading-a-subset-of-counts) twice in a run. It uses $q=8$ and a flat background at 3. A source in $0,\dots,5$ and a separate uniform symbol $r$ in $0,\dots,3$ write $36s$ and $9r$ pulses in separate blocks. Write $n=4s+r$. The record is at $-36n$. The two programs have identical writes and first probe train. Only their second probe train differs.

The first answer is one for the first $4p_s$ symbols in each row. Among those symbols, use the first count in the appropriate table entry for outcome 11. Among the remaining symbols use the second count for outcome 01. Each accepted subset for a read has twelve indices. Use the earlier lag formula separately for each subset with $K=23$, $M=1688$, and base lags 20112 and 35448. Both trains and both sets of data are prepared from the start. No in-flight choice of the second setting is claimed.

Within each train the old proof applies. Across the trains the lag gap exceeds $6M+120$ and is 8 modulo 12. Thus all inter-train crossings are farther upstream than the sample by over 20 layers, whereas all within-train crossings are downstream of it by at least 32 layers. Earlier echoes therefore cross the later incoming probes only after passing the sample. Those crossings preserve the later incident waves. At $w=-1688$ the two raw events at ticks **25164 and 40500** have values 3 or 5, used as 0 or 1. The axial reduction is exact since transverse contributions cancel. The replay advances every active step for all 48 histories, checking support, range, both samples and the recorded oscillator at both times.

The second program preserves the mixture equality on those two samples. Other observations can still distinguish the mixtures. In particular, the counter contains the index. Its position is a perfect discriminator if available. Nothing here shows irreversible loss of that information or proves that a real observer is confined to the chosen samples.
