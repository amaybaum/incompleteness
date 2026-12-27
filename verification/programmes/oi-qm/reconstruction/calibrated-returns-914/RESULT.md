# A meter impulse predicts the later read by ordinary reciprocity

**Goal link (§A.47).** For [#914](https://github.com/amaybaum/incompleteness/issues/914), [#1723](https://github.com/amaybaum/incompleteness/issues/1723) and [#1973](https://github.com/amaybaum/incompleteness/issues/1973), does a physical copy and a successful recovery force a particular interference response? What remains to explain about Feynman histories? [Registered comparison](SCOPE.md) · [Authorization](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7784653252)

**Conditional analytical result.** A unit impulse between the write and return shifts the final conjugate read by exactly one. This follows even if we drop the carrier position check after recovery. Ordinary positive transport predicts the same change, including its disappearance when we move the pulses together. A separate surviving path record changes the comparison. We can lose the sharp response even when the accessible archive alone reveals nothing about the path.

## 1. What the calibration fixes

Work over $\mathbb F_5$ with carrier $(c,k)$, meter $(x,p)$ and any finite number of auxiliary canonical pairs. For affine observables use the bracket of their linear parts

$$
[f,g]=\sum_{(q,s)}(f_q g_s-f_s g_q),
$$

where subscripts denote coefficients. Thus $[x,p]=[c,k]=1$. Affine symplectic operations preserve this bracket under pullback. Write $fT=f\circ T$.

The meter starts at $x=0$ with uniform $p$. Each auxiliary is independently uniform on a fixed affine line in its plane. All this stock is supplied before loading. Carrier calibration uses each line $c=i$ with uniform $k$, and each line $k=j$ with uniform $c$, independently of the stock. The same fixed affine symplectic writer $W$ and return $R$ act on the joint space. Readers are exact terminal slot reads.

* On the position preparations check $cW=xW=i$ on a terminal branch.
* On separate starts with no intervening read, check $cRW=i$ on the position lines and $kRW=j$ on the conjugate lines.
* Separately calibrate an isolated meter translation $D_b$ adding $b$ to $p$. Choose $b\in\{0,1\}$ independently after writing. Use zero for direct recovery calibration. Withhold the translated return.

For the test use $k=0$ and uniform $c$. In chronological order apply $W,D_b,R,D_{-b}$, then read $K$, the final carrier $k$. There is no other route from the setting to the read. The translation itself is an input. On the $x=0$ stock a shift of uniform $p$ cannot be certified from its marginal. A separate sharp-momentum calibration would cost a differently prepared line and a momentum reader. It would still need evidence of transfer to the loaded apparatus.

**Criterion.** Let $e_p$ denote a unit input translation in meter momentum and $L_R$ the linear part of $R$. The only possible response coefficient is

$$
\lambda=k(L_R e_p)=[x,kR].
$$

Indeed the final meter translation leaves carrier coordinates untouched, so $K=kRW+b\lambda=k+b\lambda$ on the prepared support. Thus the withheld law is identifiable precisely when the admitted maps agree on $\lambda$. Agreement with the sharp reference requires $\lambda=1$.

**Proof that the calibrations force it.** Let $S$ be the full carrier plane times the prepared lines. The two families of calibration starts each cover $S$. Every point has positive mass in its corresponding test. Consequently $a=xW-c$ and $d=kRW-k$ vanish on $S$. Their linear parts annihilate all differences of prepared points. They have no carrier component. On each remaining pair both annihilate the same one-dimensional direction. The two covectors on that pair are proportional or one is zero. Hence $[a,d]=0$. Pull back through the writer to obtain

$$
\lambda=[xW,kRW]=[c+a,k+d]=1 .
$$

This is the ordinary symplectic shortcut. It uses only the meter write, undisturbed conjugate recovery, the stated support, and reciprocity on that pair of rows. It uses neither carrier position check nor a reciprocal or inverse return, provided the return is affine. For a general affine writer the exact correction is

$$
\lambda-1=[a,d]+\big([x,kR]-[xW,kRW]\big)
$$

whenever both residuals have zero carrier coefficients. The two terms separate the support contribution and the reciprocity defect. Their sum is the relevant test. A full product law is stronger than the needed vanishing bracket. Uniform weights are unnecessary for this sharp prediction given calibration on the support.

**Controls.** Removing only $cRW=i$ therefore leaves uniqueness intact. Moving both translations together before $R$ gives $K=k$ since they cancel. Keep the same three pulse and return slots and the same delivery deadline. If an unisolated copy of the request supplies a final extra shift $-b$ to the carrier, the original order also gives $K=k$ despite all zero-setting checks and the isolated bench test of the meter. This changes the allowed routes. A local pulse calibration alone cannot certify isolation under load.

## 2. A legible mark and a retained copy

The intermediate mark on $x$ can be read on the calibration branch. In the return experiment the meter is still available for interaction. No terminal record is being reused.

At a single final cut **a retained exact copy of the original $c$ and exact conjugate recovery cannot coexist on disjoint slots** in this reciprocal class. Indeed two commuting final rows pulled back to the initial space must commute. If they return $c$ and $k+b$ on $S$, their bracket is one by the same annihilator argument, a contradiction. This applies to any number of helpers with the same readiness, including linear recodings on separate registers. Both services must use the same process on the calibration families. It is possible to output a constant $b$ if tested only at $k=0$. That would not demonstrate recovery of an unknown input.

### One common realization and its cost

An ordinary positive law on the prepared points suffices. For example use

$$
W(c,k,x,p)=(c,k-p,x+c,p),\qquad
R(c,k,x,p)=(c,k+p,x-c,p).
$$

These opposite shears preserve $dc\wedge dk+dx\wedge dp$ by cancellation of the two mixed terms. This particular return inverts the writer. The class proof did not specify that implementation.

Reserve an archive $(z,r)$ and helper $(u,v)$ with $z=v=0$ and independent uniform $r,u$. Between the write and the first pulse allow two contact slots or their bypass. To copy the meter use $z\gets z+x,\ p\gets p-r$. Then add either $v$ or $u$ to $z$.

* **Retained.** Add $v$ and shift $u\gets u+r$. The archive keeps the path label $z=c$.
* **Masked.** Add $u$ and shift $v\gets v-r$. The terminal archive gives $z=c+u$, concealing the label by itself. This is matched loading at the meter. The mask survives elsewhere.

The assignments in each contact are simultaneous. Each preserves the alternating form by the same cancellation. The helper orientation is an explicit control. Both branches use one fresh archive, one fresh helper, two contacts and the same read deadline. $R$ leaves these extra pairs alone. Register $z$ only after both contacts. The archive position is then available for repeated reading.

Write $s=b$ in the original order and $s=0$ with adjacent pulses. The complete nominal reports for this example follow by substitution. The final column gives **alternative** helper reads using the initial letters on the right.

| Contacts | Archive position | Final $K$ | Helper position or momentum |
|---|---|---|---|
| Bypass | $0$ | $k+s$ | $u$ or $0$ |
| Retained | $c$ | $k+s-r$ | $u+r$ or $0$ |
| Masked | $c+u$ | $k+s-r$ | $u$ or $-r$ |

For the register layout above the meter ends at position zero with momentum $p$ on bypass and $p-r$ otherwise. The carrier position before final reading is $c$. These formulas with the input law give joint probabilities without conditioning away any start. In particular for $k=0$, both loaded branches have independent uniform $z,K$, mass $1/25$ per pair. The common loss of sharpness cannot by itself diagnose acquisition of a path label.

In the masked case an extra position read recovers $c$ by subtraction. A momentum read instead supplies $-r$, revealing $K=k+s+v_{\rm final}$ within its groups. For the test input those groups expose the order effect. Summing over them gives the original uniform report. This changes no earlier event. Each refinement needs a reader and a five-valued transmission or local processing slot. Combining the two refinements would require another permitted operation. Knowing $b$ and the prepared $k$ lets an analyst infer $r$ from $K$ in a loaded run. That inference supplies no independent impulse report. Reading the archive’s own conjugate instead of its position changes the retained service.

### Subsequent use and delivery boundary

A conditional implementation can write $K$ to a report position $y$ and route a reply to the same address on a five-position register $d$. Pay for two more pairs $(y,t),(d,w)$ with $y=d=0$ and independent uniform conjugates. After both pulses and the return apply

$$
(y,c)\gets(y+k,c+t),\qquad (d,t)\gets(d+y,t-w)
$$

in successive slots, using the current $k=K$. Each is a reciprocal shear. Now $d=y=K$, with $y$ retained. Blocking the first shear leaves the reply at zero. Shifting the stored $y$ by one before dispatch changes the destination by one even on runs that would reply at zero. This witnesses use of the stored operand. The first shear disturbs the carrier position, so the earlier $c$ cannot also be credited as a surviving read there.

This is an address in one register. Delivery to five spatially separated recipients requires a physical switch and routes. The schedule charges one write, two tap slots, three pulse and return slots, then report and dispatch. It assumes isolated settings, controls, constant timing, terminal readers and uninterrupted contact. The setting has no direct input to the address register. All nominal occupied trials yield one answer. Loss, idle inputs, false writes, late or multiple replies would be separate outcomes. The five values include zero and contain no vacancy flag. An armed blank cannot be certified silent by this model. No failure law or cost-free blank symbol is assumed.

## 3. Where Feynman composition enters

Use the external five-level reference with $\omega=e^{2\pi i/5}$, coherent input $5^{-1/2}\sum_c |c\rangle$, meter $|0\rangle$, position addition into the meter and its inverse on return. The impulse multiplies $|x\rangle$ by $\omega^{bx}$. For a Fourier read with $\langle K|c\rangle=5^{-1/2}\omega^{-Kc}$ the unregistered law is

$$
P(K\mid s)=\left|5^{-1}\sum_c\omega^{(s-K)c}\right|^2 .
$$

The geometric sum gives unit mass at $K=s$, precisely the ordinary recoil prediction. By contrast an equal mixture of separately prepared sharp paths gives uniform $K$ because each position has flat Fourier probabilities. Its positive counterpart has independent uniform $c,k$ and also gives a uniform read. This preparation changes the initial conjugate law. Both use the same read apparatus but preparing the mixture requires a path source and a supplied uniform choice. Equal preparation cost is unproved. Disagreement with this mixture does not exclude positive histories.

For the same archive and helper controls the states just before the terminal reads, omitting the reset meter, are

$$
5^{-1/2}\sum_c\omega^{sc}|c,c\rangle|v=0\rangle
\quad\text{and}\quad
5^{-1}\sum_{c,u}\omega^{sc}|c,c+u,u\rangle
$$

for retained and masked respectively. Here register addition is controlled in the specified position or momentum basis. The first helper control adds momentum eigenvalue zero. In the second, fixing $z$ imposes $u=z-c$. Reading $u$ distinguishes the terms, giving a flat Fourier read. Reading momentum $V$ contributes $\omega^{-V(z-c)}$ instead. The sum over $c$ then selects $K=s+V$ with mass $1/25$ per $(z,V)$. The retained branch has uniform $(z,K)$ with the helper independent. Starting from a single sharp path makes $K$ uniform even at fixed helper read because there is only one $c$ term. The displayed positive transport thus also matches these resolved records and their fixed downstream use.

Cut the reference before and after the impulse. At each cut insert the identity over **complete** intermediate labels, including the meter, archive, helper and any controller, observer or environment. The impulse is diagonal, so multiplication along a fixed sequence contributes $\omega^{bc}$ when $x=c$. Its opposite contributes one at reset $x=0$, or cancels the first factor if adjacent. Common final labels permit summing the contributions before squaring. Orthogonal unobserved final labels require summing their probabilities. This explains the formulas for ideal spectator controls with no further path trace. An extra physical recording interaction changes those labels and can change the prediction. Merely inserting further complete identities preserves the product by matrix multiplication. Ordinary transport is equally stable under such bookkeeping cuts by composing maps on the complete state and adding positive start weights.

**First missing ingredient.** No part of the calibrated transfer requires assigning interfering complex contributions to alternative histories. The reference supplies that assignment and the composition rule. The experiment does not select a relative action phase, subdivision measure, normalization or a Born sampling law. A new physical argument would have to justify those choices across accessible continuations, including dynamically produced memory. The comparison cannot distinguish the two descriptions on this menu.

## Evidence and limits

The argument is analytical. The standard bracket identity needed no new formalization or numerical search. At [the source snapshot](https://github.com/amaybaum/incompleteness/commit/b56d24bc8297bca63890fc96e0e479a7d1b08310), [COPY-1](../../phenomena/copy1-1210-20261206/lean/Copy1.lean#L514-L546) supplies an abstract broadcast shear. [MECH-1](../mechanism-1-20261107/DESIGN.md#L465-L499) already gives conditional odd-prime instrument composition in a chosen frame and [its classical rival](../mechanism-1-20261107/DESIGN.md#L749-L769). [CoherentExtension](../../../../lean-mathlib/OIBridge/CoherentExtension.lean#L817-L827) concerns diagonal preparations of classical actions. [#1974](../measurement-recoil-914/HISTORIES.md#L163-L190) identifies the importance of additional reads and supplied phases. None is used as a physical source for this apparatus.

The restriction is **derived conditionally** from the calibrated rows and bracket. Product readiness, affine contacts, implementation of the return and the record interface are **additional model inputs**. No finite total universe is used. Reciprocity is used at the displayed pullback. General microscopic reversibility is unnecessary. The prediction uses a constant affine response to a translated input. Outside this class that step is **unresolved**. Physical selection of the stock, common loaded schedule and access boundaries remains open. No conclusion extends to the native modular ring, a complete operational qubit, structural properness or an observable departure from quantum mechanics. Physical measurement sourcing remains **NOT PASSED**. P-C remains unresolved.
