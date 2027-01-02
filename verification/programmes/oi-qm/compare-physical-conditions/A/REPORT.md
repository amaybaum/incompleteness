# A. What survives a larger observer record?

**M1 finding.** For a fixed ensemble, a device can preserve uncertainty on every single use and lose it when outputs are retained together. If uncertainty must survive arbitrary changes of hidden preparation that keep the same old record and target possibilities, a sharp converse holds. It suffices to test preparations that fix just one record–target class at a time. On any old record compatible with distinct target values the entire extra transcript must then be constant. This is a conditional diagnostic. Its physically decisive input is which preparations and joint transcripts a laboratory can realize.

## Breadth pass and prior art

| Model | Past recovery | Prediction of the post-interaction state | Repeatability on one specimen |
|---|---|---|---|
| [Spekkens, §III E, Eqs. 46–47](https://arxiv.org/pdf/quant-ph/0401052v2#page=10) | Initial support {1,2} and outcome {1,3} identify old point 1. | The updated support is {1,3}. | The partition outcome persists while the point can change. Knowledge balance is stipulated for the present. |
| [Gonda, Fankhauser and De les Coves, §§2–3, Tables 2–4](https://arxiv.org/pdf/2608.25800v1#page=14) | With complete manifest access, swap recovers the initial object even with unconstrained readiness (Cor. 3.4). | With complete manifest access and Poisson readiness, a suitable interaction can predict the entire final object (Cor. 3.13). Trivial readiness permits only constants (Thm. 3.10). | With complete manifest access and Poisson readiness, precisely Poisson variables can be recovered repeatably (Thm. 3.8). With complete readiness the restriction disappears (Cor. 3.9). |
| [Dürr, Goldstein and Zanghì, §6, Eqs. 6.1–6.2](https://arxiv.org/pdf/quant-ph/0308039v1#page=31) | [§11, footnote 40](https://arxiv.org/pdf/quant-ph/0308039v1#page=47) explicitly permits finer knowledge of a past configuration after measurement. | Equilibrium fixes the current conditional configuration law given the entire contemporaneous environment. A later wave function can change. | The law alone specifies no measurement protocol that leaves a chosen quantity intact. |

In the middle row, prediction and recovery use separately chosen interactions. [Eqs. 2.9–2.11](https://arxiv.org/pdf/2608.25800v1#page=11) require the recovered variable itself to persist for repeatability. For linear observables the Poisson constraint means that the rows have zero mutual symplectic brackets, giving rank at most half the phase-space dimension. This uses the symplectic dynamics, the permitted readiness and how the subject reads itself. The full-manifest case with Poisson readiness refutes taking the intersection of separately attainable past and future variables. The Spekkens example uses prior object information. Gonda et al. range over arbitrary initial objects in the measurement model, so the two examples cannot be compared solely by counting final outcomes.

In equilibrium write the current environment as Y, conditional wave function as ψ(Y), and configuration as X. For any joint transcript R measurable in Y, conditioning twice gives

$$
P(X∈B∣ψ,R)=\int_B|ψ(x)|^2\,dx.
$$

Omit ψ and the right side must generally be averaged given R. The law need not give a uniform numerical lower bound on uncertainty for every ψ. [§9, Eqs. 9.6–9.10](https://arxiv.org/pdf/quant-ph/0308039v1#page=41) also covers suitably environment-selected systems and times. A later record of an earlier X lacks that automatic same-time justification. This example uses the equilibrium law and quantum dynamics as inputs.

## Depth pass and exact result

Fix a set W of complete runs of one protocol. Let E be the old retained record, X the target at a specified time and Z the added record, possibly an entire later adaptive transcript. Include all jointly usable outputs, choices and selection flags. A preparation is a subset P of W. A covering preparation realizes each pair (E,X) realized in W. For each observed (e,z), require

$$
\{X(w):w∈P, E(w)=e, Z(w)=z\}
=\{X(w):w∈P,E(w)=e\}. \tag{1}
$$

This tests preservation of possibilities, weaker than equality of posteriors for a fixed distribution. A record that changes a fair target's odds to 9 to 1 while keeping both values can pass (1).

**Single-class test.** For each b in W, let P(b) keep just b in its (E,X) class, leaving all other classes untouched. These statements are equivalent.

1. Every covering preparation passes (1).
2. Every P(b) passes (1).
3. If E(a)=E(b) and X(a) differs from X(b), then Z(a)=Z(b).
4. Every preparation passes (1), even a noncovering one.

**Proof.** Each P(b) covers. Given the pair a,b in 3, preparation P(b) retains a. To preserve X(b) on a's transcript, (1) must use the only remaining representative b. Hence Z(b)=Z(a). Conversely, to realize X(b) on a's transcript in any preparation containing both with equal E, use a when the targets coincide and b otherwise. This proves 4, which implies 1. On an ambiguous E class even two runs with equal targets have equal Z by comparison with a third run of different target. On a target-determined class Z is unrestricted. ∎

Thus for finite W the same criterion characterizes preservation of the exact posterior under **every** refinement of any fixed strictly positive law on the realized (E,X) pairs. Every P(b) can carry that law by distributing each pair's mass over its remaining representatives. A failed test removes a positive-probability target. Conversely Z constant on ambiguous classes or X fixed on the others implies the posterior assertion. This extension uses probability only in this argument. A specified equilibrium ensemble generally does not permit those refinements. Nor does a manufacturer necessarily have any way to select a run by the unknown target.

**Sequential test.** At fixed P, appending (Z,U) passes (1) exactly when Z passes for E and U passes for the enlarged old record (E,Z). The intermediate target set lies between the final and initial sets, so equality of endpoints gives both equalities. Iterate for any fixed finite history. This does not compare counterfactual outcomes of mutually exclusive protocols.

**Time direction.** A lower bound on how many current states remain possible given the final record transfers to the past when, on each final record, equal past targets imply equal current states. The map from past possibilities onto current ones then exists. My [first pass](FIRST.md) suggested reversible decoding. Decoding the past from the present alone gives the reverse map and can collapse multiple current states to one past state. A bijection suffices. Global reversibility alone does not guarantee either local direction. For independent fair old object and apparatus signs, swapping them leaves a fair current object conditioned on the new apparatus while recording the old object exactly. This is the already published swap mechanism.

## Reuse and manufacture

Consider a classical apparatus of fixed unknown orientation s = ±1. Specimen i has signs (bᵢ,xᵢ). On a fresh pointer pair initialized to (+1,+1), multiply the two pointers by bᵢ and s xᵢ, leaving the apparatus and specimen unchanged. This is an involutive permutation on arbitrary pointer inputs. The b pointer can control a subsequent flag by multiplying the flag by the recorded sign. This is also reversible and leaves the record intact. The second reading is a relative orientation. Holding the b record fixed, assume all x vectors and orientations possible.

* **Same specimen.** Repeated readings with fresh pointers agree. Each relative reading leaves both absolute signs possible.
* **Fresh specimens.** The same apparatus works again given blank pointers. For n specimens, each joint relative record y permits only x=y or x=−y. Every individual sign remains undecided, yet already two readings determine whether two signs agree. The old joint target had 2ⁿ possibilities. Independently variable orientations for each use restore all 2ⁿ possibilities. These claims concern supports, and become equiprobability statements under uniform independent inputs.
* **Sustainable manufacture.** Reusing the core consumes blank storage if all outputs are retained. Supplying independent orientations requires a source and isolation from accessible calibration records. Copying one unknown orientation into many devices leaves the same two possibilities. Neither pointer supply nor orientation supply follows from repeatability. In [Gonda et al., Remarks A.13–A.14](https://arxiv.org/pdf/2608.25800v1#page=35), conditioning needs a physical implementation and surjective dynamics alone cannot constrain a wholly unconstrained input. For finite permutations, confining a device of D states to r ready states from D times m possible device–bath inputs requires at least Dm/r possible bath outputs, by counting distinct images. Restricted inputs, waste export and replenishment all matter.

**General bound.** Suppose that the current apparatus label S together with E and Z determines X on P. For one observed (e,z), (1) supplies a run with that record for each previously possible target at e. Their labels must differ. Thus the number of possible labels is at least the number of those targets. More generally if a label leaves at most L possibilities, multiply the label count by L. The shared orientation example saturates the two-target bound for one use. The argument has a classical counting precedent in [Shannon, 1949, discussion following Theorem 6](https://dkrizanc.web.wesleyan.edu/courses/351/papers/Communication_Theory_of_Secrecy_Systems_Shannon_1949.pdf#page=26). No novelty claim is made for that counting principle. The apparatus example is a finite observer model, with no claim that its interactions are authorized by any of the three source theories.

## Checks and impact

[Observer.lean](Observer.lean) ran under Lean 4.33.0 with `lean -j1 Observer.lean`, importing only Std. The kernel checked `robustness`, `pinRigid`, `rigidSuffices`, `constantOnAmbiguous`, `sequential` and the injection in `labelBudget` (L=1). The printed axiom sets are empty for `pinRigid` and `sequential`, only Classical.choice for `labelBudget`, and propext, Classical.choice, Quot.sound for the others. The probability extension, physical models and numerical checks are separate.

For an exhaustive test take E constant, k target classes of two runs each. Enumerate all binary maps Z on the 2k runs and all 3ᵏ covering supports by selecting either member or both from each class. For each occurring z compare the represented target classes with all k. At k=2, 6 of 16 maps passed on full support, only 2 on every single-class test and exactly those 2 on every covering support. At k=3 the counts were 10 of 64, 2 and 2. Enumerating sign assignments for n=1 through 5 gave exactly 2 possible vectors per output for a reused orientation versus 2, 4, 8, 16, 32 for independently variable orientations.

For the pinned `papers/Main.md` (SHA-256 `9f9031aaa26ed5cce2570afb2622f226ff285ec4831cc3471f9ab899fb50756b`), lines 402–411 and 945, this supplies an M1 test for durable records used jointly. It does not justify R3's universal contacts or R6's supply of fresh cells and operational separation. A repeatable sign is compatible with classical states. No complete qubit (M2), universal composition (M3), physical inclusion (M4) or emergence law or empirical departure (M5) follows. To apply the criterion, specify realizable preparation supports and controlled histories, then test accumulated records on the same targets. Restricting preparation supports can invalidate the necessity of constancy, precisely as the one-use example shows.
