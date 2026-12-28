# L: literature and theorem comparison (primary sources read 27 Dec 2026; places in SOURCES.md)
"Same worlds" = same solutions from other premises. LT = local tomography (joint local statistics fix the pair). C** and L1, L2: see PROOFS.md.

## Result 18 (ball cells, C*, connected compact pair group, one non-local law ⇒ real or complex pair)
| Paper | Assumptions | Conclusion | Relation to T18 | Place |
|---|---|---|---|---|
| Masanes, Müller, Pérez-García, Augusiak 1111.4060v4 | LT; Roundness (strictly convex cell); Continuous Reversibility; only product readings of products must be ≥0; one-cell group = ANY transitive group | Thm 1: d≠3 only local laws. Thm 2 (quoted from 1110.5482): d=3 gives local, SU(4) or partially transposed SU(4) | **Implies the d=3/d≥4 half once E is gone.** Its LT is strictly stronger than C* (real pair: C* yes, LT no); its cell group is more general than ours | Sec. II.B, III.C |
| De la Torre, Masanes, Short, Müller 1110.5482v1 | qubit cells, LT, n systems, connected group, all local unitaries | Thm 1 (generator form), Thm 2: one continuous interaction between identical qubits ⇒ all of n-qubit quantum theory | Implies ours for d=3 with E empty; goes further (n cells). Its three-cell step also excludes the mirrored pair, which ours leaves open | Thms 1, 2 |
| Krumm, Müller 1804.05736 | ball d≥2 with SO(d), n cells, no signalling, LT, closed connected group | Thm 1: d≠3 ⇒ only one-cell gates | Extends the d≥4 exclusion to any n, under LT. It leaves dropping LT open and notes that the real (d=2) and quaternionic (d=5) composites are "extremely special" | Thm 1; Conclusions/App. B |
| **Höhn 1412.8323; Höhn, Wever 1511.01130** | Rules 1–4: N bits at most; complementarity; information preserved; continuous evolution, and **every** consistent evolution realised. Background: Assumptions 1–9, among them "composite questions are iterated connectives of individual questions" (Def. 3.5) | "D1 = 2 or 3" (Thm 5.6); two solutions only, rebits and qubits, for all N (Claim). LT (Principle 6) removes rebits | **Same two worlds, logically different premises.** Def. 3.5 plays the part of C*. They need the bit limit and all evolutions; we need balls, all turns and one law. They get all N, we get pairs. The rebit proof is cited as "in preparation / to appear"; I didn't find it published | 1412.8323 Sec. 3.2, 4, Thms 5.6–5.9; 1511.01130 Sec. 2 |
| Dakić, Brukner 1307.3984 | d-balls, pair state (x,y,T,**Λ**) with "global parameters", LT NOT assumed; rotation-invariant pair interaction must generate one-cell turns in the large-magnet limit | only d=3; for d>3 three-body or higher needed | **Overlooked predecessor of "hidden pair numbers + balls".** Independent of ours (real pair fails its closeness; label-type worlds). In its d=3 appendix the couplings to Λ are set to zero only as "the simplest case"; our Theorem B settles the analogous step under C* | Sec. I, III, VII, App. E |
| Hardy, Wootters 1005.4870 | bilocal tomography + counting | K=(N^r+N^s)/2; real theory is bilocal | Different: counting only, no dynamics | Sec. 4–6 |
| Dakić, Brukner 0911.0695; Masanes, Müller 1004.1483; Müller, Masanes 1206.0630 | LT + reversibility + subspace or direction-bit axioms | quantum theory; d=3 | LT strictly stronger than C*; also derive the BALL, which we assume | Axioms 1–3; Req. 1–5; Post. 1–4, Thms 1–3 |
| Barnum, Müller, Ududec 1403.4147 + Barnum, Hilgert 1904.03753 | single system: spectral + strongly symmetric | simplex or simple Jordan state space (third-order postulate superfluous) | Independent. Applied to the PAIR body it would replace "ball + G": real, complex and quaternionic composites, then C* cuts out the last | Thm 23; Thm 1.1 |
| **Baldijão et al. 2602.16280 (Feb 2026)**; Centeno et al. 2407.21688; bilocal classical theory | general theories without LT; "holistic subspace" and its projector | hidden part alone is useless for Bell violation, steering, teleportation; local laws that touch it give dense coding and data hiding | Same objects (E = holistic part). They already distinguish theories in which local operations act on it (bilocal classical, real) from those in which they never do (MBCT). **That distinction is C\*/C\*\*, without a classification** | Defs 5–9, Props 6, 9, 10; Sec. VII, Ex. 1, 3 |

**Already proved elsewhere:** d≥4 excluded and d=3 ⇒ quantum pair, given LT; that rebits and qubits are the two solutions of one short list. **Not found:** C* as a premise; the proof that for d≥3 invariant hidden numbers can't couple (Theorem B); for d=2 at most one (Theorem A); the short second-order proof without the classification of sphere groups (it covers SO(d) only). Not found isn't new.

## Result 19 (every one-cell motion keeps a non-constant reading ⇔ d odd)
| Paper | Assumptions | Conclusion | Relation | Place |
|---|---|---|---|---|
| Barnum, Müller, Ududec | **injective linear** map generator → conserved non-trivial observable | on balls: exists iff d=3, for every transitive group | Premise strictly stronger, conclusion strictly stronger (d=5: ours holds, theirs fails). The only case T18 needs, d=2 excluded, is computed there explicitly. **T19 has nothing new beyond the weaker premise** | Def. 30, Thm 31, Lemma 34 |
| Barnum, Wilce 1202.4513 | Jordan cells + LT + one qubit | complex quantum theory | independent route to "complex" | abstract, Sec. 1 |

## Result 4 (an undoable record gives S ≥ 2√(1+V²))
| Paper | Assumptions → conclusion | Relation | Place |
|---|---|---|---|
| Richens, Selby, Al-Safi 1705.08028 | every system decoheres to a classical one, classical reversible dynamics lift ⇒ entangled states or classical | Independent, qualitative; no Bell value. World: four-state cells | Defs 5, 6; Thm 1 |
| Stevens, Busch 1311.1462 | "uniform universal steering" ⇒ bound 2/λ_opt reached, λ_opt = joint measurability of one system | **Nearest.** For a disc or ball it gives 2√2. T4 at V=1 builds the needed steering from recording and undoing; V<1 isn't covered there | Thm 1 |
| Oppenheim, Wehner 1004.2507; Barnum et al. 0910.3952 | uncertainty + steering, or local quantum + no signalling ⇒ size of Bell value | Our ceiling 2√2 is of this kind, not new | main text |
| Brukner 1804.00749; Bong et al. 1907.05607 (abstracts) | undoable observers + shared entanglement ⇒ no observer-independent facts | different: entanglement put in | abstracts |

Possibly original: the value as a function of V, with an arbitrary device.

## Result 21 (S² + 4D² ≤ 8)
| Paper | Statement | Relation | Place |
|---|---|---|---|
| Toner, Verstraete quant-ph/0611001 | S_AB²+S_AC² ≤ 8, any quantum state, **same** settings of A | implies ours in quantum theory if D is along one of A's settings (two equal settings give S_AC=2D) | Thm 1 |
| **Cheng, Hall 1610.09302** | the same for a qubit A with **different** settings | **implies the whole quantum case of T21 in one line** (equal settings, S_AC=2D) | Eq. (1) and "Strong general monogamy relations" |
| Toner quant-ph/0601172 | no signalling: \|S_AB\|+\|S_AC\| ≤ 4 | weaker bound, weaker premise | abstract; Toner–Verstraete p. 2 |
| Sainz et al. 1505.01430 | assemblages: one quantum party, others only non-signalling; post-quantum ones exist for three | **For d=3 this is exactly the premise of T21.** So T21 bounds all non-signalling assemblages, and K1's world (2.165 twice), read in a plane of the 3-ball, is a post-quantum assemblage, since it breaks Cheng–Hall | Eqs (2), (3) and following |
| Reid 1310.2729; Kurzyński et al. 1010.2012 | monogamy from the uncertainty relation given both others' results | same proof idea, steering variances instead of S and D | Results 1, 3; abstract |

I found no earlier statement for balls without quantum theory. Suggested wording: "the part of Cheng–Hall that survives when only A's conditional states are quantum".

## What shortens the chain or removes a premise
1. **UNEXPECTED (L1):** let C* cover every one-cell law, not only proper turns (C**). Then d=2 drops out: in the real pair a one-cell reflection is reached continuously by pair laws and flips the hidden number. **T18 + C** gives the complex pair without readable energy.** Price: given the rest, C** is equivalent to local tomography. So the choice real/complex = "do reflections count?". One published ingredient (2602.16280, Ex. 3); author's proof plus exact check.
2. **C\* can't be dropped (L2):** the pair of quaternionic bits (d=5; pair = real 16-level quantum theory, 36+100 numbers, G=SO(16)) meets all other premises, with cells that hide nothing themselves. Exact check.
3. "Ball" can be weakened to "strictly convex + continuous transitivity" (1111.4060 III.C). Then the turn group may be smaller than SO(d) for even d or d=7; T18 isn't proved there (LT case: Thm 1).
4. Many cells: with d=3, 1110.5482 Thm 2 finishes everything **if** joint local statistics fix n cells. T18 gives that for pairs only. That is the exact remaining gap.
5. Premises we under-reported: connectedness (all of them state it); identical cells; that a cell's sharp readings are all available while linked. Of theirs, "products exist" is argued from "every one-cell state occurs in a pair" (1111.4060 III.B, terse).

## Limits
Reading was targeted at statements, assumptions and nearby text, not every proof. Searches (12) can't prove novelty. Statement on Stevens–Busch V<1 rests on their theorem, not on the whole paper. L1 and L2 have no critic yet.
**Most valuable next step:** a critic on L1; then ask for a physical reason why a pair law that looks one-cell to all joint readings should act on nothing else, since that single statement carries C*, energy and the choice of complex numbers.
