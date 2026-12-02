# Detection–erasure unification — execution result

**Conditional paper result.** In the declared combined model, the committed exclusive detector record is unchanged at every scheduled step from the tick-4 read to the tick-6 readback, at both settings, in both stock arms, on the read and withhold routes, for the declared isolated reader. Contact isolation holds under the record-independent choice policy and fails under the record-dependent one. Neither assigned setting returns the unified positive class. At \(\phi=\pi/2\) the conditional detector laws coincide across the marker branches under the reference preparation, and under any supplied law whose fields are independent of the marker reference. At \(\phi=\pi/3\) the earlier record identifies the marker reference completely at access level β, for every supplied law. The marker branch weights and the complete earlier port marginal reach the reference law with \(p=1/2\) as a selector input in the blank-stock arm. The conditional detector laws and the two-attempt law reach it there only through a supplied readiness law. In the precharged arm, no supplied law common to both settings matches the conditional laws. The outcome class is *records preserved, law not matched (scoped negative)* in both stock arms. Further classes apply: *no late-access content* at \(\pi/2\), and *early marker information* at both settings, including complete identification at γ through the drive switching-work record at \(\pi/2\). Every control passes. Physical measurement sourcing remains **NOT PASSED**.

Authority: owner decision 1 at [#914 comment 7359862656](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7359862656) (owner `amaybaum`): "The accepted plan in #1733 (file at f960032b) is executed, with both original settings kept as negative controls. Their already-derived outcomes are cited, not recomputed." The plan is [01-DETECTION-ERASURE-UNIFICATION.md](01-DETECTION-ERASURE-UNIFICATION.md), SHA-256 `51bccdada3c3a71d1b5bcdfd71922813b9df3fd7af771fa6fd10d59edbaca571`. It is the hash recorded as accepted in [PLAN-REVIEWS.md](PLAN-REVIEWS.md) (K0), and was checked before execution at `cd9af2a8`. The analytical consequences derived in plan §4 are cited from the plan. They are confirmed only where the plan's checkpoints K2 and K8 compute them. No setting beyond \(\pi/2,\pi/3\) is added.

## 1. Model as executed

The finite model is the plan's §3 construction. Every quantity is computed exactly by [`deu_check.py`](deu_check.py) (§9), with rational arithmetic and polynomials in the symbolic selector weight \(p\). Per attempt, the model fixes the following.

- **Energy pair and increments.** The energy pair is \(u_s(\phi)\) from R6, with \(\cos(\pi/2)=0\) and \(\cos(\pi/3)=1/2\). The increments \(e_i=8U_i\) are \((4,4)\) for both references at \(\pi/2\), and \((6,2)\) at \(a\) and \((2,6)\) at \(b\) at \(\pi/3\).
- **Detector.** Counters \(x_i\in\mathbb Z/32\mathbb Z\) with the first-crossing predicate. Contacts are offered at \((k_i-1)+3/4\) or \((k_i-1)+7/8\) ticks, ordered by \(q\). The funded reciprocal token and latch gate, read pair \(w\) at \(t_w\) and read pair \(r\) at \(t_r\) are those of R1–R3.
- **Tick-5 reader and outcome.** The choice gate is followed by the flow \(X(t)=\lambda I_M t\) with \(P_X=0\). The cyclic output gate writes the bins of ERA L11, or fail when \(F_M=0\). A persistent event at port \(i\) is \((W_i,R_i)=(1,1)\) with matching identity. Any other pair of flags is retained as its status, with \(\bot\) for an undelivered read.
- **Access levels.** α is the flags and identity. β adds the contact log (times, writes, refusals), the pulse ticks and the final counters. γ adds the incident preparation record, which is common to both references, the delivered setting, and the drive ledger of switching work: \(+\omega I_M\) at switch-on and \(-\omega I_M\) at switch-off, that is \((1,-1)E_*\) at \(a\) and \((3/2,-3/2)E_*\) at \(b\) (ERA L9, FIX L14). The selector register is excluded from γ.
- **Supplied fields.** The supplied fields per attempt are \(u_0,u_1,F_0,F_1,d^w_0,d^w_1,d^r_0,d^r_1,F_M\) and the seed. The reference preparation \(\mu_0\) is the one fixed in plan §3. Attempt 2 has \(q_2=1-q_1\) and fresh registers.
- **Policies.** Policy (i) is fixed read, fixed withhold, or the seed. Policy (ii) is evaluated on its stated instance, \(d=\text{read}\) exactly when \(W_0=1\) (CC5).

## 2. Reused hypotheses (plan §2) and K1

| ID | Hypothesis in the combined construction | Finding |
| --- | --- | --- |
| R1 | Integer increments, no wrap, one opportunity per edge | Holds (K2). Every increment is an integer. The largest count over \(k\le4\) is 28, at \(b\), \(\pi/3\), precharged. Every port crosses at most once in the full enumeration. |
| R2 | Permutation with the added registers | Holds on the admitted sector (K5/CC6). The update that the script runs is injective on the full state, with every retained control carried as a register. |
| R3 | Fresh stores, one token, no reopened edge before \(t_r\) | Holds (K3). No step from \(t_w\) to \(t_r\) has support on the source, stores, funding, counters, contact log, identity, status or \(q\). Latches are acted on only as controls of the \(t_r\) swap. |
| R4 | \(\mu\) covers every field read; all eligible attempts are counted | Holds. The schedule reads only \(s\), \(q_1\) and the supplied fields above. There are 16 384 admitted states (2 settings × 2 stocks × 2 references × 2 priorities × \(2^{10}\) supplied-field values). The update is deterministic, so by construction each state maps to exactly one complete record, and the pushforward of any \(\mu\) has unit mass. The total mass under \(\mu_0\) is one (K6). |
| R5 | \(q_2=1-q_1\) unchanged by the marker and reader; fresh resources | Holds. No reader or choice step touches \(q\) (K1-schedule). |
| R6 | Port response unchanged by the detector; marker isolated through tick 5 | Holds as a stipulation of the model. The counters take the port energies as retained controls, as in CAP L7 and L69, so the detector exerts no back-action on \(U_i\). Between the end of the marker window and tick 5, no step acts on \(M\). The reader conserves \(I_M\) (C2). |
| R7 | Fixed bins and statuses | Holds. The bins are those of ERA L11, and the statuses outside-range and fail are retained. |
| R8 | Earlier record fixed at the cut; normalized late kernel; route common or drawn by a stated policy | Holds. The choice is written after \(t_w\). The late kernel is deterministic and normalized given its inputs. |
| R9 | Benchmark comparator | Used as defined. Reference \(a\) (\(\xi_a=0\)) is taken to correspond to B's marker outcome \(|0\rangle\), whose branch has relative phase 0 (§8, reading 3). |
| R10 | \(t_S=t_o\) | See K1 below. |

**K1, clock.** The erasure result commits the port record at \(t_S\) and cites the fixture's port cut ([ERA L11](../native-producer-capture-marker-914-20261202/3-ALTERNATIVE-ERASURE-RESULT.md#L11)). The capture result's \(t_o\) is the fixture's "equalized port cut" ([CAP plan L79](../native-producer-capture-marker-914-20261202/02-ENERGY-SENSITIVE-CAPTURE.md#L79)). The fixture defines one decoupled output cut, after the step-4 recombination, at which the ports are assigned. Its "equalized output cuts" convention is part of its stipulated calibrated transfer and timing ([FIX L9](../two-path-interference-914-20261202/SHARED-FIXTURE.md#L9), [L14](../two-path-interference-914-20261202/SHARED-FIXTURE.md#L14)). Both sources therefore name the same model instant, and K1 establishes \(t_S=t_o\) as an identification within the paper model (reading 1). The physical timing of that cut remains among the plan's source obligations (§10). This is a reading (§8, reading 1).

The rest of K1 holds in the computed schedule. The marker window of length \(2T_c\) precedes \(t_o\). Every pulse tick lies in 1–4, so there is no detector contact in ticks 5–6. The choice gate is the first step after the \(t_w\) read and precedes the reader contact. \(q\) is untouched.

## 3. Record preservation (K4)

The check is stepwise over every admitted state: 2 settings × 2 stocks × 2 references × 2 priorities × \(2^{10}\) supplied-field values. The \(Z\)-projection is compared with its \(t_w\) value after each scheduled step. These steps are the choice gate, five times of the tick-5 flow (\(t=0,1/8,1/4,3/8,1/2\) tick), the output gate, idle tick 6 and the \(t_r\) read. The generator of the flow has support \(\{d,I_M,X,P_X\}\) at every time, disjoint from \(Z\). (P) and (E) are computed from the register values the update produces. (I) and K3 are computed from the step-support labels the script declares for each step. Those labels were checked against the code by inspection, and behaviourally by Q3: under policy (i) the reader output is a function of \((s,F_M,d)\) alone, over every supplied-field value.

| Reader / policy | (P) | (I) | (E) |
| --- | --- | --- | --- |
| Declared reader, policy (i) fixed read | holds | holds | holds |
| Declared reader, policy (i) fixed withhold | holds | holds | holds |
| Declared reader, policy (i) seed | holds | holds | holds |
| Declared reader, policy (ii) (\(d=\text{read}\) iff \(W_0=1\)) | holds | fails: the choice gate reads \(w\)-pair position \(\in Z\) and writes \(d\), which controls the reader | holds |
| CC1 (swap \(L_i\) with blank ancilla, swap back) | fails at the swap-out step | fails | holds |
| CC2 (copy \(L_0\) into reader control, uncopy) | holds | fails at the copy step | holds |
| CC3 (flip \(L_0\), no restore) | fails | fails | fails: readback differs from the \(t_w\) record |

Under CC2 the reader output is blank when \(L_0=0\) and labelled when \(L_0=1\), so the marker kernel depends on \(L_0\). Under policy (ii) the marker kernel depends on \(W_0\) through \(d\). That dependence is reported as a selection effect (§4, Q3 and Q4).

## 4. Assessed quantities

The tiers follow plan §6 and are assigned per stock arm, jointly over the two settings. The values under \(\mu_0\) are exact.

**Q1 Exclusive persistent events.** These hold on the admitted sector. The enumeration over all 16 384 admitted states under each of the four policies (65 536 records) finds no double write, no two ports with \((W_i,R_i)=(1,1)\), and \(R_i\ne W_i\) on no state with both reads delivered.

**Q2 Conditional detector-event probabilities** \(\Pr(\text{event at port }0,1\mid m,\ d=\text{read})\) under \(\mu_0\). The values are identical for attempts 1 and 2, and independent of \(p\) for \(p\in(0,1)\).

| \(\phi\) | Stock | \(m=a\): model | \(m=a\): B | \(m=b\): model | \(m=b\): B |
| --- | --- | --- | --- | --- | --- |
| \(\pi/2\) | blank | \((1/2,1/2)\) | \((1/2,1/2)\) | \((1/2,1/2)\) | \((1/2,1/2)\) |
| \(\pi/2\) | precharged | \((0,1)\) | \((1/2,1/2)\) | \((0,1)\) | \((1/2,1/2)\) |
| \(\pi/3\) | blank | \((1,0)\) | \((3/4,1/4)\) | \((0,1)\) | \((1/4,3/4)\) |
| \(\pi/3\) | precharged | \((1/2,1/2)\) | \((3/4,1/4)\) | \((0,1)\) | \((1/4,3/4)\) |

The distance of each conditional from B is 0 at \(\pi/2\) blank and 1/2 at \(\pi/2\) precharged, at each branch. At \(\pi/3\) it is 1/4 at each branch in both arms. Under policy (ii), every occupied read branch has \(\Pr(\text{port }0\mid m,\text{read})=1\). At \(\pi/3\) only branch \(a\) is read, and at \(\pi/2\) precharged the read route is empty. That is the selection imposed by the policy.

- **Blank arm: supplied-law match.** \(\mu_0\) fails at \(\pi/3\). One per-attempt readiness law (\(A_i=u_iF_i\)), independent of \(s\) and \(q\), with full delivery and \(F_M=1\), gives exact agreement with B's conditionals at both settings. It is \((A_0,A_1)=(1,0):1/4\), \((0,1):1/4\), \((1,1):1/2\) and \((0,0):0\). In this law exactly one port is armed in half of the attempts, and both are never unarmed.
- **Precharged arm: mismatch.** For reference \(b\), the event outcome is the same function of every supplied field at both settings: port 1 offers at tick 1, and port 0 at tick 2 or tick 4. For any \(\mu\) common to the settings, the branch-\(b\) conditional is therefore the same at \(\pi/2\) and \(\pi/3\), while B's differ by 1/4. The minimum over \(\mu\) of the larger of the two branch-\(b\) distances is therefore at least 1/8. This is a derived bound.

**Q3 Marker branch weights.** Under \(\mu_0\), on the read route, \(a\) has weight \(p\), \(b\) has \(1-p\), and outside-range and fail have 0. On the withhold route, unread has weight 1. These are the same at both settings and in both arms. This is a reference match with \(p=1/2\) as a selector input, and it reproduces R7's condition. Under policy (i) the reader output is a function of \((s,F_M,d)\) alone, by enumeration, so the weights depend on no detector field. Under general \(\mu\) the fail weight is \(\Pr(F_M=0)\). Exhaustive half weights require \(F_M=1\) almost surely and \(p=1/2\). Under policy (ii) the read-route masses are as follows, a selection effect.

| \(\phi\) | Stock | Read-route masses under policy (ii) |
| --- | --- | --- |
| \(\pi/2\) | blank | \(a\): \(p/2\), \(b\): \((1-p)/2\) |
| \(\pi/2\) | precharged | none (the read route is empty) |
| \(\pi/3\) | blank | \(a\) only: \(p\) |
| \(\pi/3\) | precharged | \(a\) only: \(p/2\) |

**Q4 Complete earlier unconditional marginal.** The law of the complete \(t_w\) record, including the γ fields and \(Z\), summed over late statuses, is identical under fixed read, fixed withhold, seed and policy (ii), in every cell (CC5). The port projection under \(\mu_0\) is \((1/2,1/2)\) at \(\pi/2\) blank and \((p,1-p)\) at \(\pi/3\) blank. It is \((0,1)\) at \(\pi/2\) precharged and \((p/2,1-p/2)\) at \(\pi/3\) precharged. Compared with B's \((1/2,1/2)\):

- **Blank arm: reference match**, with \(p=1/2\) as a selector input.
- **Precharged arm: supplied-law match.** Under \(\mu_0\) the distances are 1/2 at \(\pi/2\) and \((1-p)/2\) at \(\pi/3\). Readiness \((A_0,A_1)\in\{(1,0),(0,1)\}\), each with weight 1/2, independent of \(s\) and \(q\), gives \((1/2,1/2)\) at both settings. This was verified at \(p=1/2\); with these patterns the outcome does not depend on \(s\).

Under policy (ii), the route-conditional earlier law has \(W_0=1\) on every read record and \(W_0\ne1\) on every withhold record. This selection is distinct from the policy-summed marginal.

**Q5 Full successive record law.** The model's law over both attempts is projected onto B's event space: per attempt, the event (port or status), \(d\) and \(m\) (§8, reading 4). The total-variation distance to B's product law under \(\mu_0\) is as follows.

| \(\phi\) | Stock | Routes | \(p=0\) | \(p=1/2\) | \(p=1\) | Piecewise on \([0,1]\) |
| --- | --- | --- | --- | --- | --- | --- |
| \(\pi/2\) | blank | read, read | 7/8 | 1/2 | 7/8 | irrational breakpoints; not tabulated |
| \(\pi/2\) | blank | read, withhold (either order) | 3/4 | 1/2 | 3/4 | \(3/4-p\) on \([0,1/4]\); \(1/2\) on \([1/4,3/4]\); \(p-1/4\) on \([3/4,1]\) |
| \(\pi/2\) | blank | withhold, withhold | 1/2 | 1/2 | 1/2 | \(1/2\) |
| \(\pi/2\) | blank | (ii), (ii) | 3/4 | 1/2 | 3/4 | as read, withhold |
| \(\pi/2\) | precharged | read, read | 15/16 | 3/4 | 15/16 | irrational breakpoints; not tabulated |
| \(\pi/2\) | precharged | read, withhold (either order) | 7/8 | 3/4 | 7/8 | \(7/8-p\); \(3/4\); \(p-1/8\), with breaks at \(1/8\) and \(7/8\) |
| \(\pi/2\) | precharged | withhold, withhold | 3/4 | 3/4 | 3/4 | \(3/4\) |
| \(\pi/2\) | precharged | (ii), (ii) | 3/4 | 3/4 | 3/4 | \(3/4\) |
| \(\pi/3\) | blank | read, read | 55/64 | 7/16 | 55/64 | irrational breakpoints; not tabulated |
| \(\pi/3\) | blank | read, withhold (either order) | 13/16 | 1/4 | 13/16 | irrational breakpoints; not tabulated |
| \(\pi/3\) | blank | withhold, withhold | 3/4 | 0 | 3/4 | \((1-p)^2-1/4\) on \([0,1/2]\); \(p^2-1/4\) on \([1/2,1]\) |
| \(\pi/3\) | blank | (ii), (ii) | 3/4 | 15/64 | 55/64 | five pieces, breaks at \(1/4,3/8,1/2,3/4\) (script output) |
| \(\pi/3\) | precharged | read, read | 55/64 | 27/64 | 29/32 | irrational breakpoints; not tabulated |
| \(\pi/3\) | precharged | read, withhold (either order) | 13/16 | 3/8 | 3/4 | irrational breakpoints; not tabulated |
| \(\pi/3\) | precharged | withhold, withhold | 3/4 | 1/4 | 1/2 | \(3/4-p\); \(1/4\); \(p-1/2\), with breaks at \(1/2\) and \(3/4\) |
| \(\pi/3\) | precharged | (ii), (ii) | 3/4 | 3/8 | 5/8 | \(3/4-p\); \(3/8\); \(p-3/8\), with breaks at \(3/8\) and \(3/4\) |

Under the seed policy, with independent read probability \(r\) per attempt in both the model and B, the distance is \(r^2D_{\rm rr}+r(1-r)(D_{\rm rw}+D_{\rm wr})+(1-r)^2D_{\rm ww}\). The tiers are:

- **Blank arm: supplied-law match.** With \(p=1/2\) and the Q2 readiness law as each attempt's marginal, B's product law is reproduced exactly at both settings and on all four fixed-route pairs. In this law the readiness patterns X=(1,0), Y=(0,1) and Z=(1,1) are independent across the attempts, and \(q_1\) is correlated with them. \(\Pr(q_1=1\mid r_1,r_2)\) is 3/4 for (X,Z) and (Z,Y), 1/4 for (Z,X) and (Y,Z), and 1/2 otherwise, so \(q_1\) remains uniform. The correlation is required because \(q_2=1-q_1\) otherwise makes the tied \(\pi/2\) outcomes dependent.
- **Precharged arm: mismatch** on every policy that reads with positive probability. The single-attempt branch-\(b\) row is common to both settings (Q2), so the minimum over \(\mu\) of the larger single-attempt distance on the read route is at least 1/16, and the two-attempt distance is at least as large. On the withhold-only policy, readiness \((1,0)\) or \((0,1)\), each with weight 1/2 and independent across attempts, reproduces B's product law exactly. That is a supplied-law match.

Attempt-2 dependence under \(\mu_0\), on the read route:

| \(\phi\) | Stock | Event projection | Complete record at β | Port-0 frequency over two attempts | One-attempt port-0 marginal |
| --- | --- | --- | --- | --- | --- |
| \(\pi/2\) | blank | dependent (alternating) | dependent | \(1/2\) with probability 1 | \(1/2\) |
| \(\pi/2\) | precharged | independent | dependent | 0 | 0 |
| \(\pi/3\) | blank | independent | dependent | \(0,1/2,1\) with \((1-p)^2,\ 2p(1-p),\ p^2\) | \(p\) |
| \(\pi/3\) | precharged | dependent | dependent | 0 with \(1-p\); \(1/2\) with \(p\) | \(p/2\) |

The complete record is dependent in every cell because the contact offsets in attempt 1 reveal \(q_1\), and with it \(q_2\).

**Ledger.** Every booked attempt is counted. Under \(\mu_0\) the masses of excluded and failure statuses are zero, and each attempt's total mass is one (K6). Under general \(\mu\), post-selection on delivered reads excludes mass \(1-\mathbb E_\mu[D_j]\) for the event projection and \(\Pr(F_M=0)\) for the marker. These are retained as statuses.

## 5. Marker-information audit (K8)

The classes are those of plan §4, for \(p\in(0,1)\). "Every \(\mu\)" means the record sets for \(a\) and \(b\) are disjoint for all supplied-field values. "Depends on \(\mu\)" means the record is the same function of the supplied fields for both references. The class is then *none* whenever those fields are independent of \(s\), and can be partial or complete only through a supplied law that correlates them with \(s\). "Depends on the supplied law" means the record is a different function of the supplied fields for the two references, and the record sets overlap. The class then varies with \(\mu\): under \(\mu_0\) it is complete at \(\pi/3\) blank and partial at \(\pi/3\) precharged.

| \(\phi\) | Stock | α under \(\mu_0\) | β under \(\mu_0\) | γ under \(\mu_0\) | General \(\mu\) |
| --- | --- | --- | --- | --- | --- |
| \(\pi/2\) | blank | none | none | complete | α, β depend on \(\mu\); γ complete for every \(\mu\) |
| \(\pi/2\) | precharged | none | none | complete | α, β depend on \(\mu\); γ complete for every \(\mu\) |
| \(\pi/3\) | blank | complete | complete | complete | α depends on the supplied law; β and γ complete for every \(\mu\) |
| \(\pi/3\) | precharged | partial | complete | complete | α depends on the supplied law; β and γ complete for every \(\mu\) |

These rows confirm the plan's derived classes at α and β. At \(\pi/3\), β is complete for every \(\mu\) through the final counters, \((24,8)\) against \((8,24)\) blank and \((24,12)\) against \((8,28)\) precharged, as well as through the pulse ticks. At γ, the drive ledger's switch-on work \(\omega I_M\) (\(E_*\) against \(3E_*/2\)) identifies \(s\) at both settings, including \(\pi/2\), where the detector records carry no marker information.

## 6. Controls and countercontrols

| ID | Required behaviour | Result |
| --- | --- | --- |
| C1 | Capture table, the 3:1 miss of 1/4, the precharged balanced miss of 1/2, the tied priority mass 3/4, and the \(N=2\) alternating distance \(1-2^{1-N}=1/2\) | pass. The pulse ticks and winners are \((2,2)\) 0/1, \((2,4)\) 0/0, \((2,1)\) 1/1, \((2,2)\) 0/1. |
| C2 | Marker weights and contrasts of ERA L31–L38 on the action and withhold routes | pass, in both arms. \(\mathbb E[(U_0-U_1)\mathbf 1_a]=pc\), \(\mathbb E[(U_0-U_1)\mathbf 1_b]=-(1-p)c\), and the unread contrast is \((2p-1)c\). |
| C3 | (P), (I), (E) on the declared reader | pass under policy (i) |
| CC1 | (E) holds and (P) is reported violated | pass. (P) fails at the swap-out step. |
| CC2 | (P) holds, (I) is reported violated, and the kernel's dependence on \(L_0\) is reported | pass |
| CC3 | (E) reports invalid at \(t_r\) | pass |
| CC4 | Masked γ with the selector trace determines \(s\); masked γ without it does not | pass, at \(\pi/2\) under \(\mu_0\) in both arms |
| CC5 | Route-conditional selection visible; policy-summed earlier marginal equals the fixed-route marginal | pass, on the complete \(t_w\) record in every cell |
| CC6 | Permutation and unit mass | pass. The check covers the full-state update that `attempt()` runs, from \(t_o\) to the end of the \(t_r\) read. The final state carries every register the schedule writes (source, stores, \(F_i,L_i\), counters, contact log, both read pairs, \(d\), \(o\), \(X,P_X\), ancillae and the reader control) and every retained control (\(I_M\), hence \(s\); \(q\); \(u_i\); the delivery bits; \(F_M\); the seed). Funding \(F_i^{\rm in}\) is recoverable as \(F_i+L_i\). The update is injective over the admitted sector, extended to every initial value of \(d\) (blank, read, withhold) and \(o\) (five values): 245 760 states per policy, under each of the four policies. Two mutants make the check fail. Dropping the retained control \(d^r_0\) from the final state gives a collision, and so does an output gate that overwrites \(o\) instead of advancing it. On the admitted values the continuous registers give \(X\in\{1,3/2\}\), which are distinct. Each attempt has unit mass (K6). |

First-run note: in the first run, CC2 failed because of an error in the script's harness, not in the model. The dependence test compared the reader's output with the label "unread", which the model assigns only on the withhold route. The inactive reader on the read route leaves the output blank. The test was corrected to read the reader output, and the rerun passes. The (P) and (I) evaluations for CC2 were identical in both runs.

## 7. Checkpoints and outcome classes

| Checkpoint | Result |
| --- | --- |
| K0 | Plan hash equals the accepted hash |
| K1 | Schedule holds; \(t_S=t_o\) established as an identification within the paper model (§2, reading 1) |
| K2 | pass |
| K3 | pass |
| K4 | §3 |
| K5 | CC6 pass |
| K6 | pass |
| K7 | C1 and C2 pass |
| K8 | §5 and CC4 |
| K9 | CC5 pass |

Every control passes. The verdicts of §§3–5 are therefore printed.

| Class | Applies |
| --- | --- |
| Unified, scoped positive | No, at either setting. At \(\pi/2\) the conditional detector laws at α coincide across the branches, under \(\mu_0\) and under any supplied law whose fields are independent of \(s\). At \(\pi/3\), \(s\) is a function of the β record for every \(\mu\). |
| Records preserved, law not matched (scoped negative) | Yes, in both arms. Blank: Q2 and Q5 are supplied-law matches only. Precharged: Q2 and Q5 are mismatches, and Q4 is a supplied-law match. |
| Endpoint-only preservation | No: (P) holds for the declared reader |
| Record not preserved | No: (E) holds |
| No late-access content | Yes, at \(\pi/2\), both arms. Agreement with B's conditionals there holds exactly in the blank arm under \(\mu_0\), and fails in the precharged arm (distance 1/2 per branch). |
| Early marker information | \(\pi/3\) blank: complete at α, β, γ. \(\pi/3\) precharged: partial at α, complete at β and γ. \(\pi/2\), both arms: complete at γ only. Conditioning on the tick-5 read is conditioning on information already recorded at those access levels. |
| First unsupported link: clock | No (K1, reading 1) |
| INCONCLUSIVE | No hypothesis fails and no quantity is undetermined. The minimum distance over \(\mu\) is bounded, not computed in closed form, for the precharged Q2 and Q5. The piecewise form of the \(\mu_0\) distance is not tabulated where its breakpoints are irrational. |
| VOID | No |

## 8. Readings taken where the plan is not explicit

1. **K1.** \(t_S\) and \(t_o\) are both read as the fixture's single step-4 decoupled output cut, under its equalized-cut convention (§2). If the equalized-cut convention were read as arm-dependent read times, K1 would not establish one physical instant. The clock would then be the first unsupported link.
2. **γ contents.** The plan's §3 schedule writes the selector, \(M\), the signal modes and the drive ledger before \(t_o\), and no separate copy of the reference. γ therefore carries the drive ledger with its switching work (FIX L14, ERA L9), and an incident preparation record common to both references. If the marker's prepared free energy were also an accessible preparation field, γ would remain complete, and the CC4 record without the trace would identify \(s\).
3. **Label correspondence for B.** Reference \(a\) (\(\xi_a=0\)) corresponds to B's marker outcome \(|0\rangle\). The correspondence is fixed by the contrast signs that C2 reproduces: branch \(a\) carries contrast \(+c\), as B's \(|0\rangle\) branch does, with port-0 probability \((1+c)/2\). The mismatch verdicts of §4 would also hold under the exchanged correspondence, because the model's conditionals at \(\pi/3\) are 0, 1/2 or 1 while B's are 1/4 or 3/4. The blank-arm Q2 supplied-law match is stated for the C2-fixed correspondence only.
4. **Q5 space.** B is defined on events, marker outcomes and routes. The distance is computed on that projection of the model's complete law. Fields that B does not carry, such as contact times, counters and the ledger, are reported separately (attempt-2 dependence, §5).
5. **Policy (ii) instance.** The plan states (ii) generically. It is evaluated on CC5's stated function. **Seed.** The seed is taken as independent per attempt. The \(\mu_0\) computations fix the seed at 1, so under \(\mu_0\) the seed policy coincides with fixed read. Its mixtures over read probability \(r\) enter only through the Q5 formula of §4.
6. **Tier scope.** The tiers of §6 are assigned per stock arm with \(\mu\) common to both settings. The plan's §3 also makes \(\mu\) common to both stock arms. No single \(\mu\) serves both arms for Q2, because the precharged arm is a mismatch.
7. **Deliverable name.** This note uses the name fixed in plan §11.

## 9. Reproduction

From the repository root:

```
python3 verification/programmes/oi-qm/reconstruction/detection-erasure-unification-914-20261202/deu_check.py
```

The command uses the standard library only and runs in about 70 s. It exits with status 0 and prints `== VERDICTS (all controls pass)` followed by the values of §§3–6. Its complete output has SHA-256 `0c824f68ffcd8038cd67fb0d6562946e6073d53c365f8a18fb3fe934b565cadf`, and is identical under different `PYTHONHASHSEED` values. The script has SHA-256 `5643151357fdc3474e13dcf671080130a81f85648075d57b171c8a609ed74a93`. If any control fails, it prints `VOID` and exits with status 1, printing no verdict.

## 10. Source obligations and stop

The plan's §10 obligations stand unchanged:

- physical production and timing of the matched incident preparation and delivered setting on a pinned native inlet;
- a physical port-energy-to-counter transducer with its threshold contact, coupled to the token and funded latch;
- the probability law: the selector weight \(p\), the readiness, delivery and priority laws, and any selection or relaxation to them, including the correlated readiness laws that §4 shows would be needed for the supplied-law matches;
- the two-reference marker preparation, its isolated late reader, renewal of stock and durable records.

The drive ledger's dependence on the reference is a property of the stipulated action contact. A marker preparation whose earlier records do not identify \(s\) at γ would need its own construction. Physical measurement sourcing remains **NOT PASSED**. QPHEN (#1210), H-Bell's O-K2 (#1060, #914) and QX-6 (#1210) keep their gates, and the existing deferred statuses are unchanged.
