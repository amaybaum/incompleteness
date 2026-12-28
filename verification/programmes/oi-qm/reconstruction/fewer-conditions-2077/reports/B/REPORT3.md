# B, third stage
Own work, not criticised. PROOFS3.md; Lean B3.lean (clean; propext, Quot.sound); exact chk5.py.

## 1. CU can be replaced by C1p when the number of questions is odd (UNEXPECTED)
**Theorem T1.** (Q) + (Rec) for linked cells + C1p for selected pair states + N1 (a sequence of half turns that does nothing to a free cell does nothing to a linked one). Every hidden number feels proper turns of at most one of the two cells. **If d is odd, there are no hidden numbers: joint local readings fix the pair.** For every d: C*half => C*. Label: sufficiency.
Not used: CU, reversibility, strong symmetry, C2p, continuity. C1p is weaker than CU. Idea: after records on both cells all is certain, so (1+S'_b)(1+S_a)=0 on hidden numbers; three perpendicular half turns then give h=-h.
**CU itself can't be derived** from Rec, repeated records, reversible contact, C1p, C2p:
| World | Rec for linked cells? | What it violates |
|---|---|---|
| quaternionic pair, d=3 | **yes**, reversible, with partner states in a real disc | CU and N1: three half turns do nothing to a free cell and reverse all 12 hidden numbers. (Partner a full ball with Bell states: falls by D's E1) |
| complex pair read in discs, d=2 | yes, any number of cells | CU only (and C*half, HALF). So d=2 still needs CU or C*half |
| private sign | yes, but then C1p fails for selected states | C1p |
| d=5, SO(16) | none that respects the pair body | T1: its numbers feel both cells' turns |

## 2. Odd instead of even
**HALF: "the half turn is some one-cell procedure done twice".** For a ball exactly equivalent to d odd (proof: determinant). Fails for the real bit, where the half turn is a reflection. Neither reversibility nor continuity is in the premise.
| Statement | real | complex | |
|---|---|---|---|
| HALF | fails | holds | selects; also follows if the half turn is reached by a continuous repeatable process |
| GRAD: a reversible record contact of the pair is built up gradually by reversible pair laws | **fails** (every such contact has determinant -1) | holds | selects, but a third real bit as bystander evades it |
| switching gradually from off to record by turning the partner | holds | holds | useless |
| records of a and a' do the same to the cell | holds | holds | useless |
| recording can itself be switched by a third cell | holds (real Toffoli matrix) | holds | useless |

**Resulting list (conditional, uses R7 and R5):** (Q) + (Rec, reversible, linked cells too) + C1p + N1 + HALF + "a pair stays a pair" => n complex quantum bits, n>=3 as in R8. "Three questions", CU, C*, local tomography are gone.

## 3. Table (HL, Q3, O16 (d=5), RP, SR, QP as in REPORT2; X = excluded)
| Condition | HL | Q3 | O16 | RP | SR | QP | Reason |
|---|---|---|---|---|---|---|---|
| CU | X | X | X | – | X | X | a state with cell 1 sharp and a hidden number exists in each: branches a⊗b, a⊗b2; j-part; (1+g3)(1+g1g2h1h2); stored page |
| Rec+C1p+N1 | X | X | X | – | X | X | T1 (all d odd, with hidden numbers) |
| N1 alone, natural half turns | – | X | – | – | – | – | product of half turns: covert only in Q3 (conjugation by i) |
| HALF | – | – | – | X | – | – | d odd in all others |
| GRAD | ? | ? | ? | X | ? | ? | only RP worked out |

## Attack
(Rec) carries the most: "off" must hold for the whole linked pair, which already is a no-covert condition for one partner state. HALF is as good as "odd" and was looked for with the real bit in mind; its merit is that it is a statement about procedures which a single cell can test. N1 is needed (Q3). The d=2 branch is not improved.
Known? Quarter turns as square roots of the phase flip are standard; T1 and HALF as selectors: no source known to me.
**Next step:** derive "off for linked cells" from "off for free cells" plus N1, or show a world where it fails.
