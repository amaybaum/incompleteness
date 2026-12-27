# The two turned clocks run without firing the empty receiver

**Goal link (§A.47).** For F1/F5 under [#914][issue], can the same embedded receiver stay quiet on absence and later use a retained distinction in its first action? Test whether eliminating the earlier false contact preserves both timed inputs. Then ask how close another trace must be to the action at the read.

**Admission at 13:58 UTC on 15 December 2026.** Stop physical attribution at joint preparation. Admit the conditional paper comparison. **Empty test passes.** The proof below gives the joint history through tick 13. This is an author derivation for independent review.

## Physical input and overlap

Start with the [instrument requirement][packet] and [earlier source assessment][source]. Before assignment one forward procedure or an independently motivated law must supply the same receiver, permitting either sign and absence on every admitted prior receiver history. Specify both initial slices including the blanks, phase reference, tolerances and uncontrolled variation, release, failures, costs, residual fields, unused outputs and copies including logs. Carry that account through the operations. The [common blank background][background] stays blank by itself. The [support comparison][support] holds the procedure fixed when reweighting its starts. Neither gives this producer. Here the apparatus, alignment and timing are supplied exactly, with no log, variation or further instructions on vacancy. Counting and inversion supply neither a physical release nor event weights. Preparation remains open under #866 and #1147, instrument integration under #914 and weights under #1059.

Under [#1958][guide] I checked for overlap across the repository, including manuscripts, book, formal sources and verification records. GitHub index queries included “quiet receiver”, “passing signal”, K2 with receiver or read, signal with vacancy, clock with actuator and rounded with mark and bridge. Indexing and terminology can miss variants. I found no duplicate among the matches or the closest records checked at the [comparison base][base].

* The [straight-line latch][latch] uses a different signal and persistence test. The [two-line relay][relay] uses a continuing target. The [paired read][pair] starts with the target already supplied. The [first exterior difference test][flag] starts with one older unit against vacancy and a common exterior. Its hypotheses cannot be presumed on two arbitrary remainders.
* In [the earlier geometry][old], all 24 designs fire on vacancy. For shift 4 and opposite polarities both bridges start at 8 and both actuators at 9. Both designs that [retained a mark][hold] used another phase and already acted at 5 on either sign. The [independent check][review] confirms the missing intervention test. Even the [silent comparison relay][silent] misses both signs. A quiet start alone earns no measurement credit.

## A test with only the square orientation changed

Use [rounded Q][rule] everywhere on the infinite cubic lattice. A cut holds the older value and the current, in that order. For the ordinary integer sum of the six face currents use

$$
Y_t(p)=(y_{t-1}(p),y_t(p)),\quad
s_t(p)=\sum_{q\sim p}y_t(q),\quad
y_{t+1}(p)=\rho(G(s_t(p))-y_{t-1}(p)),\quad
G(n)=\lfloor(n+1)/3\rfloor .
$$

Here $\rho$ reduces modulo 65536 into $[-32768,32767]$. Blank means zero in each slot. Exchange the two outer times to invert. Finite support remains finite at every finite time in either direction, by one-step locality.

For channel $j=+1$ take $H=(2,0,1)$ and unit axes $u,v,z$ in coordinate order. Exchange the first two coordinates and axes for $j=-1$. Set

$$
D=H+u,\quad B=H+z,\quad A=B+v,\quad R=H+2z,\quad S=R+v .
$$

Keep detector polarity 1, reader polarity −1 and [shift 4][phase]. Turn the other corners $R+u,S+u$ to $R+z,S+z$. Keep both channels together. At cut 0 every lag is zero. Set the current at each $D$ to $j$, at $S,R+z$ to $-j$, and everywhere else to zero. This keeps six occupied input slots. Require undisturbed detectors and [K2 cycles][k2], blank $H,B,A$ throughout, and nonzero $R$ at 9 and $S$ at 10. Either a clock error or a spurious activation would stop the test.

## Joint solution

Call the diagonal through $R,S+z$ the diagonal $a$, and that through $S,R+z$ the diagonal $b$. The following currents are divided by $j$. Repeat the first two rows modulo six and the last row modulo four. The lag is always the preceding column in the respective cycle.

| Site | −1 | 0 | 1 | 2 | 3 | 4 | 5 | 6 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Each site of a | 0 | 0 | −1 | 0 | 1 | 0 | 0 | 0 |
| Each site of b | 0 | −1 | 0 | 0 | 0 | 1 | 0 | −1 |
| D | 0 | 1 | 0 | −1 | 0 | 1 | 0 | −1 |

Set every other site to zero at all these times and thereafter. To check this proposed solution, each corner sees two copies of the opposite diagonal current. For $w=0,\pm1$, $G(2w)=w$. Thus $a_{t+1}=b_t-a_{t-1}$ and $b_{t+1}=a_t-b_{t-1}$ in the table. At $D$ the drive vanishes and the lag changes sign. No entry wraps.

No exterior site has two neighbours on one square. The two common neighbours of opposite corners are the other two corners, and adjacent corners have none. The detectors are six steps apart and each lies at least three steps from either square. In particular $D+z$ loses its second input. Across squares the only corner pairs within two face steps are the two $S$ at height 3 and the two $S+z$ at height 4. At each such height $h$ the common neighbours $(1,1,h)$ and $(2,2,h)$ see opposite currents. Every exterior sum therefore has magnitude at most one. The drive vanishes, so the two blank exterior slices persist without feedback. This closes the induction on the full lattice.

Both channels have $R_7=-j$, $R_9=j$, $S_{10}=j$. Both slots at every $H,B,A$ stay blank. The ten stock sites suffice throughout. At 13 each detector holds $(j,0)$, each $a$ corner $(0,-j)$ and each $b$ corner $(-j,0)$. Ten occupied 16-bit slots remain. Those counts exclude the cost of imposing the blank exterior and of preparation, timing and reset.

## Prediction for the local comparison

At channel $j=x$ a free held mark gives $H_7=-x$ and $H_9=x$. With blank bridge lag and no other inputs, $R$ would then cooperate at **both** ticks. I expect suppressing the first response while preserving the second to require another paired-state difference within reach by 13. Test whether it can lie beyond reach at 11 and 12. A failure to realize any admissible triple would leave that necessity claim empty. Count actual starts and test redirection even if the graph permits only a late arrival.

The vacancy history is derived on paper conditional on the given update and arranged stock. Compatibility of the live inputs is the next uncertainty. A general timing theorem would require separate verification. No new kernel result or physical premise. Preserve [OI-superset][goal], independent physical grounds and quantitative agreement with performed experiments within uncertainty. No empirical test here. Physical measurement sourcing remains **NOT PASSED**. P-C remains unresolved.

[issue]: https://github.com/amaybaum/incompleteness/issues/914
[guide]: https://github.com/amaybaum/incompleteness/issues/1958
[base]: https://github.com/amaybaum/incompleteness/commit/0731d2197f4dd4cb5c43b0c4483402920167d07b
[packet]: https://github.com/amaybaum/incompleteness/blob/0731d2197f4dd4cb5c43b0c4483402920167d07b/verification/programmes/oi-qm/reconstruction/oi-qm-ext-1/pair-operation-source.md#L164-L178
[source]: https://github.com/amaybaum/incompleteness/blob/0731d2197f4dd4cb5c43b0c4483402920167d07b/verification/programmes/oi-qm/reconstruction/passing-signal-914/ADMISSION.md#L7-L11
[background]: https://github.com/amaybaum/incompleteness/blob/0731d2197f4dd4cb5c43b0c4483402920167d07b/verification/programmes/oi-qm/reconstruction/lead-validation-914/VACUUM.md#L5-L18
[support]: https://github.com/amaybaum/incompleteness/blob/0731d2197f4dd4cb5c43b0c4483402920167d07b/verification/programmes/oi-qm/reconstruction/preparation-support-914/RESULT.md#L5-L20
[latch]: https://github.com/amaybaum/incompleteness/blob/0731d2197f4dd4cb5c43b0c4483402920167d07b/verification/programmes/oi-qm/reconstruction/meas-q-20261120/RESULT.md#L345-L390
[relay]: https://github.com/amaybaum/incompleteness/blob/0731d2197f4dd4cb5c43b0c4483402920167d07b/verification/programmes/oi-qm/reconstruction/native-recorder-914-20261213/RESULT.md#L5-L40
[pair]: https://github.com/amaybaum/incompleteness/blob/0731d2197f4dd4cb5c43b0c4483402920167d07b/verification/programmes/oi-qm/reconstruction/k2-paired-read-914-20261213/RESULT.md#L3-L40
[flag]: https://github.com/amaybaum/incompleteness/blob/0731d2197f4dd4cb5c43b0c4483402920167d07b/verification/programmes/oi-qm/reconstruction/exterior-distinction-914-20261213/RESULT.md#L13-L44
[old]: https://github.com/amaybaum/incompleteness/blob/0731d2197f4dd4cb5c43b0c4483402920167d07b/verification/programmes/oi-qm/reconstruction/passing-signal-914/RESULT.md#L5-L31
[hold]: https://github.com/amaybaum/incompleteness/blob/0731d2197f4dd4cb5c43b0c4483402920167d07b/verification/programmes/oi-qm/reconstruction/passing-signal-914/RESULT.md#L39-L81
[review]: https://github.com/amaybaum/incompleteness/blob/0731d2197f4dd4cb5c43b0c4483402920167d07b/verification/programmes/oi-qm/reconstruction/passing-signal-914/RESULT-REVIEW.md#L19-L34
[silent]: https://github.com/amaybaum/incompleteness/blob/0731d2197f4dd4cb5c43b0c4483402920167d07b/verification/programmes/oi-qm/reconstruction/passing-signal-914/RESULT.md#L91-L93
[rule]: https://github.com/amaybaum/incompleteness/blob/0731d2197f4dd4cb5c43b0c4483402920167d07b/verification/programmes/oi-qm/reconstruction/propagation-gain-1913-20261213/RESULT.md#L11-L20
[phase]: https://github.com/amaybaum/incompleteness/blob/0731d2197f4dd4cb5c43b0c4483402920167d07b/verification/programmes/oi-qm/reconstruction/passing-signal-914/ADMISSION.md#L19-L31
[k2]: https://github.com/amaybaum/incompleteness/blob/0731d2197f4dd4cb5c43b0c4483402920167d07b/verification/programmes/oi-qm/reconstruction/k2-closure-1913-20261213/RESULT.md#L24-L33
[goal]: https://github.com/amaybaum/incompleteness/issues/1169#issuecomment-6891338304

Signed by Codex · quiet_author · scientific author · 2026-12-15 14:00:01 UTC
