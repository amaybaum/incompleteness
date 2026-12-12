# OI-PARTICLE-1 · A preparation record can outlive a collision

[Approved comparison and plan review](https://github.com/amaybaum/incompleteness/issues/1913#issuecomment-7657260015) · [Owner freeze](https://github.com/amaybaum/incompleteness/issues/1913#issuecomment-7658162694)

**Goal link (§A.47).** For #1913, matter reconstruction and #914, can a freely moving bond replace one that has already scattered when their handoff states match? Can one reader recover both preparation history and present content?

**Result on the prepared 250R ring.** The later active probe gives exactly the same return for the two histories at fixed count. It distinguishes one right mover from two. The same reader can distinguish the histories earlier, even in the control with the entire right-moving packet omitted. That evidence travels with the preparation mover. The two reads coexist in one run, but an interval of complete blankness separates them in the designated regions. No single state of those regions gives both answers over the full preparation set.

## 1. Forward motion and matching

Use the 4096-site ring with
$$
u_i(t+1)=u_i(t-1)\oplus\big(u_{i-1}(t)\lor u_{i+1}(t)\big).
$$
At cut $t$ each site has an older and a current slot. In sector S use the older slot at sites of parity $t$ and the current slot elsewhere. Updating an older site uses neighbours in S and leaves the other sector independent. The other sector stays zero.

Write $R(j)$ or $L(j)$ for ones at $j,j+1$ in S with left endpoint respectively of parity $t$ or opposite parity. Thus $R(j)$ has its older one at $j$ and its current one at $j+1$. For $L(j)$ these roles reverse. Unlisted slots are zero. Set
$$
P_0(j)=\varnothing,\qquad P_1(j)=R(j),\qquad P_2(j)=R(j)\cup R(j-8).
$$
For each placement $b=79$ (active) or $591$ (delayed), cross the preparation history $h=0$ (bypass) or $1$ (crossing) with right-mover count $k=1,2$ without weights. At $t=-16$ put
$$
P_k(-16+2h)\ \cup\ L(-27+16h)\ \cup\ L(b+16).
$$
Also take $k=0$ with each preparation and probe unchanged. Here $h$ just names the preparation setting. No edit occurs at handoff. Through the last read at $160$ there are at most 176 steps of radius one. All initial supports and sampled regions lie in $[-96,608]$. Expanding that interval by 176 in either direction stays inside one centered copy of the ring.

**Local rule.** Use the directed marks of [OI-CA-1 §§1 and 5](https://github.com/amaybaum/incompleteness/issues/1912#issuecomment-7656200520) and the collision law of the [accepted 250R comparison §§1–3](https://github.com/amaybaum/incompleteness/issues/1912#issuecomment-7658137579). An isolated bond moves one site per step in its indicated direction. At contact $R(j)$ and $L(j+1)$ share the middle site. Both outer ones toggle off. The middle one remains alone for two cuts, first older and then current. Its neighbours toggle on to give $L(j)$ and $R(j+1)$ sharing the middle site. At the next cut $L(j-1)$ and $R(j+2)$ are isolated. Each has lost two sites of progress relative to free motion.

Count a right mark on each right-oriented bond, including shared bonds. An isolated one carries one mark of each direction. This tracks one right mark throughout the encounter. The test requiring an isolated right bond fails at both triples and both singleton cuts. The following table gives the incoming triple and first subsequent cut of isolation. The four cuts beginning with the triple are exactly those failures for the indicated mark.

| Encounter | Incoming cut | Left endpoint $j$ of triple | Isolated again |
|---|---:|---:|---:|
| Preparation crossing, front | $-15$ | $-13$ | $-11$ |
| Preparation crossing, rear if present | $-10$ | $-16$ | $-6$ |
| Active probe, front | $39$ | $39$ | $43$ |
| Active probe, rear if present | $44$ | $36$ | $48$ |

For $h=0$ the preparation mover starts left of the whole packet and recedes. For $h=1$ its gap from the front starts at three. After the front encounter the rear, left mover and front have bases $-17,-14,-11$ at $-11$ when the rear exists. The next gap is again three. The initial two-site advance in the crossing preparation compensates for each right mover’s delay. At handoff the **entire** state is therefore
$$
P_k(0)\ \cup\ L(a_{hk})\ \cup\ L(b),\qquad
a_{0k}=-43,\qquad a_{1k}=-27+2k.
$$
This includes omission. The carrier window $C_t=[t-16,t+16]$ at zero agrees in both slots at fixed $k$ across histories. Direction, phase, positions, spacing and local background match. The probe and downstream reader also match. The sole exterior difference at fixed placement and count is the preparation mover. It continues at $a_{hk}-t$.

The traffic holder $J=[-64,-33]$ and reader $K=J-32=[-96,-65]$ start blank at $-16$. The bypass mover first touches $J$ at $-10$, with just site $-33$ inside. It is fully inside from $-9$ through handoff. In the other preparation $J$ stays blank through handoff. Thus $J_0$ already distinguishes $h$, while $K_0$ is blank throughout the family.

For the active probe the free gap $79-2t$ reaches one at $39$. With a rear, the three bases at $43$ are $35,38,41$ in the same order as before. The rear and front never exchange order. The active probe leaves with base $79-t+2k$ after clearance. The delayed gap $591-2t$ stays above one through $160$. The earlier left mover is ahead of both leftward probe paths and cannot meet either.

The directed type persists in this regime. Isolation is sufficient here to recognize a free right bond, and unnecessary for the directed mark. Neither the type nor its order gives a serial identity. Survival of an individual, transfer of its rightward motion or loss followed by replacement with the same outgoing pattern would leave these reads unchanged. For $k=2$ this is replacement of a **whole co-prepared packet**. The rear also scattered in the crossing preparation. Its individual history was not held fixed.

## 2. Complete records

Each entry below specifies the full two-slot word by the convention in §1. The carrier is a diagnostic. Its entries hold for both histories.

| Carrier read | $k=0$ | $k=1$ | $k=2$ |
|---|---|---|---|
| $C_0$, either placement | $\varnothing$ | $P_1(0)$ | $P_2(0)$ |
| $C_{128}$, active | $\varnothing$ | $P_1(126)$ | $P_2(126)$ |
| $C_{128}$, delayed | $\varnothing$ | $P_1(128)$ | $P_2(128)$ |

In the next table a number $j$ denotes the complete $L(j)$ in the named region. A blank $\varnothing$ is a single all-zero word. There are no other modeled flags. All isolated-bond failures are included in the encounter table above.

| Start $s$ | Placement | $h$ | $k$ | $J_s$ | $J_{s+1}$ | $K_s$ | $K_{s+32}$ |
|---:|---|---|---|---:|---:|---:|---:|
| 16 | Either | 0 | 0, 1, 2 | $-59$ | $-60$ | $\varnothing$ | $-91$ |
| 16 | Either | 1 | 0 | $-43$ | $-44$ | $\varnothing$ | $-75$ |
| 16 | Either | 1 | 1 | $-41$ | $-42$ | $\varnothing$ | $-73$ |
| 16 | Either | 1 | 2 | $-39$ | $-40$ | $\varnothing$ | $-71$ |
| 128 | Active | Either | 0 | $-49$ | $-50$ | $\varnothing$ | $-81$ |
| 128 | Active | Either | 1 | $-47$ | $-48$ | $\varnothing$ | $-79$ |
| 128 | Active | Either | 2 | $-45$ | $-46$ | $\varnothing$ | $-77$ |
| 128 | Delayed | Either | 0, 1, 2 | $\varnothing$ | $\varnothing$ | $\varnothing$ | $\varnothing$ |

The early entries follow from $a_{hk}-t$. The active late entries follow from $79-t+2k$. At $16$ even the bypass mover has yet to enter $K$. At $128$ every preparation mover has left both regions and no probe has reached $K$. All displayed nonblank bonds fit completely.

**Attribution.** On the late active read the two-site difference between counts survives replacement at each count. Omitting the packet gives the free probe position. Delaying the probe removes all late traffic. The extra collision with the rear carries count information while the front delay stays the same. The early distinction $-59$ versus $-43$ occurs even with the packet absent. Crossing an actual packet adds count information to this preparation traffic. The early record can distinguish whole trials without revealing any intrinsic tag of the matched mover.

## 3. What the reader can hold

Apply [MEAS-REC §2](https://github.com/amaybaum/incompleteness/blob/9cf230447e69eb3ff2b2637cb36ca88ea20ddf32/verification/programmes/oi-qm/reconstruction/meas-rec-914-20261206/RESULT.md#L40) and [MEAS-MOVE §1](https://github.com/amaybaum/incompleteness/blob/9cf230447e69eb3ff2b2637cb36ca88ea20ddf32/verification/programmes/oi-qm/reconstruction/meas-move-914-20261207/RESULT.md#L21) on the full four inputs for each placement. A word holds a value if a single decoder works on every input at that cut. Each requested value $h,k,(h,k)$ is nonconstant (M3). Adding the omission rows as count zero preserves the following decoder tests.

- **Early.** At $J_{16}$ the base $-59$ means bypass and every other base means crossing. At $K_{48}$ the bypass base is $-91$. Crossing bases distinguish the counts. The two bypass counts give identical words, so neither count nor the pair has a decoder on the full support.
- **Late.** At $J_{128}$ in the active placement decode $k=(j+49)/2$. At $K_{160}$ use $(j+81)/2$. Either history gives the same word at fixed $k$, excluding decoders for $h$ and the pair. Delayed late words determine none of the three.
- **Retention and access.** At $s+1$ in $J$ add one to a nonblank base before applying its decoder. This proves M2 over $[s,s+1]$ for each successful read. The designated reader $K$ holds the corresponding value at $s+32$ (A1) and is blank at $s$ (A2). Its entire later word equals the translation of $J_s$ by $-32$, including the blank case, with slot order preserved. This is a function of the two starting words as required for screening (A3). Thus each successful read has a D2 access event starting at $s$ with delay 32.

**Acquisition (M1).** The target must determine the value initially, while neither its complement nor the initial holder determines it. The holder must then acquire it. At launch the right packet and preparation mover occupy a fixed target region $[-27,-10]$ containing all alternatives. It determines both labels. The complement is fixed per placement and $J,K$ are blank. Thus the early history read and the active late count read pass M1 from launch.

Rebase at handoff on $C_0$ alone. It determines $k$ and cannot distinguish the two histories at that count. The complement and $J_0$ already determine $h$. Neither determines $k$ on the full support, as witnessed by the two bypass counts. Hence only the active late count passes M1 from this target. The pair fails target factorization. Even though $K_0$ is blank, its later history information cannot be credited to the handoff carrier. On the crossing subset alone the complement already gives $k$. Global failure to decode does not mean ignorance on each branch.

**Joint use.** After handoff the early mover can intersect $J\cup K$ only while $a_{hk}-t\ge-97$, hence at latest at $74$. The earliest return, including omission, reaches $J$ at $112$. Both regions are identically blank from $75$ through $111$. Before $112$ the bypass words coincide at both counts. From $112$ onward both histories coincide there at fixed count. Even the union at one time never holds the pair on the full support.

The two active access events nevertheless occur in one forward run. Their mathematical transcript $(K_{48},K_{160})$ determines the pair. The delayed transcript still merges the bypass counts. Neither region retains the first word until the second access. Any accessible memory of it must remain in the comparison. For example, retaining the full early word would already supply $k$ on crossing trials. The later count would still be fresh in the full-support sense because of the bypass trials. Given the active late count, a retained distinction of the two histories at each count is necessary and sufficient to recover the pair. No such extra holder or route to it is supplied. Screening of an enlarged reader would require a separate check.

## 4. Scope of the result

The [finite](https://github.com/amaybaum/incompleteness/blob/9cf230447e69eb3ff2b2637cb36ca88ea20ddf32/verification/lean-mathlib/OIBridge/ObservabilityQuotient.lean#L1), [passive](https://github.com/amaybaum/incompleteness/blob/9cf230447e69eb3ff2b2637cb36ca88ea20ddf32/verification/lean-mathlib/OIBridge/PassiveQuotient.lean#L1) and [controlled](https://github.com/amaybaum/incompleteness/blob/9cf230447e69eb3ff2b2637cb36ca88ea20ddf32/verification/lean-mathlib/OIBridge/ControlledQuotient.lean#L1) quotients compare visible histories over specified horizons and operations. Here we compare only the stated cuts and two placements. Changing the prepared probe position changes the interaction. Inspecting a different word changes the view. As in the [#914 tap comparison](https://github.com/amaybaum/incompleteness/blob/9cf230447e69eb3ff2b2637cb36ca88ea20ddf32/verification/programmes/oi-qm/reconstruction/autonomous-extension-914-20261202/4-OPERATIONAL-CLOSURE-RESULT.md#L1), an accessible extra record can split a previously indistinguishable class. The late equivalence survives both placements. The histories are distinct at the early read and already differ in $J_0$.

| Question | Disposition under §A.47 |
|---|---|
| Mathematical realization | **Derived** on paper for these prepared inputs. The directed structure persists through these contacts and the matched late words agree. A joint decoder at a single time in $J\cup K$ is **incompatible** with the displayed trajectories. |
| Physical possibility | **Unresolved** for independent ordinary production. The same local update transports the signals given the specified stock. The desired count, spacing, compensating advance, preparation path, clean background and probe positions are supplied. The path already encodes provenance. No producer, preparation failures or readiness herald is modeled. |
| Dynamical selection | **Unresolved.** The rule evolves each initial word. It supplies no selection here of these resources, placements, timing, species or comparison menu. |
| Operational sourcing | **Unresolved.** The fixed regions satisfy the stated access checks for the individual reads. Physical synchronization, recognition of the two-slot patterns, retention across the gap and use of any preparer records still require evidence. Granting such capabilities by stipulation would require an **additional premise**. None is adopted. |

The [formation](https://github.com/amaybaum/incompleteness/issues/1597#issuecomment-7441457766) and [confinement](https://github.com/amaybaum/incompleteness/issues/1461#issuecomment-7441458192) limits in other arrangements remain separate. [SM §4.7](https://github.com/amaybaum/incompleteness/blob/9cf230447e69eb3ff2b2637cb36ca88ea20ddf32/papers/SM.md#L467) relates lattice tastes to physical species conditionally. This test supplies no identification of mass, spin, charge or a physical species. Replacement in the late view establishes no universal fungibility. Neither arrow tracking nor relabelling implements a physical exchange or derives interference or exclusion.

Operational complementarity would require physically sourced individual reads and exclusion of a joint realization over the admitted operations. A gap in these holders and a contact delay do not establish either requirement. The comparison ends here. No general composition theorem or new kernel result is claimed. Physical measurement sourcing remains **NOT PASSED**. P-C remains unresolved. Node 3, Stage 1 and Q2R remain stopped.
