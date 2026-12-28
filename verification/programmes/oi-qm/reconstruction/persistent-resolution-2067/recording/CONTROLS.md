# Controls for what the receiver can do

These finite models make different physical predictions at different access levels. They use independent fixed devices and one specimen per inference unless indicated. No trials are omitted. Ideal gates below are assumptions of the stated comparison models. In particular a quantum circuit cannot demonstrate that the binary dynamics generates those gates.

## Complementary questions on two qubits

Use complex qubits, the usual tensor product, Born probabilities and trusted $Z,X$ readings. Copy a computational basis state to a ready zero by controlled NOT. Check both basis inputs. For $s=\pm1$, the input $(|0\rangle+s|1\rangle)/\sqrt2$ gives
$$
                  |F_s\rangle=(|00\rangle+s|11\rangle)/\sqrt2.
$$
The two $Z$ answers agree, each bit being fair. Every single-site marginal state is the same. Separate $X$ readings have product $s$ deterministically. Inverting the copying gate and measuring the first qubit in $X$ also gives $s$. The inverse is available on all two-qubit inputs in this ideal model. One recovered probability would already suffice for [the exclusion](EXACT.md). The $X$ comparison consumes the possibility of reading those original $Z$ alternatives on that run.

Replace the coherent recorder by measuring $Z$ and preparing two classical copies. The result is the same diagonal mixture for both signs. A local projective $Z$ read on one coherent output with the result forgotten and no other disturbance has the same effect. A reliable reading followed by a reset need not. The separate destructive $X$ readings above differ from a measurement that registers only their product and preserves a product-operator eigenstate. A second control compares the diagonal mixture to $F_+$ itself. The earlier inputs can be the maximally mixed qubit and $|+\rangle$. The recovered plus-event gap is $1/2$. Just one output is entangled, illustrating why the two-preparation conclusion alone does not name both.

**Classical imitations.** Without disk calibration, give the two local devices tables of signs $(z,x)$ and $(z,sx)$ for independent fair $z,x$. Each answers whichever question is asked. Even the crossed $ZX,XZ$ tables coincide with the ideal tests. This requires access to the sign at encoding or some physical substitute. It fails unique certain-answer states for the enlarged local interface. With actual qubits a mixture of $X$ eigenstate pairs $(x,sx)$ alone fakes the product perfectly but fails the $Z$ check half the time. The bound $T$ in [BOUNDS](BOUNDS.md) detects precisely this tradeoff under its calibration. Recording two simultaneously valid complementary input observables is a separate task. Parity recovery provides no such simultaneous record.

## A tunable physical memory outside the pair

Let a controlled coupling take $|b,b\rangle|0\rangle_E$ to $|b,b\rangle|e_b\rangle_E$. Choose real normalized vectors with overlap $c\in[0,1]$. Orthogonality of the two full branches makes this an isometry on the ready subspace. On the pair, the diagonal entries at $00,11$ remain $1/2$, and the two off-diagonal entries are $sc/2$. The difference between the two densities has eigenvalues $\pm c$ on that subspace, hence no pair event has gap above $c$. Comparing $X$ signs attains it. With coherent environmental access the inverse works at every $c$.

At $c=0$ use orthogonal computational meter states. Even the meter alone reveals no sign. Measuring all three $X$ values gives product $s$. Sorting by the meter's $X$ result gives two equally likely branches with opposite pair parities. Correct both. Keeping just the plus branch costs half the trials. Reading the meter in $Z$ irreversibly first loses this recovery route even with the result available. An uncollected additional perfect copy prevents restoration on these three systems alone. A physical irreversible dephasing with no subsequent output carrying the missing distinction is operational destruction. Loss of access to a copy is compatible with full reversible transport. A finite null test cannot distinguish all such models.

## Joint access can strictly add a test

Use real Hilbert spaces, real symmetric effects and independent local ready equipment, with no shared entangled reference. Let
$$
 J=\begin{pmatrix}0&-1\\1&0\end{pmatrix},\qquad K=J\otimes J,\qquad
 \rho_s=(I+sK)/4 .
$$
The real symmetric $K$ squares to identity and has two eigenvalues of either sign counting multiplicity. To prepare $\rho_s$, choose a fair bit $b$, put the second qubit in $b$, put the first in $(|0\rangle+s(-1)^b|1\rangle)/\sqrt2$ and apply controlled NOT. Mixing those two orthogonal vectors gives $\rho_s$. If needed swap into ready recording sites. The computational record is uniform on all four cells. Here there is **no perfect agreement**.

For every pair of real symmetric effects $E,F$, the $K$ contribution vanishes since $\operatorname{tr}(EJ)=0$. Even all product tables coincide, including protocols with finite classical communication whose refined branches have product effects. The pair projector $(I+K)/2$ has gap one. The two states are outside the real product hull since every such product has zero $K$ mean. Applying inverse controlled NOT and then a Hadamard on the first site reads the phase sign and the original bit, giving $s$ by parity. In unrestricted complex theory the local Hermitian observable $iJ$ is available and its product yields $-s$. Ordinary complex product effects span the two-qubit operator space. There can be no such gap there after truly complete product tomography.

A previously shared **independent** reference pair $\rho_+$ also changes access in the real theory. Locally measure $J\otimes J$ between each specimen half and the reference half. The product of these two outcomes measures $K$ on the specimen times $K$ on the reference and gives $s$. This resource changes the laboratory operations. It is different from an old meter secretly correlated with the setting. Conversely a retained meter $T$ could be prepared with $L$ in $\rho_s$ and $R$ independently maximally mixed. Both the pair and meter marginals are constant. All real product tests across $LR$ versus $T$ even factor by antisymmetry, yet a joint $LT$ gate recovers the sign. Statistical factorization in restricted tests does not certify a fresh extension.

## Finite resolution and repetition

At $c=1/32$ the four $X$ outcome cells $(1+suvc)/4$ for signs $u,v$ all round to $1/4$ on a display rounded to the nearest $1/8$. Those displayed tables match $c=0$. This is a statement about those displays. It need not apply to raw samples, shifted thresholds or other devices. With independent copies of the same sign, raw parity majority on 8,193 trials has error at most $\exp(-8193/2048)<0.019$ by the bounded-variable Hoeffding inequality. Repeatedly reading one already measured parity does not supply that experiment.

More generally, for an indexed ensemble with a fixed apparatus whose entire accessible history is generated from the received state by one permitted channel, all repeat inspections are bounded by the initial operational distance, provided that distance already includes those continuation tests. For fresh independent copies even a very small nonzero per-copy bias can be amplified. A fixed display precision says little about uniform persistence across all constructible strategies. [Formation](FORMATION.md) prices one way of getting extra information.
