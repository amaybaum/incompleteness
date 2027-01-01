# What reciprocity has to mean in one solvable class

*A conditional result about two **old** inputs. Every carrier is classical. Neither a quantum state space nor a detector probability law enters the proof.*

## A physical test that is stronger than storage

Write two independent fair bits X,Y into the two slots of **one** fresh cell. They are data about the old cell, so the test permits complete destruction or reuse of the source. All teams start independently of these two bits. Grading is a comparison with the initial labels. There is no extra archive accessible to the experimenter. An actual independent audit copy, if supplied, needs a physical separation hypothesis of its own.

Consider two versions of a committed record.

1. All outputs are current coordinates of any number of sites at one instant, available jointly. Allow even a computationally unrestricted decoder of those outputs.
2. Require that the retained evidence can supply the X answer to one physical register and the Y answer to a **disjoint** register at a common cut. Give each recipient every degree of freedom of its register, arbitrary internal joint processing, arbitrary size and arbitrary earlier cooperation. Take the cut after all exchanges. No response is allowed to consult the other register again for this test. Include physical flags, delivery times, locations and all paths used by the decoder in its register or explain why they are fixed.

For version 2 the registers are transmitters of the two already deliverable answers, not two independent draws from the source. For instance a reusable classical document can be read twice, with the first result kept independently while producing the second. A device supporting only one of two alternative consumptive reads may fail the additional requirement even when both tasks have success one on separate trials. One team pooling all degrees of freedom **after** the cut can also change the problem.

Let the original late-query scores be A,B. If the apparatus can deliver the two answers jointly as in version 2 with their respective marginal accuracies reduced by at most $r_X,r_Y$, an upper bound $L$ for the sum on version 2 implies
$$
A+B\le L+r_X+r_Y.
$$
No independence of the errors is needed. This estimate applies if copying errors in the two input-answer joint laws are bounded by those total variation distances. It does not grant such a copying procedure. For a new eligibility test on the task, look for a *physical* first read preserving the second while keeping the first mark. A promise of repeatability of the same question would be too weak.

## Extra hypotheses

Work first on finitely many binary pairs $(q_i,p_i)$ with addition modulo two. Size, delay, interaction count, reuse and cooperation have no fixed upper bound. A word is the fully unrolled physical dynamics through the cut. An input-independent selection of installations may be conditioned upon. Every deterministic installation is subject to the following.

* **Paired dynamics.** Degree-one reversible evolution preserves the alternating pairing of coefficient rows
$$
[f,g]=\sum_i(f_{q_i}g_{p_i}+f_{p_i}g_{q_i})\pmod2 .
$$
Here degree one means affine, including a possible translation. Coefficients pull back by right multiplication by the linear part. This is a restriction on the actual law. Below we derive it from symmetric couplings and test the effects of removing it. Positions, time and programmes must be covered by the word or fixed by the installation, never secretly logged.
* **Ready material.** The initial law is uniform on the solutions of a consistent list of fixed linear readings I that pair to zero with each other and with X,Y. In the simplest case, the non-source sites have one fixed slot and one independent fair slot apiece. Include *all* reference and initialization resources. Control known only to a given observer must be treated as a physical correlation if it encodes any of the supposed fair directions.
* **Delivery.** In version 1 the observable rows all pair to zero. In version 2 the rows L on one side and M on the other have zero **cross** pairing, a consequence of disjoint sites, even if two rows on either side have nonzero pairing. No restriction on the number of rows. Registers, their support and the cut must be fixed independently of the unknowns. The block may include a fixed maximum envelope for moving devices, provided the two envelopes still meet the cross condition.

It is essential that $[X,Y]=1$. Two ordinary current bits at different sites do not have this property. Relabelling an arbitrary pair of independent fair bits as the two slots of one carrier is a **physical encoding choice**.

## Theorem and proof

**For every fixed affine word in either version, at least one bit is exactly independent of its complete available evidence.** Thus one completed answer can do no better than chance. A mixture can vary which answer is lost, but always $A+B\le 3/2$. Even an infinite sequence of larger finite installations cannot improve this bound. Individually perfect protocols still need separate demonstrations.

Let $U$ be the span of the initially fixed rows. Let $L',M'$ be the two row spans pulled back to the start. For a common current record take the two lists identical. Constants have no effect. If X is fixed by the first record, its row belongs to $U+L'$ by elementary elimination. Otherwise a direction in the joint kernel of the fixed rows and that record flips X. Translation by that direction pairs equally weighted trials, preserving the full readout. This makes the answer fair conditional on every value of the readout. The same alternatives hold for Y and the second record.

If both were fixed, write $X=u+l$ and $Y=v+m$ with $u,v$ in U and $l,m$ in the respective pulled-back spans. Then
$$
1=[X,Y]=[X+u,Y+v]=[l,m]=0.
$$
The middle step uses *both* readiness conditions. The last uses conservation and the cross condition. This also proves why a pair of disjoint full registers can be treated even though no restriction on scalar, joint or nonlinear decoding within either has been imposed.

[Joint.lean](Joint.lean) proves an elimination version. It represents a reading as $z\mapsto [f,z]$, equivalent to coefficient rows by swapping each pair of coefficients. Its `fixedAcross` eliminates initial constraints one by one, using no orthogonality within either output. Its `twoPorts` gives the exact alternative for every finite list of pairing-preserving pullbacks and arbitrary Boolean decoders with shift-invariant counting. The mathematical instantiation by coordinate rows, indicator counts on a uniform coset and global sums of local gates is given here. The Lean file does not model physical manufacture.

### Branches and free side information

For a common, simultaneously readable list O, the same shift argument also bounds a tree of actions. For each leaf freeze its word and run that word on **every** start. Require membership of that leaf to be a function of the terminal readings of the frozen word on this entire set. Then the pairing stays within the leaf and the two hit counts sum to at most three per paired pair of trials. The code proves this with arbitrary nonnegative integer weights depending on that record, then adds leaf inequalities. A sufficient implementation is to control only on saved currents never overwritten on a continuation of the corresponding branch. The first divergent decision is recoverable even on a counterfactual forced word. Exhaustive disjoint leaves, finite paths and their interpretation are paper hypotheses. Almost-sure finite termination with countably many such leaves follows by summing nonnegative contributions. Count nonanswers as failures.

One installed controller need not lose the same bit on every branch. Retire one auxiliary fair digit and use it to choose which old slot to expose. With the chosen slot intact and guessing for the other, both marginal accuracies are 3/4. The digit that remains fair given the record varies from leaf to leaf. This controlled policy requires the release and switching resources.

The branch statement does **not** hold merely because true executions carry a branch name. Also it does not apply to general two-register branches whose membership depends jointly on both sides. A target-dependent stopping time, environmental log or conditional route is additional physics unless fitted to the model above. Under one globally affine autonomous evolution a controller that is made of the same material stays in that evolution. Calling an arbitrary conditional choice an affine controller would change the premise.

## Why the selected candidate matters

In the symmetric additive binary specialization of Main §4.5 and SM §4.1, use the current and previous fields $(q,p)$. For any symmetric adjacency matrix D (multiplicities reduced modulo two), the update is
$$
T(q,p)=(Dq+p,q).
$$
The cross terms involving D in the new pairing of two states are $q^TD^Tq'+q^TDq'$ and cancel. Thus $T^TJT=J$ where J swaps the two slots sitewise. Invertibility and $J^2=1$ give $TJT^T=J$ for the coefficient rows as well. This derives the pairing requirement on every finite torus from the **existing symmetric linear update**. It works for varying symmetric D selected independently of the data. The finite-depth, finite-observation version on an infinite locally finite graph follows by evaluating the finite past cones in a sufficiently large common truncation. Use the true marginal law on that truncation. For independent sites this is immediate. With linear constraints across the boundary we require uniform affine marginals with the stated compatible fixed rows. Project the full law onto the finite degrees in play, retaining every induced relation. Simply discarding all constraints across the edge need not produce this marginal. No infinite simultaneous readout is being certified. This binary calculation does not cover the nonlinear, continuum or rounded descriptions.

**A small witness at the exact update.** On three sites in a ring, use independent fair X,Y,U,V. Initially put
$$
(q,p)_0=(X,Y),\qquad(q,p)_1=(0,U),\qquad(q,p)_2=(V,0).
$$
The known rows are on distinct sites, and the stock hypotheses hold. At time 1 the current at site 2 is X. At time 4 the current at site 1 is Y. Each remains in that site's previous slot at the next tick. After six ticks this preparation returns. For any one tick, even a decoder of the entire current slice has at most one of the two old bits, in the precise statistical sense above. Thus allowing a **preselected sampling time** supplies the two separate perfect readouts at the level of fields. Time 2 already has
$$
p_2=X,\qquad q_2+p_1=Y.
$$
A reader of the pooled two-slot exterior can compute both. A separate physical log of the current at times 1 and 4 would also do. In the pooled decoder site 2 participates on *both* sides. The pairing of the two read rows there is one. A switch from disjoint output registers to pooled microscopic access has a calculable effect.

[Ring.lean](Ring.lean) checks the small witness, transfer to the next slot and preservation for any number of iterations on this ring. This is direct propagation and a counterexample to extending the claim to an unrestricted phase-space decoder. An analyst's XOR and samples at a chosen tick do not exhibit a self-built observer, protected repeatable log, clock or complete autonomous delivery in this particular ring. Even without those positive capabilities the upper bound holds for any such device within the fixed-cut hypotheses. The three-site result does not establish that the selected candidate prepares its own readiness law or requires a particular record boundary.

## What else can controllers do?

For explicit attainment outside the unmodified ring, consider a network of installed sites with idle storage, transport by exchange and the following controls. Each is its own inverse. The forward copy sends $q_i$ into $q_j$ by addition **and** sends $p_j$ into $p_i$ by addition. A local swap exchanges the slots of a site. A local shear adds q into p. These are respectively the two-port reciprocal gate, a relabelling and a one-site kick. Their pullbacks conserve the pairing by [Joint.lean](Joint.lean). With separate Boolean forward and return gains, conservation for every pair of rows holds **exactly** when the gains agree. In larger arrays unchanged sites cancel separately. Equivalently a simultaneous kick $p\gets p+Dq$ conserves the form exactly when $D=D^T$. Thus the algebra demands more than the existence of a reaction.

A test network can be routed on clocked tracks. A programmed finite array of disjoint gates per tick carries paired sites through fixed exchanges, with a finite repeating clock advancing the layers and blanks supplied in advance. The pattern may be static wiring or a read-only physical program whose path and clock are source-independent. A periodic schedule needs a protected read interval or a transport lane taking the record out of the active region. Jobs on neighboring sites can be serialized and distant sites exchanged by a chain of adjacent swaps. Idle sites persist, or an unbounded rail carries the pair onward. All reference values, fresh registers and timing come at a cost. This is a specified device class with fixed programs and local implementations. Its selectable connections, timing and ready inputs are extra resources beyond the homogeneous torus. No self-assembly or energy law is inferred.

To deliver X to both sides, use two reciprocal copies into distinct sites with known zero current. The origin keeps X, the readable copies are X and the old previous data remain mixed in other slots. For Y swap first. To report a particular known combination one can shear or exchange first. A repeat read copies a stored current again into a fresh zero. Its reverse erases the copy. Wear, creation of blanks and indefinite supply are outside this ideal calculation. The loss of an unrequested coordinate does not prohibit perfect chosen single-bit transmission.

### A sharp test of the law in a rich affine class

Assume the full group of binary symplectic changes of basis on any finite working block is available and that both answer coordinates can be carried to distinct recipients. This group availability is a separate control hypothesis. Consider enlarging that alphabet by a reversible affine gate F on any available block. The two-bit ceiling holds for all installations of the enlarged alphabet **if and only if** the linear part of F preserves the pairing.

Here is the necessity argument. Write P for the invertible pullback. If P preserved zero pairing in the forward direction, for every nonzero u the kernels of $[u,-]$ and $[Pu,P-]$ would be nested and have the same codimension one. Nonzero linear forms over the binary field with the same kernel coincide. Consequently failure of conservation gives two commuting output rows u,v with noncommuting pullbacks. They are independent. A change of basis places u,v on distinct current displays. A change before F identifies their two pulled-back rows with the target pair X,Y. Both extensions exist by pairing each hyperbolic pair with its perpendicular complement. For the commuting pair first choose a dual to u orthogonal to v by solving the two independent linear equations, and repeat on the complement with v. For a noncommuting pair use it directly. Known offsets are invertible in the readout. One use of F suffices. This is a paper proof about invertible affine gates with those controls. It gives no classification of nonlinear controllers or sparse gate sets.

A one-way copy without the return term is the simplest breach. Actual compulsory action on the source can coexist with the breach. For example, also flip its previous bit and add the receiver's initially known current to that previous bit. The forward map stores the XOR of the initial currents at the receiver while leaving the source current fixed. It is invertible, the source changes on every intended zero-blank run, and the receiver affects the source on alternative preparations. The second bit is recovered by reading the flipped previous bit. The [operational reviewer](../../opposition/attack/REVIEW.md) also exhibited an affine gate with actual two-way influence on supported runs. Take $(X,Y,q,h)\mapsto(1+X,Y+h,q+Y,h)$ with q initially zero and h fair. It is invertible, the source always changes, and the two output currents are $1+X,Y$. Their pulled-back rows have pairing one.

### Removal tests in this model family

| Ingredient varied alone | Counterexample or limit |
|---|---|
| Paired law | The preceding disturbed copier gives both answers. |
| Ready stock | One additional site with **both** slots known zero. Reciprocal copy from target to that site, swap target slots, then deliver the two currents. |
| Full distribution on the ready affine space | A hidden stock concentrated on a sparse set, treated in STOCK.md. Epistemic uncertainty of each individual slot is insufficient. |
| Paired encoding | Two different current coordinates. Copy both using the paired law. |
| Retention across the two requests | Give one whole pair to a single holder and allow its two alternative terminal reads. The signature of the chosen slot can be copied perfectly after the request. An unrestricted observer of that pair even knows both. |
| Physical accounting of decisions | A free external note of X followed by swapping the original slots gives both. This is an extra read channel. |

The removal tests are witnesses to independence in the stated enlarged class. They do not show that every failure of a hypothesis is fatal. In particular some biased stocks still protect. There is no identification of a smallest restriction across all physical theories.
