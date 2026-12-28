# The price of finding one faulty history

**D · #2092 · #1973 M4–M5.** The physical question is whether an observer can establish that the same apparatus acts as claimed on every admissible history. Two investigators derived the classical result independently from screened problems before comparison. The proposed hard-deadline inequality survives. These are worst-case certification bounds in specified access models. They imply no lower bound on the accuracy of a law of nature.

## 1. A precise reading of the proposal

Take $N=2^n$ complete histories. The same argument works for any positive finite N. One unknown h stays fixed. Before seeing the tester's private randomness the adversary may know the testing policy. The tester can randomize, remember, build tools, use all clean replies, adapt within and between trials and stop early. Let T be a hard integer run cap and $m=\min(T,N)$. Count all started attempts that can provoke a fault, including a successful one aborted before normal completion.

For each policy require one **healthy execution law** independent of h. Along a healthy path each run exposes at most one candidate for a first trigger, possibly none. For each h separately the actual execution can be paired with this law until and including selection of the first attempt at h. A credited detection requires an actual fault discrepancy after reaching h. No condition is needed on subsequent responses. This formulation also works if some attempts fail to reveal a fault.

For classical histories a sufficient physical condition is equality of the **conditional** transition and response laws along every still-avoiding prefix with the same available actions, including clock, nonarrival, construction, timing of resets, correlations and address selection. Draw the next healthy answer jointly whenever an attempt avoids h. This gives the pairing by induction. Conditioning on never having tried h need not give the same distribution for different h. Physical reset suffices only with the within-run condition. Persistent apparatus memory is harmless if the joint healthy law still exists.

### Counting argument and equality

Let S be the set of distinct addresses exposed through T on the healthy path. If $p_h$ is the probability of witnessed detection for h, then

$$
p_h\le\Pr_0(h\in S),\qquad \sum_h p_h\le\mathbb E_0|S|\le m,
\qquad \boxed{\sup_\pi\min_h p_h\le m/N.}
$$

No prior is assumed. In particular the hazard on a later attempt need not be at most $1/N$. If arbitrary histories can be tried and each true hit is immediately certifiable, choose a uniformly random start on a cyclic list and take successive distinct addresses, stopping on detection. Every address has uniform rank from 1 through N. One policy attains equality **simultaneously at every deadline** including zero. Equality of the guarantee forces all probabilities equal, full distinct coverage m almost surely and no lost witness on covered paths up to null sets. For deterministic paths with no random source the worst-case success before N is zero. An adversary choosing after seeing the tape can defeat a short sweep. Interchanging sup and min would permit addressing the fault directly.

The idealized reliable model has all attainable probability vectors $0\le p_h\le1,\ \sum p_h\le T$. Pack consecutive half-open intervals of lengths $p_h$ along the line starting at zero. Draw U uniform in $[0,1)$ and try words whose intervals contain one of $U+j$ for $j=0,\ldots,T-1$. Inclusion probability is exactly the length. This is a mathematical randomization and may require accurate control.

The finite trial, paths, arbitrary finite tape mixture, cap and attaining cyclic schedule are checked in [Search.lean](Search.lean). See [verification scope](VERIFY.md#d--calibration-with-one-classical-history-per-run). The physical reduction and the results below are paper proofs.

## 2. Deadlines, expectation and unequal access

Write H for first certified detection, infinite on failure. Average the bounds on $\Pr_h(H>t)$ over **one fixed uniform distribution on h**, then sum in t. Worst mean is at least $(N+1)/2$, attained by the cyclic sweep if N runs are permitted. Any hard cap below N makes this uncapped worst mean infinite. Summing only t below T gives the optimal worst capped waiting time $m-m(m-1)/(2N)$. Summing a different worst target at each t would be invalid.

**Actual expected spend** is a different constraint. Allow giving up and zero attempts. Impose a hard cap T and expected spend at most B separately on each faulty instance. The sharp guarantee is

$$
\min\{m/N,\ 2B/(2N+1-m)\}.
$$

On a healthy tape covering k words, the ith newly covered word costs at least i actual runs to reach. The other $N-k$ words cost at least k runs each. Sum the paired lower bounds to get $k(2N+1-k)/2\ge k(2N+1-m)/2$. Average and apply the coverage bound. For attainment mix stopping at zero with a length-m random sweep stopped on a witness, setting the sweep probability to the desired guarantee times $N/m$ for $m>0$. Without a hard cap take m=N, by truncation. The result is $\min(1,2B/(N+1))$. If the mean constraint is on the **healthy** execution the value is instead $\min(m,B)/N$ by coverage and mixing adjacent sweep lengths. With four candidates a reliable search can succeed surely for mean faulty spend 2.5 and fail to meet a three-run deadline.

* **Weights and costs.** For a prior maximize covered mass by the m heaviest words. Testing in descending probability minimizes expected rank by pairwise swaps. With differing positive word costs but fixed total budget, each path must lie in the feasible family of covered subsets. With arbitrary feasible subsets available, maximize the minimum inclusion probability over mixtures of such sets. This is a finite linear program. For a prior maximize the mass of a feasible subset. For general stochastic finite access replace set indicators by inclusion probabilities for deterministic healthy-path policies. These are exact for reliable detection. Unreachable words force guarantee zero. Charge prefixes if they expose candidates. If every run charges exactly n inputs, multiply run counts by n. A shared prefix or correlated fault family can change the family of covered sets.
* **Many triggers.** With any fixed s-subset of triggering words, $1\le s\le N$, the guarantee is $1-\binom{N-m}{s}/\binom Ns$ and the worst mean $(N+1)/(s+1)$. Average over uniform s-subsets, count the disjoint ones on every path, and attain with a uniform permutation. Sum the tails by the binomial summation identity. Arbitrary subsets differ from correlated families with a known common trigger. Cyclic shifts alone need not equalize subsets.
* **Random access.** Independent uncontrolled proposals of masses $d_h$ give $1-(1-\min_h d_h)^T$. One uniform proposal physically reused forever gives just $1/N$ for positive T. For acknowledged independent delivery probability q per attempt and arbitrary address choice, the value is $\mathbb E[\min(N,L)]/N$ for $L\sim\mathrm{Bin}(T,q)$. Retry the next word until acknowledged. The worst optimal mean for $q>0$ is $(N+1)/(2q)$.
* **Hidden misses.** Let each addressed hit succeed independently with probability q, otherwise behave exactly as healthy. Write $T=\ell N+r$, $0\le r<N$. Counts $c_h$ on the healthy path give no-hit probabilities $\mathbb E_0(1-q)^{c_h}$. Marginal benefits $q(1-q)^c$ decrease, so balance counts as evenly as possible. A cyclic sweep repeated from a random offset equalizes them in law. Optimal worst success is $1-(1-q)^\ell(1-rq/N)$ and summing these failure tails gives optimal worst mean $N/q-(N-1)/2$ for $q>0$. A permanent outage can give infinite mean at the same one-shot reliability.

## 3. What counts as evidence?

For a statistical decision with false-positive probability at most $\alpha$ in the healthy experiment, split on the healthy declaration event. On its complement only the covered words can have a different declaration. The sharp guaranteed power is bounded by
$\alpha+(1-\alpha)m/N$. Independent false declaration with probability $\alpha$ and otherwise testing reliably attains this in the ideal model. False declarations earn no credit under the original witness requirement. In a full-support noisy model every finite fault transcript may be absolutely continuous with respect to the healthy one. Then zero false positives entails zero power even allowing any finite stopping time, by a countable union. If identification by guessing is allowed, a healthy terminal leaf can name one more word. The reliable optimum is $\min(1,(T+1)/N)$ by guessing the next untested word after a random sweep.

**Attacks on weaker premises.** One stream `00110` tests all four length-two windows if overlaps are allowed. Charge four exposures. More generally L free addresses per run give $\min(1,LT/N)$ under full batching. A private mechanism that internally selects h can trigger on its first use while emitting nothing beforehand. For a subtler attack let N=4, h a two-bit word and R a fair two-bit mask retained between runs. A match always produces a genuine failure. On every nonmatching input except 01 return R, and on 01 return $R\oplus h$. Each isolated miss has the ideal uniform marginal. Try 00 then 01. If both miss, XOR the records and try the result. Every h gives a witnessed failure by run three. One shared hidden record has destroyed the required joint equality. A persistent fault that instead moves to avoid every proposal can defeat attainment. If the entire prefix including attempted address selection through the first exposure (or termination without exposure) can be coupled with mismatch probability at most $\delta$ for each h, the bound increases by at most $\delta$ by the union bound. Conditional per-step errors e permit $\delta\le Te$ at T steps.

## 4. What coherent calibration buys

Suppose the actual device offers a clean reversible call

$$
O_h|x,b,w\rangle=|x,b\oplus[x=h],w\rangle
$$

or identity when healthy. The answer registers can be controlled coherently, including signs $|\pm\rangle$. Free operations are independent of h. Count all calls, including the final witness, defined as using a fresh zero flag with immediate measurement of address and flag after the operation, without intervening processing. This requires a trusted way to check the discrepancy. With this exact interface the optimum at $T\ge1$ is

$$
\boxed{\sin^2\!\big(\min\{\pi/2,(2T-1)\arcsin(1/\sqrt N)\}\big).}
$$

At zero it is zero. This is unstructured search with one verification call.

**Upper proof.** A protocol with witnesses gives a guess with at least the same success after $k=T-1$ calls. Keep any earlier certified address and otherwise guess by measuring the intended final verification address. The fresh last flag would succeed with just that address weight. Pad with inert plus flags. Purify randomness, internal measurements and feedback in unused records for an upper bound. Introduce a uniform superposition of an inaccessible label h controlling the oracle. Compare to the identity experiment, where the label remains a product with the tester. Use the unit-sphere angle $\arccos\operatorname{Re}\langle u,v\rangle$ in the realification. Its triangle inequality follows by projection along the intermediate vector and Cauchy–Schwarz on residuals. Each controlled call on the healthy state changes its angle by at most $2\theta$, $\theta=\arcsin(1/\sqrt N)$, since the negative subspace (label equals address and minus answer) has weight at most $1/N$. The triangle inequality and common isometries bound the final angle by $2k\theta$. Projecting onto correct guesses gives probabilities p and $1/N$ with p the mean real success. Overlap is at most $\sqrt{p/N}+\sqrt{(1-p)(1-1/N)}$. Thus $\arcsin\sqrt p\le(2k+1)\theta$. The worst success cannot exceed p.

**Attainment.** Let $a=\min(\theta,\pi/(4k+2))$ and prepare
$|v\rangle=\sin a\sum_x|x,-\rangle+\sqrt{1-N\sin^2 a}|0,+\rangle$.
Follow each call by reflection $2|v\rangle\langle v|-I$. In the plane of $|h,-\rangle$ and the remaining component, coordinates $(\sin z,\cos z)$ advance to angle $z+2a$. After k iterations measure the address and verify. With inert weight present the final angle is exactly $\pi/2$, otherwise all address weight at h has minus flag. The one-address case needs just verification. Thus four candidates cost two calls for certainty. More generally the cost of certainty and the optimal worst mean are both of order $\sqrt N$, the mean lower bound by summing a constant times $\sqrt N$ early failure tails under the same uniform average over h. No exact optimum for the coherent mean is asserted.

### Limited coherent access to histories

Suppose every incoming query is a **classical mixture** of states supported on at most b addresses per component, $1\le b\le N$, even with the tester's entire quantum memory included. It is enough to impose this on the healthy trajectory. The subsets may change adaptively. Then optimal witnessed worst success for T positive is of order

$$
\min\{1,T^2/N,T\sqrt b/N\}.
$$

For the additional upper bound telescope along the healthy process. Trace distance contracts through the future faulty operations. In any one component let $p_h$ be the healthy weight on address h. The one-call trace distance is at most $2\sqrt{p_h}$ by purifying and bounding the vector change on that address. Summing over h costs at most $2\sqrt b$ by Cauchy–Schwarz. Average the components by convexity and sum over calls. The healthy witness probability is zero, giving average success at most $2T\sqrt b/N$. The unconstrained bound above provides the quadratic cap. A diagonal address marginal alone does not imply classical access. A coherent purification can retain phases between different addresses.

For a lower bound let $s=\min(b,\max(1,\lfloor T^2/16\rfloor))$. Search disjoint groups of s addresses, last group possibly shorter, in a uniform permutation. Each full group costs at most $2\sqrt s$ calls for exact detection when present, by the construction above. Use an inert plus address **inside the chosen group**. A group of one costs one. In absence the final check cannot falsely alarm. For $T\ge4$ at least $\lfloor T/(2\sqrt s)\rfloor$ full groups fit unless the whole search is completed earlier. The resulting covered fraction is at least a constant times $\min(1,T\sqrt s/N)$. Smaller T use individual trials. This proves the claimed orders and a constant-success cost $\Theta(N/\sqrt b)$. Coherently superposing the choice of group with a retained phase record need not satisfy the premise.

### Physical accounting

A literal bit oracle is its own inverse. If instead a reversible circuit computes the ordinary device output and garbage, one can sometimes compute, compare to a trusted specification, XOR the discrepancy into a flag, and uncompute. This typically costs a forward and inverse access with coherent control of the same apparatus, ancillary preparation and any which-history records. An inaccessible environment that measures the address can reduce the effective b to one. A different calibration mode need not test the ordinary wires at all. Mere reversibility somewhere in the world supplies none of these controls. The search estimate excludes state preparation, reflection, error correction, synchronization, comparator construction, width and storage. Even the full advantage leaves exponential dependence on n. Assuming a perfect coherent implementation to certify that very implementation would be circular.

The classical counting mechanism is elementary coverage. The coherent proof uses the rotation of Grover (1996), the query comparison method of Bennett, Bernstein, Brassard and Vazirani (1997), and the exact search benchmark of Zalka (1999). The limited-support calculation is a conditional specialization. No literature priority claim. Healthy behavior in a tested ensemble, implementation across all histories, and an observer's ability to certify either are three distinct questions.
