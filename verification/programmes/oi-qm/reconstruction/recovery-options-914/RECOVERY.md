# A test from powers, routes and receiver thresholds

**Conditional paper analysis for [#914][issue] and [#1723][access].** [Questions and assumptions](BASIS.md) · [Application](SERVICE.md) · [Decision](RESULT.md)

**Goal link (§A.47).** Which uses can an embedded observer preserve together while retaining a record? An option here is a single later act at one address. The test asks whether the **same committed state** can serve any specified member of a menu. Only one request is made.

## 1. Physical conditions for the test

There are finitely many registered, visible prefixes $p$ at the output of the write, before drawing recovery randomness. At each, fix the energy, paths, controls, clock and receiver calibration. Prefix identity is external to optimization. Require every relevant instruction to be available where and when used. In particular all pre-choice settings come from one program, consistent on indistinguishable histories. We require enough paid storage and communication to select any listed settings for that prefix and tape. The original holder must remain readable and intact during every allowed continuation, including an error or refusal. The live service also requires acquisition and use in routing. A comparison with a paid record substitutes its specified valid input at that stage.

For the ideal comparison assume reliable controls, delivery, powered closes and acts. Service still requires that the policy use these correctly. The address is chosen independently of the complete prehistory and all controller tapes **after** commitment. Only the advance solo can anticipate it by selecting a recovery program. The verdict concerns the complete access menu below. Suppress $p$.

1. Residual packets have a common temporal mode, calibrated relative phases and unknown common sign. In field units the energy of real amplitude $v$ is $v^2$. Each port $i$ has its own finite passive bank. Its input energy is $E_i\ge0$. All auxiliary field inputs start empty. Two-input rotations, known reversals, delay, matched terminations and attenuation by rotation into a load are available. Control supplies, the retained bit, helpers and clocks cannot inject a usable field. No connection can transfer stock between banks before their exits close.
2. Put a cut at the last commitment, before any independent choice. Count the outgoing lines $j$ of each bank, including memory capable of returning a field, paths already in transit, and a dump. Price shares at launch, charging even pre-cut line losses to the corresponding transmission. An irreversible earlier setting selects a line or a split. A later switch genuinely selectable in time leaves its input as **one** line, with different possible destinations. If a switch cannot await the choice, count separate destination shares only where the equipment can actually split that way.
3. A line has a dedicated path to a requested receiver $k$ when all required settings, closing times, travel and phase correction permit it. Lines do not exchange fields before the terminal bank. For a serial path multiply its power fractions, including coupling and storage survival, to get $g_{ijk}$ in $[0,1]$. A known reversal is corrected physically. A missing timely path gives zero. Any alternative use of the same line must obey the same bound on **total** energy reaching that terminal bank. For construction the stated transmissions must be attainable together for each $k$, into separate combiner inputs. All terminal rotations, sign corrections, attenuation and isolated loads used below must fit the remaining clock and capacity. Different choices need never operate concurrently.
4. After selection a fresh probe of signed amplitude $\sigma s d_k$ reaches only the final balanced contact. Here $\sigma$ is the common sign and $s=\pm1$ is independent of the entire setting, request, past, hidden variables and controller randomness. Only a single powered threshold bit can transmit any information about $s$ to an act. Require the correct address, actual delivery and operation at every required switch, one consequent act by deadline, continued retention and no further or conflicting act through the horizon. Allow every permitted memory, helper and decoder including refusal.

**Calibration checks.** A single injection of power $a$ through a path with step factors $\tau_l$ leaves $a\prod_l\tau_l$ and deposits the successive differences in the loads. A block takes the remaining energy to a load. For simultaneous input amplitudes $v,w$ the calibrated real rotation with rows $(c,e),(-e,c)$, $c^2+e^2=1$, produces intensities $(cv+ew)^2,(-ev+cw)^2$. Reversing either sign changes the two cross terms oppositely. The sum is $v^2+w^2$. With a blank second input the first output fraction is $c^2$. Apply this check at each stage with both outputs loaded. It accounts for interference without treating the powers at **one** output as additive. Throughput from isolated paths cannot certify a common setting if actual terminations reflect, hidden phases change, or a shared bottleneck intervenes.

At receiver $k$ put $L_k=\sqrt{2T_k}$ with $0<d_k<L_k$. Divide out $\sigma$ and account for a known reference reversal by swapping labels. With magnitude $h$ the monitored and rejected powers are $(h+s d_k)^2/2$ and $(h-s d_k)^2/2$. Their sum is $h^2+d_k^2$. A hit includes equality. The aligned input must hit and the opposed one must stay quiet for the bits to differ. Below $L_k-d_k$ both are quiet. At $L_k-d_k$ the opposed magnitude in the sum is $|L_k-2d_k|<L_k$. From there up to $L_k+d_k$ exclusively, only the aligned input hits. At the upper endpoint and above, both hit. This rederives the [earlier gate window][window] for the new loads. Write $m_k=(L_k-d_k)^2$.

## 2. Necessity of the price bound

Fix one actual pre-choice history, including the private tape, hidden residues and any adaptive interactions already performed. Define $a_{ij}$ by tracing the last committed outgoing powers of bank $i$ back to the line launches. Use one entry for a delayed packet, even if it may later go to several destinations. Inside the bank each rotation conserves the sum of squares. Each isolated absorption or discarded port removes its contribution. Thus $a_{ij}\ge0$ and $\sum_j a_{ij}\le E_i$. Any unused stock is included once, either on a usable line or as disposal. Identity, partial use and waiting obey the same accounting. The allocation is common to all possible requests and signs.

For a fixed request, the total power entering the terminal rotations is at most
$$
P_k(a)=\sum_{ij}g_{ijk}a_{ij}.
$$
This follows line by line before combining. After any sequence of permitted rotations and losses, the desired output alone satisfies $h_k^2\le P_k(a)$. Actual switches may depend on all information already received. Freezing that history fixes the operations for this energy balance. The reference is independent of the fresh sign. For the paired reversal keep all potentially used coins fixed, including any generated after the read.

If both signs succeed, the valid acts must differ. Equal terminal bits give identical available histories up to the act, so even arbitrary decoding cannot achieve this with equal bits. The same argument covers any two different valid acts on reversal, even with a reversed decoder. Thus $m_k\le P_k(a)$ on every option so distinguished. A missing handoff cannot create credit.

For any such set $S$ and nonnegative prices $\lambda_k$, summing and bounding each bank separately gives
$$
\sum_{k\in S}\lambda_k m_k
\le \sum_{ij}a_{ij}\sum_{k\in S}\lambda_k g_{ijk}
\le \sum_i E_i\max_j\sum_{k\in S}\lambda_k g_{ijk}.
\tag{1}
$$
A single line open to several alternatives can contribute to each term in its price. In an actual trial only the chosen path is used. This bound allows any classical controller with the same access and capacities. It does not presume a preferred split, decoder or randomization rule.

## 3. Sufficiency and a certificate on failure

At one prefix take the closed product of bank simplices $a\ge0,\ \sum_j a_{ij}\le E_i$. It is compact, nonempty and convex. Minimize
$$
D(a)=\tfrac12\sum_{k\in S}[m_k-P_k(a)]_+^2
$$
there, with $[t]_+=\max(t,0)$. Let $a^*$ minimize it and put $\lambda_k=[m_k-P_k(a^*)]_+$. The square of the positive part has derivative zero at zero. Taking the right derivative along the segment from $a^*$ to any admissible $a$ gives
$$
\sum_{k\in S}\lambda_k P_k(a)\le\sum_{k\in S}\lambda_k P_k(a^*).
$$
The maximum on the left uses each bank entirely on one highest-priced line, including a dump for a zero price. It equals the right side of (1). If the loss is positive, $\sum_k\lambda_k m_k$ exceeds that maximum by $\sum_k\lambda_k^2>0$. Thus any failure gives separating prices, and (1) for all prices forces an allocation with every required power. The application gives numerical witnesses directly.

**Construction.** At each bank, with remaining power $R>0$, rotate against a blank with first coefficient $\sqrt{a_{ij}/R}$ and complementary magnitude $\sqrt{1-a_{ij}/R}$. Send the first output down its line, correct the known sign and iterate on $R-a_{ij}$. At zero remainder every outstanding share is zero. Terminate any surplus. Set the paths on receiving $k$. A pair of aligned magnitudes $v,w$ combines to $\sqrt{v^2+w^2}$ and zero with the rows above using $(c,e)=(v,w)/\sqrt{v^2+w^2}$. Skip a zero pair. The common unknown overall sign passes through. Iteration gives $\sqrt{P_k(a)}$. The settings depend only on calibrated shares and actually available controls. Rotate against a blank with coefficient $\sqrt{m_k/P_k(a)}$ to leave precisely $m_k$ in power and $P_k(a)-m_k$ in the load. Here $P_k(a)\ge m_k>0$. Hit and quiet drive the two respective acts. Power on unselected routes and the rejected contact output is terminated. The original holder stays isolated except for the stipulated reads.

Storing this finite prescription indexed by visible prefix produces one recovery policy. For arbitrary real settings the prescription assumes exact physical presets. Saturation uses the inclusive lower tie. An empty set needs no power. A task with no positive reachable stock fails at its unit price. Testing one option at a time gives the advance solo test, with available power $\sum_i E_i\max_j g_{ijk}$ for option $k$.

**Quantifier check.** With unit stock and two dedicated lines of gains $(1,0),(0,1)$, either unit demand can be served with notice. Prices $(1,1)$ demand two against one. One line with a timely selectable destination has gains $(1,1)$. Keeping the whole packet on that line serves either unit demand after the choice. No history spends two units. A strictly late setting cannot justify that selectable line.

The first direction needs only valid upper transmissions, passive accounting and the information cut. The second additionally needs joint attainability, known relative phases, continuous settings including endpoints, and executable instructions. An indivisible early switch may forbid the fractional split. A hidden phase can forbid the stated combination or decoder. A new timely route, an active source or another challenge channel requires revisiting the first direction as well. Neither direction is asserted for an unexamined apparatus.

## 4. All randomized policies and a matching construction

For each prefix $p$ let $\mathcal F_p$ contain the subsets of the finite nonempty menu $K$ passing (1) there. It includes the empty set and is closed under taking subsets. Let
$$
\mathcal U_p=\left\{u_p=\sum_{S\in\mathcal F_p}w_p(S)\mathbf 1_S\ \middle|\ w_p(S)\ge0,\quad\sum_S w_p(S)=1\right\}.
$$
Here $\mathbf 1_S$ is the incidence vector of $S$. Define $C_{pks}$ as the correct service probability on the entire booked stratum with the indicated request and sign imposed. Let $A_{pk}=\min_s C_{pks}$. Let $H_{pk}$ be the probability that **both** members of the paired sign reversal give valid, correctly signed service. Also track the weaker raw change of two valid acts, regardless of decoding orientation.

**Upper bound.** Couple all possible requests at the same committed state. For each request hold the future random tape fixed on reversal. This can be done even for conditional later draws by sampling potential random inputs with the correct conditional laws for each continuation. Only their own histories can drive the actual controls. The coupling is an analysis device and grants no extra usable storage. The independence assumptions ensure common weights across requests and signs. No coupling of physically incompatible acts is being performed.

For each coupled sample let $S$ be the options with two different valid acts. Section 2 gives $S\in\mathcal F_p$. Outside $S$ at most one sign can succeed, including when the other fails delivery. Inside $S$ at most two can succeed. The law of $S$ therefore gives one vector $u_p\in\mathcal U_p$ with
$$
H_{pk}\le u_{pk},\qquad
A_{pk}\le \tfrac12(C_{pk+}+C_{pk-})\le (1+u_{pk})/2.
$$
This bounds arbitrary tapes, omissions and decoders. The smaller of the two sign probabilities cannot exceed their mean. No request prior enters.

**Attainment.** For a given $w_p$ select one set privately before commitment. Store the corresponding settings and keep that one selection available through decoding. Use §3 on selected options. For a request outside the set, still deliver the address and probe, terminate the reference at the terminal bank and close the powered gate. Both loads are $d_k^2/2<T_k$. On a valid quiet bit set the actuator from a separate paid fair bit, reversing that bit on a hit and suppressing action without a powered read. The same bit is used on a paired reversal. This branch has accuracy $1/2$ per sign and zero paired or raw sensitivity. It requires no fictitious success input. Thus the displayed upper endpoints, including raw change $u_{pk}$, are simultaneous for the entire menu. In particular the nondominated vectors of lower accuracy guarantees are precisely the nondominated $(1+u)/2$ across these lotteries. A blind response is unavailable if the powered close, required handoff, actuator or randomizer cannot be provided.

## 5. Shortfall, thresholds and finite tickets

Use one table indexed by $p$ for all tasks. For a registered baseline $b_{pk}\in[0,1]$ and tolerance $\epsilon_{pk}\ge0$, write $t_{pk}=b_{pk}-\epsilon_{pk}$. Let $u$ range over the product of the $\mathcal U_p$. The ideal comparison grants exact sampling from the chosen finite distributions. The optimal worst shortfall is
$$
\Delta_*=\min_u\max_{p,k}\big[b_{pk}-(1+u_{pk})/2\big]_+.
$$
This is a finite linear program after adding a common nonnegative upper bound for the deficits. The minimum is attained by compactness. The maximum probability count $N_*$ is the largest size of **one** set $J\subseteq K$ for which one such $u$ meets $u_{pk}\ge 2t_{pk}-1$ for every $p$ and $k\in J$. For paired scores use $u_{pk}$ directly as the performance in the shortfall and compare it with $t_{pk}$ in the count. Equality qualifies. The maximum number exact for both signs at every start on **every tape** is
$$
M_{\rm exact}=\max\{\#J\mid J\in\mathcal F_p\text{ for every }p\}.
$$
Necessity comes from any one tape per prefix and sufficiency from deterministic synthesis. Probability one for a fixed set also forces membership, by intersecting finitely many full-measure events at each prefix. A bound on the number of successes on each tape alone would allow the names to vary.

With $M=2^r$ equiprobable commitment tickets and one independent fair bit reserved for fallback, replace $w_p(S)$ by $n_{pS}/M$ with nonnegative integers summing to $M$ at each $p$. The exact count criterion is the largest size of $J$ permitting these integers and
$$
\sum_{S\ni k}n_{pS}\ \ge\ \lceil M(2t_{pk}-1)\rceil
\qquad (\text{all prefixes }p,\ \text{all }k\in J).
$$
For paired success use $\lceil Mt_{pk}\rceil$. To see necessity for an arbitrary program with those tickets, fix each pre-choice ticket. The options satisfying $P_k(a)\ge m_k$ for its allocation constitute a feasible set by (1), regardless of later decoding coins. Outside that set both bits coincide on reversal. The same counting bound applies using these sets, even if later instructions waste some of their coverage. This ticket claim requires the commitment randomness at $p$ to consist of the stated tickets. Additional usable random state must also be counted. The fallback bit has no influence on commitment here. If all bits are instead supplied on one earlier tape, count the whole tape once. With $D$ equiprobable full tapes and no additional randomness, $q$ covering tapes for an option give a worst-sign ceiling $(q+\lfloor(D-q)/2\rfloor)/D$. Assign the uncovered tapes as evenly as possible to the two blind outputs for that option. With sufficient instruction storage this attains the ceiling simultaneously for each option. This also describes a fully deterministic policy at $D=1$.

**Rounding.** Put $n=\#K$. A vector $u_p$ needs at most $n+1$ positive weights. Otherwise the incidence vectors augmented by a final 1 are linearly dependent. Move the weights along a nonzero dependence until one first vanishes, preserving their sum and $u_p$. Iterate. Assign $\lfloor Mw_p(S)\rfloor$ tickets to each remaining set. The number left is an integer less than the support size, hence at most $n$. Give the leftovers to any supported sets. Each coordinate loses at most $n/M$ of coverage. Each worst-sign accuracy loses at most
$$
\frac{n}{2^{r+1}}.
$$
Thus the optimum shortfall with those tickets lies between the ideal value and that value plus the displayed error. Paired success loses at most $n/M$. The proof keeps the same continuous settings and assumes space for the ticket map and one persistent selection, with one fallback bit. An ideal optimum may only be approached as the bit budget grows. Counts at a tight threshold require the integer check. Approximate attainment does not settle equality.

## 6. Missing and faulty attempts

Book by preparation and intended prefix **before** the write. Preserve all attempts, even when the actual input is missing, different or unreadable. An analyst's label cannot select a program. In the live arm a failed acquisition, invalid handoff or broken continuity scores zero even if unnoticed. Neither a postselected handoff nor a guessed act repairs it. If a mass $z$ is verified correct and a further mass $v$ is unresolved, the interval is $[z,z+v]$ on the original denominator, intersected with any independent constraints.

For explicit bounds suppose each booked $(p,k,s)$ is coupled to the same policy on its ideal start and tape, with probability at most $f_{pks}$ of any discrepancy affecting service. On the complement the indicators agree. Each $C$ is within $f_{pks}$ of its ideal value, clipped to $[0,1]$. For $A$ take the minimum of the two sign-specific lower and upper endpoints separately. Under a coupling of the **paired** histories the possible change in $H$ is at most $f_{pk+}+f_{pk-}$ by the union bound. If faults only invalidate an attempt, with known mass $e$ and otherwise unchanged behavior, then
$$
\max(0,C^{\rm ideal}-e)\le C^{\rm actual}\le\min(C^{\rm ideal},1-e).
$$
Subtract the joint mass of invalidation and ideal success to get these bounds. Multiplication by $1-e$ would require independence from ideal success.

With a uniform discrepancy bound $f$ for the same policy class, the ideal optimum shortfall changes by at most $f$. The actual count lies between the ideal counts at thresholds $t+f$ and $t-f$, by applying those comparisons to each policy before optimizing. These conclusions require the stated coupling or error bound. The actual joint law, including fault probabilities, remains open.

[issue]: https://github.com/amaybaum/incompleteness/issues/914
[access]: https://github.com/amaybaum/incompleteness/issues/1723
[window]: https://github.com/amaybaum/incompleteness/blob/3abfc3807590ce355ced2042a5bbb5e90997b9ca/verification/programmes/oi-qm/reconstruction/measurement-return-914/ANALYSIS.md#L22-L28
