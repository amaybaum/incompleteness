# BORN-NAT amendment 2 (#1059)

This amendment changes the frozen plan `PLAN.md` of `verification/programmes/oi-qm/born/born-nat-1059-20261207/`, as amended by `amendments/AMEND-1.md`. The record is on branch `research/born-nat-1059-20261207` at head `6209505537fe73534d60e9b49e89fc294870242a`; the `main` baseline is `3bc7a92607d793196d4be94d2a38f09d34bff0d4`.

Each change below is stated against a section of the plan or of AMEND-1, and the rest of both stands as written. The amendment changes no posit, manuscript, registry, `main` Lean module or kernel file. It does not alter the halted record (`RESULT.md` at `6209505537`, the stop report at #1059 comment 7487481296) or AMEND-1. Text marked *(review)* is taken verbatim from the independent deviation review of the halted run (§B11); where it is adapted, the adaptation is stated. Text marked *(amendment review)* is taken verbatim from the independent review of this amendment's draft (§B11).

## B1. Standing and Goal link

**Owner ruling.** #914 comment 7488014461 (`amaybaum`, 2026-12-07T16:04:49Z), recorded at #1059 comment 7488018958. The BORN-NAT part, quoted:

> | Question | Decision |
> |-|-|
> | Simplex-embeddability | Option (a): use the exact LP alone. |
> | Per-instance timeout | Retain 60 seconds. |
> | Timed-out instances | Report as undecided. |
> | Independent review | Complete before drafting the second amendment. |
>
> G5 establishes a preparation-side embedding, not necessarily a fully noncontextual operational model. Preserve the theorem, but stop using it alone to classify the complete operational theory.
>
> The distinction between signed and non-negative record classes also deserves investigation. Physical preparations must be non-negative probability distributions, although their mathematical span can contain signed vectors. Preserve both notions and investigate their relationship rather than replacing the existing definition retrospectively.
>
> The second stop is justified. Preserve the Lean discoveries and the failed-control record. Resume only after the second amendment is independently accepted and approved.

The independent review the ruling requires is complete (§B11).

**Goal link (§A.47).** As in the plan: #1059 (Foundational), and Q3 of #914 comment 7463668990. The amendment fixes the rule that decides the `mixing` sub-label, the handling of the per-instance limit, the LP controls and the verdict precedence, and adds one investigation item (B7). On its own it decides nothing.

## B2. G5 (PLAN §4)

*(review, with its last G5 sentence replaced by the amendment review's F11)* In PLAN §4, the G5 item reads: "**G5 (preparation-side embedding).** If $N=V\cap N_X=0$, the inclusion $V\hookrightarrow k^X$ descends to $Q$, maps each state to itself, and reproduces every readout as the pairing with the $\{0,1\}$-valued response function of its record set (`g5`); it descends iff $N=0$ (`g5_iff`). G5's inclusion with these indicator responses is a simplex embedding only if the response assignment is linear on the effect space of $Q$. On the square of A2.1 it is not, and the square is not simplex-embeddable (B3)." The sentence "G5 gives the `simplex-embeddable` sub-label without a linear program wherever $N=0$, and serves as that program's positive control." is deleted.

- The kernel theorems `g5` and `g5_iff` are kept unchanged in `lean/BornNat.lean`.
- No label is assigned from G5. The branch of `natcore.classify` at lines 327–330 of `6209505537` (`elif out['dimM'] == d: out['embed'] = 'simplex-embeddable'; out['embed_by'] = 'G5'`) is removed from classification.
- On the square, $\delta_0+\delta_2=\delta_1+\delta_3$ on $Q$ while their indicators differ on $X$, so the indicator responses are not linear on the effect space.

## B3. Sub-label by the LP alone (PLAN §6; AMEND-1 A2.1)

**Rule.** *(review)* The `mixing` sub-label `simplex-embeddable`/`nonclassical` is decided by the exact linear program of §6 alone, for every `mixing` instance, whatever $\dim M$. The LP is run only for `mixing`. The sub-label names preparation-and-measurement noncontextuality of the prepare-measure fragment (states: the extreme rays; effects: $e\circ A^t$ for every time-0 site readout $e$, and the unit). It does not test transformation noncontextuality of $A$.

In particular the LP is not run on `classical-noisy`, `monomial`, `stochastic` or `uninformative` instances, so the LP's cost cannot make a `classical-noisy` instance `undecided` *(amendment review)*.

**Preconditions and exactness.** *(review, adapted: the floating-point start is removed, as the review recommends; the treatment of a failed precondition is the amendment review's F2)* Before the LP, the code asserts in exact rational arithmetic that the effects span $Q^*$ and that $u-e$ lies in the effect cone for every effect $e$. It also asserts that the rays span $Q$. On every grid fragment all three hold by construction: the effects $\delta_y\circ A^t$ separate $Q$ by the definition of $N$, and $\sum_y\delta_y\circ A^t=u$. A failure is therefore a K-exact control failure, and the output names the failed precondition (`non-spanning`, `not complement-closed` or `rays not spanning`) *(amendment review)*. Generator lists are computed by exact double description; the LP is decided in exact rational arithmetic, by a feasible decomposition or by a Farkas matrix $Y$ with $x^{\mathsf T}Yw\ge0$ on every generator pair and $\operatorname{tr}Y<0$. No floating-point computation enters the run: `_lp_float_hint` is removed, and the starting column set is a fixed function of the exact input. The independent checker verifies every certificate; a `nonclassical` certificate requires its independent re-enumeration of both generator lists.

The two preconditions make a feasible decomposition a normalized model ($u\cdot x_a>0$ for each used $x_a$; responses at most 1).

**Square (AMEND-1 A2.1).** *(review)* Replace "Expected readings: `mixing`, `simplex-embeddable`, …" with: "Expected readings: `mixing`, `nonclassical`, the exponent set $\emptyset$ over $\mathbb R$ and $\mathbb C$, and the head `non-Born rule`. `nonclassical` follows because each time-0 effect is a facet functional of the four-ray cone, so the effect cone is the whole dual cone, and a fragment with the whole dual is simplex-embeddable only if its state cone is simplicial. The Farkas certificate $Y=\begin{pmatrix}0&1&1\\0&-1&0\\1&1&0\end{pmatrix}$ ($\operatorname{tr}Y=-1$) is preregistered in the coordinates of `RESULT.md` §2, and the checker verifies the one the run returns. The square is K-reach's non-native `mixing`/`nonclassical` witness." This also governs the square's readings in PLAN §6 K-reach. K-reach records for `simplex-embeddable` and `nonclassical` use LP decisions only.

## B4. LP controls (new; PLAN §6 Controls)

These replace the two LP controls the executor added during the halted run, whose outcomes are reported in `RESULT.md` and whose expectations were set after the freeze. All must read as stated, with the checker accepting each certificate, before any grid instance runs; a difference is a failed control. *(review, with the hexagon's notation kept; the L2 reason, L7, L8 and the L4 and L6 certificates are from the amendment review)*

| Control | Expected | Reason fixed before the run |
|-|-|-|
| L1 square (A2.1) | `nonclassical` | full dual effect cone, non-simplicial state cone; certificate in B3 |
| L2 hexagon: rays $(1,v_k)$, $v_k$ the six points $(1,0),(1,1),(0,1),(-1,0),(-1,-1),(0,-1)$; effects with values $1,\tfrac34,\tfrac14,0,\tfrac14,\tfrac34$ cyclically, and the unit | `nonclassical` | measurements $t=0,1,2$ with outcome-0 effect $e_{2t}$ and outcome-1 effect $e_{2t+3}$; preparation pairs $(2t,2t+3)$ with common midpoint, equal even and odd sums, and $e_0+e_2+e_4=\tfrac32u$; success 1 against the noncontextual bound $5/6$ (Mazurek et al. 2016) |
| L3 noisy hexagon, $e^\eta=(1-\eta)e+\eta u/2$, $\eta=33/100$ | `nonclassical` | success $1-\eta/2=0.835>5/6$ |
| L4 noisy hexagon, $\eta=1/3$ | `simplex-embeddable` | exact decomposition, verified by the checker |
| L5 triangle: rays $e_1,e_2,e_3$; effects $e_i^*$ and the unit | `simplex-embeddable` | simplicial: $\mathrm{Id}=\sum_ie_ie_i^{*\mathsf T}$ |
| L6 noisy square, $\eta=1/2$ | `simplex-embeddable` | exact decomposition, verified by the checker |
| L7 triangle rays; effects $e_1^*$ and the unit | precondition failure `non-spanning` (no LP run) | rank 2 |
| L8 triangle rays; effects $e_1^*,e_2^*$ and the unit | precondition failure `not complement-closed` (no LP run) | $u-e_1^*=e_2^*+e_3^*\notin\mathrm{cone}\{e_1^*,e_2^*,u\}$ |

L1–L6 pass both preconditions, and each runs through the same precondition check as a grid instance. L7 and L8 must be reported with the stated failure, and their outcome is a control on the check, not a stop.

L3 and L4 share one state cone, and the predicted change of reading lies at the tight point of an inequality independent of the LP. The expectations of L4 and L6 rest on the following exact decompositions $\mathrm{Id}_Q=\sum s\,xw^{\mathsf T}$, with each $x$ in the effect-dual cone and each $w$ in the state-dual cone. They are verified by the checker before the run, and the checker also verifies the certificate the run returns.
- L4, in the hexagon coordinates above (effects $e_k=(\tfrac12,\cdot,\cdot)$ with values $1,\tfrac34,\tfrac14,0,\tfrac14,\tfrac34$ from ray $k$): $s=\tfrac13$ on each of $x=(1,-2,-1)$, $w=(1,-1,0)$; $x=(1,1,-1)$, $w=(1,1,-1)$; and $x=(1,1,2)$, $w=(1,0,1)$. This is an embedding into a three-outcome simplex. Every $x$ is tight on two noisy effects.
- L6, in the square coordinates of `RESULT.md` §2 (rays $(\tfrac12,\tfrac12,0),(0,\tfrac12,\tfrac12),(0,0,\tfrac12),(\tfrac12,0,0)$; effects $(1,0,0),(1,-1,1),(0,0,1),(0,1,0)$; unit $(2,0,2)$): $s=\tfrac13$ on each of the six pairs $(x,w)$ = $((-1,-1,2),(0,0,1))$, $((-1,2,2),(0,1,0))$, $((-1,2,2),(1,-1,1))$, $((2,-1,-1),(1,-1,1))$, $((2,-1,-1),(1,0,0))$, $((2,2,-1),(0,1,0))$.

## B5. Per-instance limit (PLAN §7; AMEND-1 A7)

*(review, adapted; the single budget is the plan's "Per-instance limit: 60 s" (§7) read as one limit per instance, and the CPU timer is the review's fix (c); neither is decided by the ruling, which retains the 60 s value; the review's two alternatives are Q1 and Q2)* The per-instance limit is 60 s of CPU time of the worker process (`ITIMER_PROF`, user and system CPU time, matching the `time.process_time` the record reports; not wall-clock time), one budget per instance covering classification, the LP, the exponent analysis and K-generic. An instance that reaches the limit is not a stop. It reads `undecided` as Q2 decides: either from the first stage not completed, with the results of completed stages reported and no label inferred for an uncompleted stage, or as a whole. An instance whose checker does not complete within its budget reads `undecided` at that stage. A checker rejection is a K-exact control failure (plan §6), as at `6209505537`, and is not an undecided reading. The sentence of §7 making the per-instance limit a stop is replaced by this paragraph; the 6 h total CPU limit remains a stop that publishes partial state. The output lists every undecided instance with its stage, and prints counts of undecided instances per family and per stage beside every label count.

The resource guards of B8 read `undecided` in the same way.

## B6. Verdict precedence (PLAN §6)

At `6209505537`, `run.py` lines 780–791 let a native `mixing` instance with an `undecided` sub-label match no `mixing` branch, so the verdict could read `stochastic`, `classical-noisy` or `mixing`/`simplex-embeddable` while that instance could be `nonclassical`. The unit verdict's precedence is replaced by *(review)*:

> Native `mixing`/`nonclassical` > native `mixing` with sub-label `undecided` (headline: "native mixing; sub-label undetermined for N instances") > native `mixing`/`simplex-embeddable` > native `stochastic` > native `classical-noisy` > `mixing-non-native-only` > `none in the class` > `undecided`. When any instance reads `undecided` at the record level, the verdict line adds "N instances undecided; labels above the stated one are not excluded".

At `6209505537` the code has no `mixing-non-native-only` branch either; the frozen code implements every rung of this precedence *(amendment review)*.

## B7. Signed and non-negative record classes (new investigation item)

This item changes no label. *(review)* The existing definition `RecMono` (signed: $Q_\lambda$ the image of $V\cap\mathrm{Conc}(\lambda)$) is kept unchanged and continues to define every label. A second notion is introduced alongside it: `RecMono⁺`, with $Q^+_\lambda$ the image of the span of the non-negative vectors of $V\cap\mathrm{Conc}(\lambda)$, where "non-negative" is fixed by the owner before any result (Q4). Preregistered questions, each reported with its own status:
- (P1) `RecMono⁺` ⟹ `RecMono` (expected to be immediate; kernel).
- (P2) Over an ordered field, is every non-negative vector of $\mathrm{Conc}(\lambda)$ supported on the atom $E_\lambda$? (kernel; the lemma behind (P3))
- (P3) For a bijection, probability preparations and an $f_\#$-invariant $V$: does `RecMono⁺` imply `Cond`? Each direction of any equivalence has its own witness (§A.34).
- (P4) Does `Cond` imply `RecMono⁺` (the non-negative form of G1)?
- (P5) Is `g2_bij_counter`'s $V$ `RecMono⁺`? (kernel). If not, it is no counterexample to (P3).

Per instance, `RecMono⁺`, (P3) and (P4) are decided by exact finite computation. A universal answer to (P3) or (P4) needs a proof, and a grid instance can only refute it *(amendment review)*.

On the grid, both `RecMono` and `RecMono⁺` are reported per instance as an additional column; the label system is unchanged. The item is Lean-first (§A.47 item 5), within the 900-line budget, and adds no premise.

The `RecMono⁺` column is computed after every label stage of the instance has completed or reached the limit, under a separate 60 s CPU limit. Reaching that limit reads `undecided` in that column only. It never changes or delays a label, and its CPU is reported separately *(amendment review)*.

Status of the physical motivation (§A.29): the ruling's statement that physical preparations are non-negative distributions motivates `RecMono⁺`; no result yet supports either notion as the physically intended one. The review's hand checks of (P2) and (P5), and its remark on the obstacle to (P3), are unverified and are not expectations; no outcome of P1–P5 is preregistered as expected beyond P1's remark.

## B8. K-generic choices and resource guards (AMEND-1 A2.5; PLAN §7)

*(review)* The K-generic choices of RESULT §6 item 5 (seed 1059, string-seeded generator per fragment, RREF bases, effect count including the unit and every $e\circ A^t$, zero incidences matched by effect words) and the resource guards of item 6 (20,000-vector caps, reading `undecided`) are adopted as stated. All controls are rerun at the code frozen with this amendment; outputs of earlier runs are provenance only, and the partial grid of the halted run is void.

## B9. Stops

The hard stops of PLAN §7 and AMEND-1 A7 stand, with these changes:
- the per-instance limit is not a stop (B5);
- a failed LP control of B4 is a failed control, and so a stop;
- an LP precondition failure (B3) is a K-exact control failure, and so a stop;
- the total CPU limit is 6 h unless the owner decides otherwise (Q3).

## B10. CPU budget (owner question, not decided here)

The review's estimate: the stopped run spent about 1,600 s on 1,089 instances, 24 timeouts accounting for about 1,440 s, which extrapolates naively to about 5.4 h for 13,136 instances. The estimate excludes changes in both directions. It excludes the added LPs on `mixing` instances that the G5 branch labelled, the `RecMono⁺` column, the removal of the floating-point start, and any separate checker budget. It also excludes the LPs no longer run on `classical-noisy` and other non-`mixing` instances, and the change from wall-clock to CPU timing. The first 1,089 instances are not a random sample. The 6 h limit is at real risk. Options for Q3:
- (a) keep 6 h; reaching it is a stop that publishes partial state;
- (b) a projected-cost check on a fixed pilot slice, chosen by a stated rule before the run, with a stated threshold at which the run does not start and the projection goes to the owner; the pilot's CPU counts toward the total;
- (c) a different total limit, fixed before the run;
- (d) a reduced grid by a selection rule fixed before any outcome; the rule uses no information from the halted run's partial grid.

## B11. Independent review

The deviation review (model review, independent non-author session; not independent mathematical verification) accepted the LP's decision and exactness with fixes, accepted voiding the partial grid, and accepted the Lean appendix (`recMono_iff`, `g2_bij_counter`) with no change to the file. Its fixes D1 and D2 are B2–B6 and B8. The independent review of this amendment's draft (model review) accepted it with fixes F1–F13, all applied here. The independent review of B13 (model review) accepted it with fixes, all applied here.

## B12. Standing

No instance runs until this amendment is independently accepted and the owner approves resumption (§A.50 item 5). The resumed run reruns every control of the plan, AMEND-1 and B4 at the frozen code, and runs the grid only over green controls. No merge and no premise adoption follow from this amendment.

## B13. Owner rulings

**Owner ruling.** #914 comment 7489559802 (`amaybaum`, 2026-12-07T16:59:02Z), recorded at #1059 comment 7489563344. The BORN-NAT part, quoted:

> | Question                     | Decision                                                                |
> | ---------------------------- | ----------------------------------------------------------------------- |
> | Checker budget               | Share the instance's 60-second budget.                                  |
> | Timeouts                     | Preserve completed, certified stages; mark unfinished stages undecided. |
> | Total CPU                    | Retain six hours, including the RecMono⁺ investigation.                 |
> | Non-negative record classes  | Report both definitions separately.                                     |
> | Optional consistency control | Accept, provided its mathematical implication is established.           |
> | Non-native-only verdict      | Exclude control instances from this classification.                     |
> | Freeze and execution         | Approve with these rulings incorporated.                                |
>
> The distinction between pointwise non-negative vectors and physically available preparation mixtures is scientifically important. Neither should be confused with arbitrary signed vectors in the preparation span.
>
> No further search expansion is authorized.

These rulings settle the owner questions below and govern wherever B5, B6, B7, B9, B10 or B12 left an alternative open.

1. **Checker budget (B5).** The independent checker runs within the instance's single 60 s CPU budget, and its CPU time counts toward that budget however it is run (in the worker process, or with its process's user and system CPU time added to the worker's). A checker that does not complete within it leaves that stage uncompleted.
2. **Timeouts (B5).** On reaching the limit, the results of every stage that completed and whose certificate the checker accepted within the limit are reported, and the instance reads `undecided` from the first stage not so completed. No label is inferred for an uncompleted stage.
3. **Total CPU (B9, B10).** Option (a): the total CPU limit is 6 h, and reaching it is a stop that publishes partial state. The CPU of the `RecMono⁺` investigation of B7, its columns included, counts toward it.
4. **Non-negative (B7).** Both definitions are reported, as separate columns, and neither is chosen as the physically intended one:
   - `RecMono⁺pt` (pointwise): $Q^{+,\mathrm{pt}}_\lambda$ is the image of the span of $V\cap\mathrm{Conc}(\lambda)\cap\mathbb Q_{\ge0}^X$;
   - `RecMono⁺prep` (preparation mixtures): $Q^{+,\mathrm{prep}}_\lambda$ is the image of the span of $\mathrm{cone}(\mathcal P\text{-orbit})\cap\mathrm{Conc}(\lambda)$, with $\mathcal P$-orbit the set $\{f_\#^t\mu:\mu\in\mathcal P,\ t\ge0\}$.

   Neither is the signed notion `RecMono`, which is unchanged and continues to define every label. Questions (P1) and (P3)–(P5) of B7 are asked and reported for each definition separately. (P2) concerns pointwise non-negative vectors and covers both, since $\mathrm{cone}(\mathcal P\text{-orbit})\subseteq V\cap\mathbb Q^X_{\ge0}$. Both columns are computed under B7's single separate 60 s CPU limit, the pointwise column first. This sharing and order are fixed by this amendment, not by the ruling. A column not completed within the limit reads `undecided`, and the counts of `undecided` are reported per column.
5. **Classification control (new; PLAN §6 Controls).** Owner option (b) of #1059 comment 7489795030, decided at #914 comment 7491298943. On every grid instance with $N=0$ whose readout span restricts injectively to $V$, both decided in exact arithmetic in $k^X$, a label other than `monomial` or `uninformative` is a control failure and so a stop (B9). It decides no label. The implication proved below is kept as a mathematical result: under the same hypothesis the fragment is simplex-embeddable and the action is record-monomial.
6. **`mixing-non-native-only` (B6).** Option (a): the rung ranges over non-native instances other than the controls of the plan, AMEND-1 and B4. No control instance, K-reach's square included, enters it.
7. **Freeze and execution (B12).** The owner approves the freeze of this amendment and the resumed execution, with rulings 1–6 incorporated as above. B12's other conditions stand: no instance runs before this amendment, B13 included, is independently accepted, and the resumed run reruns every control of the plan, AMEND-1 and B4 at the frozen code and runs the grid only over green controls. The ruling authorizes no further search expansion: the rules, graphs, alphabets and preparation lists are those of the plan and AMEND-1.

**Implication behind ruling 5.** Let $R\subseteq(k^X)^*$ be the readout span, the span of the functionals $\rho_{t,y}:v\mapsto\sum_{x:\,r(f^tx)=y}v_x$ over all $t\ge0$ and $y\in R$, so that $N_X=\bigcap\ker\rho_{t,y}$. Suppose $N=0$, so $Q=V$, and suppose the restriction $\mathrm{res}:R\to V^*$ is injective. Every effect of the fragment of B3 is a restriction: $e\circ A^t$ for the time-0 site readout $e=\delta_y$ is $\mathrm{res}(\rho_{t,y})$, and the unit is $\mathrm{res}(\mathbf 1)$ with $\mathbf 1=\sum_y\rho_{0,y}$. So the effect space $E$ lies in $\mathrm{res}(R)$, and $\kappa=\mathrm{res}^{-1}|_E:E\to R$ is a well-defined linear map. For each $x\in X$ put $w_x(v)=v_x$ on $V$, and $\xi_x(\varepsilon)=\kappa(\varepsilon)(\delta_x)$ on $E$. Then for every $v\in V$ and $\varepsilon\in E$, $\varepsilon(v)=\kappa(\varepsilon)(v)=\sum_x\xi_x(\varepsilon)\,w_x(v)$, so $\mathrm{Id}_Q=\sum_{x\in X}\xi_x w_x^{\mathsf T}$ as a pairing of $E$ with $Q$; since the effects span $Q^*$ (B3's precondition), $E=Q^*$, each $\xi_x$ is a vector $q_x\in Q$ with $\varepsilon(q_x)=\xi_x(\varepsilon)$, and this is the identity of $Q$. Each $w_x$ is non-negative on the state cone, whose rays are non-negative vectors of $k^X$: every grid preparation is an H-prep law (PLAN §3), so every $f^t_\#\mu$ is non-negative. Each $\xi_x$ is non-negative on the effect cone, since $\xi_x(\mathrm{res}\,\rho_{t,y})=\rho_{t,y}(\delta_x)\in\{0,1\}$ and the effect cone is generated by these and the unit, with $\xi_x(\text{unit})=1$. Expanding each $q_x$ and $w_x$ non-negatively in the generators of its cone turns this decomposition into a feasible point of the exact LP of B3, which is posed over generator pairs, with non-negative coefficients and $u(q_x)=1$. Its reading is therefore `simplex-embeddable`, and a `nonclassical` reading contradicts it. The proof uses only $N=0$, the injectivity of $\mathrm{res}$ and the non-negativity of the state rays; on the square of A2.1, $N=0$, but $\rho_{0,0}+\rho_{0,2}$ and $\rho_{0,1}+\rho_{0,3}$ agree on $V$ while they differ on $k^X$, so $\mathrm{res}$ is not injective and the control does not apply there. The same hypothesis makes the action record-monomial: $\rho(q_x)=\rho(\delta_x)$ for every $\rho\in R$, so $q_x$'s time-$t$ readout is $\delta_{r(f^tx)}$ and $[q_x]\in Q_{\lambda(x)}$, while $v=\sum_xv_xq_x$ shows that the $q_x$ span $Q$. Such an instance is therefore labelled `monomial` or `uninformative`, and the LP is not run on it (B3). The control of ruling 5 therefore tests the classification directly: a label other than `monomial` or `uninformative` on such an instance contradicts this result. It runs on every grid instance, not before the grid.

## §A.42 item 8

| Reference | Used for | Classification |
|-|-|-|
| BORN-NAT record at `6209505537` (`RESULT.md`, `comp/natcore.py`, `comp/run.py`, `comp/check2.py`, `lean/BornNat.lean` appendix) | code lines changed (B2, B5, B6); B8 choices; Lean results | support off `main`: lands with this record |
| BORN-NAT record at `4ddfe80f`; BORN-PHYS `644b914f` and ancestors | as in AMEND-1 and `RESULT.md` §8 | as there |
| Main §3.1 and posit ledger on `main` (`3bc7a926`) | as in AMEND-1 | support on `main` |
| Deviation review (session record) | B2–B8 text; L4 and L6 expectations | provenance (the L4/L6 gap is closed by the certificates stated in B4) |
| Amendment review (session record) | L4, L6 certificates; L7, L8 | provenance: the certificates are stated in the amendment and verified by the checker at the run |
| Mazurek et al., Nat. Commun. 7, 11780 (2016); Schmid et al. 2021; Selby et al. 2024 | L2, L3; the LP criterion | external published sources (not repository content) |
| #914 comment 7463668990 | Goal link (Q3) | provenance |
| #914 comment 7488014461; #1059 comments 7488018958, 7487481296 | owner ruling, its record, second stop report | provenance |
| #914 comment 7489559802; #1059 comment 7489563344 | owner rulings of B13 and their record | provenance |
| #1059 comment 7489795030; #914 comment 7491298943; #1059 comment 7491302502 | finding C1, owner option (b) for ruling 5, its record | provenance |

## Owner questions

The questions as posted at #1059 comment 7488677591; B13 records the answers.


1. **Checker budget.** Does the independent checker have its own 60 s CPU budget, or does it share the instance's single budget?
2. **Completed stages.** On a timeout, are the results of stages completed within the limit reported (the instance reads `undecided` from the first uncompleted stage), or does the whole instance read `undecided`?
3. **Total CPU.** Which option of B10: (a) keep 6 h, (b) pilot projection with a threshold, (c) a different limit, (d) a reduced grid? Does the `RecMono⁺` column's CPU count toward the total limit?
4. **Definition of "non-negative" in `RecMono⁺`.** Pointwise on the configuration set ($V\cap\mathrm{Conc}(\lambda)\cap\mathbb Q_{\ge0}^X$), or within the preparation cone ($\mathrm{cone}(\mathcal P$-orbit$)\cap\mathrm{Conc}(\lambda)$)? It is settled before any B7 result. The second set is contained in the first ($\mathrm{cone}(\mathcal P\text{-orbit})\subseteq V\cap\mathbb Q^X_{\ge0}$), so `RecMono⁺` under the second meaning implies it under the first. Both are decidable per instance. A third option is to report both, as separate columns.
5. **Optional consistency control.** Should the review's optional check be adopted: on every grid instance with $N=0$ whose readout span on $k^X$ restricts injectively to $V$, a `nonclassical` reading is a control failure? It decides no label.
6. **Scope of `mixing-non-native-only`.** Which non-native instances does this rung range over? K-reach's square is non-native and always `mixing`. If it counts, `none in the class` cannot be reached. Options: (a) only non-native instances other than the controls; (b) every non-native instance the unit runs, controls included; (c) another rule fixed before the run.
