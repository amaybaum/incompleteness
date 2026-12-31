# Transmission through unknown environments

**Working comparison under #1062.** [Verification guide](../README.md) · [Check notes](#reproduction-notes). Numbered sections follow the original note. General implications await independent review.

## 1. What must survive transmission?

**An observer can keep learning even when every isolated change at the input is suppressed.** In a reversible cubic world, a distributed pattern carries one new bit per tick. An arbitrary change to any single neighbour of a clean receiver leaves its next reading unchanged.

The distinction that survives can belong to a whole pattern. A second reversible world begins with independent random bits. Its recorder repeatedly learns an answer that neither half of the incoming signal predicts on its own. A third keeps cubic symmetry and a random start by using a larger increment.

### Three questions with different answers

| Test | Result |
| --- | --- |
| Does every unit change pass locally? | No. The cubic receiver rejects isolated changes. |
| Can a specified collective message pass? | Yes, even through persistent faults at specified sites. |
| Can one sender force one symmetric reading? | No, if all five other inputs may vary arbitrarily. |

A unit change means adding one modulo the alphabet size. The earlier candidate law-selection condition required a unit output change, in either direction, for each unit input change with the other inputs fixed. Even the weaker demand for **any** output change fails here.

### What is necessary

For two equally likely intended messages with record laws P and Q, the best possible success from those records is (1 + TV(P,Q))/2. This follows by choosing the more likely message for each record and summing the larger probabilities. Perfect decoding requires disjoint supports for finite records. Any advantage requires different laws. These tests apply to the entire available record, including reference information.

If a one-symbol input must be read perfectly from a single output of the same alphabet size in every context, each input needs a nonempty disjoint set of outputs. Counting forces a fixed permutation independent of context. Even this need not preserve cyclic distances.

### Scope and independence

I test the finite observer and structural diagnostics C1–C4 in [Main §§1.2–1.3](https://github.com/amaybaum/incompleteness/blob/3.2.3/papers/Main.md#L36-L80) of OI 3.2.3. The cubic comparison uses the setting of [SM §4.1](https://github.com/amaybaum/incompleteness/blob/3.2.3/papers/SM.md#L238-L254). The examples are proposed alternatives. Earlier summaries were visible in the conversation. Neither ongoing team was consulted. This analysis makes no claim of novelty or blind replication.

## 2. A moving signal that rejects local changes

Give every site of the infinite cubic lattice a current and a previous value modulo five. Let A, B and C be the sums of the two opposite neighbours along each axis, modulo five. If at least two sums agree on a nonzero value m, set F = m. In every other case set F = A + B + C modulo five.

```text
xᵢ(t + 1) = F(A, B, C) − xᵢ(t − 1)    mod 5
```

The same formula recovers the previous layer from the next and current layers. The law is homogeneous and invariant under axis permutations and reflections. A blank stays blank. One isolated unit on blank neighbours gives F = 1. Two units on different axes also give 1, violating additivity.

### Transport and correction

Let n = x + y + z for the integer site coordinates. Choose any two-sided sequence of symbols s taken from {1, 2}. Set the two initial time layers to the travelling pattern below.

```text
xᵢ(t) = s[n − t]             A = B = C = s[n − t − 1] + s[n − t + 1]
```

The common sum is 2, 3 or 4. Subtracting the previous value leaves the next required symbol. Replacing any one neighbour by any value changes at most one pair sum. The other two force the correct answer. Two replacements can fail. With six ones, raising one input on each of two axes to two changes F from 2 to 3.

### A permanently unknown part of the world

Colour sites by r = x + 2y + 3z modulo seven. Their six neighbours have all six other colours exactly once. Allow arbitrary initial data on colour zero. Every healthy receiver has just one such neighbour, so induction keeps every healthy site exact forever. This even tolerates arbitrary overwrites of that colour on every tick.

In the closed reversible world the errors on colour zero obey e(t + 1) = −e(t − 1). They persist locally with period dividing four. The overwrite test adds external faults. It does not imply the sites repair themselves. The same induction confines a single isolated error anywhere on a clean pattern.

### How special is the rule?

The ten unordered triples of three distinct pair sums never enter the protected update or the two calibration tests. Assigning any of five outputs independently to each yields 9,765,625 labelled rules with these properties. This count makes no identification under changes of coordinates.

## 3. Starting with fully random microscopic data

A second example removes the prepared moving pattern. On an infinite line each identical site has two local bits (v, h) and two incoming triples A and B. All eight bits at every site start independently fair. The same reversible gate acts everywhere, followed by one step of rightward motion of the six outgoing bits.

### The gate

Let M denote majority. The gate T below just exchanges the words 011 and 100. In particular it is its own inverse. The symbol ⊕ denotes exclusive OR.

```text
T(a,b,c) = ( M(a,b,c),  M(a,b,1−c),  M(a,1−b,c) )
```

Write T(A) = (r, b, c), T(B) = (s, e, f), X = r ⊕ s and T(v,h,X) = (y, u, z). Keep (y, 1−u) and send (z ⊕ s, b, c, s, e, f). To invert, undo the shift, reconstruct z with s, apply T to recover v, h, X and then recover both triples using r = X ⊕ s.

| Starting pair | Action | New pair | Outgoing z |
| --- | --- | --- | --- |
| v differs from h | Capture X | (X, X) | old v |
| v equals h | Hold v | (v, 1−v) | X |

The phases alternate from any start. Each capture stores a collective answer for two ticks. At the next capture the old value affects the outgoing signal. Neither input triple alone predicts X because the other majority is independently fair. No single input bit always changes any fixed output bit across all gate contexts.

### Why fresh inputs keep arriving

For any finite horizon, take that many sites immediately upstream. After their first gates all output bits are independent and fair by bijectivity. Reveal the rightmost outgoing word. Its remaining local pair and the incoming words and pairs needed for the next step are still independent fair bits. Discard the left edge and repeat on the shorter interval. This proves independent fresh arrivals for every horizon, independently of the target’s initial bits.

### Observed memory

Observe v only. A change means the last tick captured, so the next change probability is zero. After no change the last tick was a hold with probability 2/3, giving a next change probability of 1/3. This contrast holds at either present value. The observer learns one fresh fair answer every two ticks. The hidden phase contributes at most one bit of initial uncertainty.

## 4. Fresh bits without a prepared signal

Can the absence of guaranteed unit transmission coexist with continually fresh readings on a symmetric cubic lattice without an engineered train? Yes, if a different increment can carry the information. This example makes that limitation explicit.

### A four-symbol nonlinear rule

Write a symbol x as 2a + b, with a and b bits. For the six current neighbours let g equal one if exactly one low bit is set, and zero otherwise. Use this update at every site, where p is the previous symbol at that site.

```text
x(t + 1) = 2 ∑ⱼ aⱼ(t) + g − p    mod 4
```

The rule is reversible, isotropic under cubic symmetries and calibrated on blank and single-unit inputs. With two neighbours already equal to 1 and all others zero, changing a third from 0 to 1 has no effect. In contrast, adding 2 to any neighbour always adds 2 to the output.

| Response to adding one | 0 | 1 | 2 | 3 |
| --- | --- | --- | --- | --- |
| Cases among 24,576 directed changes | 9,984 | 768 | 9,984 | 3,840 |

### Why one fresh bit arrives every tick

Start the two infinite layers at times −1 and 0 with independent uniform symbols. The entire low-bit history is fixed by its own initial data because the next low bit is g XOR the previous low bit. Condition on those initial low bits. The high bits then obey a linear recurrence with a known additional carry term.

```text
a(t + 1) = ⊕ⱼ aⱼ(t)  ⊕  a(t − 1)  ⊕  1{ b(t − 1) > g }
```

For the reading at the origin at tick t ≥ 1, the high bit initially at (t, 0, 0) contributes exactly once. Only the direct path can travel that distance in t ticks. It cannot have affected any earlier reading at the origin. Even after fixing all other initial high bits, that fair bit decides the new high bit. This proves fresh information at every tick, including conditional on the whole earlier one-site record.

### The same site shows memory

Successive full lattice layers stay independent and uniform by reversible subtraction of the older layer. Given current and previous symbols at the origin, the next low bit differs from the previous one with probability 6/64. Thus earlier readings affect prediction at fixed present. This does not guarantee transport of an independently chosen message through arbitrary interference.

## 5. When can a sender force a chosen bit?

Consider one reading of the next scalar at a site, with the previous value known and fixed. The sender sets a fixed subset S of its six neighbours. The other inputs may be arbitrary and may differ between the two possible messages. The receiver has no other access. Assume all signed axis permutations preserve the rule.

### Three or fewer controls always fail

A symmetry can carry S entirely off itself. If S uses each axis at most once, reverse all axes. If it contains a complete pair, exchange that axis with an unused axis and reverse any singleton axis. In one configuration put the first message on S and the rotated second message on the disjoint copy. Viewed after inverse rotation it realizes the second message with exactly the same output.

This overlap defeats zero-error decoding even across a fixed finite number of adaptive repetitions, provided the uncontrolled inputs can be chosen freely afresh each time. Along a common transcript choose matching outputs successively. The controlled locations must be common to both hypotheses at each step. A closed lattice can constrain these completions.

### Four suffice in the nonlinear example

Set two complete opposite pairs to sum to the same nonzero value. The third pair can do nothing to change it. Four possible messages survive. Of the 15 placements of four controls, exactly the three consisting of two complete pairs can send a guaranteed bit in this rule. Each incomplete pair has a completely free sum.

### Fresh independent uniform backgrounds

One controlled neighbour is masked by its opposite partner. For two controls on the same axis, fix their sum t. The two remaining pair sums are independent and uniform. The table counts outputs for the 25 equally likely completions after restoring the known previous value.

| Pair sum t | F = 0 | F = 1 | F = 2 | F = 3 | F = 4 |
| --- | --- | --- | --- | --- | --- |
| 1 | 2 | 12 | 3 | 5 | 3 |
| 4 | 2 | 3 | 5 | 3 | 12 |

With equal priors, summing the column maxima and dividing by 50 gives 72%, optimal over two-input choices here. Repeating 1 versus 4 against fresh independent backgrounds gives 95.33% in ten trials and 99.59% in 25. These are controlled channel tests, separate from the autonomous evolution.

**Comparison.** For ordinary addition modulo five, every unit change passes through. Yet one uncontrolled uniform neighbour makes the output uniform for all messages. With arbitrary unknown inputs this rule needs control of all six for guaranteed decoding.

## 6. Which conditions are actually met?

### The observer in the cubic example

An infinite plane is optional. Identify sites by their pair (n, r) from section 2. This leaves seven sites per layer, with axis steps changing (n, r) by ±(1, d) for d = 1, 2, 3. The rule descends because these increments are independent of position. It also works on the original cubic lattice.

Choose the symbols independently and fairly from {1, 2}. Read the full current and previous pairs of sites (0, 1) and (3, 4) in these coordinates. Each is healthy. In order, the four displayed entries are

```text
V(t) = ( s[−t],  s[1−t],  s[3−t],  s[4−t] ).
```

The next first entry is fresh even given the entire past. The next third entry equals the preceding display’s second entry and is independent of the present display. This is an exact delay record. It requires access to the two registers and says nothing about how a joint reader is constructed.

### Checks against the observer criteria

All three examples use a finite readout inside a larger world. Hidden inputs affect future readings (C1). The prepared train preserves a symbol until it reappears, the line holds a captured bit until export and the four-symbol rule retains a low-bit bias for two steps (structural C2). The environment has the required storage (C3). Earlier readings change predictions even at a fixed present (C4). No quantitative slow relaxation, full autonomous construction or general damage repair is inferred.

For comparison, under independent uniform initial layers in the five-symbol example, F is zero with probability 13/125 and each nonzero value has probability 28/125. The uniform two-layer law is invariant because subtracting an independent uniform layer yields another uniform layer given the current one. Thus the next value at one site has a distribution shifted by its previous value, even at fixed current value. This two-lag test alone does not establish a positive long-run information rate.

### Evidence and next experiment

The accompanying Python checks exhaust the cubic table and symmetries, one-neighbour faults on the code, control subsets through size four, the line gate and the four-symbol update. Finite tube runs and a two-arrival count exercise the proofs. The infinite-time statements rest on the arguments here. No Lean proof or independent review is claimed.

**Next test.** Seek a cubic law that combines the random start of section 4 and the fault tolerance of section 2. Test whether a local receiver can form, store and act on collective records without a guaranteed path for any single-symbol change.

## Reproduction notes

- gatecheck verifies the inverse and capture/hold truth table on all 256
  eight-bit words. Sensitivity counts distinguish input/output coordinate
  pairs from contexts. An initial guessed histogram failed. The actual
  exhaustive counts are 25 never, 18 one-quarter and 21 one-half. The test
  now records those regression values. No coordinate always transmits.
  Also checked are masking by the other triple and recovery of the XOR of
  two repetition-coded bits with at most one error per triple. This last
  guarantee concerns structured inputs, not arbitrary random triples.
- linecheck enumerates a two-site periodic tick, the exact two-arrival
  upstream triangle, and all three-visible-bit frequencies with independent
  incoming words. Freshness at all times on the infinite line is a paper
  induction. The two-site ring is not a source of indefinite novelty.
- cubecheck tries all 15,625 neighbourhoods against all 48 symmetries,
  all 96 strict individual faults on clean coded stars and control sets
  of sizes 1 through 4. For the control experiment, disjoint output supports
  for two different assignments mean a guaranteed message.
- tubecheck exercises 101 layers by 7 transverse labels, with the long
  direction closed periodically. Its two reproducibly seeded runs include
  local defects and time-varying overwrites respectively. Each checks
  72,720 healthy-site readings. Infinite-time protection uses the colouring
  proof. Closing the long direction makes this finite test periodic in the
  clean message train.
- channels enumerates distributions and the best equal-prior score with
  one or two controlled inputs. For repeated trials of sums 1 versus 4,
  two signed counts give the likelihood ratio 4^i (5/3)^j. Exact reflection
  gives the second law. The calculation agrees with brute force through five
  trials. Fresh completions are a channel assumption, not a conclusion
  about repeated interventions in the closed cubic model.
- fourcheck tests all 4^6 neighbourhoods, each previous value, the bit
  recurrence and all unit and two-unit increments. It propagates high-bit
  coefficients to tick 20. The all-time proof uses a unique shortest path.
  The count 24,576 equals 6 times 4^6 and concerns this test alone.

No formal proof assistant or outside scientific verification was used.
