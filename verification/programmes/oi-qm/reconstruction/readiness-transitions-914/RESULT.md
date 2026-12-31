# H2 · A sharper receiver need not deliver a better record

**Goal link (§A.47).** For #914, #1723 and #1973 M1/M4, can ordinary transport in one apparatus change what a holder acquires, retains and uses? The comparison serves F1 and the common physical domain of #1602 U2. [Scope](SCOPE.md) · [Owner decision](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7784653252)

**Conditional result.** For one ensemble evolving under a six-site additive rule, the receiver first fails to retain the signal, then writes the later signal's current value into two disjoint holders. Both copies drive subsequent changes and remain present at the deadline. The receiver has also gained a fixed conjugate pair distributed across the two holders. Yet changing only how the receiver and exterior are correlated at the second cut can hide the later current from both holders, even jointly, with the same marginal laws on each side and the same total preparation cost.

A stronger obstacle applies to claiming two successful uses. If the signal site is free of the whole exterior at the second cut, the complete exterior there carries **zero information about the first signal** in this geometry. No first record survives there. Treating separate free inputs as a harmless preparation convention can remove the history one wanted to test.

## 1. Two general tests

**Transport.** Take paired coordinates on sites over a field of size $q$, a fixed receiver region $B$ and the canonical alternating form on covectors, with $[p_i,c_j]=\delta_{ij}$. Let $J(u)$ consist of linear functionals constant across the ensemble at cut $u$. Write $J_B(u)$ for those supported on $B$ and $r_B(u)$ for half their restricted alternating rank. A single fixed conjugate pair has half-rank one. An isotropic subspace and the zero space both give zero, so keep their dimensions too.

Let $F$ be the linear part of a common affine evolution from $s$ to $t$, with form-preserving pullback. Project $F^*J_B(t)$ to exterior covectors and call the image dimension $d$. Its kernel within the pulled-back space lies in $J_B(s)$. Adjoining $d$ basis vectors increases alternating rank by at most $2d$, from the added rows and columns. Thus

$$
r_B(t)-r_B(s)\le d\le \operatorname{rank}(P_B F\iota_{\bar B}),
$$

where $P$ projects and $\iota$ inserts coordinates. The last map is dual to exterior projection of the pullback on **all** receiver covectors. Constancy needs only support, without uniform probabilities. This dimension argument bounds potential transport. It says nothing about who can decode a signal.

**Retention across a new input.** Write $X$ for the earlier signal, $Y$ for the later signal and $Z$ for everything outside the later signal site at that cut, including any retained memory. Suppose on all allowed histories

$$
X=M Y+L Z+b .
$$

For example, use the signal row of the inverse affine evolution. The observer need never execute the inverse. For any linear target $A X$, conditioning on $Z$ translates the law of $A M Y$. The two targets therefore have the same optimal guessing probability given $Z$. If $Y$ is uniform on its full space and independent of the **joint** $Z$, each posterior of $A X$ is uniform on a translated image of size $q^{\operatorname{rank}(AM)}$. Even an arbitrary randomized decoder of the entire exterior then has optimal success

$$
q^{-\operatorname{rank}(AM)}.
$$

If $AM=0$, a particular recipient still needs $ALZ$ determined by its own data. Conversely, with uniform $Y$, keeping an exact record of $A X$ somewhere in $Z$ requires $Z$ to determine $AMY$, hence at least $\operatorname{rank}(AM)\log q$ mutual information with $Y$. Pairwise independence from individual helpers is insufficient. For nonlinear recovery $X=h(Y,Z)$ under the same freedom, count the preimages of each answer under $y\mapsto h(y,z)$ at fixed $z$. A bijection still completely masks $X$. A new injected input or discarded state can break this recovery hypothesis.

## 2. One receiver and two cuts

All arithmetic below is in $\mathbb F_3$. On the six-cycle, indices modulo six, evolve

$$
(p_i,c_i)\longmapsto (c_i,c_{i-1}+c_{i+1}-p_i).
$$

Site 0 is the signal. Sites 1 and 5 form $B$ and are the disjoint holders. Each gets its own two slots. At cuts 0 and 2 ask for the current coordinate at each holder two ticks later, or for previous at one and current at the other in either order. Permit arbitrary decoding. All sites run continuously. Each contact is the ordinary neighbour interaction. There is no external log, reset, readout bus, programmable switch or selected subensemble. The same pre-request history serves every decoding test. Cuts are scheduled by tick count for analysis. A physical device for selecting contacts or dispatching requests remains unsourced.

Let $X=(p,c)$ at site 0 at tick 0 and $Y=(U,V)$ there at tick 2. Require the signal at each cut uniform independently of all other sites at that cut. The two-tick inverse at the first deadline gives

$$
p=U+p_2(2)+p_4(2)-c_1(2)-c_5(2),\qquad
c=p_1(2)+p_5(2)-V.
$$

Thus the retention test has invertible $M$. At tick 2 the whole exterior can guess either old trit with success $1/3$, the pair with $1/9$. Any actual earlier copy retained there is included. Independent new loading from outside this law would require another physical account.

**One-contact criterion.** Denote the input at either cut by $(u,v)$ and write the other coordinates without time indices. At the deadline holder $i=\pm1$ has

$$
(v+e_i,-u+d_i),\qquad e_i=c_{2i}-p_i,\quad d_i=c_1+c_3+c_5-p_{2i}.
$$

The free signal makes this pair uniform even given both offsets. Thus current is determined exactly iff $e_i$ is constant. Previous requires constant $d_i$. A nonconstant linear offset under a uniform affine law is uniform. For the second contact, even pooling both holders at the deadline cannot give previous. Translating the initial $p$ by $a$ shifts $U,c_1(2),c_5(2)$ each by $-a$ and nothing else at tick 2. By second-cut freedom translate $U$ alone a further $-a$. Both changes preserve the law. Each $d_i$ and $U$ have shifted by $-2a$, leaving both terminal pairs and $V$ fixed. As $a$ varies, $U$ spans the alphabet. This rules out the split request at both deadlines with these holders.

**Sharpness limit.** The same initial freedom shifts the two holders at tick 2 together by any common pair, using the two initial signal coordinates. By the inverse map and second-cut freedom the same holds at tick 0. At either cut $J_B$ therefore lies in the span of the two differences $p_1-p_5,c_1-c_5$. Their bracket is $2$. Neither holder can be sharp at either cut. A gain from isotropic to paired data requires increasing local fixed dimension to two. Equal dimensions cannot give such a gain here.

## 3. A forward witness and matched controls

Draw $p,c,a,f,g,b,h,l$ independently and uniformly. A row below uses just one source throughout. No switching between source laws is a claimed transition.

| Site | 0 | 1 | 2 | 3 | 4 | 5 |
|---|---|---|---|---|---|---|
| Tick 0 | $(p,c)$ | $(a,f)$ | $(b,h)$ | $(D,l)$ | $(b,h)$ | $(a,g)$ |

Use $D=h+\lambda l$ with $\lambda=0$ for the witness and $\lambda=1$ for the changed correlation. A separate product control uses $D=2h-l$. Each preparation fixes four independent constraints on twelve trits, costing $4\log 3$ relative entropy against uniform. Conditioning an unrestricted uniform start on those constraints would accept only $1/81$ of attempts. No physical selection of that event is assumed. Every prepared start counts with weight $3^{-8}$ including zero and all repeated values.

Define

$$
\begin{aligned}
U&=f+g-p,& V&=c+2(h-a),& R&=c+h-a,& J&=U+l-b,\\
m&=f+l-b,& n&=g+l-b,& z&=f+g+l-2b,\\
k&=R+h-D,& w&=2h-D.
\end{aligned}
$$

Two steps give the entire cut.

| Site | 0 | 1 | 2 | 3 | 4 | 5 |
|---|---|---|---|---|---|---|
| Tick 2 | $(U,V)$ | $(R,J)$ | $(m,k)$ | $(w,z)$ | $(n,k)$ | $(R,J)$ |

Here $U,V,R,J,m,n,z,h$ are independent uniform trits. Indeed recover

$$
l=m+n-z,\quad b=U+l-J,\quad f=m+U-J,\quad g=n+U-J,
$$

$$
p=f+g-U,\quad a=h+R-V,\quad c=2R-V .
$$

Thus $Y$ is free of the tick-2 exterior in every row. It is also independent of $X$ because the masks $f+g$ and $2(h-a)$ are independent uniform trits independent of $X$. These are separate independence statements. Given $X$ and the full exterior jointly, $Y$ is fixed by the inverse identities. This is no source of an independently selectable fresh setting after a fixed complete past.

**Where the pair came from.** At tick 0 the only receiver constraint is $p_1-p_5=0$. At tick 2 both receiver differences vanish. Their pullbacks are $c_2-c_4-p_1+p_5$ and $-p_2+p_4$. Thus $r_B$ rises from 0 to 1, the maximum allowed here. The global half-rank was already 1. Of the four initial constraints $p_1-p_5,p_2-p_4,c_2-c_4,p_3-D$, the first commutes with all and the middle two pair nontrivially. Here $D$ as a functional uses $h=c_2,l=c_3$. The symmetric update preserves the bracket. The full incoming block has rank 4 from independent exterior variations on sites 2 and 4 before restricting the law. Its restriction on the pullback of fixed receiver covectors gives $d=2$. The new local pair relocates pre-existing global structure. Neither holder owns a sharp pair individually.

**What the two sides know.** For either $\lambda$, $w=h-\lambda l$ and $k=R-\lambda l$. The entire receiver has the same law in both cases. So does its entire complement, since given $U,V,m,n,z$, the pair $k,w$ is independent uniform. The receiver has two free trits and the complement has seven. Together they have eight, so the sides share one trit of mutual information. Only their coupling differs at this cut. A product law keeping both marginal laws would have one extra trit of entropy. To match total cost in the product control, $w=l$ fixes another exterior relation while $k=R-h+l$ is independent uniform given $R,J,U,V,m,n,z$. The receiver and exterior then factor. Each individual site still has the same law.

## 4. Delivery, histories and removal tests

Write $Q=V+k-R=V+h-D$. Substitution gives the complete holder histories.

| Tick | Site 1 | Site 5 |
|---|---|---|
| 0 | $(a,f)$ | $(a,g)$ |
| 1 | $(f,R)$ | $(g,R)$ |
| 2 | $(R,J)$ | $(R,J)$ |
| 3 | $(J,Q)$ | $(J,Q)$ |
| 4 | $(Q,U-l+g)$ | $(Q,U-l+f)$ |

For $\lambda=0$, $Q=V$. Both holders acquire the current trit at tick 3 and keep it through tick 4. At tick 2 neither knew it. For $\lambda=1$, $Q=V-l$. For the product control $Q=R-a+l$. In both controls even pooled terminal holders have no information about $V$. To see this and test earlier copies, use $U,V,R,J,l,a,f,g$ as independent coordinates, another invertible substitution above. Even a free log of the full holder histories adds only $Q,U-l$ to $a,f,g,R,J$. At $\lambda=1$ this determines $V-U$ while leaving either coordinate uniform. In the product control it determines $l$ and $U$, leaving $V$ uniform. A free log changes the earlier-record budget.

**Delivered influence.** At tick 4 the currents of sites 2 and 4 each equal $Q+k-w$. In the witness vary $V$ at fixed $U$ and tick-2 exterior. Each change reaches site 2 through site 1's tick-3 current, and site 4 through site 5's. Each output shifts by exactly the change while the copy persists. Indeed each neighbour's other operands at tick 3 are $2k-w$ and $k$. This is a causal shift conditional on the other inputs. Either output current alone is uniformly masked. In fact in the witness $Q+k-w=2R-a$, predictable from earlier receiver slots if logged. The output alone cannot certify which operation occurred. The comparison varies legal starts and supplies no in-world switch holding the entire past fixed.

For an algebraic bypass set the signal contribution to zero at the writer, retaining the background. The written values would be $k-R$. Replacing the signal operand by the same trit on the same slot at the same time would restore the same write and downstream shifts. Neither intervention has a separately sourced selector. A blank or vacancy encoded by zero coincides with a valid input, and both slots update even then. There is no idle flag or independent certificate of detection. No losses or additional stochastic events occur in this rule.

**Recovery.** For $\lambda=0,1$ even pooled non-signal sites at tick 4 give only the direction $V-2\lambda U$ of the later pair. Indeed the remaining slots obey

$$
\begin{aligned}
p_2(4)&=J+z-m,&p_4(4)&=J+z-n,& p_3(4)&=2k-w,\\
c_2(4)&=c_4(4)=Q+k-w,&c_3(4)&=2J-l.
\end{aligned}
$$

As $c_1(4)-p_2(4)=J-U$, take $Q-\lambda c_3(4)+2\lambda(J-U)$. Conversely add $d$ to $U,J,m,n$ and $2\lambda d$ to $V,R,h$, fixing $z$. This preserves the law and all non-signal slots at tick 4, so uncertainty along that line is exact. The product control gives $U$ instead. The exterior determines $k,w$ from $p_3(4),c_2(4),Q$, hence $l=w$, then $J,U$. Adding the same constant to $V,R,h$ preserves that exterior.

At $\lambda=1$ one additional earlier trit $J$ delivered to that pooled reader suffices for both coordinates, via $J-U$, $2J-l$ and $Q$. One trit of conditional information is necessary by the line ambiguity. At tick 3 simultaneous pooling already gives $J,z$ in previous slots and $J+z-m,J+z-n$ in the currents at sites 2 and 4. It therefore reveals $m,n$, then $l,V$. The bare ring supplies neither pooling nor an extra retained channel. Allowing all sites including the signal restores the full mathematical state by invertibility. The limitation depends on recipient, time and available transfers.

The table lists exactly what each ideal reader can infer about $Y$ in units of trits. A dash means the pair remains uniformly unknown. A displayed linear combination leaves the pair uniform on the corresponding line.

| Source | Pooled holders at tick 4 | Entire holder log through tick 4 | All non-signal sites at tick 4 |
|---|---|---|---|
| $\lambda=0$ | $V$ | $V$ | $V$ |
| $\lambda=1$ | — | $V-U$ | $V-2U$ |
| Product control | — | $U$ | $U$ |

For the terminal holders, the independent $f,g$ mask both current slots in the history table. In particular the changed correlation allows two different one-trit readings, each concealing the requested value on its own. Combining those readings would require a joint physical history with retained extra resources.

## 5. Scope and decision

- **Derived conditionally.** This is classical deterministic transfer with an ordinary positive law, one later current copied after an earlier failure, and a precise obstruction to maintaining the first record. Cross-boundary alignment changes a delivered service even at fixed local and exterior laws. The model supplies no transition between the comparison laws. The [COPY-1 exclusion](https://github.com/amaybaum/incompleteness/blob/b56d24bc8297bca63890fc96e0e479a7d1b08310/verification/programmes/oi-qm/phenomena/copy1-1210-20261206/RESULT.md#L28-L46) needs global isotropy off the target. Here the whole fixed subspace is off the target but has a paired direction at both cuts. [Apparatus 1](https://github.com/amaybaum/incompleteness/blob/b56d24bc8297bca63890fc96e0e479a7d1b08310/verification/programmes/oi-qm/reconstruction/apparatus-1-20261107/DESIGN.md#L531-L548) assumes restricted stock. [Readiness cost](https://github.com/amaybaum/incompleteness/blob/b56d24bc8297bca63890fc96e0e479a7d1b08310/verification/programmes/oi-qm/reconstruction/readiness-budget-1794-20261206/RESULT.md#L27-L35) and [OI-ACCESS](https://github.com/amaybaum/incompleteness/blob/b56d24bc8297bca63890fc96e0e479a7d1b08310/verification/programmes/oi-qm/reconstruction/oi-access-914-20261207/RESULT.md#L66-L72) do not prescribe the correlations above. The new result identifies what can change at a fixed information cost. Energy and physical construction costs remain unknown.
- **Additional model premises.** The stock, uniform law, schedule and holder boundary are supplied. The example uses a finite ring and linear reversible dynamics. The transport estimate needs the local form-preserving pullback. The retention test needs only the recovery identity on the support and the stated conditional law. A finite observation cone with all incoming data would suffice where those hypotheses hold. Fundamental finiteness, reversibility and linearity remain retired. There is no empirical claim.
- **Restricted quantum-like behaviour unresolved.** This split-request failure admits ordinary masking. [MECH-1](https://github.com/amaybaum/incompleteness/blob/b56d24bc8297bca63890fc96e0e479a7d1b08310/verification/programmes/oi-qm/reconstruction/mechanism-1-20261107/DESIGN.md#L465-L520) studies odd-prime stabilizer instruments under specified resources and a supplied frame. These tests give no two-way stabilizer identification or exclusion of that fragment. [Generated preparations](https://github.com/amaybaum/incompleteness/blob/b56d24bc8297bca63890fc96e0e479a7d1b08310/verification/programmes/oi-qm/reconstruction/oi-access2-914-20261207/RESULT.md#L42-L56) and [#1974](https://github.com/amaybaum/incompleteness/blob/b56d24bc8297bca63890fc96e0e479a7d1b08310/verification/programmes/oi-qm/reconstruction/measurement-recoil-914/RESULT.md#L45-L73) also distinguish operational access from a complete quantum representation. The operational qubit, full Feynman composition and probability selection remain open.
- **Rounded comparison unresolved.** At the same cubic geometry and modular alphabet, the [additive and rounded rules](https://github.com/amaybaum/incompleteness/blob/b56d24bc8297bca63890fc96e0e479a7d1b08310/verification/programmes/oi-qm/reconstruction/univ-1-20261119/RESULT.md#L101-L123) are different updates. The [two-bit obstruction](https://github.com/amaybaum/incompleteness/blob/b56d24bc8297bca63890fc96e0e479a7d1b08310/verification/programmes/oi-qm/reconstruction/controlled-transfer-914-20261208/RESULT.md#L3-L17) requires an affine induced binary raw map. Modular addition at $2^{16}$ alone does not ensure this under arbitrary encoding. The cited rounded evidence lacks the matched controlled transfer. Neither a transition under one law nor a beyond-stabilizer advantage follows. M4 would require physically attainable inside and outside cases for an independently justified quantum regime under common laws. M5 would require separate evidence of separation from the full matched quantum class. Both remain open.

**First missing physical link.** The receiver acquires a useful distinction through imported correlations. To infer a general measurement restriction one needs an independently justified source for those correlations and a way to load the next independent input while accounting for earlier retained records. Requiring independence from the whole exterior is stronger than requiring independence from the chosen record. Test that distinction before invoking complementarity. Physical measurement sourcing remains **NOT PASSED**.

Analytical result only. No numerical trials or Lean/Lake commands. The rank step is routine. The substantive test concerns the two coupled contacts and what the resulting records can do.
