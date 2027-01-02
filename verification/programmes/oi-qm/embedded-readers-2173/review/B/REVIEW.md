# Opposition B on selective measurement, #2175

**Checkpoint** `dd2fbe1344a36a04601982d7aba470fb3622b54f`

**Verdict.** The stated binary-channel optimization survives under the full independence and communication hypotheses in `B/depth/LEAKAGE.md`. The synthesis omits a material part of the independence condition. I give an exact counterexample to the weaker reading below. The field tests support a prepared pulse and, with separate timed commands, short storage and use. I found no implementation of the conversion from arriving pulse to commands. The evidence supports neither a prohibition of better controllers nor a functioning manufacturer.

**Question under review.** Two independent fair labels X,Y undergo a common flip with probability 3/20 to form the loads. One uniformly selected question asks X, Y or their parity. The target accuracies at each label pair are 17/20, 17/20 and 1. A competing unassisted model sends one classical bit or one qubit, with a common encoding given a shared classical hint. G denotes the best advance probability of guessing the question. The error is the largest total variation distance over label pairs and questions, which for a binary output is an absolute difference of probabilities.

## High priority. The joint law of the setting and hint

`ASSESSMENT.md` line 53 names hint independence from the labels. For the load-only numbers specify that **the pair consisting of the setting and all prior side information beyond the input is independent of the pair of labels together with the flip**. Use a uniform setting, include accessible previous records, and forbid other label or flip channels. The full version at `LEAKAGE.md` lines 7-11 is essential. If the hint simply contains the flip, it is independent of labels and of the noisy loads separately. An encoder seeing the loads can then undo the flip even at advance guessing probability 1/3.

Here is a stronger attack. Draw the setting S uniformly and independently of the labels and flip R. Let H equal S except that, on a flip, X and Y exchange names. Parity keeps its name. H by itself is uniform even conditional on both labels and R. The best guess from H succeeds with probability (0.85 + 0.85 + 1)/3 = 0.9. The joint observation of S and H reveals R on the bit questions.

Send the single bit named by H, calculated on the loads. For parity it is always right. On a bit question guess fairly if S differs from H. When they agree, invert the received answer independently with probability 3/34. At **every** label, each bit score is (17/20)(31/34) + (3/20)(1/2) = 17/20. Thus even the classical load-only simulation can fit all three binary laws below G = 1 with only marginal independence. `attack.py` checks this exactly. This attack violates the full hypothesis and leaves the theorem under that hypothesis intact.

The same caution applies to reuse. Drawing a single random setting and repeating it can give a uniform marginal on every trial while one prior observed setting gives G = 1 on later trials. Assess the encoder's actual history at each cut.

## The minimax argument and one numerical correction

I checked the following steps of `LEAKAGE.md` lines 13-80.

* At a fixed hint, the three nonconstant sign coefficients of the four Bloch vectors have total squared norm at most one. The binary effect offsets disappear under uniform inputs. Signed orthogonal coordinates attain the entire bias ball. The bit analogue follows by listing the 16 deterministic messages and allowing sign choices in each readout.
* Splitting a hint into columns constant over nested supports preserves row totals and column maxima. This relaxation is sharp when optimizing over hint laws, since split hints are admissible. It need not be sharp for a specified physical hint law. Randomly revealing S with a flag justifies filling any unused budget.
* For qubits, concavity at the midpoint of x squared and x squared plus two gives d at most e. Monotonicity from x = 1 gives l at most d. The proposed masses attain both constraints on pair and triple overlap. For one bit the triple is cheapest per unit of overlap. `PulseLeak.lean` handles integer mass inequalities. The support, symmetry, separation and real-valued optimization require the analytical argument.
* Permutation and sign symmetry apply to the **input** biases. For the relevant nonnegative errors the required parity bias is at least the bit bias. A separating direction can put its largest weight on parity and equalize the other weights. The pure parity direction cannot separate. Independent input shifts with corrected output signs, or the signed-axis preparation, give uniform scores at every input. This is needed to turn mean-score bounds into worst-label TV optima. The independent flip attenuates the two bit biases by 7/10 and preserves parity.

My independent check enumerates all basic solutions of the seven-support mass problem before symmetry reduction, using rational elimination. It numerically maximizes the normalized score gap over the whole parity-weight interval, allowing the parity weight to be smaller than the others. All 28 values agree with `margin.txt` to the displayed interval precision. This check uses floating point for the support and search. The author's rational brackets supply the tighter certificates. At fresh G the two qubit errors are about 0.120119073 and 0.165881950. At G = 1/2 they are about 0.057154504 and 0.114717897. Exact parity exhausts each participating hint's norm. The remaining bit demand costs at least 0.7 times the square root of two in column maxima for original-label qubits and 1.4 for one bit. For an exact simulation with only loads and full independence all three demands are perfect, forcing disjoint supports.

**Low priority.** `B/depth/REPORT.md` line 166 gives “at most 57.07%”. The attainable optimum (1 + sqrt(0.02))/2 is 57.071067812% to nine decimal places in percent. Mark the short decimal approximate, as in the synthesis. The difference does not affect comparison with 100%.

## High priority for physical interpretation. Information available before actuation

In `B/depth/REPORT.md` sections 2 and 4 I recovered the old, current and next digits at (0,0,-15). They are (5,3,1), (1,3,5) and (2,3,4) for Y, parity and X. In the earlier preparation one complete current slice hides the selection, while one older digit identifies it. In the late version both cut slices agree and a supplied frame at 1 gives the same continuation. This distinguishes a setting unknown to a restricted encoder from one unknown to the full past.

For each first actuator I looked for observations distinguishing its designated setting from both alternatives across all pairs of loads. For each conflicting pair I found the nearest differing observation from tick 0 until just before actuation, then took the largest of those distances. The first numeric column below reproduces the author's free pooling. In the second, an observation at distance d and time u must satisfy d at most deadline minus u, with even slack. Each update moves one edge in one tick or stays at the site across two ticks. The third column demands a single distinguishing observation under that same restriction.

| First command | All observations | Pooled within past cone | One observation within cone |
|---|---:|---:|---:|
| Y (0,1,-3), 26 | 4 | 5 | 5 |
| Parity (1,2,-1), 30 | 9 | 13 | 13 |
| X (0,3,-2), 39 | 5 | 7 | 7 |
| X (1,2,-2), 39 | 6 | 7 | 10 |

These are pulse-only histories. The calculation omits earlier command feedback in other settings. Even the cone test grants access to unmodified observations without paying to route or process them. The radius-two obstruction at the first Y actuator holds even at fixed load. No exclusion of enlarged or differently initialized equipment follows.

## Medium priority. What can be exchanged independently?

On the 4 by 4 periodic cylinder the contact K is (1,3,-3). In question order Y, parity, X the designated ticks are 29,33,41. M, N and L have the same transverse coordinates as K and axial positions -4, -2 and -1. The pulse-only system reads M at 48. The invasive device writes N one tick after the contact and uses L one tick later, declaring one below 4.

In both pulse designs the contact history and terminal substitution tables reproduce. The raw digit M at 48 needs the question. On load 10 it is 2 for both Y and X, with opposite required answers. In the depth pulse trial I held the contact at background from each possible later start through 48. Only starting at 48 preserved the fixed decoder for every substitution, separately for each question. A final symbol alone does not demonstrate an isolated transfer. For the parity code every nearest neighbour has both context parities. All 1,152 choices of source shift and opposite-parity residue pair have a decoding collision.

The invasive device passes both blank slices, contact replacements and 32 memory exchanges per question with the source cleared after writing, both alone and with the matching pulse. Its output depends on the integrity of the remaining context. In load 00 of each matched experiment fix N at 0 and clear K on both available slices after writing. Change just the current parent (0,3,-1) of L to its value from load 01.

| Question | Changed parent | L before and after |
|---|---|---|
| Y | 0 to 7 | 7 to 1 |
| Parity | 7 to 0 | 2 to 7 |
| X | 1 to 6 | 2 to 4 |

Every decision reverses. This mathematical perturbation breaks the correlations among the other operands. The author's whole-context test survives. It would be incorrect to extend it to arbitrary independent changes at each bypass. `PulseGate.lean` requires the action residue condition, which the perturbation can violate. `PulseLimit.lean` concerns a narrower reader and fixed offsets. The six blanking obstructions also reproduce.

## Geometry, timing and service

The W passive rows and early translated copy survive all four spare pairs. The first pulse's 27 timing cases reproduce. In the depth detector a slip exactly on the flip gives 77/80, 37/40 and 17/20, exposing the importance of the mask hypothesis. The 8 by 8 natural challenge gives 4/4 throughout under periodic replication. With one detector it gives 2,3,2 correct. Isolating the decrement as well gives 3,3,1. The following ordinary use succeeds 13,2,9 times out of 32. The argument for prefixes of earlier ordinary launches inherits the qualified support premise from #2174. Its gap is adequate for the late, short, detector-only changes. A pulse meeting old traffic needs separate evidence.

The common threshold is a physical update. Sustained collection of both bits, routing a late setting, preparing blank stock and financing repeated attempts are separate tasks. The combined reader in the synthesis uses its own supplied schedule. I would retain the distinctions among those experiments.

## Reproduction and exposure

I am a nonauthor internal AI reviewer. I verified the supplied manifest digest `978dc094240a21aab116d0054246e2291c4e5bbfadf981d0c7fd1d4eef0629d7` and every listed file. I read the review instructions and grant, the checkpoint protocol, synthesis, resource map, B brief and reports, B proof sources and selected scripts and outputs, and the pinned #2174 common CODES account. I searched the lab text for benchmark statements. I had no access to other reviews of this checkpoint or outside sources. The checks below use independent implementations after source inspection. I did not rerun Lean, repeat every discovery search or validate the other tracks' proofs.

From the directory containing this review, set `root` to the checkpoint evidence directory containing `ASSESSMENT.md`. Use Bash, Python with assertions enabled, and NumPy.

```sh
set -eo pipefail
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 MKL_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
sha256sum -c SHA256SUMS
python3 -IB attack.py "$root" | cmp - attack.txt
python3 -IB field.py | cmp - field.txt
```

`attack.py` reads only the printed margin table. `field.py` uses the report drives and initial slices, integer arithmetic, periodic transverse coordinates and quiet axial ends at plus and minus 76 with the inner adjacent planes checked. All physical perturbations here are diagnostics. Scientific disposition remains with the owner.
