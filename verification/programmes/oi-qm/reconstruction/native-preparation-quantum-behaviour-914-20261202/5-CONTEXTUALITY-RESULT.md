# Parity-oblivious score and admitted records

**Conditional paper result.** The restricted three-read Z/X and exchange menu gives exact parity-mixture equivalence and a uniform-query score of \((1+1/\sqrt2)/2\). With the preparation label held at the source, the score excludes the specified preparation-noncontextual comparator. The separate two-slot tap fixture gives an admitted parity event whose probabilities are \(3/4\) and \(1/4\) in the two mixtures. A physical tap and the native preparation and readout capabilities remain unqualified. [Accepted plan](05-CONTEXTUALITY.md) · [Owner decision](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7352536332)

## Exact equivalence on the restricted menu

Use four equally weighted labels \(a=(a_0,a_1)\), with each label preparing \(z,x\) independently to their respective bits with probability \(p=(1+1/\sqrt2)/2\). Use fresh fair taps, the three read slots \(1,3,4\), the optional active exchange at slot \(2\), and the reported idle, refusal, stop and padding rules. The receiver has the admitted outcome and status fields, common setup and readiness, scheduled command and timing fields, and their terminal copies. The preparation label is held at the source for scoring. Under the stated ideal menu the receiver's actionable input contains no label field or additional label-dependent side record. This access condition is part of the witness. For instance a readable copy of \(a\) would distinguish its parity at the initial cut. [Pinned restricted menu and preparation law][three]

At fixed admitted policy and seed, the reported per-label record law equals that of the assigned qubit state

\[
\rho_a=\frac12\left[I+\frac{(-1)^{a_0}Z+(-1)^{a_1}X}{\sqrt2}\right].
\]

In each parity pair the two labels have opposite signs on both axes, giving

\[
\tfrac12(\rho_{00}+\rho_{11})=I/2=\tfrac12(\rho_{01}+\rho_{10}).
\]

For a complete receiver transcript \(r\), its prefixes determine each admitted command at that seed. The weight of \(r\) is the trace of a composition of unnormalized instrument maps, including the active exchange when requested, with the prespecified status and policy weights on those branches. The fixed matched schedules also determine the idle, refusal, stop and terminal fields. The result is a linear functional of the initial state. The two equal mixtures therefore give equal probabilities on every complete transcript, before and after averaging the common independent policy seed. The equality uses the reported ideal matched status law, including its zero masses for unfulfilled resources on otherwise valid requests. Conditioning on successful outputs is unnecessary. The already reviewed retained-mask control preserves certain single-read marginals while changing a complete joint law, so freshness and common receiver prefixes matter here. [Per-label transcript match and retained-mask control][three]

## Uniform-query witness

All assigned trials are eligible before the request in the ideal comparison. The independent uniform query \(y\) requests \(Z\) for \(y=0\) and \(X\) for \(y=1\) at slot 1, with the stated stop and padding. Count a missing, invalid or multiple output as unsuccessful. On every one of the eight equally weighted label-query cells the sole output is the selected carrier bit, and it agrees with \(a_y\) with probability \(p\). The exact score is \(S_{\rm POM}=p\), exceeding \(3/4\) by \((\sqrt2-1)/4\).

For the preparation-noncontextual comparison, let \(\lambda\) be the receiver's response-complete state, including any shared randomness, with laws \(\mu_a\) for the four preparations. Convex mixing and preparation noncontextuality for the established operational equivalence give \(\mu_{00}+\mu_{11}=\mu_{01}+\mu_{10}\). Under the uniform labels, the posterior therefore gives each parity mass \(1/2\) almost surely. Write \(u=\Pr(00\mid\lambda)\), \(v=\Pr(01\mid\lambda)\), so \(\Pr(11\mid\lambda)=1/2-u\) and \(\Pr(10\mid\lambda)=1/2-v\). The two biases toward bit value zero are \(u+v-1/2\) and \(u-v\). Their absolute sum is \(2\max(|u-1/4|,|v-1/4|)\le 1/2\). The query is independent of \(\lambda\) and the label, so the mean success of optimal guesses at each \(\lambda\) is at most \(1/2+(1/2)(1/2)=3/4\). Stochastic responses and scored failures obey the same bound. This excludes that comparator under the specified equivalence, mixture and query conditions. [Existing QX-5 planning comparison][qphen]

## Parity event in the separate two-slot fixture

Keep the original two-slot clock and counted extra blank, and fix the underlying commands to \(Z\) followed by \(X\). For the ordinary first read, the two outcomes are \(B=z\) and \(D=x\oplus m_1\). Both parity preparations have a fair \(z\) marginal. The independent fair tap makes \(D\) fair conditional on \(B\) in either mixture. Thus the two mixtures agree on the ordinary two-outcome law and its matched ideal clock and status fields at these fixed commands. [Original two-slot law][tap]

With the augmented first read the receiver also has \(T=m_1\) before the second request. The specified event \(B\oplus D\oplus T=0\) is exactly \(z\oplus x=0\). Under the even mixture its probability is \(p^2+(1-p)^2=3/4\). Under the odd mixture it is \(2p(1-p)=1/4\). For a fixed input parity \(s\), the carrier pairs are equiprobable within each output parity and the independent tap makes the flag fair. Explicitly,

\[
\Pr(B=b,T=t,D=d\mid s)=\frac{1+(-1)^{b\oplus t\oplus d\oplus s}(2p-1)^2}{8}.
\]

The triple has exact parity-mixture total variation \(1/2\), witnessed by the declared event on the complete record. The ideal matched setup, commands and statuses have their stated common law, including zero failure mass. Any actual refusal, absent flag, invalid read or delay belongs in an extended full record. The loss of parity equivalence is confined to the tested two-slot clock and its declared augmented first contact. [Counted blank and augmented two-slot law][tap]

## Native stop

Physical qualification first needs matched reproducible preparations, a common clock, available read contacts and the conditional tap law at those cuts. It must check label and side-record access, choice and readiness, failures and timing on the same complete receiver records used for scoring. A material augmentation also needs a route from the tap to the counted blank in the first slot and an accessible retained flag. The equivalence and bound above apply only to the declared ideal menu and comparator. Physical measurement sourcing remains **NOT PASSED**. Q-C2-2 and QX-5 remain parked, QX-4a blocked, and the native B6 access, correspondence and applicable composition requirements remain in force. [ARP disposition][arp] · [Physical operational equivalence][bsel]

[three]: https://github.com/amaybaum/incompleteness/blob/5142712812493c550ca2666ce8fa1bf8fab59677/verification/programmes/oi-qm/reconstruction/autonomous-extension-914-20261202/1-EXTENDED-QUANTUM-RECORDS-RESULT.md#L7-L43
[tap]: https://github.com/amaybaum/incompleteness/blob/5142712812493c550ca2666ce8fa1bf8fab59677/verification/programmes/oi-qm/reconstruction/autonomous-extension-914-20261202/4-OPERATIONAL-CLOSURE-RESULT.md#L5-L36
[qphen]: https://github.com/amaybaum/incompleteness/issues/1210
[arp]: https://github.com/amaybaum/incompleteness/issues/1169#issuecomment-6852816462
[bsel]: https://github.com/amaybaum/incompleteness/issues/1064
