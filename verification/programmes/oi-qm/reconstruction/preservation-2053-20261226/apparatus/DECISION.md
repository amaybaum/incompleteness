# When can an apparatus prepare a pair of records?

**OI focused investigation**  /  #868 and #2045 under #1973  /  26 December 2026  /  Owner review

> **Decision.** Preparation is the first bottleneck. Using only one-sided data through tick 1, even an ideal reader must get the target parity wrong with probability at least 7/32 on accepted trials. Surrounding the target removes that guarantee. Neither geometry supplied the complete physical procedure.

### The two questions

Can the same deterministic microscopic dynamics naturally generate the preparations, interactions, records and comparisons necessary for observation while simultaneously restricting their composition to quantum-compatible behaviour, without independently imposing those restrictions?

Can the same embedded apparatus generate the matched preparations and subsequently act on the relationship between their retained values while preserving the relevant individual measurement capabilities?

### Four verdicts

| Explanation | Decision and scope |
|---|---|
| A · Preparation impossible | **Established for early one-sided selection.** Even arbitrary joint processing of the available data cannot select an exact parity. General physical preparation, including later routing or an enclosing apparatus, remains unresolved. |
| B · Comparison impossible | **Established for a restricted class.** A response confined to one colour cannot distinguish U and V on matched, otherwise unfiltered backgrounds. The two demonstrated actions remain separate. A general exclusion of distributed use is unresolved. |
| C · Capabilities conflict | **Unresolved.** No comparison with matched individual baselines and a common population for either subsequent reading was established. Ordinary expiry of the local record supplies no evidence of necessary disturbance. |
| Unrestricted counterexample | **None verified.** The enclosing example defeats an information bound. It supplies no apparatus that prepares, compares, acts and preserves both reading options. |

### Framework assessment

The result narrows the physical question. It leaves the assessment of quantum reconstruction unchanged. Existing OI principles have not been shown to select quantum composition. Neither a need for new principles nor a failure of OI generally follows from this conditional law.

---

## 02  #868  What five unseen inputs prevent

### The trial

Binary N1 runs on the infinite cubic lattice. Each next bit is its previous value XOR F(S), where S sums its six current neighbours. F is one at sums 2, 3 and 4 and zero otherwise. All bits on starting slices −1 and 0 are independent and fair. No outside writes, clocks or imposed boundaries are used.

Call the two origin bits at ticks 2 and 3 X and Y. The desired sources are U, equally likely 00 and 11, and V, equally likely 01 and 10. Each target word occurs unconditionally with probability 1/4. The issue is how the apparatus could physically make either mixture.

The one-sided box has 64 sites with first coordinate 1 to 4 and other coordinates −1 to 2. Its single neighbour of the origin is I = (1,0,0). Take the high input there at tick 1 as a candidate trigger. It occurs on half the trials. It is high and changes the update relative to the low alternative on 5/32 of all trials. Even this latter class leaves all four words equally likely. Identifying its effectiveness needs outside data.

### A bound even for an ideal reader

Hold every starting bit fixed except the five tick −1 entries at the other neighbours of the origin. Through tick 1 each such entry can change only its own site's update. All five are outside the box. All records to the right of the origin's coordinate plane remain unchanged. The second target bit Y also remains fixed because it belongs to the opposite colour.

The five resulting neighbour values at tick 1 run through all 32 equally likely words. Write s for their sum. The two rows show the counts for either fixed input at I.

| Bit at I | Values of s giving F = 0 | F = 0 | F = 1 |
|---|---|---|---|
| 0 | 0, 1 or 5 | 7 words | 25 words |
| 1 | 0, 4 or 5 | 7 words | 25 words |

The first target bit X is the origin's fixed tick 0 bit XOR F. An early selector can keep or reject the entire group, but cannot separate its members.

> **Conditional bound.** When both selection and prediction use only the one-sided history at ticks −1, 0 and 1, the error probability on every positive selection lies between 7/32 and 25/32. This includes abstention and adaptive use of those data.

This is a limitation on knowledge and on exact preparation decided by that history. A process that only starts there and uses new inputs later is outside the bound. The numerical rate uses the fair product law. Positive probability for every consistent finite assignment of starting bits suffices to rule out zero error for finite selectors.

---

## 03  #2045  The equal-size challenge

### What changes when the target is surrounded

Use the cube with coordinates −1 to 2, replacing the origin by (3,0,0). Keep the same law, 64 sites and early observation times. Write I, J, K for the three positive axis steps. The following is a control on what an ideal reader can infer. No new machine is introduced.

| Early data inside the enclosing region | Required values for a chosen pair of bits a,b |
|---|---|
| Tick −1 | I has value b. |
| Tick 0 | The three negative neighbours are 1. I,J,K have values a,1,0. The site 2I is 1. The four sites I ± J and I ± K are 0. |
| Tick 1 | All six neighbours are 0. Sites 2I,2J,2K have values 1,0,0. Of the twelve diagonals formed by two distinct axes with signs, only the three with two minus signs are 1. |

The update at I forces the origin's tick 0 bit to be b, so X = b. Write v for its unseen tick 1 bit. At tick 2 each negative neighbour sees a sum between 2 and 4 and outputs 0, whatever the exterior. The three positive neighbours output a XOR v, 1 and 0. The origin's next update cancels v, giving Y = a.

### Possibility, probability and access

Each of the four patterns fixes 33 independent bits when expressed on slices 0 and 1. These slices are again independent and fair because, given the current slice, the next flips each independent previous bit by a fixed amount. Each pattern has probability 2⁻³³. An analyst pooling two patterns per parity would obtain U or V at probability 2⁻³² each. The combined acceptance rate is 2⁻³¹.

At a named location this is roughly one qualifying pattern per 2.15 billion random attempts on average. That comparison assumes fresh independent attempts. Seeing the pattern somewhere on an infinite lattice supplies no physical means of finding, retaining or repeating it. No internal process was demonstrated that pools the right alternatives. The example has a low input at I on tick 1. It cannot be combined with the earlier high trigger or assigned the unfiltered channel's performance.

**Consequence.** Early information can suffice on rare cases in the enclosing geometry. Physical control of the corresponding preparation is still missing. Rarity alone proves no impossibility.

---

## 04  #868  What the two records can do

### All paths, including memory and timing

Colour a site at a tick by the parity of its coordinates plus that tick. Every input to an N1 update has its output's colour. Combining one initial colour from each of two possible worlds therefore combines the entire histories in exactly the same way. This holds for the full lattice. It covers both geometries, all delays, successive interactions, routing and any timing decisions made within each colour.

For the four target words with a common background at ticks 2 and 3, the two complete sets of local responses have the form (L₀,M₀), (L₀,M₁), (L₁,M₀), (L₁,M₁). Changing the first input changes precisely the same part of the subsequent history for either value of the second. This also covers a spatially distributed set of paths. No path in one colour can enable or disable a path in the other.

A source accepted by separate conditions in each colour must permit their recombinations. If 00 and 11 occur, 01 and 10 also occur. The same reasoning applies starting from the odd pair. This excludes both exact supports for such sources. Pooling several combinations by their relation can evade the argument. Calling that pooling an available operation would assume the disputed capability.

### Strongest positive physical example

The unfiltered target bits send signals to R = (1,1,0) at ticks 6 and 7, using Option B’s four-tick result. Each receiver bit disagrees with its source with probability 33,011/65,536. Both are present at tick 7. Each enters a later update at R, at ticks 8 and 9 respectively. Changing that record alone at the immediate input changes the update. Each update complements its own record with probability 25/32 on the unfiltered law.

At tick 10 the update at R uses R's tick 8 entry. The update at I takes R's tick 9 entry as a neighbour input. Neither tests agreement. These links do not establish end-to-end influence from the original records. An analyst testing whether the receiver entries agree obtains a probability gap of 59,049/1,073,741,824 between externally grouped U and V. Granting that joint readout would break hiding. Its physical use is the missing step.

### The limit of the obstruction

A distributed pattern can carry a relation even when no part changes the operation of the other. The proof does not identify every possible meaning of joint physical use with a single final bit. No method for removing either path while keeping the source population and bypasses matched was established. An accessible source tag would also distinguish the groups without proving that the records were compared.

The 25/32 local rate cannot be multiplied into the four-tick signal rate. Conditioning on an earlier target can change the neighbour fields that govern the later updates.

---

## 05  #1973  Decision, verification and next question

### Disturbance and the score boundary

The literal pair at R moves on even without a comparison. We found no calibrated physical choice of either original reading at the matched tick-12 deadline. No verified comparison branch, equal-cost unrelated interaction or recovery branch supplies the missing common population. Delay, loss of access, alternative reading orders, temporary disturbance and use of extra memory therefore remain distinct from necessary incompatibility.

**A destructive comparison revealing parity would already defeat hiding.** It could demonstrate a genuine trade-off. It would leave the quantum boundary unexplained.

| Benchmark for the two guessing biases a,b | Decision |
|---|---|
| Ordinary line · a + b ≤ 1 | No operational advantage over this line was established. |
| Quantum circle · a² + b² ≤ 1 | Neither a physical upper bound nor attainment follows. |
| Unrestricted square · 0 ≤ a,b ≤ 1 | No physical score region was established. Protection alone can admit the square in the earlier mathematical control. |

The parity prediction error concerns early access to the target pair. It does not bound the two individual guessing biases. The required preparations, fair label and setting procedures and robust equivalence have not been jointly realised.

### Verification status

Lean 4.33.0 rebuilt three modules from source. Separate kernel replay passed for all three. The 50 named theorems cover whole-history recombination, conditional support, the finite counting bound, the enclosing control and nonempty examples. The only axiom dependencies were subsets of propositional extensionality, quotient soundness and classical choice.

A non-author independently checked the hidden inputs, all 32 assignments per case, the 16 relevant completions of each enclosing word and the R updates at ticks 8 and 9. The fair-start probability argument, the meaning of an embedded operation and the preservation test remain outside the kernel. Owner verification remains necessary. The package includes proofs, controls, criticisms, failed build logs and a separate resource account.

### Smallest remaining question

Can the enclosing apparatus itself route the two alternatives of one matched mixture into the same later procedure, without an external parity filter or an accessible source label? A causal witness or a proof covering that routing class would address the first gap. The present investigation stops here. No extension is authorised.
