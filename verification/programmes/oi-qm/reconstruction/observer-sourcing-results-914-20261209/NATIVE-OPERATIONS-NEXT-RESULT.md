# A controlled bit reaches the fixed Native Y receiver

**Result.** Both tests pass in the four declared original-time preparations. At the first receiver the raw \(B\) field is \(s\oplus sc\), so its selector contrast is \(s\). At the second receiver the raw \(A\) field itself is \(cs\) in every preparation. This establishes a classical native write that reaches the second receiver through the stated continuation. **Physical measurement sourcing remains NOT PASSED.**

The accepted plan has SHA-256 d6245c63d4a3c16d0ff98669a693ccfb611902ef6025c1e5e653e29198e55719. This paper derivation uses its one layout, four preparations and two receiver cuts. It reuses the archived origin formula and applies the exact recurrence to the finite incoming cones. [Accepted plan](NATIVE-OPERATIONS-NEXT-PLAN.md) · [Independent plan review](NATIVE-OPERATIONS-NEXT-PLAN-REVIEW.md) · [Native rule and preparation](https://github.com/amaybaum/incompleteness/blob/564cf9be0db8a318c45a728260615537ddb5decf/verification/programmes/oi-qm/reconstruction/native-y-continuation-20261024/native_gate_v13/REPORT.md#L23)

## Incoming fields through the first receiver

Let \(e=(1,0,0)\), \(m=-e\), \(w=e\), and \(z=2e\). A transverse unit step \(a\) runs over the four unit vectors perpendicular to \(e\). Use the abbreviations
\[
r=sc,\qquad q=s\oplus r,\qquad d=c\oplus q .
\]
All fields are triples in \(\mathbb F_2\). The initial current slice has \(P=(0,s,0)\) at the origin and \(g=(0,0,c)\) at \(-2e\). The other original-time fields and the previous slice are zero.

At tick 1 the only overlap of the two source neighborhoods is \(m\), where
\[
U_1(m)=H(0,s,c)=(s,c,r).
\]
The five other neighbors of the origin have \(U_1=(s,0,0)\). The neighbors of \(-2e\) outside the overlap have \(U_1=(0,c,0)\). Thus the six inputs at the origin sum to \((0,c,r)\). The archived origin formula specializes to \(J=r\) and gives
\[
U_2(0)=P\oplus H(0,c,r)=(c,q,r),
\]
using \(cr=r\). This retains the old-local \(B\) contribution \(s\). [Archived origin formula](https://github.com/amaybaum/incompleteness/blob/564cf9be0db8a318c45a728260615537ddb5decf/verification/programmes/oi-qm/reconstruction/native-y-continuation-20261024/native_gate_v13/REPORT.md#L70)

The selector is at distance four from \(z\) and from each \(w+a\), so neither source of tick-2 background carries the selector. At \(z\), the six tick-1 inputs contain only the contribution \((s,0,0)\) from \(w\), and the old-local field is zero. At \(w+a\), the two contributions from \(w\) and \(a\) cancel, with the other four inputs and the old-local field zero. Hence
\[
U_2(z)=(0,0,s),\qquad U_2(w+a)=(0,0,0).
\]
The six tick-2 inputs at \(w\) are \(U_2(0)\), \(U_2(z)\) and the four \(U_2(w+a)\). Their sum is \((c,q,q)\). With the actual old-local field \(U_1(w)=(s,0,0)\), the update gives
\[
U_3(w)=(s,0,0)\oplus H(c,q,q)=(r,q,d).
\]
The \(B\) values at fixed \(s\) are \(s\) for \(c=0\) and \(0\) for \(c=1\). Their difference over \(\mathbb F_2\) is \(s\), which is the first stipulated test.

## Continuation into the second receiver

The five tick-3 neighbors of \(z\) other than \(w\) are \(3e\) and the four sites \(z+a\). All are at distance five from the selector. For \(3e\), only \(z\) lies at distance at most two from the origin among its six neighbors. For \(z+a\), the only such neighbors are \(z\) and \(w+a\), with \(U_2(w+a)=0\) as above. In each update the remaining inputs are outside the source cones, and the tick-1 old-local field vanishes. Thus each of the five sites has \(U_3=H(0,0,s)=(0,s,0)\).

Using the same evolved \(U_3(w)=(r,q,d)\), the six tick-3 inputs at \(z\) sum to \((r,r,d)\). The update uses \(U_2(z)=(0,0,s)\). Since \(rq=0\) and \(rc=r\), we have \(rd=r\), so
\[
U_4(z)=(0,0,s)\oplus H(r,r,d)=(r,d,s).
\]
Thus the absolute raw \(A\) coordinate at \(z\) equals \(cs\). The other fields still carry preparation-dependent data. The old-local fields and the six current-neighbor fields entering each receiver have all been retained in the calculation. The previous triples \(U_2(w)\) and \(U_3(z)\) vanish because the prepared current sites have even parity, the initial previous slice is blank, and the recurrence alternates support parity.

| Carrier \(s\) | Selector \(c\) | Origin \(U_2(0)\) | First cut \(U_3(w)\) | Second cut \(U_4(z)\) |
| --- | --- | --- | --- | --- |
| 0 | 0 | \((0,0,0)\) | \((0,0,0)\) | \((0,0,0)\) |
| 0 | 1 | \((1,0,0)\) | \((0,0,1)\) | \((0,1,0)\) |
| 1 | 0 | \((0,1,0)\) | \((0,1,1)\) | \((0,1,1)\) |
| 1 | 1 | \((1,0,1)\) | \((1,0,1)\) | \((1,1,1)\) |

Both \(s=0\) arms have zero in the stipulated readout slots \(U_3(w).B\) and \(U_4(z).A\), including the arm with nonzero residual fields. At \(s=1,c=0\), the first raw \(B\) value is \(1\) even though \(cs=0\). At \(s=1,c=1\), that \(B\) value is \(0\) even though \(cs=1\). The first cut supports the selector contrast. The second cut supplies the absolute write.

## First physical source requirement

The next readout requirement is a native arrangement that gives an embedded observer access to the fixed \(A\) coordinate at the second cut and a retained record, with a source for the timing of that read. The preparations differ at the original-time selector slot. An executable later setting choice and a continuing readable record require separate witnesses. The residual fields in the table also leave carrier and workspace restoration open. The result concerns this prepared classical Native Y model. The common pair interface and quantum control hypotheses retain their separate sourcing requirements. No physical premise is adopted. [Controlled-transfer scope](https://github.com/amaybaum/incompleteness/blob/564cf9be0db8a318c45a728260615537ddb5decf/verification/programmes/oi-qm/reconstruction/controlled-transfer-914-20261208/RESULT.md#L21) · [Independent source review](https://github.com/amaybaum/incompleteness/blob/564cf9be0db8a318c45a728260615537ddb5decf/verification/programmes/oi-qm/reconstruction/native-y-continuation-20261024/native_gate_v13/review/REPORT.md#L13)
