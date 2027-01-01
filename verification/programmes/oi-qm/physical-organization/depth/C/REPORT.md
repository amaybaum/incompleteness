# Fixed physical replies across horizons

Independent extension C · #2166 · 2027-01-01

## Main result

With fresh data and a fixed q-ary output digit admitting exactly two answer symbols, the usable volume of a full uniform reference field is only α=2/q per reply. This factor goes **inside** each argument of the preparation profile. It is paid once for a common sector in the sharp general comparison, not as a product over dates.

Let n be the number of scheduled trials, m=2n the number of counterfactual hits scored, H their total, and L the initial stock's sorted-mass profile. For a fair binomial variable B with m trials,

    E H ≤ sum over k=1,...,m of L(α Pr[B≥k]).                     (1)

The left side is the sum of the n pairs of all-attempt scores. The same formula applies with m=n to actual answers along a fixed command schedule. There is also a stronger method below using the true joint distribution of the two physical responses on a uniform field. It eliminates a spurious perfect-performance allowance in some cases even for a single trial.

On A's actual preparation and W's sparse prepared seed the stock is too concentrated for a uniform one-trial gap. A has a working late selector. For its full uniform family my independent bracket is about 6.39·10⁻⁷ through 0.001286, replacing the earlier sufficient and necessary bounds. See BRACKET.md for proof. W's repeated output is a running conjunction. After its first step the target of that construction differs from a fresh selector target. The theorem concerns fresh bits.

## Physical hypotheses

Take a full finite carrier of N stock configurations, including both slices, clocks, all physical controllers, references and waste. A blank ancillary tape is part of the stock from the start. Fix the schedule, ports and answer symbols in advance, including any externally prescribed command waveform independent of stock and data. Each fresh pair D_i=(X_i,Y_i) is independent uniform, independent of initial stock and the independent request sequence. Before request i there is a full acquired state C_i. At fixed data and external commands every transition is a permutation of the full field. In particular an output after its request is a coordinate of such a permuted field with N/q configurations per digit.

A further causal requirement is essential. **Once C_i is obtained no subsequent external input contains D_i again.** Later physical access to stored data is allowed inside the field. For the bounds it suffices that, given the fixed command schedule and later data, the next acquired state is a permutation of C_i and both would-be replies are functions of C_i and those fixed inputs with the stated balanced fibres. A new datum loaded simultaneously with the current request can thus be accommodated. Independent exogenous schedules can be fixed and then averaged. Internal branching, redesign, teams, response records and adaptive histories are allowed insofar as realized in these full permutations. An external sorter observing earlier states would need a separate account.

The q=8 update is invertible by subtracting the new current from the neighbour function to recover the old previous slice. Every prescribed input addition is invertible. A's schedule has the required cuts at time 1 just before its request in each trial. In W's revised live pipeline use each translated request cut before the simultaneous next-data and request offsets. The next data are among the fixed later inputs in the backward exposure. Their ports are four cells from the current output and cannot alter its two-tick query response. For the infinite cubic lattice use a finite padded torus for any specified horizon with all relevant backward cones embedded without wraparound. A uniform reference then concerns that finite field. Growing horizons may change the field and its initial preparation. No uniform law on all infinite configurations or free enlargement by prepared cells is inferred.

For initial probabilities p on the N stock states define L(t) as the sum of the tN largest masses with linear interpolation. Set b=log₂ N−H₂(p), entropy in bits. These use full alphabet capacity. The first packet's binary paired capacity required a separate source comparison. Here external data are injections by permutations of the stock, and no source passivity premise is needed.

## Proof of (1)

Let U be the uniform stock law with the same fair data, and P the actual stock law with those data. Condition on a fixed external command word. Under U the last acquired state is uniform independent of the entire data word, since every fixed word acts bijectively. Start there and expose data backwards. In the actual command experiment, the two counterfactual replies for the current trial are computed at its actual acquired state. Subsequent trials follow the actual command only. For each bit k of the current pair the validity indicator V_k is known before exposing that bit. A valid reply scores a fair hit and an invalid reply scores zero. The other fresh bit is still fair even after exposing the first. After revealing the pair, invert the corresponding previous transition to obtain the preceding acquired state. This works because later steps do not use an external copy of the preceding datum. For actual rather than counterfactual scores expose the unused bits as nuisance, or fix their whole word first.

At each score the unconditional reference probability of validity is α, even though conditioned on later history it can be zero or one. Let S be the total so far in this backward procedure. For any convex function φ on integer scores, let Δφ(s)=φ(s+1)−φ(s). Then

    E_U φ(S+hit)
      = E_U φ(S) + E_U[V Δφ(S)]/2
      ≤ E_U[(φ(S)+φ(S+1))/2] − (1−α)Δφ(0)/2.

The inequality uses S≥0 and increasing differences even if Δφ(0) is negative. The averaged translate is again convex. Equality holds in a comparison population with a common active sector of mass α, all other scores permanently zero and independent fair hits within the active sector. Induction from zero proves convex-order domination by R=I B with independent Bernoulli(α) indicator I. In particular every upper excess E_U(H−t)_+ is bounded by E(R−t)_+.

For any fraction r, the normalized sum of the top r fraction of a score list is the minimum over t of r t plus its average upper excess at t. Hence all top sums of H under U are bounded by the corresponding top sums of R. Under P the densities Np relative to U are repeated equally over data words. Sorting them decreasingly against the scores can only increase the mean, by the two-position exchange inequality. Summation by parts with the nonnegative successive differences of the sorted densities therefore bounds the result by the sorted pairing with R. Each unit layer k in that pairing contributes exactly L(Pr[R≥k]). This proves (1) for arbitrary real weights. An all-launch build penalty only lowers the resulting upper bound.

For fixed finite stock, dividing (1) by m gives limiting upper bound L(α)/2 by concentration of B/m around 1/2 and continuity of L. This is sharp as a general ceiling. Keep the top αN states in a valid sector, answer a balanced but data-independent digit there, and remain invalid elsewhere. Each fair question scores L(α)/2 at every date. The result for a growing stock requires a uniform estimate, given below.

### Sharpness and invalid extrapolations

For αN divisible by 2^m, allocate all m-bit strings equally within one active sector of size αN. At step i let the data permutation XOR D_i into its two designated bits there. Expose the requested resulting bit in the fixed physical coordinate, bijectively mapping that sector to the two valid fibres and its complement to the others. Undo the read permutation after scoring using the command only, leaving the data perturbation in place. All maps extend to permutations. The number of hits is the number of initially zero bits within the sector and zero outside. Assign stock masses decreasingly to this score. This attains (1) for the sum. It is an abstract permutation construction with freely configured control maps and initial assignment. No such arbitrary rewiring is established for the rounded rule. profiles.py checks a 64-state, two-trial example.

Convex order does not give a separate tail bound at every threshold. On eight uniform states with valid digits 0,1 let the two outputs be z and z−2 modulo eight. Their validity sets are disjoint. With two independent fair targets at least one hit has probability 1/4, exceeding the comparison tail 3/16. Conversely two successive replies equal to the same unchanged uniform digit give both actual hits with probability 1/16, exceeding the independent product 1/64.

An external controller choosing between z and z−2 after observing z can fold the eight states into 0,1,4,5 with equal mass. A later independent question can then score 1/4 from that register, exceeding the uniform benchmark 1/8. This uses a conditional external setting despite each fixed offset being reversible. A stopping rule waiting for the first valid digit on a cyclic counter likewise invalidates the prescheduled read. A second external data pulse can even undo the previous XOR after each answer and permit reuse forever. Each example identifies a missing condition. The theorem covers every fixed horizon separately, without optimizing a read time after seeing data.

## Using the actual joint reply table

Write c_d for the uniform mass of states where the ordered pair of physical replies equals the two prescribed digits for datum d. Put β=sum_d c_d, the probability both are valid. The marginal probability a particular target is correct under uniform stock at fixed data is 1/q. For one shot, conditional on d the fraction with two hits is c_d and that with at least one is α−c_d. The sharper exact restriction is

    A+B ≤ (1/4) sum_d [L(c_d)+L(α−c_d)].                         (2)

It is sharp given arbitrary per-data acquisition permutations, by assigning the largest masses to the highest score for each d. It can be stricter for prescribed additive inputs. The raw fraction of all-launch working builds is at most min_d c_d by the same injectivity. This uses actual physical reply digits and counts invalids as misses throughout.

For the live protocols the independent exact counts are

| schedule | denominator | numerator per equal valid pair | numerator per unequal valid pair | β |
| --- | --- | --- | --- | --- |
| A | 8⁷ | 131072 | 21846 | 76459/524288 |
| W, revised | 8¹⁹ | 11332564482071920 | 1824789682839908 | 3289338541227957/18014398509481984 |

A uses raw digits 4,2 and W uses 3,4 for displacements 0,1. For A, average over the four inactive neighbours' sum and the two selected arms and previous centre before the request. For W, place its read at the origin two ticks later. Write g=(−1,0,−1) and h=(0,−1,−1) for the possible +1 command sites. Among the six neighbours contributing one tick later only u=(−1,0,0), v=(0,−1,0), w=(0,0,−1) can change. Condition on current digits at g,h,O and (−1,−1,0). Each of u,v,w has three additional private neighbours. Marginalize their independent sums to find the three next-current differences, using the actual input wraps. Conditional on those currents' driving sums, their independent previous digits make all six next currents uniform under command one. Shift the three affected currents by the computed differences modulo eight for command zero. Sum over those six cells and subtract the conditioned O after rounding the final sum under each command. This explains 13 current and six previous digits and accounts for correlations through the shared centre. marginals.py checks both full tables, their symmetry and every balanced marginal.

### A stronger finite recursion

For each fixed final datum d, initialize a reference comparison score S with masses c_d at two, α−2c_d at one, and 1−α+c_d at zero. Moving backward one earlier trial at a time, let K be the number of valid counterfactual outputs. Its uniform masses at 2,1,0 are β, 2(α−β), 1−2α+β at that trial. Couple K with S by sorting both in increasing order on a common uniform interval, splitting ties as needed. Replace S by S+Binomial(K,1/2) with independent tosses. At the end sum L(Pr[S≥k]) over positive k and average over the four final d. This gives an upper bound for the cumulative score, using actual joint tables at each stage. These schedules have the same uniform table regardless of later data. If a different installation has a table depending on future data, use the corresponding conditional uniform marginal given the fixed final datum, averaging over the other later data.

To verify, suppose S already dominates the actual later total in convex order conditional on final d. For convex φ put f_k(s)=E φ(s+Binomial(k,1/2)). Each f_k is convex and f_k−f_{k−1} is increasing by averaging first differences. For any constants λ_k, the next convex expectation is bounded by the expected maximum of f_k(s)−λ_k plus E λ_K. The maximum is convex, so the upper bound remains valid replacing the actual later total by S. Choose λ₀=0 and λ_k−λ_{k−1} equal to the difference f_k−f_{k−1} at the S quantile where sorted K crosses into class k. Empty end classes may use endpoint quantiles. The differences are increasing and the two thresholds ordered, so the sorted pairing attains this maximum pointwise, also at ties. This establishes the induction, with fair tosses justified by backwards exposure. Sorting against densities works conditionally because the initial distribution is unchanged by fixing the last datum. This is an upper bound. Attainability of all the sorted couplings by one dynamics is open.

For illustrative stock uniform on 1/32 of its carrier, (1) permits a perfect first trial. Formula (2) gives mean scores at most 0.833336 in A and 0.851297 in W, rounded upwards. The four-trial recursion gives at most 0.753582 and 0.767832 respectively for the fresh-bit task. These hypothetical stocks are far less prepared than the supplied examples.

## A validity-sensitive preparation balance

Let H_k,V_k be the hit and validity indicators with h_k,v_k their means under the actual stock. Use the physical digit before optional build penalties here. For arbitrary real λ_k the reverse fair-coin property gives

    E_U exp Σ_k [λ_k H_k − V_k log((1+exp λ_k)/2)] = 1.

The logarithm in this display is natural. Multiply the conditional mean-one factors in backwards exposure order. Relative entropy of P to U is b log 2. For any statistic F with E_U exp F=1, the nonnegativity of divergence to the tilted law exp(F) U gives E_P F≤b log 2. Optimizing each λ separately yields

    Σ_k v_k [1−h₂(h_k/v_k)] ≤ b,                                 (3)

where h₂ is binary entropy and a zero-validity term contributes zero. If penalties can remove hits use λ≥0 and clip rates below 1/2 to 1/2. The argument also averages over independent command histories by including those in P,U with identical distributions. Thus validity costs can be retained explicitly even for a highly biased ensemble.

There is a stronger prefix form. Stop the calculation at any scheduled pair i. A statistic R of that last acquired state and the already fixed command schedule and subsequent input values is known before reverse exposure. Multiply the mean-one product by the likelihood ratio of the actual R law to its reference law. Conditional mean one for the original product implies the new product still has mean one. Equivalently condition the divergence calculation on R. The prefix sum in (3) can therefore be increased on its left by D₂(P_R || U_R). In particular one may charge distortion of the last joint validity table as well as the hit information, at any chosen prefix. One cannot sum this extra charge independently at every date by that argument.

For each counterfactual pair the mean number valid is the sum of its probabilities of one-or-more and two. At every fixed input word the underlying map is a permutation. Consequently

    Σ_k v_k ≤ W = Σ_i [L(2α−β_i) + L(β_i)].

This uses the actual uniform table for each stage and allows averaging such W over exogenous inputs. Since 1−h₂(x)≥2(x−1/2)²/log 2 by the second derivative, Cauchy–Schwarz in (3) gives

    E H ≤ W/2 + sqrt(W b log(2)/2).

A family with b=o(n) has mean fresh-pair score at most W/(4n)+o(1), even with enlarging carriers. For a fixed joint table and fixed profile this asymptotic ceiling is sharp over arbitrary permutation machines. Put the heaviest masses in the both-valid region first, then in the single-valid regions. Keep the original state by undoing each read without recording data, so fresh guesses have probability half whenever valid. This uses no further physical gate in the argument, only freely specified reversible permutations. The actual rounded installations may satisfy stronger limits. The bound leaves open indefinitely growing prepared tapes, with their supply charged.

## Independent controls, limits, replay

calibration.py uses batched full periodic arrays with six translated grids and explicit input additions, independent of A's code paths. In A's side-16 order (aware, E, b, reserve), 16 configurations times all 64 ordered fresh triples were checked at spacing five. The record at S and resulting marker at Z are (4−E,4) when informed and (3+b,3+E+b) otherwise. Per reserve value, recognition and first all-launch readiness agree at 4/4 versus 2/4. The informed first hits are 16/16 per command. Uninformed hits are 13/16 per command with three invalids. The reserve makes every second response correct. Without it each command hits 16/32 with 16 invalids per configuration. Two-shot readiness with the reserve is 4/4 versus 2/4, without it zero. Both matched binary pulse choices score 2/4 per first command in each configuration. The independent side-8 damage replay has 220/252 perfect setups of which 94 are active changes, 962/1008 hits and 30 invalids per command. The replay uses the scheduled ports only. It establishes no manufacturing procedure or physical readiness test beyond A’s local record.

These results replace a loose family bracket and strengthen preparation counting for a prescribed reversible experiment. They neither supply physical recovery nor prove joint substitution for histories outside that experiment. Common, StrongLink, ThreeEven, no-covert, DerivedOI, PairFlowSourced, DenseUnitaryControl and KrausSoundExt remain open. The missing physical restrictions concern preparation, outside replay and admissible continuations, and the accounting depends on including every physical carrier. In particular a stronger counting inequality alone does not generate control.

The frozen source inventory admin/dfs.sha256 verified. Shared sources inspected were shares/leads/A REPORT.md and trials.py, feedback.py, renew.py, and shares/W/extension PLAN.md, second.md, Front.lean, chain.py, pipeline.py and pipeline.log. The tests reimplement A's calibration and damage and both uniform marginals. They do not recheck A's Lean, W's Lean, the full infinite-lattice relay or other devices. All arguments here are paper proofs except the stated finite enumerations and the following abstract induction.

Alphabet.lean proves the equal-population comparison using natural-valued convex test functions on finite lists and derives every integer upper-excess inequality. In Alphabet.Trace each reverse parent has two equal-weight children. Reorder their labels so the hit, when available, is second. The comparison has exactly the same inactive count at each step but only at zero scores. Starting with identical zero lists realizes the induction for (1). The physical exposure, sorting, entropy and stronger joint recursion are paper steps. The first attempt failed on reduction of zero-plus-one and lambda applications. Explicit simplification fixed it, retaining the original source and log. Final printed dependencies are propext and Quot.sound.

From dfs/C with Python 3, NumPy and Lean 4.33.0 on PATH run

    OPENBLAS_NUM_THREADS=1 python3 measure.py python3 -B calibration.py
    python3 measure.py python3 -B bracket.py
    python3 measure.py python3 -B marginals.py
    python3 measure.py python3 -B profiles.py
    python3 measure.py lean Alphabet.lean
    sha256sum -c SHA256SUMS

Compare results excluding timing lines to the namesake logs and Alphabet2.log. profiles.py includes deterministic counterexamples, the abstract sharpness construction and exact fraction calculations followed by decimal presentation. Runtimes vary. No external verify starts or project changes.

The timed child processes, including the failed proof, dependency probe and final replays, consumed 4.557473 CPU seconds in total. Allow 8 CPU seconds including wrappers, inventory and sealing. The replay outputs match except for timing lines.
