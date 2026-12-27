# Timed-tap access, retention and failure

**Paper result.** The one physical source assessment stops at production of the matched joint precursor. In the declared two-slot paper fixture, a correct first flag resolves the ordinary-menu ambiguity. Under matched erasures, parity-mixture distance scales with the probability of an available earlier flag for the complete observation history, and with the probability of a retained flag for the terminal record. A carrier-dependent failure status can distinguish the mixtures even when successful records have identical laws. [Accepted plan](01-TIMED-TAP-ACCESS.md) · [Owner decision](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7354364964)

## First physical source gate

The one candidate uses the existing tap-controlled mask line to copy its pre-update bit into the additional counted blank at the first contact. Both menus use the same carrier preparation, ordinary masks, two-slot clock, ready stock and ordinary outputs. The requisite precursor supplies the conditional carrier and tap law, ordinary blanks and the additional ready \(r=0\) blank, with an entitled request and a matched clock on the same attempt. The preserved ordinary receiver supplies the carrier and tap laws as pre-action inputs and the stock and readiness as apparatus inputs. The augmented comparison supplies the extra blank in both arms on that same footing. These maps specify the required joint input exactly. The pinned sources and the existing #866 source record supply no physical producer or independently justified boundary law for it. The first gate is therefore **UNSOURCED** in the inspected record. #1064 also retains its native preparation, setting, readout and access obligations. [Preserved ordinary receiver][receiver] · [Counted blank and physical gate][tap] · [Preparation and contact source record][controls] · [Native operational prerequisites][bsel]

The physical tap route, availability by the second request and retained identity of that same blank at the end of slot 2 are downstream of this stop. Their comparison would require matched delivery and status records for the ordinary and augmented contacts, including clock and attempt identity, side effects on the ordinary outputs and full hidden advance, resource use and retention. A physically consequential choice based on the flag additionally requires an admitted actuator and the actual record before its deadline. The paper comparison fixes the second command. [Matched route and timing requirements][tap]

## Ordinary fibres and the copied flag

Use the supplied labels \(a\), with independent carrier bits \(z,x\) correct to their respective label bits with probability \(p=(1+1/\sqrt2)/2\), and independent fair taps. After the same ordinary first read, the pairs \((u,m_1)\) and \((u\oplus1,m_1\oplus1)\) give the same first record and post-mask visible carrier. Hold the other resources, policy seed and later tap fixed as in the preserved control. Repetition, crossing, idle and stop give the same complete continuation on each such paired input. Hence every policy in the original admitted two-slot menu has the same continuation law on the pair, so it cannot determine the actual \(m_1\) there. This is the same fixed-prefix and resource scope as the preserved result. At the same first contact, the ideal augmented map makes the two flags differ. On the fixed \(Z,X\) sequence the record is \((B,T,D)=(z,m_1,x\oplus m_1)\). The flag reveals \(m_1\) before \(D\) is available. Once \(D\) is also available, \(B\oplus D\oplus T\) gives the old carrier parity. [Ordinary recovery and augmented joint law][tap]

Write \(s\) for the preparation-label parity, with its two labels equally weighted, and \(w=z\oplus x\) for the old carrier parity. The value \(w\) agrees with \(s\) exactly when the two carrier errors agree, which has probability \(p^2+(1-p)^2=3/4\). By the simultaneous flip symmetry of each two-label mixture, \(B=z\) is fair given \(w,s\). The independent fair \(m_1\) makes \(D\) fair given \(B,w,s\). Thus \((B,D)\) is uniform on four pairs conditional on \(w,s\), and the ideal flag is the uniquely determined \(T=B\oplus D\oplus w\) when all those variables are specified. The ordinary outcome law is the same for the two mixtures. The augmented triple has distance \(1/2\), since it identifies \(w\), with \(\Pr(w=0\mid s)\) equal to \(3/4\) for \(s=0\) and \(1/4\) for \(s=1\), and the remaining pair has the common uniform law. These probabilities follow directly from the preserved maps. The separately reviewed #1730 parity result is a draft reference pending its preservation decision. [Preserved maps][tap] · [Draft parity comparison][parity] · [Independent review](https://github.com/amaybaum/incompleteness/pull/1730#issuecomment-7352790468)

## Matched delivery and retention

Keep \(B,D\) at the fixed ideal law throughout this calculation. Let \(K\) be the recorded status, with matched probabilities \(g_0,g_1,g_2\) independent of label, carrier, taps and policy seed. Use \(\bot\) for an unavailable flag. The two recorded cuts use the same blank, and the table lists its observed values at each cut.

| \(K\) | Earlier prefix | Terminal read | Exact carrier parity after slot 2 |
| --- | --- | --- | --- |
| 0 | \(\bot\) | \(\bot\) | Unresolved in both records |
| 1 | \(T\) | \(\bot\) | Identified by the history that includes the earlier reading |
| 2 | \(T\) | The same \(T\) | Identified from history and terminal record |

At the earlier cut the exact tap identification probability is \(g_1+g_2\). In branches with a usable \(T\) and the later \(D\), the displayed parity estimator is always correct. At the end of slot 2, the probability of exact parity recovery from the full two-cut history is \(g_1+g_2\). From the terminal projection alone it is \(g_2\). Both carrier parities have positive support on an unavailable branch with a matched kernel and the independent fair tap. The two-cut history can include an actually available earlier observation even if the apparatus subsequently loses that value. A later physical decision using that observation when \(K=1\) would require evidence of retention within the authorized budget. The comparisons use the one counted blank and both original cuts.

In either projection, the full mixture law splits into disjoint recorded status strata with the same \(g_k\). A stratum containing \(T\) has mixture distance \(1/2\), with \((B,D)\) having its common law conditional on \(w\). A stratum lacking \(T\) has distance zero. The complete-history distance is therefore \((g_1+g_2)/2\) and the terminal distance \(g_2/2\). Equivalently, the event that the appropriate record contains the flag and \(B\oplus D\oplus T=0\) attains the corresponding distance. A successful-only parity comparison gives \(1/2\) in either projection when its success branch has positive mass. That score alone leaves the incident-attempt performance undetermined.

## Unequal-availability control

Allow an always-unavailable branch and a branch in which the same correct flag is delivered and retained. Write \(R=1\) for that success. The kernel depends only on \(w\), with \(\Pr(R=1\mid w)=q_w\) and \(0\le q_0,q_1\le1\). The incoming mixture and ordinary maps are the same as above, and \((B,D)\) has the common uniform law even conditional on \(R,w,s\) in this kernel. The success masses are

\[
h_0=(3q_0+q_1)/4,\qquad h_1=(q_0+3q_1)/4.
\]

Status alone has distance \(|h_0-h_1|=|q_0-q_1|/2\). In the valid branch the two parity subevents give signed differences \(q_0/2\) and \(-q_1/2\) for \(w=0,1\). The unavailable branch has signed difference \(-(h_0-h_1)\) and its \((B,D)\) law is uniform. Thus the full mixture distance is

\[
\frac{q_0+q_1+|q_0-q_1|}{4}=\frac{\max(q_0,q_1)}{2}.
\]

With positive success mass in both mixtures, the probabilities of recovered \(w=0\) among successful records alone are \(3q_0/(3q_0+q_1)\) and \(q_0/(q_0+3q_1)\). Their difference is \(8q_0q_1/[(3q_0+q_1)(q_0+3q_1)]\), the successful-record distance in this kernel. If just one \(q_w\) is positive, successful records agree across mixtures while the status distinguishes them. If both rates vanish, the conditional score is undefined and the full distance vanishes. If \(q_0=q_1=q>0\), successful records give distance \(1/2\) while the raw-attempt law gives \(q/2\).

An actual matching test would retain the intended attempts, common pre-contact eligibility, preparation, delivered commands, readiness, identity, timing, earlier flag status, terminal status and ordinary records in both arms. In the stipulated two-branch kernel matched success rates across the two preparations imply \(q_0=q_1\). A more general physical matching claim needs evidence for its actual status kernel and side fields. Ordinary output agreement or successful-only marginals alone are insufficient. Corrupt, refused, overwritten, late and ambiguous events require their own status categories and reported rates in a physical comparison. The erasure calculation assigns no actual reliability to the tape, clock or contacts.

## Observer-access scope

Proposition 24.5 gives constancy on a passive record fibre as the identification criterion under its hypotheses. Here the fixed two-slot maps exhibit that condition directly at the declared read cuts. C1 is reflected in the modeled tap's influence on the mask. C2 guides the distinct physical check on persistence through the window. C3 concerns usable hidden capacity, with the additional visible destination separately counted. C4 would require hidden-mediated differences of future conditionals at a common present under an admitted history and window. A finer record from a copied flag alone establishes no such physical claim. The card-table peek and re-burn is a physical intervention on correlations. The ideal copy here leaves the ordinary maps fixed at the prescribed commands, and physical match of that property remains part of the source gate. The normalized, exactly decoupled ancillary-factor result concerns product dynamics at the same interface. The offered tap record explicitly couples and changes that interface. [Passive record fibres][fibres] · [C1–C4 diagnostics][conditions] · [Card-table intervention][cards] · [Fixed-interface ancillary scope][turtles]

Physical measurement sourcing remains **NOT PASSED**. The B6, QX and purification gates still apply. [Owner scope](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7354364964)

[receiver]: https://github.com/amaybaum/incompleteness/blob/5142712812493c550ca2666ce8fa1bf8fab59677/verification/programmes/oi-qm/reconstruction/hidden-direction-914-20261202/3-ZX-WITHOUT-HIDDEN-WRITE-RESULT.md#L4-L32
[tap]: https://github.com/amaybaum/incompleteness/blob/5142712812493c550ca2666ce8fa1bf8fab59677/verification/programmes/oi-qm/reconstruction/autonomous-extension-914-20261202/4-OPERATIONAL-CLOSURE-RESULT.md#L5-L36
[parity]: https://github.com/amaybaum/incompleteness/blob/18c478aa83ab0127f7b84ead49ff27ca5599b624/verification/programmes/oi-qm/reconstruction/native-preparation-quantum-behaviour-914-20261202/5-CONTEXTUALITY-RESULT.md#L32
[controls]: https://github.com/amaybaum/incompleteness/issues/866
[bsel]: https://github.com/amaybaum/incompleteness/issues/1064
[fibres]: https://github.com/amaybaum/incompleteness/blob/5142712812493c550ca2666ce8fa1bf8fab59677/papers/Substratum.md#L348
[conditions]: https://github.com/amaybaum/incompleteness/blob/5142712812493c550ca2666ce8fa1bf8fab59677/papers/Main.md#L70
[cards]: https://github.com/amaybaum/incompleteness/blob/5142712812493c550ca2666ce8fa1bf8fab59677/book/ch01-observation.md#L265
[turtles]: https://github.com/amaybaum/incompleteness/blob/5142712812493c550ca2666ce8fa1bf8fab59677/book/ch03-structural-realism.md#L218
