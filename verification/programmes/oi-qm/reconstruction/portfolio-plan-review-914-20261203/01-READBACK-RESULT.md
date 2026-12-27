# Native write, hold and read after the 24-tick return

**Goal link.** Test whether the returned field bit reaches a separate held register and whether a later native contact reads it. [Accepted plan](https://github.com/amaybaum/incompleteness/blob/adc10da2b0a1042e286ed44011f0d82de35044ab/verification/programmes/oi-qm/reconstruction/portfolio-plan-review-914-20261203/01-READBACK-PLAN.md#L1) · [Owner execution decision](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7385295471)

**Result.** The specified update writes each of the two admitted bits to plane 2 at tick 26, retains a distinguishable encoding there at tick 27, and delivers the bit to plane 3 at tick 29. The held bit has coefficient one on an actual route to the final read. Plane 3 also receives an early copy at tick 27. The two preparations leave independent late addressability untested.

## Native states on the two preparations

Use exactly the periodic $24\times4\times4$ binary box and supplied transverse-uniform preparations of the audit. Write $S_t(j)=(u_t(j),v_t(j))$ with $v_t(j)=u_{t-1}(j)$. The four transverse neighbours cancel modulo two. Thus the local rule on these planes is $u_{t+1}(j)=u_t(j-1)\oplus u_t(j+1)\oplus v_t(j)$ and $v_{t+1}(j)=u_t(j)$. All plane indices are periodic. The previously reviewed return gives $u_{24}=b\delta_0$ and $u_{25}=b(\delta_{-1}+\delta_1)$ for $b\in\{0,1\}$. This reuses the established acquisition at tick 1 and its 24-tick return. [Native rule](https://github.com/amaybaum/incompleteness/blob/8cf878d4ffe50d5952530311e85e9eef8155ec5b/papers/Main.md#L296) · [Reviewed preparation, return and gap](https://github.com/amaybaum/incompleteness/blob/8cf878d4ffe50d5952530311e85e9eef8155ec5b/verification/programmes/oi-qm/reconstruction/sourcing-criteria-audit-914-20261203/RESULT.md#L99)

| Tick | Register $S_t(2)$ | Destination $S_t(3)$ | Native operation |
| --- | --- | --- | --- |
| 25 | $(0,0)$ | $(0,0)$ | The same blank in both arms. Plane 1 presents $b$. |
| 26 | $(b,0)$ | $(0,0)$ | $u_{26}(2)=u_{25}(1)\oplus u_{25}(3)\oplus v_{25}(2)=b\oplus0\oplus0$. |
| 27 | $(0,b)$ | $(b,0)$ | The register's second component copies $u_{26}(2)$ locally. Plane 3 first reads $u_{26}(2)$ with its other two inputs zero. |
| 28 | $(b,0)$ | $(0,b)$ | The held component contributes to the register's current field. The destination carries the earlier read in its lag component. |
| 29 | $(0,b)$ | $(b,0)$ | The specified downstream update writes the correct bit to the destination's current component. |

The codewords for $b=0,1$ stay distinct within plane 2 from the write through the final read. The label $u\oplus v$ decodes the same $b$ on all these register cuts. This labels the encodings on paper. The downstream delivery in the table uses the physical model's own update.

## Which path supplies the late read?

Cut the evolution at tick 27 and call the held bit $m=v_{27}(2)$. The two ensuing updates give

$$
\begin{aligned}
u_{28}(2)&=u_{27}(1)\oplus u_{27}(3)\oplus m,\\
u_{28}(4)&=u_{27}(3)\oplus u_{27}(5)\oplus v_{27}(4),\\
Y=u_{29}(3)&=u_{28}(2)\oplus u_{28}(4)\oplus v_{28}(3),\qquad v_{28}(3)=u_{27}(3),\\
Y&=m\oplus u_{27}(1)\oplus u_{27}(3)\oplus u_{27}(5)\oplus v_{27}(4).
\end{aligned}
$$

There is one path from the held $m$ through $u_{28}(2)$ into the tick-29 write. The remaining four terms on the last line take values $(b,b,0,0)$, so their net contribution is zero on both admitted histories. This trace establishes physically executed delivery **in the specified model and preparations** at a delay of three ticks from the write. It resolves the held-register contribution despite the redundant routes.

At the last update the three raw inputs are $(b,b,b)$. In particular, simply predicting the final bit from the destination's own earlier copy would succeed on both histories. The first matched downstream write at tick 27 has its other inputs fixed. At the delayed cut a flip of $m$ with all nuisance coordinates fixed would toggle $Y$ algebraically. Neither of the two admitted preparations effects that flip independently. Thus independent local **retention** is demonstrated in a separate register, whereas an independent late read of that register in isolation from other field paths has no matched intervention in this menu.

## Complete attempt and resource account

| Admitted $b$ | Ready at 25 | Written at 26 | Held at 27 | Early copy | Late output at 29 | Failure |
| --- | --- | --- | --- | --- | --- | --- |
| 0 | yes | 0 | 0 | 0 | 0 | none |
| 1 | yes | 1 | 1 | 1 | 1 | none |

For each eligible input the native operations occur, the hold preserves its code and the final output is correct with deterministic fidelity one. There is no separate native operation available in this comparison to vary only the held bit at the late cut. That unavailable control has no trial or probability weight. The table includes both admitted cases without a prior over $b$.

The full field uses 384 sites with two binary coordinates each. Each of the three named planes contains 16 sites. Transverse uniformity reduces the two-slice configuration to 48 binary plane coordinates before the specified two-arm restriction. Preparing the background, selecting the bit and choosing a timing reference are supplied conditions. The autonomous update uses no additional switch or clock register, and the tick index specifies the read window. A physically built timing interface, a source of the matched preparations and read access outside this repertoire remain separate obligations. This is conditional basic observer realizability. It supplies no quantum probability law or promotion of physical measurement sourcing. [Sourcing scope](https://github.com/amaybaum/incompleteness/blob/8cf878d4ffe50d5952530311e85e9eef8155ec5b/verification/programmes/oi-qm/reconstruction/sourcing-criteria-audit-914-20261203/RESULT.md#L128)
