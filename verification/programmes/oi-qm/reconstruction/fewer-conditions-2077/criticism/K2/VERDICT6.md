# K2 verdict, sheet 6
OWN6.md was fixed first (sha256 69bba7e5...), then R8/PROOF.md, Hidden.lean. K1's OWN7/VERDICT7 not read. No statement could be broken.

| No. | Verdict | Reason / exact change | Layer | Known? (memory) |
|---|---|---|---|---|
| 1.25 | **CONFIRMED** | Own identical proof: after a record from r or r' the pair is a mixture of products, so H=0; averaging the partner gives S_a = 2D_a-1, that is -1 on H. "H=0 on products" is no premise: products are bilinear, their span has dimension (d+1)^2, H is the complement that joint readings miss | paper; Lean `flip` (the premises "record => H=0" and "equal mixtures" are inputs) | don't know |
| 1.26 | **CONFIRMED WITH CHANGE** | d odd: d half turns about perpendicular axes look like nothing and act as -1 on H. **Only this one instance of (N) is used.** d even: say "all H are odd under orientation reversal of cell 1 (and of cell 2, if it can be recorded too)"; "exactly" isn't shown, and existence only for d=2 | paper; Lean `odd_no_hidden`; own exact check d=2..7 | for quarter/half turns in quantum bits i·j·k=-1 is standard; this use don't know |
| 1.27 | **CONFIRMED WITH CHANGE** | d odd: pair tomography, then the known classification gives d=3; 5, 7, ... excluded. d even: C* + (N) = NC0, then 2.12 gives d=2; 4, 6, ... excluded, **resting on T18**. Add the entries below | paper + cited theorems | don't know |

## Entries to add
- (N) for composed laws, inverses and limits, and for procedures with fresh partners.
- Supply of fresh partners in sharp states; partner states mix (affine); only one- and two-cell laws; at least one reversible record contact on every edge of the graph; reversible on the whole pair body.
- The "linked" clauses of (Rec) needn't be assumed. "A pair stays a pair" gives, for each result on cell 2, a free cell beside a fresh partner; so the visible part is unchanged at w, and the statistics of e_a are kept. (N) then gives "the whole pair is unchanged at w". R8's (N1) follows in the same way. So (Rec) may be stated for a free cell only.

## Is (CU)+(N) local tomography in other words?
**No.** Local tomography implies both; the real pair satisfies both without it. (CU): support v x R^2, there <y y>=0. (N): a real channel that fixes everything visible fixes y y.
- (CU) is tomography restricted to states in which one cell is sharp: "a sharp cell isn't linked".
- (N) is faithfulness of laws: it says nothing about states.
- Together with Rec they give tomography exactly when d is odd.
**Gain over NC0 and 2.12:** clause 2 of NC0 (C*: no turn has a covert effect) is replaced by (CU). C* is a statement about all turns on all linked states; (CU) speaks only of sharp cells and can be refuted in one experiment. Clause 1 stays, as (N). The ball and the turns are conclusions as well. The number of premises isn't smaller: one is exchanged for a weaker-looking, more familiar one. Independence in the other direction (C*+N => CU?) isn't shown; under the full list both hold.
**Where hidden numbers are cut:** (CU) at the record, (N) at the identity. They must not be called consequences of "nothing hidden from an observer".

## World violating only (CU)
d=2: complex pairs read only in discs, each pair with its own hidden imaginary unit (D, E2b). Record contacts = real controlled reflections, reversible, for every question. A law invisible in the readings commutes with all real 4x4 matrices, so it is a phase: (N) holds. A pair stays a pair, any number of cells. (CU) fails: |0> x (cell 2 with hidden y = +1) has a sharp cell 1, looks like |0> x (centre), and isn't it. There half turns leave the number 1 x y unchanged (checked). For d=3 the quaternionic pair also fails (CU), but it fails "stays a pair" too, so it's no clean witness.

## Most serious objection
The chain is now: exact questions, switchable reversible records, a sharp cell is unlinked, no covert laws, context independence, connected graph. All six are true in quantum theory and natural, but chosen with it in view. (Q) and "off" carry most of the structure. For even d the result rests on round 1's T18, for odd d on Masanes et al. "Fewer assumptions" isn't shown; "no assumption of roundness, turning, dimension, local tomography or complex numbers" is.

## Exact wording
1. A cell answers exact yes/no questions: every boundary state is the unique certain "yes" of one of them, with a unique opposite; fair mixtures of opposites are all the same state.
2. Each question can be recorded in a fresh like cell, without changing its statistics; the contact is reversible and does nothing when the partner starts in a suitable sharp state.
3. A cell in a sharp state isn't linked: the pair is that state times a state of the other cell.
4. A procedure that looks like nothing in all joint readings of single cells does nothing.
5. At every time, whatever is read elsewhere, a pair is in an ordinary pair state and its laws act on it in the ordinary way. Only one- and two-cell laws; contacts connect all cells; all states come from products.
6. Then for three or more cells the theory is exactly that of n real or of n complex quantum bits: density matrices, trace rule for the available readings, all SO(2^n) or SU(2^n) laws up to limits.
7. Roundness, turning, the number of parameters, continuous laws and local tomography aren't assumed. In the complex case local tomography follows.
8. Three sharp questions on one cell, pairwise agreeing with probability strictly between 1/4 and 3/4 (sharpness checked), decide for the complex theory.
9. Conditional uniqueness theorem. None of 1-5 is derived from the observer being inside; no law is shown to enforce them. Known classification theorems are used; Lean covers algebraic cores only.

Lean: Hidden.lean recompiled, clean, standard axioms, no sorry. `free` in `odd_no_hidden` is premise (N) as a hypothesis, not proved. Program: k2f.py.
Label: 1.25 necessity (from Rec+CU); 1.26 necessity; 1.27 uniqueness up to real/complex, conditional.
