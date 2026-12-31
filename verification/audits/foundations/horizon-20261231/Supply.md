# B. What has to enter a laboratory that keeps violating CHSH?

**Goal link to #1973, M2 and M4.** Separate the number of hidden alternatives needed for exact repeated experiments from their entropy and from the number of registers present at one date. All results here are conditional. No claim of a novel literature priority, an OI mechanism, or a cosmological entropy law is made.

## Breadth and model

A finite initial stock, a port reusing a preloaded tape, and a port bringing in genuinely new data can all look like one bit per tick. A fixed question schedule can also conceal possibilities that another schedule reveals. Test these distinctions on a tree of interventions.

At every reachable joint history of earlier settings and results, allow each setting pair x,y in {0,1} independently of hidden data. The current outputs A,B are signs. The four conditional tables agree on the A marginal at fixed x and on the B marginal at fixed y. The history law cannot depend on future choices. Earlier records can be communicated between rounds. We use a common CHSH orientation S = E00 + E01 + E10 − E11, where E is the mean product, at each such node. These requirements are stronger than silence after forgetting earlier answers. A conditional table is an interventional law, including at a question that a chosen deterministic protocol does not ask.

## A sharp count for the complete record

Suppose **2 < S < 4 at every node**, with no uniform gap required. Count possible ordered pairs of answers over m rounds. Only positive-probability records count.

| Question policy | Smallest possible maximum number of records |
|---|---:|
| A specified schedule that the construction is allowed to anticipate | 2^m |
| Best fixed schedule for exposing diversity | C(0) = 1, C(t+1) = 2 C(t) + ceil(C(t)/4) |
| Best deterministic feedback policy using the joint past | 3^m |

The minima run over allowed table trees. Each is sharp even at a prescribed constant score in (2,4). Full support of every joint answer, if additionally imposed, would instead force 4^m.

**Proof.** Write L for the sum over questions of the chances of losing the parity test AB = (−1)^(xy). Then S = 4 − 2L. For the probabilities of a positive sign follow the path A0, B0, A1, −B1, −A0. The difference in successive probabilities in absolute value is at most the corresponding loss by coupling within that question. The sum bounds the difference between the initial probability and its complement. Rotate the path with sign changes to start at any vertex. Thus every marginal assigns both signs at least p = (1−L)/2 = (S−2)/4. In particular every table has at least two occupied cells. Some table has both winning and losing answers because 0 < L < 1. A binary table with both marginals nonconstant and only two occupied cells is supported on a diagonal or an antidiagonal. Thus the selected table has at least three cells.

Selecting such a question at every node proves the feedback bound by branching. For a fixed prefix with k joint histories, sum the child counts over all four common next questions. There are at least 9k children, so one common extension has at least ceil(9k/4) histories. Choose this extension when designing the schedule, without using the realized answers. The recurrence follows by monotonicity.

**Witness.** At each node choose one exceptional question j. Pick a deterministic local answer table losing exactly there. It exists since flipping the required parity at j makes the product of the four required parities positive, so they factor into row and column signs. Give this table probability 1−2p. Give each of two winning response functions A = u, B = (−1)^(xy) u, with u = ±1, probability p. The same weights apply to each question and the marginals are silent. The score is 2 + 4p. There are exactly three answers at j and two elsewhere. For the first row avoid the specified question. For the second, for each past setting word rank the possible past answer words lexicographically and allot exceptional questions cyclically. No common next question is exceptional in more than ceil(k/4) histories. Every policy has at most three choices at any node. The witnesses allow joint access to the past and current remote dependence. No dynamical realization is claimed.

At S = 4 a fresh fair winning sign needs only two possibilities, and at S = 2 a local deterministic table needs one. The jump at the upper endpoint is an exact support effect. Even a tiny positive mass counts. An average interior score alone is insufficient, for example a deterministic round followed by a perfect winning round has average 3 and two records.

## Lifetime accounting on any interval

For a deterministic policy let H be the prior history at the start of an interval, C the complete internal state then, and U_t all further information entering before the outputs at step t. Include clocks, external randomness, hidden causes, side paths and feedback, with silence coded too. Assume the answer record R on the interval is determined by H, C and the sequence of U's and the policy. Take finite discrete variables.

- If at most K internal states and at most b_t possible incoming symbols given each source prefix suffice, then **K times the product of b_t is at least 3^m** for the feedback policy. Each distinct record needs a distinct source word at a fixed prior history. Thus M bits of internal stock and no replenishment support at most floor(M/log₂3) such rounds. One fresh binary symbol per round still needs M ≥ m log₂(3/2). A common deterministic seed fixing all counterfactual responses with no inflow obeys the feedback bound even if policy execution is infeasible, provided the whole causal tree exists for that same seed law. If only a single preset experiment is covered, do not infer this tree.
- In entropy units, the chain rule and data processing give, for any of these policies,

$$
H(C | H) + \sum_t H(U_t | H,C,U_{<t}) \ge H(R | H)
\ge \sum_t \mathbb E[h_2(p_t)]
\ge \sum_t (\mathbb E[S_t]-2)/2 .
$$

Here p_t = max(0,(S_t−2)/4) at the visited joint past. The entropy bound still holds for scores outside the strict interior. The conditional pair entropy dominates one marginal entropy, bounded below by binary entropy h₂(p_t). Concavity gives h₂(p) ≥ 2p. A returning copy fixed by the counted prefix costs zero further entropy. For a persistent score of 2√2 at every history the required entropy is about 0.736 bits per round, versus 0.414 from the linear bound. A known fixed schedule attains the marginal bound for its transcript in the witness above by avoiding j. The 3^m count concerns support, and does not imply m log₂3 bits of Shannon entropy.
- If the same store bound M applies at every date, each interval with a uniform score floor s > 2 needs at least m h₂((s−2)/4) − M bits of incoming innovation on average. Earlier traffic can contribute at most M bits through the internal state at the start of the interval. If all influencing data trace back to one slice with finite joint entropy B, count that slice once instead of charging the inputs again. Sublinear total supply implies limsup of the mean score at most 2. Mere finite volume or a bounded hourly rate does not give sublinear supply.

**Failure control.** Reusing one fair sign u forever with A = u and B = (−1)^(xy)u looks silent round by round after ignoring history. Once a previous answer discloses u, B at y = 1 reveals x. Conditional silence is indispensable to this argument.

## Evidence boundary

Supply.lean proves the marginal bounds and third-answer lemma for arbitrary common natural masses, the pruned ternary tree count, the fixed extension inequality and the matching integer allocation. The probability proof above covers real weights directly. The policy construction, source accounting, entropy results and physical interpretation are on paper. Run the standalone compiler on Supply.lean and run python3 -I -B supply.py. The exact control visits 119817 silent tables with common denominator 1 through 7, including 1458 strict interior cases. The balanced construction gives 1, 3, 7, 16, 36, 81, 183, 412 for lengths zero through seven. It checks the endpoint and reused-sign controls. These finite checks do not establish the universal theorem.
