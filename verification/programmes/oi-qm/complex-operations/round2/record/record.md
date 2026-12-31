# Can a reversible record be reused?

First independent report for #2116 / #2117. Reference assumptions are those of the shared baseline, THEORY §§2–3 and LIMITS §1.

**Yes in a concrete model.** A pointer can be cleared while another cell keeps the record. Restoring the source as well imposes a sharp constraint. A separate three-contact experiment rejects a particular pairwise rule even though it is reversible and positive on isolated pairs. Neither result supplies a physical interaction in the selected OI rule.

## 1. A bound before choosing any composite geometry

Use the complete single-cell ball of THEORY §2. Fix all other inputs independently. After the whole protocol, including any attempted recovery, read source X and surviving record Z jointly on separate cells. For each of the four outcomes assume a positive affine probability on the entire input ball, with the usual marginal readings. Define

$$
c=\tfrac12(\langle X_{\rm out}\rangle_{+X}-\langle X_{\rm out}\rangle_{-X}),\qquad
d=\tfrac12(\langle Z_{\rm rec}\rangle_{+Z}-\langle Z_{\rm rec}\rangle_{-Z}).
$$

Then **$c^2+d^2\le1$**. Indeed, write each joint probability as $p_{uv}(r)=w_{uv}+g_{uv}\cdot r$ for signs $u,v$. Positivity gives $\|g_{uv}\|\le w_{uv}$ and normalization gives $\sum w_{uv}=1$. The pair $(c,d)$ is the sum of $(u g_{uv,x},v g_{uv,z})$, each of norm at most $w_{uv}$. This uses neither quantum amplitudes nor tomography of composites.

A perfect retained bit forces a fair **average** X sign success on the two X poles. For worst X sign error $\epsilon\le1/2$, $|d|\le2\sqrt{\epsilon(1-\epsilon)}$. Exact restoration on all inputs forbids any surviving distinction of antipodal inputs by a jointly readable record, by choosing the corresponding perpendicular axes. This applies equally to a diary elsewhere if it supports the joint test. Restoring only the two Z poles is compatible with perfect recording. A hidden preparation tag or a prior copy of the input in the environment can invalidate the affine input premise.

## 2. Exact positive control and the cost of return

Here **assume** ordinary complex qubits, tensor products, Pauli readings and the reversible controlled flip $C_{ij}|s,t\rangle=|s,t\oplus s\rangle$. The baseline A and B are right-handed rotations by $-\pi/2$ around Z and $+\pi/2$ around $(-4/5,0,3/5)$ respectively. Unitary conjugation implements them. Each contact acts as identity on other factors and squares to identity even on correlated states.

Use a fixed pointer with Bloch vector $(a,0,b)$, $a^2+b^2=1$. Conjugating source X and pointer Z by the contact yields XX and ZZ. Source Z is unchanged. Hence $(c,d)=(a,b)$ saturates the bound. For the calibrated tilt, $B(-Y)=(3/5,0,4/5)$ prepares the pointer given a negative Y pole. X error is $1/5$ and each Z pole is recorded with probability $9/10$. Sharp poles are closure resources unless actually supplied.

For perfect recording start cells 2 and 3 at +Z. Apply $C_{12}, C_{23}, C_{12}$ in time order. On basis inputs the successive strings are $ss0,sss,s0s$. Linearity carries superpositions through the same circuit. Cell 2 is ready again, cell 3 holds the bit, and the source has lost its local transverse contrasts. One more $C_{13}$ restores the entire input on this prepared subspace. For source $B(+Z)$ the Y contrast goes from $4/5$ to zero with cell 2 cleared and back to $4/5$ with both copies undone. Clearing the pointer by uncomputation differs from deleting a bit locally. If a further observer physically copies the outcome, their record must also be accounted for. Evaluating a probability externally implements no such copy.

## 3. A triangle tests extension of a specific pair law

In product Pauli coordinates let $\Gamma_j$ transpose factor $j$ (negate its Y terms). Write $T_{ij}$ for conjugation by $C_{ij}$ and assign a fixed bit $t_{ij}$ to each contact. Test the proposed linear action

$$
T_{ij}^{(t)}=\Gamma_j^t T_{ij}\Gamma_j^t
$$

with identity extension to any spectator. For an isolated twisted pair ($t=1$), take the state set to be the partial transpose of the ordinary two-qubit set. This map is reversible there. Products remain available and product probabilities stay positive because the transpose moves to the local effect. The full local rotation group is preserved under reflection of coordinates. Both versions pass the perfect Z record and undo tests. With source $B(+Z)$ and target +Z, the output XY contrast is $(-1)^t4/5$, so labelled local axes can distinguish the versions. This single reading alone cannot identify a full contact.

Prepare $B(+Z),+Z,+Z$. Apply edges **12, 23, 13** once each. Measure the joint event **Y negative, X positive, Z negative**. Put $h=t_{12}\oplus t_{23}\oplus t_{13}$. The predicted probability is

$$
p=-h/5.
$$

To see the sign, write the source off-diagonal entry as $q=(x-iy)/2$, with $y=4/5$. Diagonal terms finish on $|ss0\rangle$. The initial term $q|000\rangle\langle100|$ becomes

$$
q|0,t_{12},h\rangle\langle1,1-t_{12},h|
$$

by swapping target bra and ket indices before and after each twisted flip. Add its adjoint. The event kills the diagonal terms and gives $2h\,\mathrm{Re}(-iq/4)=-hy/4$. Even parity gives zero. Odd parity gives a negative joint probability despite the final third marginal predicting +Z with certainty.

Even parity also suffices for these three edge laws. Assign frame bits $s_i$ with $t_{ij}=s_i\oplus s_j$ and transpose all factors with $s_i=1$ throughout the ordinary model. Simultaneous transposition of both endpoints commutes with the real controlled flip. Thus the entire circuit is consistent in that representation. A uniform twist on identical pairs fails. This calculation concerns the specified contact matrices, not all possible record mechanisms. Inferring their spectator action from pair data requires the product-reading completeness and extension assumptions of THEORY §3. No experiment can directly report a negative frequency.

## 4. A failure of product tomography that survives consistent extension

One can instead keep an unobserved frame bit per cell. Use ordinary positive quantum states in classical sectors indexed by the bits. Give complementary bit strings equal weight and conjugate states. Independent preparations choose fresh fair bits and transpose each prepared single-cell state when its bit is set. Do likewise for local effects and conjugate local unitaries in those frames. Apply the real controlled flip in each sector with all bits fixed. Products, relabelling and discarding use the ordinary sector operations. The complement symmetry leaves a single cell with exactly the displayed ball. Within a sector the displayed pair law has twist $s_i\oplus s_j$, so every triangle is consistent.

Mix $(+X,+Z)$ and $(-X,-Z)$ equally, then apply the contact. The sole nontrivial input moment XZ becomes $-(-1)^{s_1\oplus s_2}$ on YY. Averaging gives the same complete product statistics as two independent maximally mixed cells. Apply the contact again. XZ returns to 1 for the first preparation and stays 0 for the second. Replacing a correlated sector distribution by its averaged product statistics loses a physical prediction. Local completeness, independent preparations and a reversible joint contact therefore leave a real gap.

**OI decision.** First exhibit an internally actuated contact, its joint inverse and the resources for preparation and readout. Compare pointer return with and without a surviving third record, then challenge equal product data with a further contact. The transported residues and externally specified binary functions of LIMITS §1 alone do not furnish these operations. The model and tests above neither derive amplitudes from OI nor establish all-history completeness.

Run `python3 -I -B record.py | diff -u record.txt -` in this folder. The standard-library replay uses exact rational Pauli coordinates. It checks the calibrated controls, pair involutions, tradeoff examples, return, all eight triangles and the hidden-sector witness. The general arguments above are analytical.
