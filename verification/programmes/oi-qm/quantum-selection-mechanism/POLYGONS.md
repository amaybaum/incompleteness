# The same two successes without a disk

An alternative to the circular speed budget. This comparison keeps the **same detection rule**, arbitrary timing and all the readers of [FRONTS](FRONTS.md). It varies a feature of ordinary motion. The result is a warning about using two favorable tests as a selection theorem.

## Equal edge time

Use a centrally symmetric regular $N$-gon $K$ in physical velocity space, for even $N\ge4$, vertices $v_j=(\cos(2\pi j/N),\sin(2\pi j/N))$. Unit speed now means **gauge** speed in $K$. The carrier moves with velocity $V(s)$ running around the boundary, one time unit per edge, linearly along each edge. Phase is modulo $N$. In ordinary coordinates the force is piecewise constant, with prescribed switching at corners. Every point on the boundary can be prepared, or reached by waiting. It is a deterministic continuous flow on velocities and preserves uniform boundary arclength. It also preserves sector area per unit time about the origin. The mean velocity over one turn is zero. A period restores position.

The expanding region uses the very same $K$, covering $x+tK$ after elapsed time $t$ from a seed at $x$. This anisotropic propagation speed is a physical input. The torus, uniform position conditional on the entire tuple of label, phase and reader resources, access boundary and consumption are unchanged. By the polar argument in RIGIDITY the contact density is still (1), now with the gradient in $K^\circ$. For normal $k$ the line spacing in time is given by dividing the periodic linear coordinate distance by $M H_K(k)$, where $H_K(k)=\max_{v\in K}k\cdot v$. The limiting read is $k\cdot V(s)/H_K(k)$ at any desired time. Dense rational directions and sign changes realize the polar boundary in closure.

For flat faces, convergence of nearest-point gradients can fail. Here is a justification independent of that issue. Replace each grating by increasingly fine point nets. Arrival times converge uniformly by the triangle inequality in the gauge. Gradients are uniformly bounded and converge weakly against smooth tests by integration by parts, hence against every integrable weight by density. In (1) replace the continuously varying velocity factor by its uniform limit first, then use the fixed signed-side weight of the intended grating. Thus finite point arrays approximate the stated read, even if many points minimize the arrival time. The upper bound below allows the *entire* contact record.

## Exact score classification

For phases separated by $r$ edge times, $0\le r\le m=N/2$, define

$$
 F(r)=\max_s\|V(s)+V(s+r)\|_K.
$$

**Reduction.** The supremum over exactly parity-hidden codes is

$$
 p_N=\tfrac12+\tfrac18\max_{0\le j\le m,\ j\ {\rm integer}}[F(j)+F(m-j)]. \tag{P}
$$

Indeed, a binary read has a constant bias plus an average of polar functionals of the velocity at various times. In (1) each integrand for the nonconstant part has coefficient in $K^\circ$. Integration uses the input-independent area measure, even though the physical arrival distribution depends jointly on position and velocity. Each of the two queries can therefore be bounded by optimizing its own time and polar functional. Dropping the parity condition for an upper bound, for these two fixed reads choose an optimal phase separately for each sign pair. Opposite pairs can be taken antipodal, since the time paths are opposite. Such a choice in fact hides parity for all probes. For the remaining two phases at separation $r$, optimize the first read on the sum, the second on the difference. The difference maximum is $F(m-r)$ by antipodality and reversal of the order of the pair. These maxima are both approachable since the waits can be chosen independently modulo a period in the alternative experiments. No joint measurement has been assumed.

At fixed $r$, between every two successive vertex passages of either argument the sum is affine in $s$ and its gauge convex. A maximum is reached at a vertex passage. Symmetry and reflection reduce it to $\|v_0+V(r)\|_K$. This is convex on each unit interval in $r$, and so is the sum with $F(m-r)$. Hence the integer maximum in (P).

Write $x=\pi/N$. A nonzero vertex sum has Euclidean length $2\cos(jx)$ and points at a vertex for even $j$ or at a face midpoint for odd $j$. Thus

$$
 F(j)=2\cos(jx)\begin{cases}1&j\text{ even},\\ \sec x&j\text{ odd}.\end{cases}
$$

This also gives zero at $m$.

* If $8\mid N$, the two factors are identical and $N/4$ is even. The sum is $2\sqrt2\cos((j-N/4)x)$ times the common factor. Even indices attain at most $2\sqrt2$, with equality at $j=N/4$. The nearest odd indices are one unit away, so the secant can at most cancel the cosine loss. **Exactly the quantum score** $q$ results.
* If $N$ is divisible by four but not eight, the central integer is odd. The sum there is $2\sqrt2\sec x>2\sqrt2$. At $N=4$ the score is one.
* For odd $m$ take an integer nearest $N/4$. With $b=x/2\le\pi/12$ the sum divided by $2\sqrt2$ is at least $\cos b+(\sec x-1)(\cos b-\sin b)/2$. This exceeds 1 since $\sec x-1\ge 2(1-\cos b)(1+\cos b)$ and $(1+\cos b)(\cos b-\sin b)>1$.

This class was chosen for a tractable comparison. There is no law of nature here that picks multiples of eight. The Euclidean coordinates used to specify the polygons make their construction simple. They give neither Euclidean read constraints nor linear motion of the operational state.

## What the benchmark misses

For $8\mid N$ use opposite horizontal directions. A quarter-period wait changes their horizontal binary contrasts to zero, a second exchanges them, and the complementary wait undoes any partial turn. Intermediate contrasts vary continuously. Waits compose, with no second read or resetting. This passes the same two-alternative interference control as the circular world, though the angular response curve differs. A calibrated clock and horizontal grating already compare $\cos(\pi/N)$ in the circular case to $\cos^2(\pi/N)$ in the polygon after half an edge from a horizontal vertex.

**An equal-mean test.** Supply either the single midpoint velocity $V(1/2)$ or a fair mixture of the two neighboring vertices. Both have equal mean velocity and thus agree under all limiting instantaneous directional reads. Half an edge later the former is $v_1$, the second has mean $(v_0+2v_1+v_2)/4=\cos^2(\pi/N)v_1$. Reading along $v_1$ gives a probability gap $\sin^2(\pi/N)/2$. For eight sides this is $(2-\sqrt2)/8$, about 7.32 percentage points. In either world one can first match the midpoint arm to the endpoint mixture by randomly reversing its direction by a half period on a fraction of trials. The required fraction is zero in the polygon, and $(1-\cos(\pi/N))/2$ for the circle, where a pure midpoint on the chord is unavailable. Match by the measured means, using common release times and keeping both the preparation and randomization records out of the reader. Rigid turning preserves equal means. Comparing arbitrary initially equal read signatures therefore requires control of the preparation, independently verified instantaneous signatures and later measurements. The polygon alternatives were never equivalent under *all* future experiments.

**A sufficient extra condition.** Within this velocity class require only that two ensembles with the same instantaneous mean retain the same mean after every free wait. For a single pair of times this defines a map on the convex body of means. Mixing ensembles makes it affine, and antipodal motion fixes its center. It is linear and onto because the accessible boundary is covered, so it is invertible in finite dimension. A continuous nonconstant group in the plane then forces an ellipse by the moment argument in RIGIDITY. Conversely such linear transport always preserves the equality. For an odd circle flow, even requiring that the different *opposite pairs alone* keep agreeing is too weak, as shown by the warped turns. For a surjective circle flow with all directions, persistence of this latter equality forces oddness, since each pair must sum to a common vector and only reflection through the origin preserves the circle.

Thus a common kinematic and capture mechanism can produce both scores and mixing in many inequivalent worlds. The additional question is why time evolution should be unable to release any distinction hidden from the entire instantaneous directional apparatus. The specified mean is independently measurable. Defining a state by all future experiments would make that test vacuous.
