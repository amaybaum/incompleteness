# How much dynamics is already in the cell assumptions?

**WP-2 · #2088 · analytical extension, [reviewed within this programme](REVIEW.md).** Goal link to #1973 M1–M5. Separate what the verified conditional representation implies for the named operations from the further claim that an observer can prepare and run them. All systems here have finitely many cells. There is no bound on the world.

## 1. Exact input and scope

Use #2084 at `a3ef9385454155b22aff9a96205168ffdec4f84d`, in particular the following sources under `verification/lean-mathlib/OIBridge/`. The Lean theorem is an input. This extension is on paper.

| Source | Use |
|---|---|
| CellsBasic.lean | `World` with real linear spaces spanned by the normalized compact convex state sets, bilinear product, linear readings with complements, two conditioning maps and joint readings. `Sharp` uses the relative boundary. `Contact` includes bijections also on extensions, with a conditional locality equation. |
| CellsNotes.lean, CellsLinks.lean | `Plain`, `Rec`, `Common`, `Labels`, `Change`, `Coherent`, `Doing`, `CountAlike`, `NoCovert`. Systems correspond bijectively to bracketed trees. |
| CellsPauli.lean, CellsChain.lean | `ten` multiplies the selected single-cell entries, `jr` recursively joins the individual readings in row order. |
| CellsTwo.lean | `two_facts_rules` or `two_facts_covert` gives `AreBits`. `notes_of_two_facts` or `notes_covert` gives `Notes`. |

Both routes use exact questions, unlinked sharp cells, undoable coherent records for every sharp question, a strong link and three balanced questions. They differ in the final separation or no-covert-action hypothesis. `CountAlike` quantifies over `Doing` to separate states. Its type has no variable for a laboratory's actual menu. `NoCovert` is a condition on products of turns. Neither theorem quantifies over an arbitrary subsequent experiment. The scope warning in the Round 5 account (`reconstruction/two-facts-2083/ACCOUNT.md`) is essential here.

**Claim 1.** With either set of hypotheses, choose the *same* witnesses of `AreBits` for all rows. Then

1. Independent preparations are tensor products and relabellings permute factors. Every existing reading on any group is a quantum effect. Conditioning the other part is precisely the unnormalized Born conditional.
2. On the reconstructed coordinates, `Change` gives exactly the one-qubit channels, `Contact` exactly the two-qubit unitary conjugations, and each extension is unique. All these contacts satisfy `Coherent`. Every `Doing` map is a channel. The equal-size class omits channels on two or more wires.
3. Even using just one perfect recorder per sharp direction as gates, one obtains exact universality on logical wires under the operational conditions of §3.

### Tensor identification

On a chain of $n+1$ cells, the injective real linear map has image exactly the Hermitian matrices. The states span on one side and their images exhaust the densities, whose real span is the Hermitians by spectral decomposition. The unit functional becomes trace. A single cell's sharp states are exactly the pure qubits by preservation of relative boundary. Their exact questions have matrices equal to those rank-one projectors. These projectors span the Hermitians and tensor lists of them span in every size (use a Pauli basis). Joint one-cell probabilities therefore separate all matrices, including signed ones.

Transport any tree to a row with `Labels.rel`. The reading law and `rel_val` make a change of ordering exactly the corresponding tensor permutation, as seen by pairing against every product projector. `val_joint` and `condR_prod` factor the probabilities on independent states, so the same spanning argument gives the tensor product. In particular products linearly span. There is no independent choice of partial transpose at a later cut.

For any existing reading, trace duality gives a unique Hermitian $E$. Applying it and its complement to every pure state proves $0\le E\le I$. On an independent input the conditioning axiom gives $X\,\mathrm{tr}(EY)$. Extend by linearity to get

$$
  \operatorname{cond}_R(E,Z)=\mathrm{Tr}_R[(I\otimes E)Z].
$$

Similarly on the left. This is the state of the **other** system. No state of the read system is specified. An arbitrary menu of group readings need not contain a primitive for each effect. A list of outcomes needs a normalization or coarse-graining law to form a POVM.

### Why the named operations are channels

A real linear Hermitian map has a unique complex linear continuation by separating Hermitian and skew-Hermitian parts. Normalized-state preservation gives positivity and trace preservation. On a spectator $R$, `natural` says every conditional obtained with a product reading on $R$ is transformed just as in isolation. The difference between the given extension and $\Phi\otimes{\rm id}_R$ thus pairs to zero with all product tests. So it vanishes. This is a substantive restriction on operation in the presence of a linked system.

Choose a spectator of input dimension and apply the extension to the normalized maximally entangled state. The resulting positive operator times input dimension is the Choi matrix (up to order of factors). Factoring it as a sum of rank-one positives and reshaping each vector gives Kraus operators, by comparison of matrix-unit blocks. Hence complete positivity (CP). An inverse contact satisfies the same equation by substitution and carries states to states. If $B_j,A_i$ are inverse and forward Kraus operators, all $B_j A_i$ are scalar identities because the identity channel has Choi rank one. Some product is nonzero, hence invertible in equal dimension. Fix that $j$, so all $A_i$ are proportional. Trace preservation gives a unitary. This excludes a transpose even though it permutes isolated densities.

Conversely every one-qubit channel or two-qubit unitary has the required extensions by tensoring with identity. Transport them back for every spectator using `Labels.groups`. The equations including `move` and `part` follow from permutation and conditioning just proved. Thus all such gates satisfy the respective **definitions**, even in a world without controls to select them. Composition, relabelling and fresh product cells preserve the channel property. `Doing` has no deletion constructor. On a single cell it includes every channel by `cell`, but with several wires and equal input and output size it supplies no fresh workspace on those wires. Ancilla-assisted universality below concerns the retained subsystem.

## 2. A strict gap without extra wires

**Claim 2.** On $n\ge2$ cells, $d=2^n$, every `Doing` map from that size to itself has nonnegative real determinant on the Hermitians. Indeed, the number of cells never decreases, so there is no fresh cell. Conjugations, including permutations, have determinant $+1$ by connectedness and orthogonality. A single-cell change contributes its determinant to the even power $4^{n-1}$. Multiply along the word. Use common wire order, or include the final permutation.

Yet the channel

$$
  L(X)=(d\,{\rm tr}(X)I-X)/(d^2-1)
$$

has negative determinant. It is the uniform mixture of the $d^2-1$ nonidentity Pauli strings acting by conjugation (the full Pauli average depolarizes, as seen on each Pauli). It fixes identity and multiplies the odd-dimensional traceless space by $-1/(d^2-1)$. Even approximation in this menu has a gap. For a trace-preserving competitor of nonnegative determinant the straight segment to $L$ crosses determinant zero. The kernel there contains a nonzero traceless Hermitian $X$. Thus the induced trace norm of the difference, already on traceless inputs, is at least $1/(d^2-1)$. Writing $X$ as a multiple of a difference of states gives worst single-state trace **distance** at least $1/[2(d^2-1)]$.

This obstruction concerns one fixed deterministic word. Allowing a shared classical choice of whole words eliminates **this witness** without extra quantum wires, exactly by the Pauli recipe. It does not by itself prove universality of mixtures.

## 3. From recorders alone to exact control

**Claim 3.** Supply operational access to just one calibrated perfect `Rec` per sharp direction, usable coherently on chosen wires and undoable there, plus fresh sharp cells in the indicated states, and finite sequential use with no unmodelled dependence on previous calls. Then every unitary channel can be implemented exactly on logical cells, leaving extra cells in fixed product states. Here and below an overall phase is immaterial. The relative phases of coherently controlled alternatives require a specified implementation. The proof uses the *original* perfect start property. It needs neither access to limit contacts nor a preinstalled continuous group of single-qubit gates.

**A recorder's normal form.** Work in its question basis, with $P_j=|j\rangle\langle j|$. By Claim 1 the interaction is conjugation by $G$. Preservation of the question on every input gives $G^\dagger(P_0\otimes I)G=P_0\otimes I$, hence

$$
  G=P_0\otimes U_0+P_1\otimes U_1.
$$

The perfect outputs $U_0r,U_1r$ lie in the 1 and 0 eigenspaces of a single effect. Consequently $\langle r|V|r\rangle=0$ for $V=U_0^\dagger U_1$. A convex combination of two unit complex eigenvalues is zero only for opposite values with equal weights. Write $Vv_\pm=\pm\lambda v_\pm$, $|\lambda|=1$. Either eigenstate is a blank start in the record sense. The original perfect start followed by the pointer test gives the rank-one branch $P_j X P_j$ on the control, also with an external reference, by taking the partial trace. This does not decide a degenerate update on several control cells.

**An exact half turn.** Run $G$ on the control and $v_+$, then $G^\dagger$ on that control and a different target $U_0v_-$. On input 0 the auxiliary outputs are $U_0v_+,v_-$. On input 1 the same outputs carry factors $\lambda,-\bar\lambda$. Thus the gate on the control is $P_0-P_1$, also inside any entangled input. The unknown phase cancels. There is no postselection, measurement or reset within this circuit. This gives the cell half turns used in Round 5 (`Record.turn` in CellsBasic.lean uses the two calls in reverse order), now as finite gate operations on retained wires.

**Arbitrary gates.** Products of two such turns are

$$
 (\mathbf n\cdot\sigma)(\mathbf m\cdot\sigma)
 =(\mathbf n\cdot\mathbf m)I+i(\mathbf n\times\mathbf m)\cdot\sigma .
$$

Choose two unit axes in the plane normal to the desired rotation axis with the required oriented angle. This exhausts $SU(2)$, hence single-qubit conjugations. Remove $U_0$ on the target of one recorder, diagonalize $V$ by target basis changes, cancel $\lambda$ on control 1. This yields controlled Z and by a Hadamard on the target CNOT. Single-qubit gates and CNOT suffice exactly by finite circuit decomposition [Barenco et al., 1995](https://doi.org/10.1103/PhysRevA.52.3457). One may eliminate a unitary to diagonal by two-level rotations, move each pair of basis strings to adjacent corners by controlled flips along a Gray path, use a multi-controlled single-qubit operation there and undo the path. Controls on zero are conjugated by bit flips. Extra clean bits can compute and uncompute the conjunction of controls. Toffoli uses a square root of X controlled by the second bit, a CNOT first to second, the controlled inverse root, the CNOT again, then the root controlled by the first bit, since $b-(a\oplus b)+a=2ab$. A singly controlled unitary is two CNOTs with single-qubit rotations and a control phase (the cited decomposition).

**Finite versus continuous.** For approximate universality even the axes can be restricted. Use a fixed axis and two more making irrational multiples of $\pi$ with it in perpendicular planes. Powers of each pair product are dense among rotations about the respective normal, giving both Euler axes in closure. One recorder supplies the entangler up to local corrections, now approximated. Inverse calls can also be approximated by positive powers of each fixed unitary by compactness (arbitrarily close distinct powers give a positive power close to identity). Keep the specified sharp starts. A finite alphabet of completely specified deterministic circuits yields at most countably many exact gates. For a fixed register size and positive tolerance the tolerance balls centered on the dense words have a finite subcover by compactness. A uniform finite length therefore exists. Density alone gives no useful rate or efficient compiler.

## 4. What still has to be physically possible

Add fresh clean space of the required size, a terminal sharp readout, grouping outcomes and ignoring unused wires. For finite Kraus families $A_{bi}$ with $\sum A_{bi}^\dagger A_{bi}=I$, the map

$$
 |\psi\rangle\longmapsto\sum_{bi}A_{bi}|\psi\rangle\otimes|b,i\rangle
$$

is an isometry. Pad input and output to common power-of-two size and complete orthonormal bases to obtain a unitary. Measure the label in a product basis and forget $i$. Section 1 gives exactly the requested unnormalized branches. This realizes all finite instruments on cell registers, and on smaller subspaces given the ability to encode and retain those subspaces. It also realizes POVMs and preparations. Trace-decreasing operations are individual outcomes with a failure completion. A sequence with classical feedback requires conditional control or the corresponding coherent circuit with a final record. To hand off an intermediate state, remote conditioning must describe what the next experiment actually receives.

So formal existence is stronger than state geometry alone. Even `Doing` permits the dilation **before** terminal readout. A laboratory claim additionally needs realizable calibrated gates and starts, wiring, workspace, repeatable use of the same maps on all reachable contexts, and operational readout or disposal. Physical availability of every real setting, reset or indefinite renewal has not been shown. No additional premise about OI is adopted.

## Reproduction

Run `OPENBLAS_NUM_THREADS=1 python3 -I -B cells_check.py` here (author run CPython 3.12.14, NumPy 2.3.5). Seed 2088 gave 512 complex recorder choices, both input columns, both branches, auxiliary output factors, wrong-eigenvalue control and controlled Z. Also checked the complete 16-dimensional Pauli basis for the equal-size example with 15 nonidentity Paulis, a local extension sign and the Bell partial transpose. Exit 0, maximum allowed absolute error $2\cdot10^{-12}$ per check. This is sampled floating-point corroboration, with the finite matrix examples evaluated directly. The arguments above establish the general statements.

## 5. Which controls are really needed?

The independent derivation suggests two alternative sets of supplied primitives, neither included in the other. Both suffice for the same logical unitary operations. Use the notation of §3 and denote $H_n=P_0-P_1$, $D_\pm=P_0\pm\lambda P_1$ at each available axis. The forward eigenstate kicks are $D_\pm$. Even a common mixed perfect start in the record test would have to be pure, since the two output states have equal rank and orthogonal supports in two dimensions.

**One inverse kick.** With the family of forward gates, one inverse $D_+^\dagger$ at one direction $a$ suffices. It supplies $H_a$ by pairing with $D_-$. For $b\perp a$, conjugating $D_+(b)$ by $H_a$ interchanges the projections and yields $\lambda_b D_+(b)^\dagger$. Obtain $H_b$. For any remaining direction take a $b$ perpendicular to both it and $a$, then repeat. A preexisting half turn alone works in place of the inverse.

**Two forward recorders and feedback.** Even just the recorders on two perpendicular control axes suffice with adaptive sharp testing and setting-dependent fresh preparations. For one recorder let $u=U_0r,\ v=U_1r$ be the orthogonal pointer outputs at the perfect start. Measure the pointer in $(u\pm e^{-it}v)/\sqrt2$. The branches on the retained wire are $(P_0\pm e^{it}P_1)/\sqrt2$. Now use the same forward gate on a fresh eigenstate $v_\pm$ chosen by the sign. Both branches give $(P_0+\lambda e^{it}P_1)/\sqrt2$ up to independent environment factors. Arbitrary axial rotations follow. Euler rotations on the two axes and one forward entangler give §3. The adaptive eraser replaces gate settings by measurement settings and one intervening classical choice. It presumes actual remote conditioning and no hidden copy of the record. An unrestricted adaptive measurement supply is a physical resource.

In fact, one such forward recorder suffices if either target block $U_j$ sends the control axis to a nonparallel axis under the identification of wires. Supply a fresh control eigenstate $j$ to realize that block on a data target. Once all axial rotations are available, so is $U_j^\dagger$ up to phase. In a Z-Y-Z Euler decomposition, interchange and negate the two outer angles and conjugate the middle Y rotation by a Z half turn to reverse it. Thus the inverse is a Z rotation times the same block times a Z rotation. Two nonparallel rotation axes generate every rotation exactly. For example conjugating the second axis around the first gives a third independent direction. The product of the three one-parameter rotations has surjective differential at zero, so the generated subgroup is open, hence the whole connected group. This is a sufficient condition, with no claim that other single gates fail.

### A discontinuous calibration counterexample

Replace perfect recording by success within any positive tolerance, uniformly in the control direction. Keep **exact** preservation of each control question. In a menu of finite coherent words with independent arbitrary fresh states, inverses, permutations, terminal tests only on discarded wires, grouping and discard, without postselection or result-dependent routing, this need not permit even one exact deterministic traceless unitary on a fixed retained qubit. No intermediate feedback is claimed here.

Fix an extension of the 3-adic valuation to $\mathbb C$ with $v(3)=1$. For existence choose a transcendence basis over $\mathbb Q$, use the minimum coefficient valuation on polynomials (multiplicativity by reduction of primitive polynomials), pass to fractions and use the valuation extension theorem for algebraic extensions. Nonzero elements have rational value since at least two terms of a polynomial equation must tie for minimal value. This algebraic device needs no relation to complex conjugation or physical distance. Write $\mathfrak m$ for the maximal ideal of the valuation ring. For each axis independently take a sufficiently large integer $k$, $t=3^k$, and use

$$
 z=(1+it)/(1-it),\qquad G=P_0\otimes I+P_1\otimes\mathrm{diag}(1,z).
$$

The ready state $|+\rangle$ and X reading give errors 0 and $1/(1+t^2)$. Both $z-1$ and $z^{-1}-1$ have valuation $k$ since $v(i)=v(2)=0$. Choose $k$ large enough to offset every negative valuation of a nonzero entry of $P_1$ strictly, and meet the same ordinary tolerance for every axis. Thus both gates reduce to identity modulo $\mathfrak m$.

A finite circuit matrix $C$, with data input and desired output ordered first by separate permutations, reduces to a wire permutation. Its first-factor partial trace reduces to a permutation times 1 or 2. Indeed summing over that index deletes it from its cycle, contributing 2 just when it was fixed. The determinant of $\mathrm{Tr}_1 C$ is therefore nonzero. But a deterministic retained unitary $H$ would give
$C(\psi\otimes r)=H\psi\otimes s$
with a common unit $s$, by purity and linearity on a basis and its superposition. For mixed auxiliary inputs use any positive-weight pure component. Move all disjoint fresh supplies to the start and defer deletions to the end. Taking the first-factor trace gives $(\mathrm{Tr}_1 C)r=(\mathrm{tr}H)s$. This rules out traceless $H$ even with arbitrary fresh ket coordinates. Mixing words cannot implement a pure unitary channel unless each contributing word does.

This countermodel concerns **loosening perfect recording**, outside Round 5. It does not rule out arbitrarily accurate approximation. The selection of settings uses choice, with no measurability, continuity or autonomous programming guarantee. A continuous response law or nonterminal feedback is a distinct case. The mathematical construction is preserved to show why uniform accuracy by itself needs a synthesis analysis.

**Two ways to break the example.** Postselect on a pointer bra orthogonal to $r+Vr$, where $r=|+\rangle,\ V=\mathrm{diag}(1,z)$. This gives a nonzero multiple of a half turn. More strongly, with feedback take $p=1/(1-\operatorname{Re}z)$ for $k\ge1$ and $r=(\sqrt{1-p},\sqrt p)^T$. Now $s=1-p+pz$ is purely imaginary. In a suitable read basis $r,Vr$ have coordinates
$(\sqrt{1-p},\sqrt p)^T,(-\sqrt{1-p},-\bar z\sqrt p)^T$.
Such a basis exists since the Gram matrices agree by $s=-\bar s$. The first branch gives the half turn and the second gives $P_0-\bar z P_1$ up to the branch weights. One forward call with target 1 in the second branch makes the same half turn deterministically. Thus the feedback restriction is essential for this example.

## 6. Exact classification for one forward recorder

**Claim 4.** Use just one calibrated perfect forward recorder $G=P_0\otimes U_0+P_1\otimes U_1$ on any ordered pair in a common wire basis. Grant arbitrary fresh **individual** pure qubits, wire permutations, destructive single-qubit projective readings and classical feedback. No other gates, correlated resource states, postselection or encoded output. The unknown qubit may be entangled with a spectator. Choose one surviving physical output wire even adaptively. All bases are fixed. Relabelling computational levels for free or accepting an uncorrected Pauli frame would be different tasks.

* At bounded finite depth, exact deterministic universal unitary control is possible **if and only if** $U_0,U_1$ are not both diagonal in this basis. In the diagonal case only diagonal single-qubit unitary channels are possible.
* Allowing almost-sure termination with finite mean calls suffices in **every** case. These are ideal circuit claims with arbitrary preparations, measurement settings, and no clock deadline in the second case.

**Construction.** Section 5 gives arbitrary Z rotations by one adaptive erasure and a forward eigenstate kick. Transfer an input onto a fresh target by using a perfect start $r$ and reading the original control in X. If $W$ has columns $U_0r,U_1r$, the resulting maps on kets are $W Z^j/\sqrt2,\ j=0,1$. Choose $r$'s unit Bloch vector perpendicular to the Pauli axes of $V/\lambda$ and $U_0^\dagger ZU_0$. This makes both columns orthogonal and both balanced in the computational basis. Every such two-by-two unitary equals $D_L H D_R$ with diagonal unitaries and ordinary Hadamard $H$, by removing row and column phases. Cancel these phases before and after the transfer. Thus a fair sign gives $H Z^j=X^j H$ on a new wire. These branch scalars are independent of the input even with references.

If a target block moves Z off its axis, §5 already gives exact control. Otherwise each block is diagonal or anti-diagonal. Any anti-diagonal block supplies X with a prepared control and diagonal corrections. This corrects the transfer, so H and arbitrary Z rotations are available. In all successful cases §3 turns the original entangler into a controlled Z. Fresh-wire transfers can be used on one part of a larger computation by updating its wire label.

**Why both diagonal blocks fail at bounded depth.** Suppose a unitary channel can take a ket with nonzero amplitude on 0 to $|1\rangle$. Every nondiagonal one-qubit unitary has such a ket. Follow one branch with that input. Mark each fresh ket equal to $|1\rangle$ up to phase as frozen. A frozen wire stays factored in that basis state on this branch for **every** input, since all nontrivial gates are diagonal. There is initially a nonzero coefficient of the string with all frozen wires 1 and all other wires 0. Diagonal gates and permutations preserve it. Each fresh wire extends it with a nonzero factor. At a destructive reading, fix the same string on all surviving wires. The measured wire then has a nonzero vector of coefficients. Choose a measurement result having nonzero overlap. The invariant persists even with adaptive gates and output choice. A finite tree therefore has a positive-probability terminal record with that coefficient. Any nonfrozen output then has positive chance of 0, contradicting the promised answer. A frozen output cannot be chosen on that record either. In a deterministic unitary channel every refined Kraus matrix is proportional to the same unitary by Choi rank one. A nonzero record with output fixed at 1 cannot implement such a matrix. This rules out the proposed channel. The proof depends on individual fresh wires, destructive local readings and a bounded tree. It does not assume a fixed output index.

**Removing the fixed deadline.** Two transfers multiply to $X^{j_2} Z^{j_1}$ up to the normalization. Correct the Z sign on the left, which changes at most a global phase. This gives I or X with known fair sign. To implement X, repeat on the identity result. After $m$ blocks the continuation probability is $2^{-m}$, with mean two blocks. This supplies the missing correction for H and thus exact finite expected cost per desired finite circuit. Truncating that X routine after $m$ blocks with identity fallback incurs exactly $2^{-m}$ half diamond error against X, witnessed on 0. The unbounded all-continue path is exactly where the finite impossibility argument ceases to apply. This construction does not establish indefinite apparatus renewal in an embedded world.
