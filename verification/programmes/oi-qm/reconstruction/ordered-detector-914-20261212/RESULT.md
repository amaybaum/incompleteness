# Ordered detector response | What the independent controls already predict

**#914 · Paper result for Revision 1.** A classical carrier with the specified noisy read and return can match **every ideal recorded arm** whenever it passes the common calibration. This holds through order $g^2$ for the supplied interface. In particular, the signed excitation and relaxation test has no independent contrast left after the scalar-response calibration. Some quantum calibrations are impossible for this rival. That discrepancy is already observable in the controls.

[Owner scope](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7648361232) · [Protocol and authority](PREREGISTRATION.md) · [Admission and sources](ADMISSION.md) · [Original plan review](https://github.com/amaybaum/incompleteness/blob/441787e999ca11ac78262dbad310e8d6fd93a66a/verification/programmes/oi-qm/reconstruction/ordered-response-914-20261212/detector/PLAN-REVIEW.md#L1)

## 1. An admitted countermodel

Use the strictly positive example in [admission](ADMISSION.md). For either description the first-only and second-only changes of the $Z$ mean at $+Z$ both have quadratic coefficient $-2$. The transverse $X$ mean has coefficient $rs$, and the independent meter has coefficient $as$. The same preparations and gains then give

$$
 [g^2]p_{\downarrow,s}=2+s/2,\qquad
 [g^2]p_{\uparrow,s}=2-s/2,\qquad [g^2]D=1.
$$

Here $[g^2]$ denotes a Taylor coefficient, never a probability at unit strength. The response is nonzero. Both sides employ the **same supplied quantum detector**. On the rival side a classical bit can bias its second rotation because the first instrument both reads and disturbs the detector. The bit and the drive values are internal in this benchmark. The return uses only that bit and the second kick, with the sign chosen after the first contact.

## 2. Common reduction

Let $s=\pm1$ be the fresh sign revealed only after contact one. The field propagator is $e^{-isgY\otimes B_2}e^{-igX\otimes B_1}$. Use $XY=iZ$, with $X,Y,Z$ the Pauli axes in the frozen interaction picture. In a fixed initially independent field state with zero first moments set

$$
 A=\langle B_1^2\rangle,\quad B=\langle B_2^2\rangle,\quad
 C+iJ=\langle B_1B_2\rangle .
$$

For the rival, write $x=m/2$, $U=\mathbb E u^2$, $V=\mathbb E v^2$, $W=\mathbb E uv$. Use a single centered joint law in all arms. The same four operational parameters for that model will be

$$
 A=U+x^2,\qquad B=V+b^2,\qquad C=W,\qquad J=-xb. \tag{1}
$$

All expansions are at fixed times and fixed preparation, through the coefficient of $g^2$. Bounded field operators suffice throughout. For unbounded ones, require self-adjoint generators and validity of the second-order expansion on a purification, for example domain membership for the squares and the ordered product $B_2 B_1$ on the initial vector. Expand the first kick on that vector, then the second on its successive coefficients to the required lower orders. Unitarity controls the remainder. In this case interpret $\langle B_1B_2\rangle$ as the inner product of the two first-order field vectors. Use the corresponding form commutator for the scalar response. For real kicks finite second moments suffice by dominated convergence, since the second derivatives of each averaged map near zero are bounded termwise by a constant times $1+u^2+v^2$. Keep $|gm|<1$ in this neighborhood. Remainders are $o(g^2)$ pointwise in the supplied laws.

Let $\mathcal D_P(\rho)=P\rho P-\rho$ for a Pauli axis $P$. Both reduced detector maps have the form $\rho+g^2 L_s(\rho)+o(g^2)$, where

$$
 L_s(\rho)=A\mathcal D_X(\rho)+B\mathcal D_Y(\rho)
 -s C [Y,[X,\rho]]+isJ[Y,\{X,\rho\}]. \tag{2}
$$

**Field.** Trace the product of the two unitary expansions over the field. Centering removes first-order terms. Each repeated contact contributes its second moment times the indicated dissipator. The ordered mixed term is

$$
 -s\big((C-iJ)[Y,X\rho]-(C+iJ)[Y,\rho X]\big),
$$

since the two possible field orders are complex conjugates. This gives (2).

**Classical carrier.** For a fixed draw and bit $y=\pm1$ the first operation has Kraus matrix

$$
 2^{-1/2}\left(I+y g x X-\tfrac12 g^2x^2 I+O(g^3)\right)e^{-iguX}.
$$

Write $\rho_y$ for its unnormalized output. The sum over $y$ has linear term $-igu[X,\rho]$ and quadratic term $g^2(u^2+x^2)\mathcal D_X(\rho)$. The signed sum $\sum_y y\rho_y$ starts with $gx\{X,\rho\}$. Expand the second rotation on these branches. Its linear action on the first-order terms contributes

$$
 -suv[Y,[X,\rho]]-isbx[Y,\{X,\rho\}]
$$

to the quadratic coefficient. Its own second-order term has weight $v^2+b^2$ after summing the zeroth-order branches. Averaging gives (1) and (2). This uses conditional branch weights throughout. There is no independence assumption about the bit after acquisition.

The disturbance and causal terms have the structure of the established feedback generator in [Chia and Wiseman, Eq. 42](https://arxiv.org/abs/1102.3098). Here the coefficients come from the specified binary instrument and two contacts. The independently drawn pair may be correlated, contributing $W$. No continuous-time limit or feedback theorem for commuting subsystems is assumed.

## 3. Read the controls first

Write the input as $\rho=(I+r_xX+r_yY+zZ)/2$. For this qubit $[Y,[X,\rho]]=-2r_yX$ and $i[Y,\{X,\rho\}]=2Z$. Thus the two-contact changes of the $X$ and $Z$ means have coefficients

$$
 [g^2]\delta X=-2B r_x+4s C r_y,\qquad
 [g^2]\delta Z=-2(A+B)z+4sJ. \tag{3}
$$

The controls all have zero linear term in the centered ideal model, apart from the separately commanded meter gain check. They determine the following means in each sign arm.

| Control | Ideal mean through order two |
|---|---|
| Off | The prepared baseline, with the same switch labels and timing |
| First alone at $+Z$ | $1-2Ag^2$ |
| Second alone at $+Z$ | $1-2Bg^2$ |
| Both, prepare $rY$, read $X$ | $4rsCg^2$ |
| Scalar first drive $a$, fresh meter at $+Z$, read $X$ | $-4asJg^2$ |

The first single-contact response includes the square-root instrument. For the second alone the fair independent substitute bit contributes $b^2$ even though no information was acquired. Neither control isolates bare force noise.

For the last row the field drive $e^{-iag B_1}$ changes the second force mean to $-2agJ+o(g)$. Equivalently the conjugated meter expansion contains $ia\langle[B_1,B_2]\rangle=-2aJ$. The rival uses $\mathbb E[y\mid a]=agm$, so $\mathbb E[v+by\mid a]=agmb$. A positive rotation $e^{-i\theta Y}$ sends $+Z$ to $X$ mean $\sin(2\theta)$. The same signed, independently calibrated gain thus gives $2asmbg^2=-4asJg^2$. For unbounded fields the row follows directly from the two-kick expansion without requiring evaluation of an unbounded force on the displaced vector.

With $+Z$ excited, define $D=\tfrac12\sum_{s=\pm1}s(p_{\downarrow,s}-p_{\uparrow,s})$ from the two energy preparations. Define the independently measured return $R=\tfrac14\sum_{a,s}as\,\mathbb E[X\mid a,s]$ in its meter arms. Equations (2) and (3) for initial $z=+1$ and $z=-1$ give

$$
 [g^2]p_{\downarrow,s}=A+B-2sJ,\qquad
 [g^2]p_{\uparrow,s}=A+B+2sJ,
$$
$$
 \boxed{[g^2]D=-4J=[g^2]R.} \tag{4}
$$

In particular, the excitation and relaxation data test the transfer of the controls to the restored detector. Giving the latter an arm-dependent gain would destroy the inference. No flip data were used to set $R$.

## 4. Exactly which calibrations can be matched?

The following describes all the ideal quadratic coefficients at fixed $A,B\ge0$. The calibration on the test apparatus must be specified before applying it.

| Model | Necessary and sufficient condition |
|---|---|
| Two centered Hermitian kicks in the supplied benchmark class | $C^2+J^2\le AB$ |
| Correlated classical kicks and the specified square-root read and return | $\lvert C\rvert+\lvert J\rvert\le\sqrt{AB}$ |

**Benchmark.** The two first-order field vectors have Gram matrix with diagonal $A,B$ and off-diagonal $C+iJ$, giving the first bound. Conversely, take any two vectors $w_1,w_2$ with those inner products in a plane perpendicular to $|0\rangle$. The bounded Hermitian operators $|w_j\rangle\langle0|+|0\rangle\langle w_j|$ realize all four moments. This is abstract attainability. No relativistic field or native preparation has been derived.

**Rival.** For a given calibration, every allowed division of noise and return must satisfy

$$
 xb=-J,\quad x^2\le A,\quad b^2\le B,\quad
 C^2\le(A-x^2)(B-b^2). \tag{5}
$$

These are also sufficient. Set $U=A-x^2,V=B-b^2,W=C$ and draw any centered real pair with this covariance. For $U>0$ an explicit draw from two independent fair signs is
$$
 u=\sqrt U\,\epsilon,\qquad
 v=(C/\sqrt U)\epsilon+\sqrt{V-C^2/U}\,\eta .
$$
For $U=0$ use $u=0,v=\sqrt V\,\eta$ since then $C=0$. Use $m=2x$ throughout, the same scalar replacement and the prescribed independent fair dummy bit for the second-only control. No arm-dependent law or response is needed.

To eliminate the two unknown gains, observe
$$
 (\sqrt{AB}-|xb|)^2-(A-x^2)(B-b^2)
 =(\sqrt A\,|b|-\sqrt B\,|x|)^2.
$$
As $|xb|\le\sqrt{AB}$, (5) implies the second bound in the table. Conversely, for $AB>0$ put $t=|J|/\sqrt{AB}$ and take
$$
 x=\sqrt{At},\qquad b=-\operatorname{sgn}(J)\sqrt{Bt}.
$$
The residual variance product is $AB(1-t)^2\ge C^2$. For $AB=0$ both cross coefficients vanish and $x=b=0$ works. Zero-return boundaries are included for completeness, outside the nondegenerate admission witness.

With only $A,B,C$ specified and $|C|\le\sqrt{AB}$, the attainable interval of $[g^2]D$ has endpoints $\pm4(\sqrt{AB}-|C|)$ for the rival and $\pm4\sqrt{AB-C^2}$ for the benchmark. Both signs and all intermediate values follow from the constructions. **With the independent return included**, the rival's range is the singleton $\{[g^2]R\}$ when (5) is feasible and is empty otherwise.

For example, $A=B=1,C=J=3/5$ is inside the benchmark disk and outside the rival's diamond. It fails the common-control requirement before testing flips. It cannot be reported as a separation in the admitted experiment. The diamond reflects the specific allocation of resources in (1), including independence of measurement noise from the classical drive at fixed detector state. These coordinates concern two-contact noise and response. They do not characterize the state or measurement geometry of OI.

## 5. Full specified records, resources and limitations

**What matches.** First fix the supplied ideal record interface of [Revision 1](https://github.com/amaybaum/incompleteness/blob/441787e999ca11ac78262dbad310e8d6fd93a66a/verification/programmes/oi-qm/reconstruction/ordered-response-914-20261212/detector/PLAN-r1.md#L1). Its common herald always fires. The preparation flag, switch command, timing and sign have the prescribed common law, chosen independently of the input stock with the second sign revealed only after contact one. There is one final binary readout per arm and no intermediate port. In each branch the two readout probabilities are $(1\pm\mu)/2$ for its listed mean $\mu$. Therefore equality of the individual means in every arm, including the separate gain check, gives equality of the **entire joint transcript** through second order after multiplying by the common policy probabilities. Failure, unreadiness, loss, no click and false reporting have zero mass in the ideal benchmark. The off arm includes the ordinary preparation and analysis baselines.

For any admitted field preparation the construction uses only the four control coefficients. A single rival works for all preparations with those same coefficients and no additional ports. The conclusion holds for any one fixed rival law realizing its stated covariance. It is a coefficient statement, without a uniform finite-strength error estimate over different preparations. Copying, pooling, compressing or otherwise processing the given joint transcript through a common operation preserves the match by summing its branch masses. This says nothing about a new query to the internal carrier, arbitrarily many repetitions at fixed strength or a later autonomous apparatus.

**A record that would matter.** In the scalar control the internal feedback bit has mean $agm$. Its product with the final meter output has mean $2sgb+o(g)$ because the bit is then independent of $v$ and has unit square. A cooperating reader able to export this single product could access information absent from the listed meter mean. Any such port needs a counterpart with stated timing and disturbance on the field side. The benchmark unitary supplies none. Observable access on only one side is an apparatus difference. The exposed joint law is unresolved without a common instrument. We neither discard a readable bit nor attach an artificial one to the field.

For any real comparison with nonideal records use unconditional attempt masses for all branches, including failures, no click, unreadiness, false counts, losses, continuing outcomes and any accessible energy or work record. Successful trials alone cannot settle it. No transfer, loss or higher-order error bounds were supplied, so no finite-strength or physical discrimination claim follows.

### Energy and work ledger

Following the accounting distinction in [#1810](https://github.com/amaybaum/incompleteness/issues/1810#issuecomment-7507900391), keep detector energy separate from the source and the work supply. Let $H_D=\Delta(I+Z)/2$ with gap $\Delta>0$ and couplings off at the endpoints. Take positive work to enter the devices. For the two test contacts the mean detector energy changes, in units of $\Delta g^2$ through this order, are $-Az$ then $-Bz+2sJ$. A measured energy flip costs or releases $\Delta$. The transverse arm has $z=0$. For a first-only run the second term is absent. Second alone and the independent return meter at $+Z$ have change $-B$ in these units. The source-off coupling contribution is zero. Externally driven gain checks cost the corresponding change of the meter energy.

- **Field implementation.** For a concrete consistent accounting in the Gram construction, take $H_F=\Lambda(I-|0\rangle\langle0|)$ with $\Lambda>0$ and use the stated interaction-picture pulses. The first field excitation amplitude lies along $-igX|\psi\rangle\otimes w_1$ and the second adds $-isgY|\psi\rangle\otimes w_2$. Their squared norm gives field energy gain $\Lambda g^2(A+B-2szJ)$ through this order, by linearity also for mixed detector inputs. The first contact alone gives $\Lambda g^2 A$ and the second alone $\Lambda g^2 B$. With the scalar drive and fresh $+Z$ meter the cross term vanishes, leaving $\Lambda g^2(A+B)$. The external switches supply the sum of field and detector changes for this choice of isolated contacts. This example specifies one possible energy ledger. The four calibrations by themselves fix no field Hamiltonian.
- **Feedback implementation.** The first random rotation changes mean detector energy by $-Uz$ and the bit instrument by $-x^2z$ in the same detector units. The second random drive and return give $-Vz-b^2z-2sxb$. The last term uses the correlation generated at contact one. Charge it to the controlled interaction. The random kick pair, fresh pointer, stored bit, substitute bit when required and commanded rotations are resources. For example, a local pointer at contact one can realize the two square-root Kraus operators by the isometry $\psi\mapsto\sum_y M_y\psi\otimes|y\rangle$, where $M_y$ is the positive square root of its effect. The effects sum to identity. Read and dephase the pointer at that contact. Only its classical value and preloaded drive data pass onward outside the detector. With degenerate pointer storage, externally driven rotations and read coupling can supply the listed detector changes. The scalar control draws its biased bit using the prescribed scalar law. No free source of that distribution or feedback power has been established.
- **Both.** Preparation of the states and reference axes, switching, readout, random resources, memory, disposal and reset must be charged. Each fresh run consumes fresh stock or requires a reset. Include the energy change of all stores and heat transferred to an environment when balancing supplied work. No controller Hamiltonian, reset bath or metered work port is fixed by the protocol. Unknown operating costs are left open. Matching detector statistics places no equality constraint on those hidden costs. A work meter would extend the record.

## 6. Disposition

| Question | Finding |
|---|---|
| What is derived? | In the conditional model the response control fixes the flip contrast. Equations (1)–(5) characterize the common calibration class constructively and give the full minimal record match through order two. |
| What is supplied? | Quantum detector, preparation laws, ideal flags and readouts, axes, independent setting choices, common coupling substitutions and the restricted set of record ports. The rival further uses the specified binary instrument and classical return. These are model inputs. |
| What is incompatible? | Outside the diamond no such rival can pass the calibrations. This excludes that parameter fit within the tested class. It excludes no arbitrary classical mechanism. |
| What is unresolved? | Native readiness and measurement, calibration transfer in a physical device, extra ports, nonideal or finite-strength discrimination, and physical selection of quantum statistics. |

The feedback mechanism itself is established in prior work. The substantive reusable mathematical candidate here is the **joint realization criterion**. The intended equivalence relates the existence of one real positive semidefinite residual covariance and two gains satisfying (1) for the complete calibrated coefficient family to $A,B\ge0$ and $|C|+|J|\le\sqrt{AB}$, with a constructive finite-support witness. A useful future Lean statement would include the link from instrument and meter coefficients to the joint arm laws. The final scalar inequality alone would add little. No literature-priority claim, formalization or further investigation is made.

Physical measurement sourcing remains **NOT PASSED**. Stage 1 and Q2R remain stopped. No new physical premise is adopted.
