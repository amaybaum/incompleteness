# C. One detector, one physical action and the limits of finite simulation

**Goal link to #1973 and #2141.** Ask whether restricting all evidence to achievable outcomes of finite apparatuses makes one finite state space sufficient for every allowed experiment. The experiment below has one terminal bit. It requires no retrospective access to a transcript and no observer holding all the answers. This is an engineered reversible lattice model. Implementing this specific ring in the rounded rule or in cosmology is open. The separate Contact study realizes the same one-question task by a different mechanism in the binary rounded rule.

## Which resources stay fixed?

| Physical restriction | Consequence |
|---|---|
| A fixed finite set of circuit components, finite alphabets, allowed programs and bounded duration, with all inputs included | The finite joint configuration and a step counter simulate every allowed experiment. The counter can be omitted for autonomous rules. For a bounded experiment tree, storing the full visited prefix also gives a finite table of conditional probabilities. |
| A fixed two-bit detector with an independent question, served by a finite but extensible carrier | Every trial is finite. No single finite classical machine is adequate for all lengths, even with random transitions and a fixed error below one half. |
| The question is fixed in advance and the preparation can depend on it | One can store the requested bit alone. This simulates that one test and evades the common-state requirement below. |

A resource limit that is finite for each apparatus need not be uniform across apparatuses. A bound on how many preparations can be identified in one measurement is different from a bound on how many distinct preparation responses a common simulator must support.

## Finite physical experiment

Use a ring of N+1 moving slots carrying four binary tracks each, and a stationary station with pointer P and target Y. A time step scatters the passing slot at the station, then shifts every slot by one site. The incoming slot holds data x, write command w, use command a and a blank or waste bit h. The fixed scatter first toggles P by w AND x. If a is set, it toggles Y by the updated P and exchanges P with h. The gate is reversible on all inputs, including occupied waste slots. The circuit uses finite-range synchronous updates. The timing resource is the ordered physical train and the update clock.

Load a binary word of length N into the data track before attaching an independently chosen command track. The data and controls can be carried by separate synchronized tracks meeting at the station. Use one mark w on the desired slot j, then one use command a on slot N+1. All other entries are zero. The pointer and target start blank. Physical preparation consists of loading the finite bit pattern and command markers at their sites, allowing preparation time before the free run. It can be done by local swaps with supplied setup bits. The choice of j need not be instantaneous or made at a distance after launch. The test requires the *same* preparation for every independent command. The initial contents, synchronization, layout, clean waste, and isolated deterministic operation over the deadline are resources.

On arrival of the mark the station stores exactly bit j. Later data alone do nothing. At tick N+1 the stored bit controls a distinct target, and the pointer returns to blank. Setting the pointer to the opposite value just before use reverses the target, even at fixed final slot. The target can be used as a switch. The spent bit survives on the outgoing track. The target must be swapped into a fresh register before reuse, and the carrier must be reloaded or removed. The cycle consumes no uncounted empty tape. The running cost before any reload is N+1 ticks and 4(N+1)+2 circuit bits excluding loaders. Neither arbitrarily large hardware nor immunity to noise is a consequence of OI.

## How many states are needed between preparation and choice?

Cut the simulation after preparing x and before providing the independent question j. The only data-bearing resource crossing the cut is a classical state Z with K possible values. Allow arbitrary randomized encoding given x, arbitrary stochastic decoding given Z,j, fresh local randomness and, in a generous variant, a shared setup U independent of x and j. If a surviving tape, earlier timing, or inaccessible controller influences the answer through another route, it belongs in the cut. A shared random setup requires physical registers too. Charging only K when U is free gives a lower bound even for this more permissive model. Future commands cannot refer back to x. This is a test for a common classical stochastic realization, not a lower bound on the pointer size alone or a bound on quantum encodings.

Let ε be the largest total variation error in the terminal target law, over all x and j. This is exactly the probability of the wrong bit. With binary entropy h₂, for ε < 1/2,

    log₂ K ≥ N (1 − h₂(ε)).

**Proof on paper.** For comparison choose X uniform and independent of U. For each j the most probable value of X_j given Z,U has average error at most ε, since it does at least as well as the proposed decoder. Hence H(X_j | Z,U) ≤ h₂(ε) by binary concavity. Subadditivity and the chain rule give

    N − N h₂(ε) ≤ I(X ; Z | U) ≤ log₂ K.

There is no requirement to perform all N measurements on one preparation. Each alternative command has a physically specified test with its own setting. At zero error K = 2^N is achieved by retaining the data train with the setup fixed. At ε=1/2 a fair coin suffices for the approximation criterion. A hard cutoff N ≤ Nmax leaves a finite model. For example a bank indexed by all binary words of lengths through Nmax works at the cut and has a finite physical realization by bounded storage and routing. To rule out a proposed K it suffices that a compatible N with N(1−h₂(ε)) > log₂ K is physically available. A cosmic restriction could prevent that test.

### Exact finite error trade-off with independently shared setup

For 1 ≤ K ≤ 2^N define D(N,K) as the minimum over K binary centre words of the mean Hamming distance of a uniform word to its nearest centre. The least worst-case error with free independent setup is **D(N,K)/N**.

For a fixed setup, assign one deterministic prediction word to each Z by minimizing the conditional coordinate errors. This does at least as well on the uniform mean as any stochastic decoder. Encoding to a nearest centre can only improve the mean. Conversely, use a uniform mask and uniform permutation of the coordinates, shared between loader and receiver. Permute the masked preparation, encode by a nearest centre with fixed tie breaking, then undo the permutation and mask on the requested coordinate. For each fixed x,j the transformed input is uniform and independent of the position of j, so the error is exactly the optimal mean. This construction for finite N uses a finite lookup circuit and the specified initial setup distribution, potentially very expensive. The mask and permutation are independent of the input, shared through physical storage and charged separately. The optimum concerns only the between-stage alphabet with that setup allowed. At N=3 and K=2 it gives error 1/4.

A second derivation of the logarithmic bound uses weights a for each matching coordinate and b for a mismatch, a>b>0. For any K centres the sum of their product weights over all words is K(a+b)^N. The best centre's product weight averaged over uniform input is at least a^(N−D) b^D by convexity for an optimal code of mean distance D. Set a:b = (1−ε):ε using D ≤ Nε. This recovers the bound for positive ε, and exact reproduction requires all words.

### What if the shared setup must also fit in the K states?

With fresh private randomness allowed, **K ≥ N+1 is necessary and sufficient to beat blind guessing strictly on every test**, even if the amount of improvement can shrink with N. A fixed error margin still requires the exponential bound.

Associate to each state the vector of probabilities of answering one at the N settings. The vectors obtained from different inputs lie in their convex hull. If K ≤ N this hull lies in an affine hyperplane. Relative to the centre (1/2,...,1/2), that hyperplane misses a strict orthant. Indeed choose signs aligned with a nonzero normal to force positive inner product, and the opposite signs to force negative inner product. A constant inner product cannot do both. Correctness strictly above one half for every x,j would require all orthants. This rules out the K=2 three-bit example in the absence of additional shared setup.

For sufficiency give state 0 the all-zero response vector. State i from 1 through N answers one for question i and an independent fair bit otherwise. Write s_j=2x_j−1, W=2N(N+1), w₀=2N−Σs_j and w_i=w₀+(N+1)s_i. These counts are nonnegative and sum to W, since when s_i is negative the sign sum is at most N−2. Draw a state with probabilities w_i/W using a finite uniform W-valued preparation resource. The probability of one at j is (W−w₀+w_j)/(2W) = 1/2+s_j/(4N). The decoder thus acts correctly with probability 1/2+1/(4N). Both circuits can be implemented as finite Boolean lookup and controlled routing with supplied finitely distributed randomness. Scratch storage must be isolated or charged if it can later affect the answer. This is a cut-size statement, not a total equipment optimum.

## Evidence and scope

Equivalent.lean checks the local scatter and inverse, the pointer-mediated action, the result for any prefix and suffix, and finite integer Hamming profile identities and their budget implication. Ring scheduling, physical resources, convexity, entropy, randomization and the orthant argument are on paper. The entropy estimate is the classical random access coding bound. No novelty claim attaches to it. The command schedule and its cost are what make it applicable to this measurement question.

Run python3 -I -B equivalent.py. It checks 64 gate inputs, 3,586 word/setting trials through N=8 and both disabled-command controls in each trial, 14 small centre optimizations, the 48 shared setups of the three-bit example and 18,434 probability identities. Neither an arbitrary inaccessible transcript nor a post hoc indicator of a rare event is used as a physical observable.

Related literature on the coding questions includes A. Nayak, [Optimal lower bounds for quantum automata and random access codes](https://arxiv.org/abs/quant-ph/9904093), and K. Iwama, H. Nishimura, R. Raymond and S. Yamashita, [Unbounded-error One-way Classical and Quantum Communication Complexity](https://arxiv.org/abs/0706.3265). All reductions here are classical and proved directly.
