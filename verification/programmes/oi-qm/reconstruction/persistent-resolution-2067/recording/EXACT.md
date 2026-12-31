# What one recovered distinction proves

Consider the two systems **at a specified cut**, before a test that may itself destroy information. Fix two preparations, a deadline, allowed operations, physical access, and one policy common to the hypotheses. Let $D$ be the supremum of absolute probability differences over allowed final events. On a classical transcript, access to all events suffices for equality with total variation (TV). Approaching a maximizing event in probability for both laws also suffices. For instance probabilities $(1/2,1/4,1/4)$ versus $(1/4,3/8,3/8)$ give TV $1/4$ by testing the first atom alone. With equal priors and relabeling the supremal success is $(1+D)/2$. A single nonzero gap suffices for the exclusion below.

## Three different questions

1. Compare separate measurements, retaining the **joint outcome tables**, and their permitted classical processing. Single-site marginals miss even classical parity.
2. Give a device both systems $L,R$ together and the same independently ready resources. Include every test that can be built this way. Equality at this level requires stability on adjoining those resources and performing the test.
3. Give it additional systems, including previous meters and future signals that can return. Even if these have the same marginal in both cases, the initial joint extension can carry a new distinction. A sufficient condition to stay at level 2 is the **same permitted extension channel of the pair** for both inputs. Statistical existence of a simulator alone does not give a physical implementation. For equal pair states a common statistical channel still suffices to rule out a distinction.

Distinguish a binary question from a record of an input. Check known inputs, correlation with the intended answer, repeatability if required, and loss. Replaying a fair common coin meets frequency and agreement checks on balanced inputs. It need not record anything about them. Incompatible tests on a snapshot require separate prepared trials. Frequency claims concern the ensemble law. A finite experiment with no observed error does not prove zero error.

## Exact statement

Assume a single decomposition of a separable preparation as a probability mixture of product preparations. Mixture weights and components work for **all** tests in question, with all event probabilities averaging accordingly. A product gives independent outcomes for each pair of local tests. For statements about full states use the specified class of actual product preparations. For statistical tests one can instead use a joint table admitting such a common model of local responses. To infer entanglement from exclusion of a statistical model, that model must include the tables of every physically separable preparation.

Let $A,B$ be fixed binary readings. For each product let $a,b$ be its probabilities of answer one. Its error is
$$
 m=a(1-b)+(1-a)b .
$$
If the average error vanishes then both nonnegative summands vanish almost surely. Thus $a=b=0$ or $a=b=1$. The latter has weight $p=\Pr(A=1)$. Only occupied answers matter, also at $p=0,1$. No microscopic determinism, inverse transformation or geometry is used.

For answer $i$ let $F_i$ be all admissible certain-$ii$ products, described at the level being tested. If arbitrary shared randomization and discarding the label are available, the separable answers at $p$ form exactly
$$
 (1-p)\operatorname{conv} F_0+p\operatorname{conv} F_1.
$$
Use barycenters if integral mixtures are admitted. Omit empty zero-weight branches. A missing occupied branch excludes such separability outright. For a nonempty family this set is a singleton **if and only if each occupied product set is a singleton**. Indeed vary just one branch while holding the other fixed. Its witnessing event difference is multiplied by a positive weight. For just one proposed test, replace singleton states by constancy of that event on each occupied set. This is the exact event-specific criterion. Without a mixing operation the containment and the exclusion still hold for actual mixtures. Attainability and the converse can fail. If the definition includes limits, require a closed representation or a stability argument. Compact finite-dimensional product images suffice by finite convex decomposition.

* If each occupied answer determines unique local states $\ell_i,r_i$, the only possible separable table of any two local tests $X,Y$ is
$$
 (1-p)\ell_0(u|X)r_0(v|Y)+p\ell_1(u|X)r_1(v|Y).
$$
  This requires that the same local state describes each side independently of the partner's choice of local test. Tests built by more general instruments require a separate argument that the described tables determine them.
* The unique full pair follows if independently composing these local states gives a **well-defined product state for all joint uses**, and all products in the separability model are of this kind. Then its only candidate is $(1-p)\ell_0\otimes r_0+p\ell_1\otimes r_1$. Full local tomography is unnecessary. Alternatively, if all separate tables determine the pair, their uniqueness suffices.
* Thus two such preparations with equal $p$ and one different event cannot **both** be separable at the corresponding level. This certifies at least one entangled state for the specified composition and test assumptions. To name one, compare it with the predicted separable value or a certified separable reference. At known unequal frequencies the event difference for singleton products is at most $|p-p'|$, attained by $A$.

For finite mixtures of rational responses [Exact.lean](Exact.lean) checks the product reduction and evaluation of an arbitrary calibrated event. The physical meaning of product, completeness and access remains explicit input.

## Attempts to defeat the inference

| Change | Control and consequence |
|---|---|
| Remove certain-answer uniqueness | Keep a second readable bit on the left in either answer branch. A common coin sets both answers, the extra bit stores the input. This is separable even with access only on the left. |
| Remove agreement | Compare fair equal and fair opposite bits. Marginals match. Parity distinguishes perfectly. |
| Restrict the mixtures | With only deterministic certain products and no shared coin there is no separable realization at interior $p$. If only one paired randomization is available, branch choices need not vary independently. |
| Change the model from test to test | Assign a new shared coin table after each pair of settings is known. One can even assign the perfect equal-answer table and two different complementary correlations. The separate fits need not come from any one separable state. |
| Infer product substitution from factorized readings | Each local apparatus emits an answer and a tag. Locally only the answer is testable. Jointly a tag XOR is available. Fix left tag $c$, right tag zero and mix matching answers. Every separate table is independent of $c$ and factors per branch. A joint meter reads $c$. Substitution of locally equivalent preparations fails. Under a definition allowing local tests with a fresh known partner the tags are already locally visible and uniqueness fails instead. |
| Use a retained resource as if fresh | With fair $j$, set both records to $j$ and store $j\oplus h$ in the meter. Every single marginal and the full recorded pair are unchanged. The parity with the old meter gives $h$. A real replacement by an independent fair meter removes that gap. |
| Infer a gap from successful trials alone | If common acceptance has probability $s$, a conditional gap $g$ contributes at least $sg$ to full TV. For unequal success rates use the full joint probabilities. An input-dependent filter applied only to a displayed subsample is a different operation. |

The constraints are on the states and their allowed continuations. For example, one binary reading per wing alone generally cannot certify the state. Even agreement plus a second product test is vulnerable to uncalibrated extra local memory. [Controls](CONTROLS.md) give explicit devices.

## Three strengths of recovery

A physical two-sided inverse on every input implies restoration on an independently ready input. A common restoration on the two tested preparations suffices to recover any earlier distinction still measurable. One recovered event requires neither kind of inverse. Copying a bit into a blank while resetting any prior target is reversible on that ready subspace but loses the old target globally. Retaining one bit of a two-bit message recovers one distinction and cannot restore all ready messages. A formal inverse of a larger evolution need not be available on its subsystem.

More quantitatively, restoring two inputs with event errors at most $u,v$ for a test of original contrast $d$ requires allowed recovery gap at least $d-u-v$ by the triangle inequality. If the actual extensions differ by at most $\eta_0,\eta_1$ in operational distance from one common permitted extension of the two states, a predicted upper bound grows by at most $\eta_0+\eta_1$. Compare the actual and simulated events on each input. Equal marginal clock or waste distributions supply no such bound.
