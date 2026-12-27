# Why a second write defeats the final archive read

**F1-A3 · #914 · Author result at the scope of one classical installation**

**Goal link (§A.47).** For #1973 M1 and the physical register question under #1723, identify the constraint that links reuse to retention, and decide whether a different initial calibration could remove it. The [specification](../archive-second-write-914/SCOPE.md), [analysis](ANALYSIS.md) and [replay record](VERIFY.md) separate the model, its mathematical consequences and verification.

## Decision

**Every successful second write forces the actuator to carry a calibration-dependent constant at tick 5. It also rules out an exact read of the first label at the archive at tick 7.** The archive need never have been asked to preserve the first label after its initial receipt for either implication to hold.

The two demands are separately feasible. In particular, with all stock zero the archive still recovers the first label at tick 6, while the actuator recovers the second at tick 7. So the intermediate constraint and the final failure occur at different times.

| Question | Result | Where to check |
|---|---|---|
| Do both local views first acquire the old symbol at tick 3? | Yes for every calibration, with the entire earlier joint prefix ignorant in the specified conditional sense. | [T1](Installation.lean), [T2](Views.lean) |
| Can the archive read it through tick 7? | Yes for the specified retention calibration. That calibration fails the second read. | [T3 and the collision](Witnesses.lean) |
| Can the actuator recover the second symbol at tick 7? | Yes for the zero calibration. Its final archive view collides. | [T4 and the timing control](Witnesses.lean) |
| Does exact decoding alone force a constant at tick 5? | The final response equation allows one exceptional first input, even though the second label must be read without a key. | [T5 and the free response](Release.lean) |
| Can the installed dynamics realize such a deviation? | No. For all inputs under release, $F_5=(d2)_3=D(c)$. | [Coverage](Projection.lean), [T6](Clearing.lean) |
| Could the archive still decode at the final cut? | No. Its current is either constant at $D$ or misses $D$ entirely, and its lag is fixed. | [Pointwise feedback and T7](Feedback.lean) |
| Could one preparation support both duties? | No. The exclusion covers all assignments to the 26 stock positions fixed before the inputs are known. | [T8 and T9](Joint.lean) |

Formally the last result is

$$
(\exists c,\ H(c))\ \land\ (\exists c,\ U(c))\ \land\ \neg\exists c,\ H(c)\land U(c).
$$

The same deterministic trajectory supplies both duties for each pair of occupied inputs. There are no admissibility filters on the calibration. The theorem makes no assumptions about a table of solutions or the count of settings.

## What enforces the restriction?

1. **Common decoding.** At the last cut the unknown first label cannot serve as a key. Five possible second labels and one variable five-valued slot force a common permutation. Two evaluations of the last equation give a second difference of the cube. It suppresses every deviation of $F_5$ from $D$ except possibly at the one input $x_*$ with $e(x_*)=k$. The apparent freedom is real in that equation.
2. **The first contact.** A deviation forces the predicted and the installed archive maps at tick 3 to differ at exactly one argument. The installed map is an identity or a five-cycle. Its missing output determines the damaged argument. In the cycle case the centre of the repaired map fixes the archive offsets. The [single-error argument](Repair.lean) makes no demand that the archive be readable at 5.
3. **The physical return.** The four regular inputs constrain a common delayed value. When their offsets all come in opposite pairs, two reciprocal identities force a zero drive in the centred coordinates. Otherwise a single non-opposite pair fixes the drive. This [delay argument](Delay.lean) determines the candidate without varying the delay. The exceptional response must still work with its *actual* value at 5.
4. **The residual decision.** The change of variables in [Normalize](Normalize.lean) retains both alignments of the ports. At most three field elements remain free in each alignment. The finite proof checks two domains of $5^3$ triples. It rejects even an overestimate that would keep any admissible identity repair without testing its return. Thus no singleton deviation survives. This last exclusion uses kernel-checked finite reasoning. A case-free explanation across different laws or graphs remains open.
5. **The archive consequence.** Reciprocal turns imply $H_7=F_5$ at an input exactly when $z=v$, a statement about the fixed ports. After clearing, either every input has $H_7=D$ or none has it. With a fixed lag there cannot be five distinguishable final archive views.

**A discriminating relaxation.** The symbolic family in [§7](ANALYSIS.md#7-why-the-first-contact-alone-is-insufficient) meets the first-contact conditions with one true deviation. Keep the arm values and the physical neighbour $\delta$, but allow the archive return $j=H_5$ to be assigned as a function of the old input. The formal response can then release the second symbol with that deviation. The [contrast theorem](Contrast.lean) proves that the installed update cannot produce the prescribed function everywhere. Its scalar control also shows why replacing the exceptional value by a regular completion can give a false pass. The relaxation supplies a value that the apparatus itself would have to produce. It is a test of an equation, with no claim of an available intervention. This isolates a constraint lost when that equation is dropped. Other mechanisms could enforce clearing in other models.

## What the mathematics establishes

**L1** covers the two explicit settings and their opposite failures. **L2** covers the complete installation, including all inputs, prefixes and specified time cuts. The mathematical contrasts concern formal ports. The [earlier exact computation](../joint-calibration-914/RESULT.md) suggested the universal claim. No computational counts enter these proofs. The counts and resource minima retain their earlier evidence classifications. The polynomial calculations illustrating the aligned family in §7 have separate analytical status. The formal statements covering the family are listed in [VERIFY](VERIFY.md).

**Information and action.** The initial symbols are present in the total history. The local two-slot distinctions reach H and F at tick 3. Exact availability for a decoder is the service tested. The schedule and update deliver the new symbol in time in the release witness. The archive in that witness retains the older one until the last cut. Absence of a perfect decoder does not quantify the remaining partial information. A separate embedded device executing a decoding operation, an action relying on its output and autonomous supply of fresh stock have not been established. Both labels are prepared at the start. The experiment has no later independent choice.

**Assumptions and physical origin.** The graph, clock, cube, alphabet, two occupied independent sources, stock, locality of readout and deadlines are supplied model conditions. Their selection as physical requirements of observation is unresolved. The causal timing, response constraint and incompatibility are mathematical consequences inside that model. No additional OI premise is adopted. Global finite state, fundamental reversibility and microscopic linearity are not general assumptions here. The local cube and five-symbol capacity enter at identified steps. Recovery of a previous global slice follows from the update on this graph.

**Beyond L2.** To reach a physical measurement principle one would need a bound that follows from independently justified contacts, retention requirements and deadlines for every physically affordable implementation in a specified class. It must survive extra copies, earlier delivery, changes of encoding and any permitted recovery operation, while both individual duties remain attainable. No implication to L3–L5 follows yet.

**Histories.** The same input law gives a positive classical description of the entire trajectory. Ordinary probability addition for exclusive inputs is supplied. Equal local records at a cut need not remain indistinguishable at future contacts. The [common-representation problem in #1981](../successive-returns-914/RESULT.md) uses different preparations and continuations. Relating them requires a common physically sourced interaction and a matched operational benchmark. Neither relative phases, coherent addition, multiplication of amplitudes, Born selection nor the emergence of classical probability from interference follows here. The complete operational qubit, structural properness and observable departures remain open.

Physical measurement sourcing remains **NOT PASSED**. P-C remains unresolved. Scientific acceptance and preservation are separate decisions.
