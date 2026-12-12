# Persistent conjugate records at a fixed path reader

The ideal pooled reader history recovers only the initial previous-slot coordinate of the target site. The recoverable target space has restricted pairing rank zero. Complete-pair persistence, fresh whole-pair access and history-only whole-pair recovery all fail in the frozen fixture. The physical read remains unsourced. Physical measurement sourcing remains **NOT PASSED**.

**Execution record.** Guiding draft #1877 was preregistered at `39683296fbee8bf341ba8f02d9a5a572588ddb47`. The frozen plan SHA-256 is `c33cf6751b43a787ef1bd8adb9ffb50932561ee45648349161ff247703893f4a`. Its independent plan review SHA-256 is `a4000dbbe42e40d35b56376ea349b67531998313c81d70989c2e42b9cd7aa73d`. The owner replied “Approved” to the proposed Sections A–G, with receipt recorded by 11:56:08 UTC on 2026-12-10. Section B authorizes this exact plan. The following symbolic certificates were derived after writer activation, within the 35-minute paper and certificate scope. [Frozen plan](PLAN.md) · [Independent plan review](PLAN-REVIEW.md) · [Owner adoption](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7585234089) · [Writer activation](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7585294973)

## Fixed observations and certificates

Work over $\mathbb F_3$ on the four-site open path $0$–$1$–$2$–$3$. Let $u,c$ be the initial previous and current slices, with all $3^8$ initial states in the support. Write $C^{[-1]}=u$, $C^{[0]}=c$ and $C^{[j+1]}=A C^{[j]}-C^{[j-1]}$, with $A$ the unweighted path adjacency. The state at cut $j$ is $(C^{[j-1]},C^{[j]})$. The target is $F=(u_0,c_0)$, with dual target plane $T=\operatorname{span}(e_{u_0},e_{c_0})$. Its complement for the acquisition check consists of both initial slots at sites 1, 2 and 3. At each cut $H_j$ is the full two-slot projection onto sites 1 and 2 and $R_j$ is the full two-slot projection onto site 3. The holder window is $[2,3]$. The same reader and update apply to both access attempts. [Exact path adjacency](https://github.com/amaybaum/incompleteness/blob/df01e5438bfc40b09cb7bb89f6115b6dc018ed61/verification/programmes/oi-qm/reconstruction/span-k-914-20261207/lean/SpanK.lean#L719-L726)

Substituting the four neighbor sums into the recurrence yields the following rows. The index in the first column refers to the current slice only. Each full two-slot observation uses this slice and the preceding one.

| $j$ | $C^{[j]}_0$ | $C^{[j]}_1$ | $C^{[j]}_2$ | $C^{[j]}_3$ |
| --- | --- | --- | --- | --- |
| 1 | $c_1-u_0$ | $c_0+c_2-u_1$ | $c_1+c_3-u_2$ | $c_2-u_3$ |
| 2 | $c_2-u_1$ | $c_1+c_3-u_0-u_2$ | $c_0+c_2-u_1-u_3$ | $c_1-u_2$ |
| 3 | $c_3-u_2$ | $c_2-u_1-u_3$ | $c_1-u_0-u_2$ | $c_0-u_1$ |
| 4 | $-u_3$ | $-u_2$ | $-u_1$ | $-u_0$ |

Put $a=c_0+c_2-u_1$, $b=c_1+c_3-u_2$, $d=b-u_0$ and $e=a-u_3$. For the reader rows put $r=c_2-u_3$, $s=c_1-u_2$ and $t=c_0-u_1$. The full observations are

$$
\begin{aligned}
H_2&=(a,b,d,e), & H_3&=(d,e,e-c_0,d-c_3),\\
R_2&=(r,s), & R_3&=(s,t), & R_4&=(t,-u_0).
\end{aligned}
$$

A linear target covector is decoded by an observation exactly when it belongs to that observation's row space. Row membership gives a linear decoder. If a covector fails membership, some vector in the observation kernel changes its value, giving a pair of free preparations in the same observation fibre. This necessity also applies when the proposed decoder is arbitrary. For a target pair each coordinate has to satisfy the criterion. [Fibre criterion](https://github.com/amaybaum/incompleteness/blob/df01e5438bfc40b09cb7bb89f6115b6dc018ed61/verification/programmes/oi-qm/reconstruction/meas-rec-914-20261206/lean/MeasRec.lean#L40-L50)

### Storage and reader subspaces

The basis $(d,e,u_0,u_3)$ spans the rows of $H_2$. The basis $(d,e,c_0,c_3)$ spans the rows of $H_3$. Each is independent, as the $c_1$ and $c_2$ coefficients isolate $d$ and $e$. Every row of $H_2$ has equal coefficients on $c_0,c_2$ and equal coefficients on $c_1,c_3$. In the given basis of $H_3$ these equalities force the separate coefficients multiplying $c_0$ and $c_3$ to vanish. Therefore $\operatorname{row}(H_2)\cap\operatorname{row}(H_3)=\operatorname{span}(d,e)$. Its intersection with $T$ is zero. The coordinate-specific decoders are $u_0=b-d$ at cut 2 and $c_0=e-(e-c_0)$ at cut 3.

The reader rows above are independent within each cut. The rows $r,s$ contain no target contribution, and $t$ always carries $c_0$ together with $-u_1$. The pooled rows are $s,t,t,-u_0$, with three independent full rows. To obtain a row in $T$ the coefficients of $s$ and $t$ must vanish, by the nuisance coordinates $c_1$ and $u_1$. The whole pooled row space intersects $\operatorname{span}(d,e)$ only in zero, as the $c_3$ contribution of $d$ and the $c_2$ contribution of $e$ are absent from the pooled rows.

| Formal observation or row intersection | Full row dimension | Recoverable subspace of $T$ | Target dimension | Restricted pairing rank |
| --- | ---: | --- | ---: | ---: |
| $H_2$, one-cut control | 4 | $\operatorname{span}(u_0)$ | 1 | 0 |
| $H_3$ | 4 | $\operatorname{span}(c_0)$ | 1 | 0 |
| Holder persistence on cuts 2 and 3 | 2 | $0$ | 0 | 0 |
| $R_2$, first pre-cut | 2 | $0$ | 0 | 0 |
| $R_3$, first completion and second pre-cut | 2 | $0$ | 0 | 0 |
| $R_4$, second completion | 2 | $\operatorname{span}(u_0)$ | 1 | 0 |
| Stack of $R_3$ and $R_4$ | 3 | $\operatorname{span}(u_0)$ | 1 | 0 |
| Withheld-first-read control, $R_4$ alone | 2 | $\operatorname{span}(u_0)$ | 1 | 0 |

Here each pairing is evaluated on the recoverable subspace of $T$ using $\langle(a,b),(a',b')\rangle=a\cdot b'-b\cdot a'$ in initial previous/current order. The target plane itself has pairing rank two, as its canonical coordinate pairing is one. Every one-dimensional restriction in the table is zero by alternation.

The following fibre witnesses certify the absent target directions. In this list $\mathbf e_i$ denotes a coordinate unit **state**, and each witness is the difference between two free preparations, for example the displayed state and zero.

- $w_c=\mathbf e_{c_0}+\mathbf e_{u_1}$ changes $c_0$ and leaves $H_2$, all three reader observations and the pooled observation invariant.
- $w_u^H=\mathbf e_{u_0}+\mathbf e_{c_1}$ changes $u_0$ and leaves $H_3$ invariant.
- $w_u^R=\mathbf e_{u_0}$ changes $u_0$ and leaves $R_2$ and $R_3$ invariant. It changes the second coordinate of $R_4$ by $-1$.

Thus no target coordinate or linear combination is known from either pre-cut reader state. The two independent target shifts in the kernels of $R_2$ and $R_3$ also rule out a nonconstant function of the pair at those cuts. A target function decoded at cut 2 by the holder can depend only on $u_0$, by translation along $w_c$. A target function decoded there at cut 3 can depend only on $c_0$, by translation along $w_u^H$. A target function persistent through both cuts must consequently be constant. The single-site three-cut obstruction and the attained scalar span on the separate three-site path serve as unchanged controls by reference. The existing whole-ring result addresses an initial pair at one cut of the even periodic ring. [Single-site theorem](https://github.com/amaybaum/incompleteness/blob/df01e5438bfc40b09cb7bb89f6115b6dc018ed61/verification/programmes/oi-qm/reconstruction/meas-rec-914-20261206/lean/MeasRec.lean#L344-L353) · [Scalar span controls](https://github.com/amaybaum/incompleteness/blob/df01e5438bfc40b09cb7bb89f6115b6dc018ed61/verification/programmes/oi-qm/reconstruction/span-k-914-20261207/RESULT.md#L17-L54) · [Single-cut whole-ring theorem](https://github.com/amaybaum/incompleteness/blob/df01e5438bfc40b09cb7bb89f6115b6dc018ed61/verification/programmes/oi-qm/reconstruction/meas-move-914-20261207/lean/MeasMove.lean#L1226-L1240)

### Acquisition, screening and freshness

For complete-pair M1 at the holder's window start, $F$ factors through the target, and $w_u^R$ witnesses that $F$ is undetermined by the initial holder and the initial complement. The same witness establishes M3 on the common free support. The final M1 clause fails at cut 2 by $w_c$, and the cut-3 holder diagnostic fails by $w_u^H$. Complete-pair M2 fails on $[2,3]$. The scalar $u_0$ qualifies for formal acquisition at cut 2 and is lost from the holder by cut 3. The scalar $c_0$ is a one-cut acquisition at cut 3, with no persistence across the fixed window. These scalar facts use the same initial complement and nonconstancy checks. [M1–M3](https://github.com/amaybaum/incompleteness/blob/df01e5438bfc40b09cb7bb89f6115b6dc018ed61/verification/programmes/oi-qm/reconstruction/meas-rec-914-20261206/lean/MeasRec.lean#L21-L50)

The two complete outputs satisfy screening. Indeed, $t=e-r$ and $-u_0=(d-c_3)-s$, so the linear screening map sending a pre-cut reader pair $(v,w)$ and holder tuple $h=(h_1,h_2,h_3,h_4)$ to $(w,h_4-v)$ works at both attempts. These are certificates of row containment for all output slots in the stacked pre-cut reader and holder rows. [A1–A3 and D2](https://github.com/amaybaum/incompleteness/blob/df01e5438bfc40b09cb7bb89f6115b6dc018ed61/verification/programmes/oi-qm/reconstruction/meas-move-914-20261207/lean/MeasMove.lean#L40-L69)

| Attempt | A1 for target pair | A2 pre-cut witness for the pair | A3 for complete reader state | Newly decodable target subspace |
| --- | --- | --- | --- | --- |
| $2\to3$ | Fails by $w_c$ in $\ker R_3$ | $w_u^R$ in $\ker R_2$ | Holds by $(s,e-r)$ | $0$ |
| $3\to4$ | Fails by $w_c$ in $\ker R_4$ | $w_u^R$ in $\ker R_3$ | Holds by $(t,(d-c_3)-s)$ | $\operatorname{span}(u_0)$ |

At the second completion $u_0$ is genuinely fresh relative to the pre-cut reader, as the differing post-cut $u_0$ under $w_u^R$ certifies. It is a scalar access event relative to that reader and the screened update. The pre-cut holder at cut 3 does not determine $u_0$, as $w_u^H$ certifies. Its new reader value is recovered from the difference of a holder slot and the pre-cut side row $s$. The holder never persists a nonzero target covector across the stated window. The fresh scalar therefore fails to supply a retained target record in the sense of D2. Neither attempt gives a fresh complete pair. [A1–A3 and retention requirement](https://github.com/amaybaum/incompleteness/blob/df01e5438bfc40b09cb7bb89f6115b6dc018ed61/verification/programmes/oi-qm/reconstruction/meas-move-914-20261207/lean/MeasMove.lean#L40-L69)

## History, resource charge and first source stop

The ideal pooled transcript is $(s,t,t,-u_0)$. The repeated raw coordinate $t$ contributes one row. Withholding the first raw read while keeping the same update and later aperture leaves $(t,-u_0)$ and the same target subspace and pairing rank. In particular there is no history-only recovery of the conjugate pair for this fixed reader. This uses the specified two-read comparison on the four-site path. The previous two-retained-read discrimination test used coset laws and a different ring. [Prior discrimination scope](https://github.com/amaybaum/incompleteness/blob/df01e5438bfc40b09cb7bb89f6115b6dc018ed61/verification/programmes/oi-qm/phenomena/two-retained-reads-1210-20261208/PLAN.md#L17-L34)

The formal holder aperture charges four raw trits per cut. Its window uses the live slots at cuts 2 and 3. The reader aperture charges two raw trits per cut. Cut 2 is the first pre-state diagnostic, and cut 3 serves as both the first completion and the next pre-state. Any physical exposure of cut 2 requires its own read. The pooled comparison uses four raw trit slots across the two exposed reads, with three independent rows. It requires a separate copy of the two first raw slots to remain readable through the second cut. The full side records $s$ and $t$ and the repeated $t$ remain in the comparison. Any additional holder exposure, selector or timing resource would enter the same ledger. The timing here is a fixed mathematical schedule.

| Fixed attempt | Formal record and disposition | Required physical record or failure disposition |
| --- | --- | --- |
| First completion at cut 3 | Both slots $(s,t)$ are present in the projection. They give no target function other than constants. The attempt remains in the ledger. | Source an actual readable two-slot return at the designated cut. An unavailable, unreadable, missing or stopped return remains in the record. |
| Second completion at cut 4 | Both slots $(t,-u_0)$ are present. The stale repeated slot $t$ accompanies the newly decodable scalar $u_0$. Complete-pair delivery fails. | Source an actual readable two-slot return. Keep stale, incomplete, unreadable and stopped attempts with their available records. |
| Pooled access and the withheld-first-read control | The ideal stack keeps both first slots. Withholding or losing the first copy leaves the later aperture unchanged and still gives only $u_0$ of the target. | Source continued independent readability of the full first copy through cut 4. Record missing, stale, unreadable or lost first-copy outcomes, including any alias where the available register cannot distinguish them. |

**SOURCE STOP.** The first physical requirement for the proposed two-read history is the actual readable two-slot return at cut 3. The formal one-cut $u_0$ value separately needs an actual return at cut 4. The same prepared apparatus must supply the access, its timing and readiness. Continued readability of the first raw copy and a physical probability law over complete attempts are further gates. Availability, disturbance, readiness and failure weights remain open. All comparisons here use the common full free support, with no conditioning on successful physical delivery. [Read-access qualification](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7465392532) · [Separate receiver sourcing boundary](https://github.com/amaybaum/incompleteness/blob/21fd444d61eb8189f22df8cfe4475e13065ce7e2/verification/programmes/oi-qm/reconstruction/native-return-receiver-1723-20261210/RESULT.md#L52-L72)

The certificates establish a distinction among a holder's one-cut information, its persistent information, and the subsequent mathematical reader projection. They leave the source of a physically usable simultaneous conjugate record open. The bounds apply to the single fixed path, schedule and apertures in the plan.
