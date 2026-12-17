# Which part of a measurement has to survive?

**Goal link (§A.47).** For [#1973 M1 and M4](https://github.com/amaybaum/incompleteness/issues/1973), #914 and #1723, does copying a value and using it necessarily cost an embedded observer a later measurement? [Registered comparison](SCOPE.md) · [Authority](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7784653252)

**Author result · Conditional paper analysis · 16 December 2026.** A meter can serve either later request, chosen after recovery, even when it cannot regain a specified blank. There is a sharper cost when the answers must remain independently readable in several places. Two supplies with equal information deficit and identical individual site laws give different sharp bounds. Releasing just the first actuator after it has acted restores the stronger service. The original source and archive can both stay readable.

The proof below concerns affine data transfers with a conserved alternating form. Its witnesses are algebraic maps on the accounted coordinates. Their availability, supplies, dispatch and costs are hypotheses. No graph or physical implementation has qualified. The physical origin of complementarity remains open.

## 1. A cost that survives changing the code

Take a finite causal window of paired coordinates over $\mathbb F_q$. Include the incoming data, memory, helpers and residuals. The bracket $\beta$ on linear functionals has $\beta(Q_i,P_i)=1$, vanishes between sites and is alternating. A fixed data evolution to a cut is affine. Pullback by its linear part preserves this bracket. Include in each backward cone every coordinate that can influence the view, including boundary inputs. The additive rule $(p,c)\mapsto(c,Ac-p)$ with symmetric $A$ has the stipulated pairing property. The examples below also grant controlled contacts.

On a nonempty affine set of starts $N=n+K$, with $K$ a linear subspace, use the uniform law. Write $J=K^\circ$ for all linear functionals constant on $N$. For a union $C$ of initial cones, let $J(C)$ contain the members of $J$ supported there and put

$$
 m(C)=\max\{\dim L:L\le J(C),\ \beta(L,L)=0\}.
$$

Thus $m$ counts independent fixed quantities that commute. Locality enters via support, separately from the pairing. Global H-ISO requires **all** fixed forms in the ready stock to commute. Local H-ISO supplies at most one fixed line per site in a direct sum. Neither is assumed. A free pair for each source is initially uniform and independent of the others and of the stock.

**Decoder fact.** On the support, a target linear form $f$ is exactly recoverable from an affine view with linear part $W$ if and only if $f$ lies in the row space of $W$ plus $J$. Indeed, any decoder forces $f$ to vanish on $K\cap\ker W$ by comparing two starts. Taking annihilators gives the criterion and the constant offset gives a decoder. If it fails, translation along this kernel intersection gives equally many instances of every target value in each nonempty view fibre. Every rule using only that view then has success at most $1/q$, including randomized rules and counting abstentions as failures. Exact recoverability needs only the whole support. The probability bound uses uniformity.

**Simultaneous retention bound.** At one cut let each of $h$ free source labels have $n_i\ge1$ separately readable copies, counting any still readable original. All copies across all labels have mutually disjoint site sets. Allow arbitrary decoding of the entire local view. For independent linear labels the required stock obeys

$$
 m(C)\ \ge\ \sum_{i=1}^h(n_i-1).
$$

Here $C$ covers the used views. The same bound applies to any subcollection with its own cones, omitting labels absent there.

**Proof.** Replace each decoder by its affine representative on the same view, using the fact above. The output rows are nonzero and supported on disjoint sets, hence independent and mutually commuting. For each label subtract its first row from each other row. The differences are independent since each uses a distinct remaining row. Their pullbacks are fixed on $N$, commute, and remain independent because bracket preservation and output nondegeneracy make pullback injective. This proves the bound.

For two independent labels $z,x$, the $x$ decoders may additionally receive copies of the old answer $z$. Each representative then has a private row plus a multiple of one common representative of $z$. Each private row is nonzero because $x$ varies at fixed $z$. Independence and commutation still hold. A separate blank $u=0$ or offset $u=\lambda a+b$ relative to an archive row $a$ adds one commuting constraint when $u$ is a new independent coordinate commuting with the other rows. Use the joint cone including $a$. This last observation is ordinary pullback. The retention bound tests the **service**, even without a prescribed blank or decoder.

If views overlap more generally, test the rank of commuting equalities after including all shared rows. One readable value used twice need supply only one row. Exact causal control of an actuator forces an extra copy under this argument only when its response itself separately identifies the label at the same cut. The bound says nothing about a transient kick on an unknown load that cannot be decoded there.

### Keeping options differs from executing both

Choose one recovery policy before a fresh independent command selects $x_0$ or $x_1$ with $\beta(x_0,x_1)=1$. For each command use its own continuation. Exact recovery from an affine terminal view gives a representative $w_j=x_j+e_j$ on the input, $e_j\in J$, ignoring offsets. Membership in the decoder criterion must hold for both routes under the same recovery and actual dispatch. It certifies information. Delivering the acts also needs the selectors, decoders and contacts.

There is a useful test if one proposes **separate** routes already available at the common cut. Let $D\le J$ be the span of fixed commuting differences protecting the old copies there, pulled back to the input. Suppose the representatives commute with $D$ and with each other, for example because the routes lie on disjoint supports at that cut away from the copies. Then

$$
 e_0,e_1\in J\cap D^\perp,\qquad \beta(e_0,e_1)=-1 .
$$

Indeed the fresh pair commutes with $J$. Expand the two brackets. Consequently the stock in the joint past needs two independent sharp directions modulo $D$, and at least $\dim D+1$ commuting directions. The extra pair may be collective. Conversely such a pair gives commuting representatives orthogonal to $D$ algebraically, without guaranteeing routing or access. If $m=\dim D$, every sharp form commuting with $D$ already belongs to $D$ by maximality. Each protected service then requires direct access to its target modulo those fixed differences. Two alternative uses of a **shared** carrier can have noncommuting representatives. There is no joint-read requirement for a late choice. Disjoint access here concerns physical supports at a common cut. Distinct later endpoints alone do not imply disjoint supports there.

Apply these bounds per externally fixed command and independent program tape where the data map remains affine and reciprocal. All conclusions about simultaneous readings use a cut at which all the claimed views coexist. Exact prior service must hold on every supported case. Conditioning on an adaptive decision may introduce extra fixed rows. One must include the decision channel or prove the bound for the resulting partition. A conditional row cannot be charged to initial stock without that step.

## 2. Equal costs and different achievable services

Here is a sharpness witness in the algebraic class. Use any odd field size $q$. The six pairs are the original source $S=(z,\zeta)$, a fresh source $B=(x_0,x_1)$, meter $M=(m,p)$, archive $A=(a,d)$, first actuator $R=(r,s)$ and later actuator $Y=(y,t)$. Letters on the right denote initial values. In each arm take all $q^9$ starts equally weighted, with just

$$
 m+a=0,\qquad p+\sigma d=0,\qquad r=0,\qquad \sigma\in\{-1,+1\}.
$$

Both supplies have deficit $3\log q$ relative to uniform input. Each separate site has the same law in both arms. In particular each of $M,A$ is uniform on a full pair. The first two sharp forms have bracket $1+\sigma$. The third commutes with both. For the full window,

| Supply | Sharp rank | Maximum commuting dimension |
|---|---:|---:|
| Minus | 3 | 3 |
| Plus | 3 | 2 |

In the plus case the first two forms span a nondegenerate plane, in which an isotropic subspace has dimension at most one. The third adds one. No site has both its coordinates fixed.

**Preparation check.** Both stocks factor through the same local change of variables on $M,A$. Transform their positions by $T$ and momenta by $T/2$, where

$$
 T=\begin{pmatrix}-1&1\\1&1\end{pmatrix},\qquad TT^\top=2I.
$$

In precursor coordinates set the archive position to zero. Also fix the meter momentum to zero for minus or the archive momentum to zero for plus. Leave other slots uniform and independent except the actuator blank. Substitution gives precisely the two laws. This shows how local lines can become collective constraints. The preparation map, if used, costs one additional full paired contact before loading. Its precursor law and hardware must also be supplied. The minus precursor already supplies two commuting lines and the plus precursor already supplies a sharp pair. The map transports this difference. It provides no source for it.

**Available operations and charges.** Write $H_{ij}$ for the contact adding position $Q_i$ to $Q_j$ and subtracting $P_j$ from $P_i$. The linear maps on positions and momenta are inverse transposes, so the bracket is preserved. Pair exchange and $F(Q,P)=(P,-Q)$ preserve it too. Grant the following ordered contact opportunities. Each exchange can carry a full pair in each direction, each shear one scalar in each direction. Rotations are local. Reserve the same widths and idle time for either supply. The archive and actuators are physically distinct coordinates in this comparison. No extra data storage, earlier log, reset or waste sink is available. A delivered act here means that the designated actuator takes the commanded position. This leaves any work on an additional load outside the claim. A synchronized program and a reliable independent binary command to a selector after slot 9 are supplied. The selector can choose identity or rotation at 10 and has no writable data channel. Command formation, gating and isolation have no derived microscopic realization here.

| Slot | Fixed prefix or later operation | Effect |
|---|---|---|
| 1 | $H_{AM}$ | Meter position becomes zero |
| 2 | Reserved exchange of $M,Y$, idle in the live run | Matched disturbance control below |
| 3 | $H_{SM}$ | Meter acquires $z$ |
| 4 | Same reservation as slot 2 | Idle in the live run |
| 5 | Exchange $M,A$ | Archive takes $z$ |
| 6 | $H_{AR}$ | Archive sets first actuator to $z$ |
| 7 | $F_M$ | Meter returns to the requested orientation |
| 8, 9 | Reserved for recovery, idle initially | Choice still unavailable |
| 10 | Apply $F_B$ only on command 1 | Requested position becomes $x_j$ |
| 11 | Either exchange $B,M$ or apply $H_{BM}$ | Two policies compared below, selected before the command |
| 12 | Exchange $M,Y$ | Physical delivery to the later actuator |

At the recovery cut after slot 9 with idle recovery, the coordinates are

$$
 S=(z,\zeta-p),\quad A=(z,p-s),\quad R=(z,s),\quad
 M=(d-p,-a),\quad B=(x_0,x_1),\quad Y=(y,t).
$$

The archive carries the answer at every cut from 5 through 12. Disabling slot 6 leaves $R$ at zero, correct only for $z=0$. Changing the archive position by $\delta$ just before 6 changes the actuator by $\delta$ at fixed other inputs. Similarly a change of the meter position just before 12 changes the later act, whereas omitting 12 in the live run leaves $y$. These are interventions on the stated maps. No silent earlier copy at the receiving end is used.

**Sharp service comparison.** The exchange at 11 delivers $x_j$ at 12 in both arms, preserving all three old answers. It displaces the fresh source pair into $Y$ via the meter. It also moves the unrequested conjugate there. Access to both slots would reveal both. The fresh source now holds the old meter pair and the meter holds the old actuator pair.

For the stronger task keep the selected $x_j$ independently readable on $B$ as well. With the shear at 11 the delivered position is $x_j+u$ with $u=d-p$, and $B$ keeps $x_j$. The old copies survive. Minus gives $u=0$. Plus gives $u=-2p$, uniform and independent of $x_j$. The act matches the request on exactly $1/q$ of the plus starts for either choice, including coincidences.

**Optimality.** Require three disjoint exact old readings, the fresh source reading and a distinct later output. A perfect later output would need $m\ge (3-1)+(2-1)=3$. Even the whole plus stock has only two. For any fixed reciprocal affine data policy keeping all three old readings and the requested source reading exact, the later view must therefore leave the requested value undetermined. The decoder fact bounds success by $1/q$ even with the old answer supplied. Apply it to the joint affine view of that port and $z$. Higher-order functions of $z$ add no new information. This holds separately for either choice, hence also for independent program mixtures. The shear attains the bound. Early notice cannot help the stronger task under these conditions. There is **no separation between working solos and a common recovery** here.

The same count rules out an exact meter blank or archive offset alongside the three copies on plus. On minus an optional shear adding $\lambda Q_A$ to $Q_M$ with the reciprocal momentum change at 8 gives the shared offset $\lambda z$. Its inverse at 9 undoes it. The offset still occupies an independent constraint.

## 3. Which changes remove the obstruction?

**Return the first actuator.** Grant $H_{AR}^{-1}$ at 8 and exchange $R,M$ at 9. Then $A=(z,p)$ and $M=(0,s)$. The first actuator really responded at 6, but now holds $(d-p,-a)$. The archive and original still read $z$. The shear policy serves either fresh choice perfectly and keeps the selected value on $B$, even on plus. The first actuator's independent copy was surrendered. Merely erasing a display with no return contact would supply no blank to the meter.

**Expose residual information.** In the failed plus copy with idle recovery, an analyst can correct the later position exactly by adding $2(P_A+P_R)$. This uses $P_A+P_R=p$. These side channels pair nontrivially with the old position rows. Joint access to the enlarged view changes the disjoint-reader task. Any reciprocal affine correction that left all three old readings and both fresh readings separately available would violate the bound. For example, the reciprocal shear adding $2(P_A+P_R)$ to $Q_Y$ also adds $2P_Y=-2a$ to both old positions. Neither old receiver can resolve that shift on its own. Knowing the formula gives no disturbance-free contact.

In the idle recovery state $P_M=-a$ is uniform even given all the other pairs and $Q_M$, since the initial $a$ was free and appears nowhere else. This covers every affordable side transcript made from those data, including the old answers. A retained earlier read of the original $a$ or later access to the transferred momentum defeats that ignorance. In the actuator-return control $P_M=s$ has the same independence at recovery with the scheduled records. Side information from earlier cuts must be carried explicitly.

At idle recovery, projecting away $S$ leaves just $Q_A-Q_R=0$ and, for plus, $Q_M+2(P_A+P_R)=0$ or, for minus, $Q_M=0$. These are the only constraints by the displayed coordinates and free variables. They commute in either case. Restoring $S$ restores the constraint $Q_A-Q_S=0$, paired nontrivially with the plus meter relation. The rank of the bracket on the full sharp space never changed. Whether the earlier holder remains part of the usable apparatus matters.

**Supply the answer.** Change the first stock equation to $m+a=z$ and idle the source contact at 3. The deficit and contact reservation are unchanged. The preparation now pays for a correlation with the source, violating its original independence. After 3 the full state law agrees with the live run when averaging over original source momentum, since $\zeta$ and $\zeta-p$ have the same uniform law given the rest. All subsequent effects agree absent an earlier witness. This establishes a statistical control only. Producing the early correlation requires an upstream channel.

**Disturb without copying.** Use both reserved exchanges at 2 and 4 around the source contact. The original source receives $-t$ instead of $-p$, the same kick law at fixed original source. The held meter position returns to zero. The displaced value $y+z$ in $Y$ is masked by independent uniform $y$. Even the joint apparatus outside $S$ at 4 contains no information about $z$. A retained copy of $y$ would change this conclusion. The match concerns the source disturbance law. Correlations with the environment change.

**Attempts and vacancy.** Each live calculation uses all $q^9$ supplied starts per command with the booked contacts. A missing command or missed act is a failure. No loss rate is derived. If vacancy presents the same input as zero, the armed device cannot distinguish them. A valid response for zero then gives a false response on that vacancy. A presence symbol or timing flag changes the interface and must enter the resource account. The exact claims cover occupied inputs only. They supply no vacancy-qualified detector.

## 4. What could select the stock?

**Restricting the supply preserves pointwise successes.** Keep the policy, settings, contacts and deadlines fixed. Restrict the environment support while keeping all free source values and commands. Every universally correct act, retained decoder and per-run contact limit on the larger support remains valid on the subset. This applies even without affine dynamics. In particular, fix all apparatus coordinates initially to zero. Both copying acts work, with a fully sharp ready apparatus. The deficit has risen from $3\log q$ to $8\log q$. This mathematical refinement may be unaffordable. A distributional test, a required inability to learn, or a requirement to exhibit two distinct starts need not survive it.

Thus an implication from exact positive service alone to isotropic supply fails for a class admitting such refinements. The missing physical condition must constrain production or access, the budget, or some test beyond those successes. The pairing bound is independent of a heat model. No source of thermal work, repeated replenishment or erasure of the global data has been derived.

**Scope.** The sharp bound is a conditional paper result for finite observed windows. Affine transfer is used to obtain linear representatives and uniform fibres. Reciprocal pullback protects the independent commuting differences. Nonlinear feedback, dissipative resets, added channels or conditioning may invalidate these steps. No finite universe, fundamental reversibility or universal microscopic linearity is needed as a premise. Odd characteristic separates the two example stocks. The [modular record theorem][ring] has its own perfect-form and isotropic-register hypotheses. Transferring the field argument to $\mathbb Z/2^{16}\mathbb Z$ remains open.

The contacts, uniforms, access and paid selector are additional inputs. A native producer and supported class of interventions remain unresolved. The five separate exact readings on plus are incompatible with the specified affine class. The distinction between the two supplies identifies a stock requirement only where that extra retention is physically demanded. The mechanism is classical. It establishes neither stabilizer equivalence nor an operational departure from quantum mechanics. No law of phase, Feynman composition or Born selection follows. Physical measurement sourcing remains **NOT PASSED**. P-C remains unresolved.

### Relation to existing evidence

- [COPY-1][copy] gives one-time pairing and decoder arguments. [DIST-1][dist] and [two retained reads][two] require care about actual affine transcripts. The new test counts several independently usable readings at one deadline. [Readiness budget][rb] gives costs for duplicates and a destructive exception. Here equal deficits separate by the bracket on the fixed forms.
- [Theorem G][g] concerns decoder gains under commuting sharp data, target orthogonality, reciprocal leaves, commuting records and the branch clause. The plus stock fails the sharp-data hypothesis. Two different requests are separate continuations. No gain theorem on one transcript is applied across them.
- [#1967][old] requires one policy. [#1969][cal] distinguishes function from exact calibration. [#1971][late] motivates the vacancy and notice controls. [#1974][use] separates physical service and a common quantum representation. Each physical input and bound stays within its original scope.

[ring]: https://github.com/amaybaum/incompleteness/blob/b56d24bc8297bca63890fc96e0e479a7d1b08310/verification/programmes/oi-qm/reconstruction/oi-access-914-20261207/RESULT.md#L13-L17
[copy]: https://github.com/amaybaum/incompleteness/blob/b56d24bc8297bca63890fc96e0e479a7d1b08310/verification/programmes/oi-qm/phenomena/copy1-1210-20261206/RESULT.md#L30-L48
[dist]: https://github.com/amaybaum/incompleteness/blob/b56d24bc8297bca63890fc96e0e479a7d1b08310/verification/programmes/oi-qm/phenomena/dist1-1210-20261206/RESULT.md#L99-L126
[two]: https://github.com/amaybaum/incompleteness/blob/b56d24bc8297bca63890fc96e0e479a7d1b08310/verification/programmes/oi-qm/phenomena/two-retained-reads-1210-20261208/RESULT.md#L7-L11
[rb]: https://github.com/amaybaum/incompleteness/blob/b56d24bc8297bca63890fc96e0e479a7d1b08310/verification/programmes/oi-qm/reconstruction/readiness-budget-1794-20261206/RESULT.md#L127-L151
[g]: https://github.com/amaybaum/incompleteness/blob/b56d24bc8297bca63890fc96e0e479a7d1b08310/verification/programmes/oi-qm/reconstruction/lean-consolidation-914-20261211/lean/TheoremG.lean#L10-L26
[old]: https://github.com/amaybaum/incompleteness/blob/b56d24bc8297bca63890fc96e0e479a7d1b08310/verification/programmes/oi-qm/reconstruction/record-use-914/RESULT.md#L7-L22
[cal]: https://github.com/amaybaum/incompleteness/blob/b56d24bc8297bca63890fc96e0e479a7d1b08310/verification/programmes/oi-qm/reconstruction/measurement-return-paths-914/RESULT.md#L1-L16
[late]: https://github.com/amaybaum/incompleteness/blob/b56d24bc8297bca63890fc96e0e479a7d1b08310/verification/programmes/oi-qm/reconstruction/measurement-late-choice-914/RESULT.md#L7-L16
[use]: https://github.com/amaybaum/incompleteness/blob/b56d24bc8297bca63890fc96e0e479a7d1b08310/verification/programmes/oi-qm/reconstruction/measurement-recoil-914/RESULT.md#L9-L19
