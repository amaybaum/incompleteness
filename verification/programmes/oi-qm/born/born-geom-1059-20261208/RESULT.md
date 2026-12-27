# BORN-GEOM — The accessible effects exclude the common quadratic representation

Every one of the six distinct BORN-NAT inputs admits a two-dimensional complex amplitude representation of the state rays and native action together. Each input nevertheless **excludes a simultaneous quadratic representation of its states, action and accessible effects** over either field. A single nonzero stored effect per input suffices for the complex exclusion. The real case already fails at state geometry. These are mathematical results about the six supplied input tuples, covering the original 14 instance keys. The physical origin and exponent selection of probabilities remain open. [Accepted plan and execution scope](https://github.com/amaybaum/incompleteness/pull/1812)

| Field | State rays | State rays and native action | State rays and all effects | All three |
| --- | --- | --- | --- | --- |
| Real | Excluded | Excluded | Excluded | Excluded |
| Complex | Compatible | Compatible | Excluded | Excluded |

The same row applies to each of the six tuples. Every conclusion here concerns the approved class, with real-linear injection on the ray span, rank-one PSD state images, a field-linear amplitude lift and PSD extensions of the stored effects as appropriate to the columns.

## 1. Check the input and bound the amplitude dimension

Join the 14 stage-4 keys to their stage-4 and stage-5 certificates at the pinned release. All tuples agree by key across stages. Each has eight distinct rays spanning dimension four, the unit, nine effects and action $A$. For positive unit values on the rays, normalize $r_i$ by $u(r_i)$. All normalized rays have $u=1$, $uA=u$, $A$ permutes them by $(1\ 2\ 3\ 4)(5\ 6\ 7\ 8)$, and the effect list is invariant under composition with $A$. Exact deletion ranks and the matrices underlying the checks are in `comp/certificates.json`. No ray deletion reduces rank. [Preserved tuples and original verdicts](https://github.com/amaybaum/incompleteness/blob/eea54753cd02da463b69a78965bfefadc9203c7d/verification/programmes/oi-qm/born/born-nat-1059-20261207/RESULT-AMEND4.md#L93)

Let $W$ be the span of the amplitude vectors. For a representation with dynamics, the ray action gives $Ba_i$ proportional to $a_{\pi(i)}$, so the lift restricts to $W$. An effect compresses to $W$ while remaining PSD. Thus one can work on $W$, including when either of these requirements is dropped.

For any linearly independent amplitudes $a_{i_1},\dots,a_{i_m}$, their projectors are real-linearly independent. Evaluate a proposed linear relation on the dual basis vectors in a basis of the amplitude span. Hence $m\le4$. If $m=4$, choose an invertible coordinate change sending the basis amplitudes to the four coordinate vectors. The four axis projectors already span the entire four-dimensional image of $Q$. A rank-one PSD matrix in this diagonal span has just one nonzero entry. This would allow only four state rays.

If $m=3$, put three basis amplitudes on coordinate axes in the same way. The image then contains the three-dimensional real diagonal space, so its off-diagonal projection is one real line. Represent it by cyclic pairs $(P_{12},P_{23},P_{31})$. Any non-axis rank-one state has either one or three nonzero pairs. When all three are nonzero, two such states have proportional pairs with a **positive** common scalar, since the cyclic product of pairs for a rank-one projector is $|a_1a_2a_3|^2>0$. The diagonal entries follow from the pair moduli, for example $P_{11}=|P_{12}P_{31}|/|P_{23}|$. The non-axis states would all lie on just one extra ray. The remaining possibility is one fixed pair. Every non-axis state is then supported on that coordinate plane, and its off-diagonal value lies on a fixed real line. A diagonal phase change on that plane makes the line real. The image lies in the direct sum of a real symmetric two-dimensional amplitude block and the third axis projector. Seven state rays must lie in the three-dimensional symmetric block and one on the third axis. Three distinct rank-one rays in the block span it, since the span of two such rays is congruent to a two-coordinate diagonal span. Thus deleting the third-axis ray is the unique way to lower rank. If present, that decomposition would reduce the dynamics to the apex and the invariant plane and effects to their PSD block compressions, with the converse by direct sums. The data have no such ray, so this branch is excluded already on geometry over both fields.

Real dimension at most two has a symmetric matrix space of dimension at most three. This excludes every real amplitude dimension. Complex dimension one is too small, so **complex dimension two** is the only remaining possibility.

## 2. Exact complex state and dynamics witnesses

Let $t=\sum_i r_i$ and identify $\operatorname{Herm}_2$ with coordinates $(s,v)\in\mathbb R\oplus\mathbb R^3$ through $sI+v\cdot\sigma$, where $\sigma$ are the Pauli matrices. Its determinant is $s^2-\|v\|^2$. For the action and states, a sufficient certificate is a symmetric form $Q_0$ with signature $(1,3)$, with $q(t,t)>0$, $q(r_i,r_i)=0$, $q(t,r_i)>0$, $A^\mathsf{T}Q_0 A=Q_0$, and $\det A=+1$. Rescale the form to $q(t,t)=1$ and choose an oriented orthonormal basis of the negative-definite $q$-orthogonal complement of $t$. This gives the determinant coordinates above. Each ray becomes future null, hence a nonzero PSD rank-one matrix. Since $At=t$, the action in the three spatial coordinates is a proper rotation. Its spin lift acts by unitary conjugation, so this $T$ and a common linear $B$ intertwine $A$. The required compact rotation here is a consequence of the certificate and the fixed sum. Unitarity was absent from the representation hypotheses.

Conversely, in a representation on $\operatorname{Herm}_2$, the sum of the state images is positive definite. Normalize it to $I$ by congruence. A lift of the ray permutation then fixes $I$ by congruence and gives a proper rotation. Pull back the determinant. For an effect in these coordinates, positivity on the future cone is equivalent to being in its trace dual, which is again the PSD cone. This is exactly $e(t)\ge0$ and $e^\mathsf{T}Q^{-1}e\ge0$ with $Q$ normalized. For the targets the effect obstruction below avoids solving those inequalities.

`comp/certify.py` checks six explicit rational $Q_0$ matrices against the stored coordinates. Use the basis starting with $t$ and retaining the three unit coordinate vectors other than the first nonzero coordinate of $t$. The displayed minima of the pairings are positive. The signs of the four leading minors are $+,-,+,-$, so the Schur complement after the first positive entry is negative definite.

| Representative (rule, preparation) | Multipliers in recorded invariant pencil | $\min_i q(t,r_i)$ before normalization | Leading minors before normalization |
| --- | --- | --- | --- |
| (2, 3) | $(1,-1)$ | $7/6$ | $104/9,\ -9025/324,\ 9025/162,\ -9025/324$ |
| (2, 5) | $(0,-1)$ | $101/108$ | $499/54,\ -9481/648,\ 34295/972,\ -651605/46656$ |
| (34, 3) | $(1,-1)$ | $43/72$ | $50/9,\ -2401/5184,\ 2401/2592,\ -2401/5184$ |
| (34, 5) | $(1,-1)$ | $865/2016$ | $5575/1512,\ -306625/127008,\ 31625/9072,\ -1739375/3048192$ |
| (130, 3) | $(1,-1)$ | $7/8$ | $10,\ -1089/64,\ 1089/32,\ -1089/64$ |
| (130, 5) | $(0,-1)$ | $37/32$ | $107/8,\ -1177/32,\ 3993/64,\ -43923/1024$ |

This realizes the linear amplitude action at the same $T$ for all rays within each tuple. The Gram formulation checks that the class has not been narrowed in this construction. With $X$ the amplitude columns and $G=X^*X$, the real Gram matrix of the projectors is $H_{ij}=|G_{ij}|^2$. Its real kernel is precisely their coefficient relations. A weighted phase permutation $C$ descends to a linear action on $\operatorname{im}X$ iff $\ker X\subseteq\ker XC$, equivalently $\ker G\subseteq\ker GC$. A PSD $Y_e$ with $\ker G\subseteq\ker Y_e$ descends as a PSD sesquilinear form to $\mathbb F^8/\ker X\cong W$ and hence as an effect there. The diagonal conditions give agreement on the spanning rays, and restriction of any valid effect gives such a $Y_e$.

## 3. Why the measurements fail

In dimension two any distinct rank-one rays have amplitudes spanning the full space. If a PSD effect has expectation zero on each, it kills both spanning vectors and is zero. Reuse the BORN-NAT kernel theorem `psd_eq_zero_of_span` for this implication. Input effect 6 in the exact stored order vanishes on the indicated two or more distinct rays and is positive on another. These incidences use only the identified rays and covector and hold for **every** candidate embedding. [Kernel PSD lemma](https://github.com/amaybaum/incompleteness/blob/eea54753cd02da463b69a78965bfefadc9203c7d/verification/programmes/oi-qm/born/born-nat-1059-20261207/lean/BornNat.lean#L392)

| All instance keys in the tuple (rule, preparation) | Two rays with zero effect 6 | One positive evaluation of effect 6 |
| --- | --- | --- |
| (2, 3), (24, 5), (74, 3) | 1, 4 | ray 2 gives $1/3$ |
| (2, 5), (24, 3), (74, 5) | 1, 2 | ray 3 gives $1/3$ |
| (34, 3), (56, 5) | 1, 4 | ray 2 gives $1/3$ |
| (34, 5), (56, 3) | 1, 2 | ray 3 gives $1/3$ |
| (130, 3), (152, 5) | 6, 7 | ray 1 gives $1/4$ |
| (130, 5), (152, 3) | 7, 8 | ray 1 gives $1/4$ |

All keys have family R4, graph $C_4$, alphabet size 2 and eventual-image carrier $E$. The original LP label for each was `nonclassical`. The prior stage-5 readings for each were **undecided** for real quadratic, complex quadratic and complex quartic, and **no** for real cubic and quartic. Those source records retain their original readings. The new quadratic exclusions apply only to this outcome-selected cohort and this representation class. R4 carries the departures from posits (xi) and (xiii) identified in the parent record. [BORN-NAT scope](https://github.com/amaybaum/incompleteness/blob/eea54753cd02da463b69a78965bfefadc9203c7d/verification/programmes/oi-qm/born/born-nat-1059-20261207/PLAN.md#L17)

## 4. Controls, evidence and scope

- **Amended rebit control.** The archived six unit amplitudes give the rank-one state matrices. A quarter turn permutes the three orthogonal pairs as rays, and each readout is PSD with the members of each pair adding to (I). Its explicit real construction embeds into the complex field. An effect in this control vanishes on the one orthogonal ray in its pair. The archived square gives the negative control: rank-three span with four rays forces amplitude dimension two, and a nonzero effect vanishes on two rays. [Control definitions](https://github.com/amaybaum/incompleteness/blob/eea54753cd02da463b69a78965bfefadc9203c7d/verification/programmes/oi-qm/born/born-nat-1059-20261207/amendments/AMEND-1.md#L17)
- **Complex orientation control.** The eight normalized Bloch directions $(\pm1,\pm1,\pm1)/\sqrt3$ are null for the determinant form, and the paired coordinate readouts $(I\pm\sigma_j)/2$ are PSD. A half turn about the third axis acts by conjugation with $i\sigma_3$. Flipping only the second spatial coordinate keeps the cube and readout list and reverses orientation. That reflection fails the two-dimensional linear lift test while the positive control passes. No comparator case was needed to decide the six inputs.
- **Verification level.** The dimension and lifting arguments above are paper proofs. The preserved PSD implication is kernel-checked. The new certificates are exact rational calculations using the existing `comp/frag.py` routines. No Lean executable was available in the selected workspace, so the planned Lean-first investigation reused the pinned Lean statement and used the approved paper route for the new steps. A future kernel version of the dimension-three split or the determinant lift would strengthen that proof layer.
- **Recipe and resources.** Run `python comp/certify.py PATH_TO_PRESERVED_BORN_NAT OUTPUT_JSON` from this result directory, with the pinned BORN-NAT directory containing `amend3/`, `amend4/` and `comp/frag.py`. The data and witness checks each took under a second of Python CPU per invocation. They check a fixed six-input cohort, with witnesses from the two-dimensional invariant pencils, and use no numerical solver or broader grid. Compare the resulting JSON to `comp/certificates.json`. The accepted 120-minute and 15-CPU-minute limits were respected.

The quadratic geometry and its native time step can therefore agree with a two-dimensional complex amplitude model while the available readouts exclude that model class for the same input. This distinction requires the jointly tested effects. Establishing a physical source for the quantum probability law remains a separate obligation.
