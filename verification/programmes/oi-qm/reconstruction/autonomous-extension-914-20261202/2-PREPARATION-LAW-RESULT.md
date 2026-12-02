# Lane 2 — Relative-phase selection and the two-attempt record law

**Disposition.** In the four-sector model, a supplied uniform phase with independent carrier banks makes both individual crossed reads fair. Using the same oscillator at the two fixed launch times forces opposite taps. The resulting two-cross joint law differs from the fresh ideal law by total variation \(1/4\). The independently selected physical phase law remains unqualified. [Accepted plan][plan] · [Owner authorization][owner]

**Goal link (§A.47).** Under #914, test whether a readiness release relative to one autonomous oscillator supplies the conditional parity and complete joint record law needed by the bounded #1727 interface. [Exact previous comparison][mask]

## Clock, source law and comparison

Use the two supplied carrier banks at fixed labels \((0,0),(0,0)\). The visible mask-and-copy rule and its controls are those in #1727. One optional launch before slot 3 swaps the spare into use and retains the actual spent carrier. Four fixed absolute slots, their blanks, the control record and all first-attempt records remain in the boundary. The hidden phase at the first slot is \(\Phi\in\mathbb Z_4\). It advances by one each slot, and \(m_j\) is one exactly when \((\Phi+j-1)\bmod 4\) belongs to \(\{2,3\}\). Unavailable reads, idle and stops advance the oscillator by the same rule. Launch uses no new phase. The phase is compared at matched absolute clocks, with the declared phase-unread record menu. [Clock and resource accounting][mask] · [Approved source candidate][plan]

The readiness release against a continuously running oscillator motivates the candidate relative-phase law. For a specified preparation marginal \(\nu\), the phase marginal after \(t\) advances is its cyclic shift by \(t\), under the same fixed-time interventions. An invariant phase marginal must give each sector the same mass, since the one-step shift takes each sector to the next. Hence it is uniform. Advancing a nonuniform marginal permutes its four masses. The law at a physical release needs a separate preparation argument. Equal sector durations and the absence of an observer-controlled phase change supply no such law. A readily timed or recorded launch can select cases from that marginal. The posterior on a selected record may then differ from the fixed-time phase marginal. [Preparation-relative laws][main]

For the ideal comparison below, supply uniform \(\Phi\) independently of the two mutually independent banks and the policy seed. Each bank has the benchmark's independent \(z,x\) bits with probability \(p=(1+1/\sqrt{2})/2\) of a zero, and write \(s=1-p\). The first and second banks have allocated blanks and match the ideal clock, readiness and ordinary records, with zero failure mass. This is a stated comparison law. Invariance of the phase marginal alone leaves the joint law with the carrier banks and controller open. [Baseline preparation and reuse][mask]

## Fixed two-cross comparison

Take \(Z_1,X_2\), launch, \(Z_3,X_4\). Let \(U_1,U_2\) be the old \(X\) coordinates of the two banks. The first reads \(Z_1,Z_3\) copy the respective \(z\)'s and mask the \(X\) coordinates. The crossed reads are \(D_1=U_1\oplus m_1\) and \(D_2=U_2\oplus m_3\). The oscillator gives \(m_3=1-m_1\) for every phase, since slots 1 and 3 are a half-cycle apart. Uniform phase gives each of the two tap orientations probability \(1/2\). Both crossed bits are therefore fair individually under the comparison law.

For \(m_1=0\), the output pair is \((U_1,1-U_2)\). For \(m_1=1\), it is \((1-U_1,U_2)\). Both orientations put mass \(ps=1/8\) on each diagonal entry. They interchange the off-diagonal weights \(p^2\) and \(s^2\), yielding \((p^2+s^2)/2=3/8\) on each off-diagonal entry after averaging. The two fresh and retained references retain their previously established laws. [Exact #1727 controls][mask]

| Supplied comparison law | \(00\) | \(01\) | \(10\) | \(11\) | \(\Pr(D_1=D_2)\) |
| --- | ---: | ---: | ---: | ---: | ---: |
| #1727 independent fresh taps | \(1/4\) | \(1/4\) | \(1/4\) | \(1/4\) | \(1/2\) |
| #1727 retained \(m_3=m_1\) | \(3/8\) | \(1/8\) | \(1/8\) | \(3/8\) | \(3/4\) |
| Uniform phase on the single oscillator | \(1/8\) | \(3/8\) | \(3/8\) | \(1/8\) | \(1/4\) |

The oscillator row has TV \(1/4\) from the fresh row and \(1/2\) from the retained row. On the fixed ideal policy, the two first \(Z\) outcomes are independent of the crossed pair and have the same law in all three cases. The remaining ideal fields are matched and the full records therefore retain these distances. At fixed labels and launch, the equality event also shows a scoped obstruction when the initial phase marginal varies. Pointwise, \(D_1=D_2\) exactly when \(U_1\ne U_2\). Its probability is \(1/4\) whenever the joint old-bit law is the stated independent carrier law, even if phase and carrier are correlated.

For an exact match over the whole admitted menu with one pre-action joint preparation, the available \(X_1,\mathrm{idle}_2,X_3,\mathrm{idle}_4\) policy with the same fixed launch reads \(U_1,U_2\) before those coordinates are masked. Its ideal comparison fixes their product law. This blocks another way of fitting the crossed pair by changing the old-bit correlation while using the same full ideal benchmark. The claim is confined to the declared oscillator, gates, two banks, slots and record menu. [Shared preparation and fixed controls][mask]

## Occupied prefixes and all intended attempts

At a valid crossed command \(N\) after a complete actionable prefix \(P\), the required bit kernel is
\[
\Pr(U\oplus m_j=1\mid P,N)=1/2.
\]
The old unqueried \(U\) is a latent argument of the preparation law. At fixed \(U,P,N\), a law-preserving half-turn pairing opposite taps is sufficient for this kernel. If the first \(Z\) result and other first-attempt fields are independent of phase and the old \(X\) bit as in the supplied comparator, the first crossed read satisfies it.

On reuse after \(D_1=d\) in the matched ideal menu, Bayes' rule gives \(\Pr(m_1=d\mid D_1=d)=p\). The common clock then gives
\[
\Pr(D_2=d\mid D_1=d)=sp+ps=1/4.
\]
Here the other ordinary prefix fields add no phase information and the spare's old bit has the stated independent law. When the first attempt has only an unmasked first outcome, a same-axis repeat, idle or a stop, those ordinary fields leave phase uniform in the supplied comparator. A later crossed read then uses its fair tap under the matched bank and action assumptions. A repeat remains the existing copied outcome. An action used as the first read of its bank copies that bank's selected unmasked bit. In the ideal menu these kernels and the actual policy's action weights at matching histories generate the complete finite record law.

In a physical comparison an admitted timing, readiness or side field can update the phase posterior before any read. For example, an assigned eligibility flag accepting sectors \(\{0,1\}\) in the uniform comparison leaves \(m_1=0\) on eligible cases and a crossed-one probability \(s\) with independent carrier bits. Its unsuccessful cases still occupy half the nominal attempt law in that control. This is a record-sensitivity check with an assigned flag. An actual flag requires its own sourced law. Correlation with \(U\) matters even with a marginally fair tap. The prior #1727 old-bit countercontrol can be implemented in this comparison law by distributing the two sectors within each tap orientation equally. This retains the uniform phase marginal and preserves the prior bias of the parity. A shift that fails to preserve the full \(U,P,N\) law cannot establish the required pairing. A separately admitted tap copy changes the menu and its conditional prefixes. [Prior correlation control][mask] · [Conditional symmetry and complete records][exchange]

Record each preparation attempt and the flag or failure at its actual stage. For an unavailable read retain its refusal and timing with no outcome. For idle and stop retain the admitted no-outcome record. At the common launch cut, an omitted or unavailable launch retains the first attempt and its launch record with no second-bank read. On a valid launch carry the whole previous record and actual spent state into the next conditional kernel. The oscillator advances on every path. The ideal controls assign zero mass to failed preparation or read. Candidate physical failure, reuse and side-channel probabilities remain unassigned. [Failure-inclusive selection][failure]

## Source disposition

The first unsupported link is a reproducible matched oscillator, readiness trigger, carrier-bank and clock preparation with independently calibrated relative-phase and joint law, including eligibility and all intended releases. The referenced apparatus evidence supplies coarse recurrence under steady inlet flow at one load. It leaves this trigger, phase matching and calibrated one-way read unqualified. BORN-SEL's preload stop likewise leaves the corresponding preparation weights and failure branches open. Physical admission stops at the source, before testing native contact or selecting any physical law. Supplying a uniform initial phase is an explicit comparison resource. This one same-cycle phase candidate fails the stated ideal two-attempt test even with matched independent carrier banks. The result supplies no probability law for Lane 1's longer schedule. Classical dynamics remain a working hypothesis. Physical measurement sourcing remains NOT PASSED. Purification retains its admission gates and QX-4a remains blocked. [Apparatus limits][fixture] · [BORN-SEL source and selection distinction][born]

[plan]: https://github.com/amaybaum/incompleteness/blob/8e0879133cc0b857eb56ff2e7bb48b780454e441/verification/programmes/oi-qm/reconstruction/autonomous-extension-914-20261202/02-PREPARATION-LAW.md#L1
[owner]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7348505583
[main]: https://github.com/amaybaum/incompleteness/blob/f58e6bab255c3798237b0e805223151499693545/papers/Main.md#L74-L92
[mask]: https://github.com/amaybaum/incompleteness/blob/62720f7e06acec0f519a553d31d7447d919d670f/verification/programmes/oi-qm/reconstruction/hidden-direction-914-20261202/3-ZX-WITHOUT-HIDDEN-WRITE-RESULT.md#L25-L59
[born]: https://github.com/amaybaum/incompleteness/blob/2626fc622aac7079ec09d0aa121968767dc81bb6/verification/programmes/oi-qm/born/physical-law-selection-1059-20261201/RESULT.md#L17-L34
[fixture]: https://github.com/amaybaum/incompleteness/blob/5ae374b74b874f1a40a8eef067ad875c733a27f4/verification/programmes/oi-qm/reconstruction/organized-preparation-914-20261202/SYNTHESIS.md#L19-L28
[failure]: https://github.com/amaybaum/incompleteness/blob/5ae374b74b874f1a40a8eef067ad875c733a27f4/verification/programmes/oi-qm/reconstruction/organized-preparation-914-20261202/3-CONDITIONAL-REFRESH-RESULT.md#L9-L40
[exchange]: https://github.com/amaybaum/incompleteness/blob/f58e6bab255c3798237b0e805223151499693545/verification/programmes/oi-qm/reconstruction/hobs-operational-purification-914-20261202/4-REFRESH.md#L25-L47
