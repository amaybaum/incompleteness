# Strand D: which surroundings allow observers, and which keep the past?

**Verdict.** The claim is false as stated, in both halves. The sum of eps_i² does decide something: whether a mark made late in the world's life can be read from the whole field. An observer inside recovers nothing that has escaped, at any alpha.

## Set-up
Rule: x_{t+1}(i) = x_{t-1}(i)+x_t(i-1)+x_t(i+1) mod 2. State: two slices. Initial slices x_{-1}, x_0 have independent bits of bias eps_i = c(1+|i|)^(-alpha), c<1, alpha>0. The observer sees and changes the current slice inside W=[-R,R], R>=1. Their rule may be nonlinear, random and forgetful.
- P: initial window, everything read, all choices. A: both slices in W, plus memory. Y: the present field outside W.
- g(e) = 1-h((1-e)/2), h the binary entropy. g(e) <= e².

**Key identity.** l_t(i)=x_t(i)+x_{t-1}(i-1) obeys l_{t+1}(i)=l_t(i+1) for i>R, whatever is written in W. So the rule is two opposite shifts. The input from the right at tick t is x_0(R+1+t)+x_{-1}(R+t); the left is the mirror image. Ticks use disjoint initial bits. Input bias is a *product*, eps_j eps_{j+1} ~ c² j^(-2 alpha).

## Part 1

**1. Nothing returns (proved on paper).** For any independent initial bits, any observer as above and t>=1: I(P_t ; everything the observer later sees | A_t) = 0.
*Proof.* Later inputs are fresh initial bits, independent of the window, past inputs and past coins. The future is a function of A_t, fresh inputs and fresh coins.
*Checks:* enumeration of all initial bits (R=1, t<=3), zero within rounding; no return in 300 random controls.
*Arrow:* the rule is time-symmetric. The arrow comes from independent, unread initial bits plus one-way escape. Independence is an extra premise.
*Limits:* on a ring, waves come back. In two dimensions it fails. With W=[-1,1]², flip (1,0) and undo the resulting flip at (1,1): outside site (2,1) changes at tick 2 and acts on W at tick 3 (exact).

**2. First half refuted when the observer is part of the one-to-one whole (proved).** Then H(P|A,Y)=0, so I(P;Y|A)=H(P|A) >= 2t - 2·sum_j eps_j² eps_{j+1}² - O(1) - H(A). With finite memory this *grows* like 2t for every alpha>0. Nothing is lost, only out of reach.

**3. Both halves refuted when the observer erases (proved, one step sketched).** Take the *absorber*: it sets the two outgoing waves to 0 and forgets its inputs. Put p_j=eps_j eps_{j+1}. Exactly (and checked by enumeration), I(P;Y_t) = 2+G_t, with

G_t = 2{ sum_{R+1}^{R+t-1} g(eps_j) + sum_{R+2}^{R+t} g(eps_j) - sum_{R+1}^{R+t-1} g(p_j) - sum_{R}^{R+t-1} g(p_j) }.

- G_t converges if alpha>1/2 and diverges if alpha<=1/2. The limit is strictly positive, because g(xy)<=x²g(y).
- I(P;Y|A) = 2+G_t-I(A;Y), and I(A;Y) tends to 2 (sketched; computed values to t=8 agree). For c=0.8, alpha=1 the kept information rises towards 0.60 bit.
- H(P|A,Y) = 2t(1-o(1)) for *every* alpha>0. So even for alpha<=1/2 the field does not determine the past.

**4. What is true at 1/2 (proved).** The observer tosses fair coins, flips the origin accordingly at ticks s+1..s+T, and forgets the coins. T>=2 is fixed and the whole field is given. As s grows:
- alpha<=1/2: the kept information about the coins tends to exactly **2 bits**, the parities of the flips at even and at odd ticks. The other T-2 stay hidden at every alpha>0.
- alpha>1/2: even the parities stay only partly readable.

*Proof.* Pull the field back to the start. A flip at tick s becomes flips of 2s-1 initial bits, filling |i|<s. Nearer than s the pattern depends only on the two parities. At most 4T bits lie farther out, each giving at most eps_s². For one flip, the best decoder's error lies between B²/4 and B/2, where B=product of sqrt(1-eps_i²) over the 2s-1 bits. B tends to 0 iff sum eps_i² diverges.

*Time needed:* s ~ (log 1/error)^(1/(1-2 alpha)), or a power of 1/error at alpha=1/2. *Room needed:* a width of about 2s at one moment. For c=0.8, alpha=1 the error stalls at 0.074±0.002 (simulation).

A mark at a *fixed* time never becomes certain: waiting changes nothing under a one-to-one law, and only finitely many initial bits differ.

**5. Generality.** For any linear one-to-one rule and independent bits with |eps|<=c<1, a known mark that pulls back to the initial sites D is certain in the limit iff the sum of eps_i² **over D** diverges (Kakutani's criterion). D depends on the rule:

| rule | D for one flip at age s | threshold for a late mark |
|---|---|---|
| shift | one site | never certain; information g(eps_s) → 0 for all alpha>0 |
| this rule, 1D | 2s-1 bits | alpha=1/2 |
| same rule, 3D | (6^(k+1)-1)/5 bits at s=2^k | guess: log2(6)/2=1.29 at these ages, not 3/2 |

For the shift with a fresh coin each tick, the total kept about coins after T, sum_{s>T} g(eps_s), tends to 0 iff alpha>1/2. This may be the true core of the first half.

## Part 2
**Question.** An attempt at tick tau succeeds if W then shows a given pattern (m=2(2R+1) bits). It lasts n ticks if the inputs avoid a given set of fatal sequences. Counting all attempts, do successes select surroundings, or what these keep?

**6. Answer (proved for the 1D rule).**
- *Forming selects nothing late:* its probability tends to 2^(-m) for every alpha>0 (window parities pull back to products of eps tending to 0).
- *Lasting selects only through the inputs.* Compared with a fair-coin surrounding, the largest possible gain over all survival rules is product(1+eps_j eps_{j+1})². It stays bounded for all n iff **alpha>1/2**, and then tends to 1 for late formation.
- *From inside*, waiting for ever tells the surrounding from a fair-coin one iff **alpha<=1/4**. For the shift these two thresholds are 1 and 1/2.
- *Selection never rewards keeping the past:* by claim 1, survival after t depends on A_t and fresh inputs, not on what the outside keeps.
- *Size of the difference:* success with probability p changes the law of the initial world by exactly log2(1/p) bits, all within radius R+tau+n.

*Example* (R=1, fair coins, death when both inputs are 1, n=20): p=2^(-6)(3/4)^20=4.96e-5: 20,200 attempts per success. Inputs of survivors carry 31.7 bits, against 40 overall; with the absorber the outside keeps none of it, given A. Gain over fair coins at c=0.8, tau=1, n=10^4: 29.7 (alpha=0.5), 1.60 (0.75), 1.15 (1).

**7. Finite initial reach.** Yes for each given formation: finite speed makes a pattern at tick tau a function of initial bits within R+tau. OI alone does not give finite speed. Waiting times are unbounded, so no common bound covers all attempts. If the initial bits are correlated, so may be the distant ones with the observer.

## Strongest objections
- Splitting into two shifts is special. Claims 1 and 6 fail or are open in higher dimensions.
- Independent initial bits are assumed, and carry the arrow.
- Claim 4 assumes a noiseless reading of the whole field. The direct decoder adds about 2t present bits, so noise ruins it.

## Failed or dropped
- My first irreversible observer lost nothing in short runs; I replaced it.
- Simulated error rates below 1e-4 are unreliable and not used.
- No Lean.

Programs: `*.py` here.
