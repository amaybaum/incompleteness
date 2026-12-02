# OBS-RESOURCE — Late selection with a two-class memory

**Paper result.** For the pinned schedule, the two-class checkpoint ceiling is \(18/24=3/4\). A two-class cap at every inter-read gap lowers the sharp ceiling to \(17/24\). Both ceilings include all intended attempts and hold for the stated common stochastic kernels. The ideal attaining operations require supplied preparation, fixed timing and an independently qualified information boundary for any physical use. [Exact approved plan](https://github.com/amaybaum/incompleteness/blob/f1553900b7276a689c05cd4b343ed201ef9110aa/verification/programmes/oi-qm/reconstruction/hobs-native-access-memory-914-20261202/PLAN.md#L37-L47) · [Owner execution decision](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7335247064)

## Intended law and accessible records

The intended bits \(X_1,X_2,X_3\) are independent and fair. The intended address \(J\) is uniform on \(\{1,2,3\}\) and independent of the bits. The same binary port receives \(X_t\) at ticks \(t=1,2,3\). The schedule delivers \(J\) by codes \(00,01,10\) at ticks four and five. Its prepared value has no path to the acquisition memory through tick three. The tick-six score is one for a valid return equal to \(X_J\). Wrong, missing and invalid returns all score zero. The denominator is the 24 equally weighted intended \((x,j)\) pairs throughout.

In the checkpoint comparison the complete accessible old-input response passes through a class \(C\) with at most two values at the tick-three boundary. The class law \(e(c\mid x)\) is independent of the still-sealed selector. The later stages have a common response kernel \(D(\,\cdot\mid c,j)\), which incorporates selector delivery, decoding and the final read. For a returned bit \(y\), the model gives
\[
\Pr(\mathrm{valid},Y=y\mid X=x,J=j)=\sum_c e(c\mid x)D(y\mid c,j).
\]
The missing mass in these valid responses scores as failure. In the streaming comparison a common transition kernel \(K_t(\,\cdot\mid S_{t-1},X_t)\) fixes the law of the next retained class \(S_t\) at each acquisition tick. Each \(S_t\) has at most two values, and the matched ready law for \(S_0\) is common to the intended cases. The clock can distinguish ticks. The kernel at each tick is fixed across the arms and incorporates the read, storage and preparation effects admitted there. At tick three \(C=S_3\).

These are factorization premises about complete accessible records. Earlier outputs, failure flags, clocks, controls and exported records reachable by the consumer must be included when establishing the class cap. Joint correlations with later carriers also matter. For example, a later control carrier that can decode an earlier record in combination with the retained register contributes to the available information. Its marginal alone cannot establish closure under the listed kernels. Establishing the physical factorization would require showing that every such contribution is counted or outside the consumer's causal reach.

The kernels can terminate attempts, and failure rates can differ across intended cases. For an upper bound, complete a terminating acquisition branch by sending its missing mass to an arbitrary allowed class, and substitute an arbitrary bit for a failed final response. This leaves the success contributions of the valid branches intact and can add successes. Informative failure records on continuing attempts remain subject to the class cap. The completion only bounds the original, unrenormalized score.

For the completed laws, sample a deterministic lookup table for each kernel from its row distributions, independently across stages and rows and independently of the intended inputs. Draw \(S_0\) from its common ready law. The table for a given tick is consulted once per run. In the checkpoint comparison the encoder table maps \(x\) to a class and the decoder table maps \((c,j)\) to a bit. In the streaming comparison the encoder uses one table per tick. Averaging these fixed-table protocols gives the score of the corresponding stochastic laws. Thus an upper bound for every deterministic protocol is also an upper bound for the common stochastic kernels.

## Checkpoint optimum

A deterministic final decoder gives one three-bit response pattern \(d_c\) for each retained class. The entries are its prospective answers for addresses one, two and three. Write the two patterns as \(\alpha,\beta\), allowing duplicates if only one class is used. For any intended string \(x\), the best assignment to a class incurs at least \(\min\{d_H(x,\alpha),d_H(x,\beta)\}\) wrong selector answers, where \(d_H\) is Hamming distance.

Only the distance \(d=d_H(\alpha,\beta)\) between the response patterns affects the uniform average of the minimum. Each of their \(3-d\) common coordinates contributes \(1/2\) expected error. Across their differing coordinates let \(W\) be the mismatch count with \(\alpha\). Their two mismatch counts there are \(W\) and \(d-W\).

| Pattern distance \(d\) | Expected smaller mismatch count \(\mathbb E[\min(W,d-W)]\) | Best score over the 24 intended pairs |
| --- | --- | --- |
| \(0\) | \(0\) | \(12/24\) |
| \(1\) | \(0\) | \(16/24\) |
| \(2\) | \(1/2\) | \(16/24\) |
| \(3\) | \(6/8\) | \(18/24\) |

For \(d=2\), the two patterns with exactly one mismatch to \(\alpha\) yield one error on the differing coordinates. For \(d=3\), the two response patterns themselves have zero error and each other string has minimum distance one. This proves the \(3/4\) upper bound.

The checkpoint attains it with responses \(000,111\) and a class equal to the majority of the three input bits. The two supplied scratch bits encode the partial count after ticks one and two, including all three values \(0,1,2\) after tick two. Tick three uses that count and the new bit to set the majority class. This control stipulates that spent records are outside the later response boundary. The consumer uses the majority class for each of the three supplied addresses. It succeeds at all addresses on \(000,111\) and at two on each other string.

## Streaming optimum

A deterministic stream attaining \(18/24\) would need complementary response patterns and the nearer-pattern choice at every \(x\). The nearer pattern is unique for each string. Relabel the bits by \(U_i=X_i\oplus\alpha_i\) and label the two final classes by whether the decoder uses \(\alpha\) or its complement. The nearer-pattern choice is then the majority of \(U_1,U_2,U_3\). The prefix determines which final class must be reached for each possible last bit.

| Prefix of \(U\) at the tick-two boundary | Required final class for \(U_3=0,1\), in order |
| --- | --- |
| \(00\) | \((0,0)\) |
| \(01\) or \(10\) | \((0,1)\) |
| \(11\) | \((1,1)\) |

The three distinct response pairs require three distinct retained classes at that boundary. Prefixes in the same class would have the same response to each fixed third input under the common tick-three update. The two-class stream therefore falls short of \(18/24\). For a deterministic protocol the count is integral over the 24 equally weighted cases, so at most 17 cases succeed. The mixture argument gives the same ceiling for the stochastic protocols, with failed attempts still included.

A two-class stream attains \(17/24\) using
\[
S_1=X_1,\qquad
S_2=X_1\land X_2,\qquad
S_3=S_2\lor X_3.
\]
Set the consumer's bit to \(S_3\) for each address code. This matches the ordinary majority decision on every input except \(001\). On that string it returns one instead of zero and succeeds at one selector value instead of two. The score is consequently \((18-1)/24\). This comparison changes the inter-read retention allowance while keeping the input, deadline, external slots, address delivery and scoring fixed.

## Physical boundary and stops

The count, majority and streaming functions specify conditional operational attainments. A reversible implementation could retain the input and spent memory, write the update into a supplied blank by controlled addition and route the spent values away from the reachable memory. Each such preparation, write and routing would need its own physical account. During acquisition the checkpoints permit the stated temporary count workspace. The streaming cap concerns complete old-input response classes after the interactions. It does not quantify the transient interaction workspace or the resources to restore the apparatus between attempts.

The first physical stop is a common independently qualified preparation and a timed selector with verified earlier inaccessibility. The two-class factorization, read implementation and exclusion of reachable bypasses then require verification. A sourced score exceeding either ceiling in its respective comparison would challenge the recorded input law, information boundary or complete-attempt scoring. Lane 1 can supply use evidence only under this same delayed-consumer and causal-cut requirement. Lane 2's read laws can enter the comparison only with matched ordering and accessible records. This argument relies on neither lane's new result.

The separated bounds establish a conditional cost of retaining a history for later selective use. No energetic or global H-PH conclusion follows. Physical measurement sourcing remains **NOT PASSED**, OBS-EMPIRICAL remains closed as **INCONCLUSIVE**, and QX-4a stays blocked. [Prior resource result](https://github.com/amaybaum/incompleteness/blob/27cbad9804bf0a5cbc9c313ceacb14d8fce6ba09/verification/programmes/oi-qm/reconstruction/hobs-accessibility-wave-914-20261201/C-RESOURCE.md#L1) · [Prior evidence and limits](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7326682658)
