# A new reader can take the mark while the source still recognizes the pulse

**Yes for recognition. No for the specified calibration.** In the [registered comparison](SCOPE.md), one common field lets H acquire the old mark, keep it and control C. Simultaneously A distinguishes pulse from absence at the prescribed threshold. Even the old mark and the pulse decision together can remain readable at A. But imposing just **two** of the eight exact source outputs prevents any mark difference from reaching the entire region two or more edges away through cut 3.

**Goal link (§A.47).** For [#914 row 20](https://github.com/amaybaum/incompleteness/issues/914) and [#1723](https://github.com/amaybaum/incompleteness/issues/1723), which distinctions exist, which can reach an embedded observer in time, and which can that observer acquire and use while retaining another capability? Here the source and reader share physical inputs. The pulse is already in flight at release. The result concerns simultaneous services. There is no independent choice after writing.

**Admission.** The [arranged-stock criterion](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7463632907) allows prepared matter. The [common operation requirement](../oi-qm-ext-1/pair-operation-source.md#L164-L178) still calls for a forward source, operating contacts and a complete record map. The starts, independent variation and observation ports below are assigned. One update supplies the interactions and writes from those starts. No physical procedure for preparing the family or independently justified observer interface is established. Physical measurement sourcing remains **NOT PASSED**. The following results are conditional on the stated dynamics and tasks.

| Requirement at A | Fresh write, retention at H and action at C | What decides it |
|---|---|---|
| Exact response with blank helpers, tested alone | No mark reaches H on that stock | A works alone |
| No output demand at cut 2 | Yes | Two first currents carry the mark |
| Same decision at threshold one, all eight starts | Yes | The same two currents suffice |
| Exact response to absence and the middle strength only | Yes | Two changed currents saturate the bound |
| Same decision and a common decoder for both labels, all eight starts | Yes | All six first currents carry the mark |
| Exact response on the full menu | Impossible | Calibration at mark zero with strength 15 and mark one with strength 21 suffices |

[Forward fields and all controls](FIELDS.md) · [Lean bound](Pulse.lean) · [Reproduction](LEAN.md)

## 1. What can a protected response rule out?

Fix a complete background for two marks $x=0,1$ and a menu of probes $k$. Include every memory, clock, program, helper, random tape and possible route. Compare at fixed probe. Look at the first outgoing states on paths to the reader by its deadline. These can carry information in their timing, old slots or other coordinates as well as the currents that feed back. A constraint on the returning currents can exclude transmission only if it also covers every timely carrier or the uncovered carriers are separately shown insensitive.

Suppose the protected response uses the integer sum $S_{xk}$ of returning currents and a direct memory input. Let $P_{xk}$ be the set of sums giving acceptable responses **with that memory**. The exact row test is $S_{xk}\in P_{xk}$ on every start. To bound transmission, suppose the upstream law gives

$$
S_{xk}\equiv B_x+g_k\pmod q
$$

with the same probe shift for both marks. Write $[\cdot]_q$ for projection into residues. Then $[B_x]_q$ must belong to

$$
K_x=\bigcap_k [P_{xk}-g_k]_q.
$$

Suppose also that each changed outward entry contributes a positive integer increment modulo $q$, with total $D\le L$, unchanged entries contribute zero, and $[D]_q=[B_1-B_0]_q$. The number of changed entries is at most

$$
\max\{d\in\{0,\ldots,L\}:[d]_q\in K_1-K_0\}.
$$

Indeed each change costs at least one unit in this sum. An empty set excludes the service itself. A zero maximum excludes all such changes. One can use a separate bound at each probe if the contributions vary. Without the common shift one needs the actual coupled rows.

The sign and size restrictions matter. Opposite changes such as $(x,-x)$ transmit the mark at fixed total even with an injective response. A change in a timing bit invisible to the return evades the argument too. Conversely, even a many-to-one response can impose a zero bound if the probe menu samples both edges of a response interval. Projection alone supplies only necessity. One must check integer lifts and, independently, whether one preparation produces the required rows and contacts.

## 2. The two returns that settle calibration

Use [rounded Q](../propagation-gain-1913-20261213/RESULT.md#L11-L20) everywhere on the cubic lattice. Each cut holds $(y_{t-1},y_t)$. With $q=65536$, let $\rho$ reduce to $[-32768,32767]$. Use the ordinary sum of the six centred face currents before rounding.

$$
G(s)=\lfloor(s+1)/3\rfloor,\qquad
y_{t+1}(p)=\rho\left(G\left(\sum_{i\sim p}y_t(i)\right)-y_{t-1}(p)\right).
$$

Use orthogonal unit axes $u,v,z$. At release put $x$ at $A=0$ and $3k$ at $W=2u$, with $k=0,5,6,7$, independently. Both lags vanish. Start $H=-v-z$ and $C=-2v-z$ blank in both slots. All other initial entries may be arbitrary with finite support, fixed over the eight starts. Include all strategies realized this way, with success required on every admitted tape. Require $y_1(A)=0$.

With helpers blank the first currents next to A are $k$ at $E=u$ and zero elsewhere, since $G(3k+x)=k$ and $G(x)=0$. A stays quiet at 1. Its pair at 2 is $(0,G(k)-x)$. Thus $G(k)=G(G(3k))$ is zero on absence and two on presence. The exact code also distinguishes the old mark.

**One common field.** At a neighbour $i$ of A, let $s_i$ be its initial side sum omitting A and W, and $p_i$ its initial lag. Of these six, only E touches W. The actual first current is

$$
n_i(x,k)=\rho(a_i(x)+k\mathbf1_{i=E}),\qquad
a_i(x)=G(s_i+x)-p_i .
$$

Thus $d_i=a_i(1)-a_i(0)$ is one exactly when $s_i\equiv1\pmod3$, zero otherwise, independently of the pulse. A unit increment remains detectable even at a wrap from 32767 to −32768. The ordinary centred change there is $1-q$. Put $B_x=\sum_i a_i(x)$ and $D=\sum_i d_i$. Then $D=B_1-B_0$ counts the changed neighbours, $0\le D\le6$, and their actual sum is $S_{xk}=B_x+k-qm_{xk}$ for some integer $m_{xk}$.

**Both directions of the row test.** At A the lag is $x$. Exact calibration cancels that same lag modulo $q$ on both sides, leaving $G(S_{xk})\equiv G(k)\pmod q$. With $e(k)=k-3G(k)\in\{-1,0,1\}$ the acceptable sums are precisely

$$
P_{xk}=3G(k)+\{-1,0,1\}+3q\mathbb Z.
$$

Every calibrated sum has this form by the remainder bound. Conversely rounding any such sum gives $G(k)$ plus a multiple of $q$. For a direct lift test, require $B_x=b_x+qj_x$ with

$$
b_x\in\bigcap_k [-1-e(k),1-e(k)],\qquad
j_x\equiv m_{xk}\pmod 3\quad\text{for every } k.
$$

Necessity follows by subtracting $k$ from the acceptable sums. The resulting offsets all lie in $[-2,2]$ and represent $B_x$ modulo $q$, so they must coincide. Substitution gives sufficiency. This keeps the wrap counts that projecting to $K_x$ can lose.

**Two rows suffice.** At $x=0,k=5$ the offset belongs to $[0,2]$. At $x=1,k=7$ it belongs to $[-2,0]$. Hence $D$ lies in $[-4,0]$ modulo $q$. Among zero through six only zero qualifies. In particular any first transmission must spoil at least one of these two specified outputs. The [checked bound](LEAN.md) gives $D\le 2+e(a)-e(b)$ from matches at $(0,a),(1,b)$ here. Keeping absence and $k=6$ gives $D\le2$.

For the full menu one can also recognize **all** exact fields locally. Besides quiet at 1, require $D=0$, $S_{0,0}\in\{-3q,0\}$ and $n_E(0,0)\le32760$. Necessity of the sum follows from the common offset zero and the range of six centred entries. Only E can wrap as $k$ rises from 0 to 7, and one wrap would violate the congruence modulo three. Conversely those conditions give $S_{xk}=S_{0,0}+k$ throughout, hence exact calibration. This is a test of a given field. It grants no ability to choose its local values separately.

## 3. What the observer loses under calibration

At fixed probe the entire initial difference is the current at A. At 1 the source lag still holds $x$. Its current is common. Only the six neighbours could have different currents and the two matches force all six equal. Their lags are common too. At 2 only A can differ, via its lag term. At 3 only A and its immediate neighbours can have different pairs. This is the earliest the difference retained in the lag could reach even distance one. This follows directly from the two update inputs at each step.

Consequently all histories at distances at least two through 3 agree, even pooled with a clock, arbitrary coding and the pulse value. This covers H at 2, C at 3, paths avoiding H and every other location at distances at least three. The mark survives at A but cannot reach H or C in time. No unused field, earlier store, remote cooperation or feedback in this class can change the identical exterior views by these deadlines. Access to A, advance correlations with the mark or a later appointment would change the test.

The [actual contacts](FIELDS.md) show why weakening the requirement matters. The source receives the same signals that feed the reader. Its cut-2 response and the cut-2 write at H are simultaneous. A later act at C cannot cause the earlier discrepancy at A. On the six-current preparation a decoder can even reconstruct the *reference* output from the changed level. An exact physical level can still matter to a further contact, but no required downstream operation here needs that level. A physical comparator acting on A's classification remains open.

## 4. Dependencies and limits

* **Prior coverage.** [The first-emission test](../exterior-distinction-914-20261213/RESULT.md#L20-L45) treats an older-slot variation. [The paired K2 read](../k2-paired-read-914-20261213/RESULT.md#L5-L16) protects a free target. [Rounded selection](../cumulative-access-1723/RESULT.md#L9-L43) uses supplied marks. [Earlier receiver histories](../forward-receiver-914/RESULT.md#L7-L25) fail a different preparation test. The [binary rule theorem](../record-use-914/RESULT.md#L27-L56) assumes a decision interface, and the [earlier preimage test](../record-use-914/RECEIVER.md#L63-L71) fixes side inputs. Here the bound derives what all six first currents can carry under a concurrent request, over arbitrary common backgrounds.
* **Derived within the model.** The two-row bound and the fields give an exclusion and attainments. Neither needs a finite total carrier, recurrence, inverse or linear microscopic evolution. The first specific dependencies are the one-edge update, the translation $G(s+3k)=G(s)+k$, the unit increment, and the width of the response preimage. A finite observation cone suffices. The proof permits arbitrary dynamics elsewhere that preserve these rows and the timely paths.
* **Removal test.** Delete the subtracted lag everywhere and recompute the blank reference as $G(k)$. Old-slot differences can now merge. The bound still holds with $p_i=0$ and the same cancellation of the common direct term, now zero. The exhibited implementations do depend on the lag. Without it the two-current stock already gives $G(2)=1$ at A on mark one and absence. The side values needed to fire C also disappear. This tests those implementations only.
* **Additional premises for application.** The specific rule, encoding, calibration, deadlines and ports are model or task inputs. They isolate first arrival and the two margins of one response band. Their physical selection remains unresolved.
* **Scope of incompatibility.** Full calibration and fresh delivery are incompatible in this class. The [matched replacement](FIELDS.md) remains unsourced. No incompatibility with OI foundations or necessary cost of acquisition has been derived.

As in [the controller and reader comparison](../readiness-transfer-914/RESULT.md#L114-L124), timely access depends on the recipient. Neither [cancellation across histories](../readiness-transfer-914/ACCESS.md#L121-L135) nor the [calibrated history bound](../history-origin-914/Reduction.lean#L367-L375) transfers. The mechanisms here are classical. There are no preparation weights, Born selection, path amplitudes, action phases, Feynman composition, quantum incompatibility or empirical test. Retain the [OI-superset objective](https://github.com/amaybaum/incompleteness/issues/1169#issuecomment-6891338304) and agreement with performed experiments within uncertainty. P-C remains unresolved. No premise is adopted.

Signed by Codex · pulse_author · F1 scientific author · 16 December 2026
