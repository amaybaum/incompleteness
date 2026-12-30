# D. Independent audit of the cosmic-rotation programme (30 December 2026)

Rule throughout: the rounded cubic rule, raw values 0..q-1, unless a line says otherwise.
Tags: [Lean] kernel-checked, [proof] on paper, [finite] exact finite computation, [numerical], [reading] interpretation.

## 1. Answer in five lines
1. The mathematics I recomputed is right. All eight requested items agree with my own code, two of them with corrections of scope.
2. The devices are far more fragile than the reports say. The quiet eight-level vacuum itself is only metastable: two one-level errors start a disorder that was still growing at my last tick (160). A device cut to a finite transverse size fails from its edge inwards.
3. The mirrored-background transport tests could not have found a rotation. When every neighbour sum of the background is a multiple of three, and nothing wraps, the background drops out exactly [Lean]. Handed backgrounds of a different kind do act without wrap, at every large enough alphabet [finite].
4. The "sharp 75% timing obstruction" is correct but rests on launching source and analyser on the same tick. The same analyser started one tick earlier, or left running, removes it, with the same port and clicks.
5. In the scanner one step of "polarisation angle" is exactly an eight-tick delay [Lean]. Its decoder reports a rotation when only the path length changes. "Polarisation" there is our label.

## 2. Verdict table

| Capability | Claimed | My verdict | Hidden assumption | Evidence |
|---|---|---|---|---|
| Microscopic handedness | established under preparation | **Keep.** Counts 832/820 right. The original effect is a wrap effect, gone at q=64. **Upgrade** in another medium: no wrap needed | period-4 pattern filling space; ensemble over 1536 placements | [finite] check 8, t13, t17 |
| Mirror-sensitive interactions | established | **Rephrase**: "a mirrored *detector* exchanges its outputs; mirroring the *background* changes nothing without wrap" | background sums are all 0 mod 3 | [Lean] `noRotation`; [finite] |
| Two-component transverse transport | exact conditional constructions | **Keep**, add "on infinite sheets, with no error nearby". The components are two spatial patterns | infinite transverse extent or a small torus; exact vacuum | [numerical] t3, t18 |
| Accumulated rotation | unresolved | **Split.** Excluded for all backgrounds with sums 0 mod 3 without wrap [Lean]. Open for the other backgrounds, where a first mirror-odd leak exists but the medium melts | the tests used only blind backgrounds | [Lean], [finite] t17 |
| Electromagnetic continuum | conditional, substantial limitations | **Downgrade in wording**: scalar wave limit plus a decoder. Gauss' law holds for white noise. The error table measures the decoder's stencil, not the rule | growing alphabet; chosen axes, length, labels, parity | [Lean] `gaussFree`; [numerical] t15 |
| Autonomous polarisation observation | partial, sharp timing obstruction | **Rephrase.** The obstruction belongs to co-launched trains, not to the port. No observer inside the rule exists yet | source and analyser launched on the same tick | [Lean] `freeRunning`; [finite] t9, t10 |
| Physical memory and reset | established in particular prepared channels | **Keep, with the word "ideal"**. Real mechanism inside the rule. Not finite in three directions. A one-level error in about three placements out of ten is fatal | infinite sheet or torus; endless pulse trains; exact vacuum | [finite] full 3-D; [numerical] t3, t4 |
| Recovery of exported information | established conditionally | **Keep.** The copy is a real mechanism. The accounting theorem (`Memory.exterior`) holds for every reversible rule | the channel outside stays perfectly quiet | [finite] scattering identity; clocked copy read, not rerun |
| Origin of polarisation probabilities | unresolved | **Keep.** The probability results are about abstract tables. The lattice contributes equal weights over eight launch slots | uniform slot; threshold at 24; calibration equality | [finite] t8; `Six`, `Access`, `Calibration` contain no lattice |

## 3. What I recomputed (own code, from the prose)
| Item | Result |
|---|---|
| Scattering identity | exact from t=-40 to 80 on 161 layers [finite] |
| 1628 receiver, full six-neighbour 3-D, 4x4x4860, bits 1,0,0,1 | reads 4,3,3,4; two full core slices return each round [finite] |
| 48-level scanner | formula = 3-D run on a 48-cube for four settings; 1, 3/4, 1/4, 0, 1/4, 3/4; A and B equal in every frame; disagreement 3/4 against 1/2; four clicks sort all 48 cases; 11 consecutive clicks give 46 words, 12 give 48 [finite] |
| 75% ceiling | bound: p1 <= p0+p2 gives 1/2+3p1/8+p4/8-(p0+p2)/4 <= 3/4. The five-sample reader fires on sources 1, 2, 4 only, so 3/4 is attained [proof + finite]. With no false alarm allowed the best is 5/8 |
| Half-speed bound | no violation for (q,b) = (8,3),(8,4),(10,0),(10,5),(10,9),(9,0),(19,9); attained at (10,0). The pulse 1,2,2,1 moves at exactly 1/2. A patch of half-width 4, 8, 16 keeps that speed only to tick 12, 20, 36 [numerical/finite] |
| ... outside its hypothesis | reach in 24 ticks grows with the alphabet: 14 at q=101, 16 at 1001, 20 at 10^6. The bound is a low-alphabet fact, not a property of the rule |
| Nine-level ray | -6,-2,8 repeats for 30 ticks on the axis [finite]. With random one-cell errors of density 0.01, two of six rays are left at tick 7 and none after |
| Octahedral broadcast | rebuilt from the prose; all sites right for q=2,8 and radius 8,16 [finite] |
| Maxwell readout | same four-digit field errors (0.5376, 0.1788, 0.3092, 0.0909) [numerical] |
| Also | analyser truth table for 432 settings; 5152 cycle for all 16 inputs; the 4x4 comparison table; 832/820 |

Not recomputed: the 3-D multi-station copy, the record/echo tables, the counting programs, the two-point impulse test, the phase array, the direction classification, and the equilibrium-independence theorem. I read those proofs and found no error, but reading is weaker than checking.

## 4. New statements

**D1 (blind media) [Lean `colour`, `blind`, `noRotation`, `inRange`].** R(S+m)-R(S) depends on S only through S mod 3. So if a background solution has every neighbour sum divisible by three, any solution minus the background obeys the flat rule, as long as nothing wraps. A pattern and its mirror then give the same displacement at all sites and times.
*Proof.* With S=3k, R(3k+m)=k+R(m). Subtract the two recurrences and use induction on time.
Every mirrored template background in the folders (2+sF, 4+sF, 5+sF) has this property. The earlier reports do say the two hands agree "within the margins". They do not say that this makes the null result automatic.

**D2 (active media) [Lean `active`].** If |sum of six neighbours of F| <= 1 at every site, then b+s_t F with s=1,1,-1,-1 solves the rule. No wrap occurs once the alphabet leaves a margin. Where the sum is not zero, a single one-level signal can pass or change.
[finite] For a random handed F of period four with this property, the mirror-odd mean response to a three-tip probe after three ticks is +19 over 6144 placements per hand. It is -19 for the mirror image and 0 for the old template. After one tick it is always 0, by D1's formula.
[finite] In one fixed placement a pure U pulse has V overlap 0, +1, -1, 0, -1, +1 after 1, 2, 4, 8, 16, 32 layers (U overlap 2 to 7). In the mirror medium every sign of V is reversed. The sign fluctuates with distance, and by 32 layers the noise has grown to 1.56 levels rms, so no transport law can be read off.
Weak point: one medium, small numbers, no distance law. This is an opening, not a rotation.

**D3 (the vacuum melts) [numerical].** In the flat vacuum 3 of q=8:
- one cell changed by one or two levels blinks for ever and is harmless; one cell changed by three starts a growing disorder (checked to tick 150);
- two like one-level errors, two sites apart on an axis on one slice, also start it: 42 changed cells at tick 20, 9,410 at 80, 44,006 at 120 (reach 34), 130,792 at 160 (reach 45). The reach grows by 0.25 to 0.3 layers per tick;
- independent one-level errors of density 0.01 melt a 96-cube by tick 150, density 0.001 by about tick 300. The final fraction with |d|>=2 is 0.625, the uniform value 5/8;
- more levels do not help. The same growth appears at q = 7, 20 and 1000, and random errors melt the vacuum at q = 10^6.

**D4 (quiet or useful) [Lean `confined`; rest numerical].** If a cell can move by at most one level from the constant medium b (q=2, or q=3 with b=1), a disturbance never crosses a coordinate plane it starts behind.
*Proof.* Beyond the plane only one neighbour can differ, by at most one, and R(6b±1)=2b.
In every other uniform static medium up to q=12, and every uniformly moving one for 3<=q<=12, a random 5x5x5 blob spread (one or two trials each, 90 ticks). So among uniform media tested, the ones that contain errors also carry no signal, and the ones that carry signals melt.

**D5 (insulated slabs) [Lean `insulated`].** At q=2 take rows y=0,1 equal to 0 and rows y=2,3 equal to 1, repeated. Any disturbance placed in a set of these two-layer slabs stays in those slabs for ever. One quiet slab separates everything on its two sides. Inside a slab a change can travel at one layer per tick [finite, 30 ticks].
This is the stripe medium of `physical/origin.md`. Its insulating property was not noticed. It is not a wire: a static two-level medium uniform along z cannot have a guide of finite cross-section. [proof: stationarity allows each site at most one opposite neighbour in the cross-section, but the cell of a finite region with largest x, then largest y, has two.]

**D6 (angle is delay) [Lean `angleIsDelay`].** While both trains are present, raw(s+1, t+8) = raw(s, t) in the scanner. Launching source 0 later by 8k ticks gives exactly the probability table of source index -k. A detector that decodes this "angle" cannot tell rotation from path length.

**D7 (timing) [Lean `freeRunning`; finite].** Let the unmodified analyser train run all the time. For every analyser phase and every launch time, each B source has one colour whose clicks between 8 ticks before and 17 ticks after launch differ from those of every A source at every launch time.
Lean covers a reader that knows the analyser phase. The computation covers an unknown phase, with a longer record. So an abstract reader reaches 100% on one isolated block.
With a fixed known lead a single tick already suffices. Weak point: the reader is abstract, and the analyser supply is a resource. The earlier marker (one extra missed click) is a special case of a lead.

**D8 (decoder does the work) [Lean `gaussFree`; numerical].** Centred divergence of centred curl is zero for arbitrary arrays, so the readout satisfies Gauss' law on white noise. On exact continuum samples, with no lattice rule at all, the field error is 0.3078 against 0.3092 at 24 cells and 0.0905 against 0.0909 at 48. A wave at twice the speed also has zero divergence. Only the first-order evolution residual detects it (3.0), and that residual tests the scalar wave equation.

## 5. Fragility of the devices [numerical]
| Device | One one-level error nearby | Random one-level errors |
|---|---|---|
| Free pulse sheet (q=8) | 7 of 24 placements ahead of it break it; the others leave no trace | - |
| 1628 receiver | 9 of 30 placements spoil the core completely (about 40,500 of 92,672 cell values), 5 of 30 give a wrong read | density 1e-5: 2 of 6 reads wrong; 1e-4: 5 of 6 |
| Four-corner analyser | 28% of placements in a 7x7x16 box spoil at least one corner | corners right: 95% at 1e-4, 62% at 1e-3, chance at 1e-2 |
| 48-level scanner (48-cube) | 10% of all cells wrong after 48 ticks | 1e-4: 31% of clicks wrong; 1e-3: chance |
| Broadcast, q=8, radius 16 | 86 to 100% of sites keep their message | shell sites still carrying it: 40% at 1e-3, 11% at 1e-2 |

A single error is either harmless or fatal for the receiver. There was nothing in between.

**Finite size.** Cut the receiver's sheet to |x|<=K in an otherwise perfect vacuum. The central line first goes wrong at tick 25, 49, 95, 173, 239 for K = 4, 8, 16, 32, 48. One read needs 660 ticks and one round 1628. That is about one layer per five ticks. By extrapolation a round needs a half-width of some hundreds of layers, and unlimited operation an infinite sheet. The 4x4 torus hides this.
Conversely the half-speed bound gives a sufficient margin. If a flat gap of more than T/2+1 layers along an axis separates the errors from all cells the device occupies up to tick T, the errors do not reach it before T [proof, from `Front.envelope`]. Together these are a readiness budget: the clean margin grows in proportion to the operating time.

**Control that misled.** The earlier failure controls for the receivers move whole sheets of cells or remove clean pulses. They stay inside the one-dimensional reduction. A one-cell error leaves it. One-cell errors were tested elsewhere (743 changed cells in `search/propagation.md`, two dead rays in `selection/medium.md`), but the lesson was not carried over to the devices.

## 6. Do the Lean theorems say what the prose says?
All ten earlier files compile with only the three standard axioms. No sorry.
| File | Judgement |
|---|---|
| `Front.envelope` | The strongest one. It covers the raw modular rule. The neighbour geometry is a hypothesis, easily met on Z^3 |
| `Port.sector`, `alias`, `command` | Sound. The link from rule to table is prose. `ceiling` is arithmetic: the coupling inequality enters as the hypothesis `cover` |
| `Scatter.encounter` | Seven ticks by thirteen layers of the axial reduction. All other cells and all crossings are prose. My replay confirms the identity |
| `Signals.broadcast` | Weak. The hypothesis `supply` contains the whole geometry of the medium. Existence of the medium is prose plus finite replay |
| `Memory.exterior` | True of any rule of this second-order form. It says nothing specific to the receiver. `cost` assumes the key lemma (`reflect`) |
| `Timing`, `Framing` | Statements about a click formula, not about the lattice |
| `Six`, `Access`, `Calibration` | Probability and algebra only |
No file contains the receiver, the reset, the second memory or a detector. The reports say "partial formalisation", which is fair.

## 7. Most valuable, most misleading, missed links
**Most valuable:** (1) the half-speed bound; (2) the parity-sector rule and the alias behind the 75% bound; (3) the four-corner event inside one sector; (4) the receiver whose cleared bit is found outside; (5) the pair of scanners with equal calibration and different laws.

**Most misleading:**
1. "One finite region can read any binary stream." It is finite along the axis only.
2. "We found no accumulated rotation" on mirrored backgrounds. By D1 no other result was possible there without wrap.
3. "Sharp obstruction for the original port." It is an obstruction for a co-launched analyser.
4. "One lattice can approximate both polarisations of Maxwell waves." The rule supplies two scalar waves. Transversality, both polarisations and Gauss' law are supplied by the readout.
5. "Indefinitely", "arbitrary distance", "permanent record" without "in an exactly quiet infinite vacuum".

**Links missed:** handedness and transport meet through S mod 3 (D1, D2); the front bound and fragility combine into a clean-margin budget; angle = delay links the timing problem to false rotation signals; the binary stripe medium is also an insulator (D5); the melted vacuum shows the uniform value 5/8 in D3, which suggests the equilibrium of `origin.md`, where prepared references do not exist [reading].

## 8. What is left, and meaning for the others and for OI
- Supplied from outside in every device: starting slices, sheets of infinite extent, pulse timing, the reading site and tick, thresholds.
- Rotation question: use media with S mod 3 not constant. Demand a control that changes only the path length (D6), and report melting time beside every distance.
- Observer question: drop co-launch. The real obstacle is hardware that is finite in three directions, not the clock.
- For OI [reading]: a low-level world with this rule has no stable uniform vacuum that also carries signals, in the range tested. Records then need a clean region that grows with their lifetime. This is a constraint, not a contradiction, and it concerns the rounded rule only.

## 9. Best next step
**Priority: error containment, before any further capability.** Find a structured medium, probably q = 2 to 4, that carries a signal and confines errors, starting from D5. Two targets: a guide of finite cross-section (it must vary in time or along its length), and a gate at the contact of two slabs. Touching active slabs do influence each other [finite, t23]. Until then further devices share the same unprotected vacuum. Second priority: D2 media that stay quiet, for a genuine rotation test.

## Files
`check.py` (12 s, ends "all as expected"), `Audit.lean` (output in `leanrun/`), `core.py`, `evolve.cpp`, and the scans `t1, t3-t15, t17-t23` with `t13f, t16b`. Sections 4 and 5 quote t3-t7, t17, t18, t20-t23; `check.py` repeats a smaller sample of these. Random counts are small samples and have no error bars.
