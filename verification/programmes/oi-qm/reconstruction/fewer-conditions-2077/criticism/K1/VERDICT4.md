# K1, verdict on sheet 4 (OWN4.md fixed before R6 and B were opened)

| No. | Verdict | Reason, exact change | Layer | Known? (memory) |
|---|---|---|---|---|
| 1.16 | CONFIRMED WITH CHANGE | Two independent proofs: R6 (each run lives in qubits) and mine: cell = levels C + C^m, z=1-2P, x(v)=\|0><v\|+\|v><0\|, gate = (-1)^(P1P2). **Say:** (a) the world is ordinary quantum theory of (m+1)-level systems read only through 1+2m of their numbers; (b) the contact may even be **continuous**: exp(i theta P1P2) also keeps the joint local readings closed (checked d=3,5,7), so "reversible contact" can be strengthened to "continuous interaction"; (c) d=3 is included, there with z-turns only; (d) "fixed by joint local readings" holds by dropping all other numbers | Paper; R6 random runs on exact rationals; my check numerical | This use not known to me; consistent with Masanes et al., who assume transitivity on pure states |
| 1.17 | CONFIRMED WITH CHANGE | Same proof found independently (Choi state read by the laws of 13,34,24, whose tree gives SU(16)). **State:** Phi_g is defined on products only and need not compose (Phi_gh != Phi_g Phi_h); the partner laws act the same on readings when combined with cells 1,2; ordinary quantum partners are assumed | Paper | Choi argument standard; use on a pair with hidden numbers not known to me |
| 1.18 | CONFIRMED WITH CHANGE | Proof right: "do nothing" is a real combination of read-and-replace. It needs OP to include "do nothing" and mixtures, and **C1p'** as well: the statement must name both. Label world: OP in B's sense holds, C1p' fails, so C1p' isn't decoration | Paper | Idea as in local process tomography; literature to be checked |

## Correction to my own OWN4
I used "replace the cells by independent fresh ones" and no C1p'. That is a stronger OP: there the label world fails OP. In B's version the exchange is a law of an ordinary pair and labels may stay behind; then C1p' is indispensable. Two valid versions:
(A) OP for laws of ordinary partners + C1p' (B); (B') OP including physical replacement by independently prepared cells, no C1p' (mine). Both give "no further numbers". 1.17 isn't needed for either.

## Judge
**OP is strong, and equal in strength to the result.** Local tomography of pair 12 => OP trivially (same visible effect = same effect) and => C1p' (pure cells force the product). Conversely OP + C1p' => local tomography. So given the setting: OP + C1p' <=> no further numbers.
**Circular?** Not in form: OP speaks about standard procedures of ordinary partners, not about states of 12 or its laws, and the step to all laws of 12 is real. In content OP already says that hidden numbers of 12 react only to what is visible of a procedure; "do nothing" is one of the procedures, and that instance carries the whole proof.
It is operational non-contextuality for transformations, applied to hidden numbers. An observer can refute it, not confirm it. "We derived the absence of hidden numbers" would be wrong; "traded" is right.
**What 1.17 adds without OP:** a genuine consequence. Beside ordinary qubits, laws of any pair look completely positive on products; at first order they look unitary. This excludes the quaternionic pair, not labels.
Both concern d=3 only and assume that quantum pairs already exist: "a pair with hidden numbers can't live among ordinary qubits", not "the first qubits are quantum".
**Is 1.16 trivial?** Once seen, yes; useful, yes. It refutes "round exact cells + local tomography + interaction => three". It isn't a rival to quantum theory, since it embeds in it. So it shows necessity of free turnability **for the number 3**, not for quantum theory as such.
It doesn't show that ALL turns are needed: a smaller transitive group may do (Masanes et al. cover that with a continuous group). It also doesn't contradict 1.13: the gate commutes with U(m), so g(turns)g^-1 gives nothing new.

## Most serious objection
OP, NC with reflections, EO+OWN and C*_3 + independent composition all reach "no further numbers" with premises that, in their setting, are as strong as local tomography. That is one insight in four wordings, and the summary should count it once.
Labels: 1.16 necessity by counterexample; 1.17 necessity; 1.18 sufficiency, conditional. No enforcement.

## Exact wording
1.16: "Round cells with exact outcomes, local tomography, a reversible, even continuous, contact and full Bell violation exist for every odd number of parameters if the turns of a cell keep one axis fixed (and respect a complex structure on the rest). These worlds are quantum systems with more levels, read incompletely. The number three needs the assumption that every sharp state can be turned into every other."
1.17: "If two partners form ordinary qubit pairs with its cells (13, 24) and with each other (34), every law of a pair, whatever numbers it hides, looks completely positive on product states."
1.18: "If, in addition, pure cells force the product also given results on the partners, and procedures that are the same by the quantum rules act the same on the pair, then the pair hides nothing. Together these two premises are equivalent to local tomography of the pair."
