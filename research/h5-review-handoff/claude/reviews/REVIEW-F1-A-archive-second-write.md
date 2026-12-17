# F1-A · Can a second write coexist with an earlier archive? · Independent scientific review

**Reviewed.** Draft pull request #1982, commit `78af3700c8609e214b97fd747f2edd8008628c31`, directory `verification/programmes/oi-qm/reconstruction/archive-second-write-914/`, read in the order given.

| File | SHA-256 |
|---|---|
| `SCOPE.md` | `cce9bb602b3412d0725bea88051f6d8815fe1d6320126797013cdbb566825da8` |
| `RELEASE.md` | `4535f33b876c3968882e6b58a67aaabe82b383d3ab6e93c067986788771a503f` |
| `FEEDBACK.md` | `f44a74f981843e3f5329dd21ce415d107cb34b000c809bdae440b73012ff352c` |
| `PROOF.md` | `198c81addb3b2b8599c2acb680596068bf731a2d65efd9ea30415d5b9e93b44a` |
| `RESULT.md` | `8aa77ee281f1bda74cb4fc97d5c2c7d8b49a2266f55c1433bb81ba46d4374a7a` |

**Kind of review.** Analytical, by hand. No computation, enumeration, trial or formalization was run, and the open joint question was not attempted beyond a short look for a simpler argument. No internal review of this result was sought or read; the verdicts below were fixed first.

**Prior involvement.** The result checks and extends reductions from my design reassessment of F1 revision 2 on the exchange branch (the sector reduction, the first-arrival lemma, the doubling coefficient, the crossed control and the sufficient release condition R8). Where the result confirms those, my agreement is not independent evidence.

***

## 1. Verdicts

| Principal claim | Verdict | How checked |
|---|---|---|
| U is feasible (all twelve relevant stock symbols zero) | Confirmed | Recomputed tick by tick for every site through tick 7. |
| H is feasible (the stated nine-parameter choice) | Confirmed | Full table for the five inputs, without using the polynomial certificate; the certificate's lines then agree with the table. |
| Release criterion: $A=k$ for all $x$ and $B=D$ unless $e=k$, necessary and sufficient | Confirmed | Derived the release equation again and followed the group argument step by step. |
| The two feedback chains (archive at 7 equals actuator at 5 exactly when $F_1=b_{f1}$; first arm site at 5 equals $F_3$ exactly when $H_1=b_{h1}$) | Confirmed | Each equivalence re-derived. |
| For J: $F_1\ne b_{f1}$, $H_1\ne b_{h1}$, $F_5\ne D$ at exactly one first label, and the archive takes $D$ at 7 on that label | Confirmed, conditional on J being feasible | Re-derived. |
| Uniform intermediate clearing cannot give J | Confirmed | Follows from the first chain. |
| $K_P=10$, $K_H=12$, $K_U=12$; $K_J=12$ if feasible | Confirmed | Relay necessity and the two delay-line necessities re-derived. |
| Nine-parameter form, shift and scaling normalizations | Confirmed | Every row of the shift table recomputed; scaling checked for homogeneity. |
| Forced delay $D=r_0-2f_*$ | Confirmed | Re-derived. |
| Parity repair of the first archive code; at most three free parameters with a possible two-way choice | Confirmed as a chain of implications | Each step re-derived; not exercised on any instance. |
| The remaining test is equivalent to J | Confirmed | Both directions followed. |
| J | Open | As stated in the result. |

I found no error, no lost solution and no invalid normalization. The remaining test is complete. The files state their limits accurately. My additions are qualifications of scope and interpretation (sections 3 to 5) and a recommendation on how to decide J (section 6).

***

## 2. Notes on the verification

**U witness.** With $t=g(x)$: tick 1 gives $t$ at both near sites and $-y$ at $Y$; tick 3 gives $H_3=F_3=t$; tick 4 gives $S_4=x$, $2x$ at both outer arm sites, $R_4=3x$, $(d1)_4=x$, $(d3)_4=-g(y)$; tick 5 gives $H_5=-t$, $F_5=0$, $(d2)_5=g(x-g(y))$; tick 6 gives $-2x$, $-x$, $x$ at $h2$, $f2$, $R$ and $(d1)_6=-g(y)$; tick 7 gives $F_7=-y$, $H_7=0$. All as stated.

**H witness.** For $x=0,\dots,4$ I obtain $r=(2,4,3,0,1)$, $H_3=(1,0,4,2,3)$, $F_3=(4,0,1,3,2)$, $H_5=(3,1,0,4,2)$ and $F_5=H_7=(2,4,3,0,1)$. Each archive value is a permutation, $H_3=-F_3$, and $H_7=F_5=r$ as the first feedback chain requires for an aligned port. The twelve original stock symbols listed in the proof reproduce the nine parameters.

**Release criterion.** The step that carries the weight is that a nonzero translation cannot normalize the group of conjugated translations $gT_vg$ unless $g$ is affine. It is sound: an element of order five acting on a group whose automorphism group has order four must act trivially, and the centralizer of a five-cycle is the translations. The exception at the single label with $e=k$ is real and is correctly left free.

**Costs.** The necessity arguments free one symbol at a time, which is legitimate because fixing more symbols preserves a working decoder. The relay argument uses only the archive's first record. The delay-line argument correctly applies the release criterion separately at each value of $D$ and closes both cases; the case of no exception ends in the equivalence $H_5=F_3\iff s=u$, which I re-derived.

**Parity repair.** The map from $r$ to the first archive value is a conjugate of a conjugated translation, hence the identity or a five-cycle, hence even. A function that differs from a permutation at one argument has two repairs, differing by a transposition, so exactly one is even. Sound.

**Unused material.** The local restriction at the end of the proof's third section ($t^2=ab$) is correct and is not used in the later reduction.

***

## 3. Where the identities come from

At a site with exactly two neighbours the update reads

$$V_{t+1}+V_{t-1}=g(W_t+W'_t).$$

Because the cube on $\mathbb F_5$ is its own inverse, this is equivalent to

$$W_t+W'_t=g(V_{t+1}+V_{t-1}).$$

The four values around a degree-two site therefore satisfy the same relation whether one reads it forward in time or sideways in space. Seven of the eight ring sites have degree two. Both feedback chains are the propagation of one equality along a diagonal of this pattern, round the ring through the source. This explains why each alignment holds on every input or on none, and why the argument "does not require time reversal of the whole installation".

Two consequences for scope:

- The feedback identities, the compulsory exception and the forced delay rest on $g\circ g=\mathrm{id}$ and on a ring of degree-two sites of this length with this timing. Among primes for which the cube is a permutation other than the identity, only 5 makes it self-inverse. None of these statements is known for another alphabet, another drive or another geometry.
- The natural mirror of the ring runs through the actuator and the site $h1$ opposite it, pairing $R$ with $f2$, $H$ with $f1$ and $h2$ with $S$. The release conditions say that on regular inputs $R+f2$ is constant at ticks 4 and 6. Any attempt at a short proof should start there. I looked for one and did not find it (section 6).

***

## 4. Physical interpretation

**What is established.** Within one fourteen-site installation, with the cube law on five symbols:

1. *Release pins the actuator.* Whenever the actuator receives the second label on time, its value at tick 5 equals the fixed delay value $D$ on at least four of the five first labels. This is unconditional and follows from U alone.
2. *The archive and the actuator are locked together through the ring.* The archive at tick 7 and the actuator at tick 5 agree on every input or on none.
3. *Hence, if joint service is possible at all,* the actuator at tick 5 differs from $D$ on exactly one first label, and the archive at tick 7 takes the value $D$ on that label.

**How far the "partial retention" reading goes.** Four qualifications.

- It is conditional. If J turns out to be infeasible, statement 3 describes nothing.
- It is a pigeonhole consequence of statements 1 and 2. A permutation at the archive must take the value $D$ once, and it cannot do so on a label where the actuator holds $D$.
- It is not needed for reusing the actuator. The release witness clears the actuator completely at tick 5 ($F_5=0=D$ for every $x$) and still delivers the second label. The exception is required only when the ring-coupled archive must also survive.
- It is transient. In every release solution $F_7$ is a function of $y$ alone, and the actuator's other slot at tick 7 belongs to the independent sector. At the deadline the actuator holds nothing about $x$. What is "retained" is one intermediate value at one tick.

A more accurate summary: in this installation, release fixes an intermediate actuator value, the ring ties that value to the archive's later value, and joint service would need the two to disagree in a specific way on one label.

**Dynamics, geometry or principle.** The restrictions are genuine consequences of the installed dynamics: an unconstrained memory with the same slots obeys none of them. They are specific to the geometry, the schedule and the self-inverse drive (section 3). They do not yet support a general principle about register renewal. A principle would need at least the same conclusion for a drive that is not self-inverse, or for a second geometry.

**The equal price.** Twelve is the whole relevant stock. Both duties need everything calibrated, so the equality is saturation and carries no information about a trade-off. The joint question is entirely about values, as the result says.

**The five notions.**

| Notion | Status here |
|---|---|
| Retention | Global and automatic: the dynamics is reversible, so $x$ is always recoverable from the full state. Local retention at the archive through tick 7 is shown for one calibration. |
| Accessibility | Exact local records at named sites and ticks, as tests on the state. Shown for H and for U separately. |
| Acquisition | First arrival along a unique path, given full calibration. Shown. |
| Utilization | None. No decoder or action is installed, as the result states. |
| Sourcing | None. All twelve constants are supplied. "Physical measurement sourcing NOT PASSED" is unaffected. |

***

## 5. Feynman histories

No connection is established, and I would not describe the result as suggesting one.

- Every probability in this model obeys the classical rule of total probability over $x$ and $y$. The first label is never unrecorded: it is exactly recoverable from the global state at every tick, and under H it is also exactly recorded locally. There are no alternatives that fail to be distinguished anywhere, which is the situation in which amplitudes add.
- The statement that what an apparatus still holds constrains what it can do next is true of every reversible machine. Erasing a copy requires computing against another copy, and intermediate values that depend on the input must be managed. The present result is an instance of that, sharpened by one geometry.
- The specific restriction depends on a self-inverse drive on five symbols. A physical distinction between histories should not depend on that.

To establish a connection one would need: (a) a restriction that survives a change of alphabet, drive and geometry; (b) a native, operational definition of when two alternatives are or are not distinguished by any record, with a measurable consequence for later statistics; (c) a composition rule for those statistics that departs from classical addition of probabilities, derived and not inserted; (d) statistics at the level of an observer with finite access, not exact zero-error records under a fully calibrated supply. None of these is in hand. The result's own closing paragraph says as much and I agree with it.

***

## 6. Deciding J

**A simpler analytical resolution.** I did not find one. The exchange symmetry of section 3 organizes the conditions but did not yield a contradiction or a witness in the time I gave it. A hand evaluation of the reduced test is possible in principle (125 parameter triples per branch) and would be long and error-prone.

**A bounded exact computation is justified.** The question is finite, small and decisive, and both outcomes are checkable: a witness can be verified by hand in minutes, and an exclusion can be reproduced independently. I recommend the following design.

1. **Primary decision by direct simulation, not by the reduction.** Simulate the fourteen-site recurrence itself for all 25 input pairs and test the duties as the scope states them. Search the nine-parameter family ($5^9=1{,}953{,}125$ calibrations) or the full twelve symbols with early exit. This uses none of the lemmas, so an error in any reduction cannot hide a solution.
2. **The reduced test as an independent cross-check.** Implement the three-parameter test separately. The two must return the same set of joint solutions. Agreement is a control; disagreement voids the verdict.
3. **Controls that must pass before any verdict is printed.** The search for U alone finds the all-zero witness; the search for H alone finds the published witness; changing one constant in each witness breaks it; every U solution satisfies the release criterion; freeing any single relevant symbol breaks each duty.
4. **Decision rule fixed in advance.** J is feasible exactly when the primary search returns at least one calibration; the witness is printed. Otherwise J is excluded for this installation.
5. **A staged report.** Number of U solutions; number of those with exactly one exception at tick 5; number of those in which the archive is a permutation at tick 5; number in which it is also a permutation at tick 7. If no U solution has an exception, J is excluded at the second stage, which is itself a simpler statement than the full exclusion.
6. **Scope label on the result.** One graph, one alphabet, one self-inverse drive.

**What the answer would be worth.** It closes F1-A. It does not by itself say anything general: an exclusion obtained this way is arithmetic of one instance until a proof shows which property is responsible. If J is excluded, the useful analytical follow-up is to find the reason in terms of the exchange symmetry and ask whether it survives a drive that is not self-inverse.

A rough count suggests joint solutions are unlikely (the release and permutation conditions together cut the nine-parameter family by a factor larger than its size), but the identities of section 3 make such counts unreliable, and I would not predict the outcome.

***

## 7. Smaller points

- The result's title and lead say the two duties are attainable "at equal preparation cost". Adding that the cost is the entire relevant stock would prevent the reading that a balance has been found.
- `SCOPE.md` and `RESULT.md` link to my review and addendum on the exchange branch. Those commits are not on `main`. The result re-derives everything it uses, so the links serve as provenance; this should be confirmed when a landing is planned.
- The local restriction in the proof's third section could be marked as not used downstream, or removed.

***

## 8. Limits of this review

Every check was done by hand by one reviewer. The two witnesses were verified on all inputs. The general arguments were followed step by step, and the parity repair and the three-parameter reduction were not exercised on any numerical instance. I did not attempt the joint question. Recorded times on 17 December 2026: start 20:02:37Z, verdicts fixed 20:08:16Z; about 10 of the 60 minutes authorized were used.
