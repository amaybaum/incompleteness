# One native ring with a retained record and a delayed spare

## Decision

Can an arranged spare become ready and receive a second independent input on the same native trajectory that preserves the first record? Test one repeated-use architecture under #914, #1794 and #1147. The first holder keeps its record while a distinct spare prepares itself. At the spare's acquisition, both target signals arrive in its local field. Access to the retained first record would let a fixed joint decoder separate them. This is a paper-first plan for a specific sourcing dependency. Execution requires independent acceptance and owner approval. Physical measurement sourcing remains **NOT PASSED**. [Integrated observer criterion](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7463632907) · [Observer assessment](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7540644546)

## Pinned mechanism

Use one ring of length 16 over $\mathbb F_3$ with the preserved Q-CON additive update $M(p,c)=(c,Ac-p)$, where $(Ac)_j=c_{j-1}+c_{j+1}$ with indices modulo 16. The two slots are previous and current. Put the first holder at $R=0$, the spare at $S=6$, the first target at site 2 and the second at site 10. Let $e^p_j,e^c_j$ be the initial slot coordinate vectors. Use the arranged support

$$
X(a,b,h,k)=a e^c_2+b e^c_{10}+h(e^p_0+e^c_{15})+k w,
\qquad a,b,h,k\in\mathbb F_3.
$$

Both stock coordinates $h,k$ are supplied independently of each other and both targets in the sense of full Cartesian support. The target previous slots are fixed at zero. The first holder uses Q4's exact preparation and acquisition geometry. The spare has one additional stock coordinate $k$ and one pattern $w$ supported on the two slots at sites 4 through 8. Choose one $w$ for the full support. Require its projection onto the spare pair to be nonzero, so the spare starts unprepared as a class. Readiness at the later cut is an outcome of the test. All other initial coordinates are fixed at zero. [Q-CON rule and preparation](https://github.com/amaybaum/incompleteness/blob/564cf9be0db8a318c45a728260615537ddb5decf/verification/programmes/oi-qm/reconstruction/qcon-1794-20261206/RESULT.md#L79-L103) · [Q4 two-step witness](https://github.com/amaybaum/incompleteness/blob/564cf9be0db8a318c45a728260615537ddb5decf/verification/programmes/oi-qm/reconstruction/qcon-1794-20261206/RESULT.md#L203-L224)

The two target sites are each four steps from the spare. Thus the acquisition at step four includes a potential contribution from the earlier target. The spare stock includes site 4, whose influence can reach the first holder by the final cut. This geometry tests coexistence within a single interacting ring. The experiment consists of four autonomous steps after the arranged preparation. Numbered cuts specify which raw fields to score.

## Criteria and controls

Write $P_j$ for projection onto the two slots at site $j$ and fix $d(r_p,r_c)=r_p+r_c$ for the first record. Require these identities for every $a,b,h,k$:

| Cut | Required native field or decoded value |
| --- | --- |
| 1 | $P_R M X=(0,0)$ |
| 2 | $P_R M^2 X=(0,a)$ |
| 2 through 4 | $d(P_R M^t X)=a$ with the same decoder throughout |
| 3 | $P_S M^3 X=(0,0)$ |
| 4 | $P_S M^4 X=(0,a+b)$ |

The reference read interface consists of the two slots at site 0 on cuts 1 through 4 and the two slots at site 6 on cuts 3 and 4. The same first decoder uses only the site 0 pair each time. At the final cut the current slot of the spare minus $d(P_R M^4X)$ yields $b$. Score that as a fixed decoder on the two holder pairs. The second record's source is the initial target at site 10, with its own delivery through the same native update. The candidate tests the reserved receiver and retained record under an independently supplied second input. A later physically selectable operation and acquisition of the joint field pair by an embedded reader require separate witnesses.

1. Use $b=k=0$ to recover the archived first acquisition on its exact Q4 geometry. Apply the extended retention criterion as part of the new test.
2. Vary $b$ at fixed $a,h,k$ to test that the old record is stable and the spare responds to the second target. Vary $a$ at fixed $b,h,k$ to test that the spare's raw outcome includes the first target while the fixed joint decoder still distinguishes the second.
3. Use $w=0$ as a blank-spare control. It fails the initial nonconstant-pair requirement even if it meets a later zero readiness check. Every failure to prepare, retain or separate the records stays in the pointwise result. Preserve the raw holder pairs at the declared cuts to distinguish these failures.

## Method and limits

Propagate the three known input vectors for $a,b,h$ by the existing recurrence through four ticks and test the listed identities coefficient by coefficient. Stop at the first failed identity independent of $w$. On the ten coordinates permitted for $w$, collect the remaining conditions into a homogeneous map $D$. Decide whether $\ker D$ contains a vector with $P_Sw\ne0$, using row rank. Give a single pattern and its forward coefficients if it does, or the rank obstruction if it does not. The scope is one 32-coordinate carrier, four forward ticks, at most ten unknown stock coefficients and one paper calculation. Use a maximum of 60 minutes and one independent result review if execution is later approved.

A positive would give an exact coexistence witness for native first acquisition, finite fixed-site retention and a freshly prepared second holder, including the overlapping signal readback. The evidence is conditional on the arranged stock, pointwise support and reference read interface. A negative would exclude this support, geometry and record criterion for one delayed spare. Physical selection of a preparation law, a joint reader and a later selector remain separate sourcing obligations.

The existing binary transport fixture carries preloaded probes past one reused receiver with supplied reads and recording stock. RET-RING prices one fixed holder under its own no-slack medium law. The closed self-synchronization work concerns obtaining a physically readable timing distinction. Here the additional physical resource is a distinct prepared spare in the same interacting carrier, with a finite common window tested against its effect on the earlier field. The decisive check is the capacity of one arrangement to support both distinct record paths without first returning the used holder to readiness. [Binary transport scope](https://github.com/amaybaum/incompleteness/blob/564cf9be0db8a318c45a728260615537ddb5decf/verification/programmes/oi-qm/reconstruction/reversible-readiness-914-20261202/B-TRANSPORT-RESULT.md#L23-L45) · [Ring retention scope](https://github.com/amaybaum/incompleteness/blob/564cf9be0db8a318c45a728260615537ddb5decf/verification/programmes/oi-qm/reconstruction/rr1-lower-1794-20261208/RESULT.md#L1-L11) · [Closed timing assessment](https://github.com/amaybaum/incompleteness/issues/1838#issuecomment-7539462826)
