# Check of C/WHOLE.md (critic: D)
I derived W1 and W5 from the wording before opening the file. `whole.py` reruns as stated; my tests are in `chkC3.py`.

**What "content" means.** Three things must be kept apart:
- *Bits of dependence* I(x;λ), averaged over evenly drawn sign states: W1.
- *Number of hidden states* H, a count of supports: W3.
- *Bits per cell*, assuming λ sits in the cells: W2.

A λ containing the preparer's notebook meets W1 trivially; the point is that later answers must *use* it.

**W1. Right.** All steps hold: orthogonal states share no λ; factor 4; odd diagonal and even off-diagonal entries (checked for N=8, 16, 32); rank; table. Changes:
- *Free tests are essential.* "Question independent of λ given x" is too weak: it holds if the question is always "undo x". Step 1 needs that after preparing y the test for x can also occur. Say: every test has positive chance after every preparation, whatever λ.
- *Exactness is essential to this proof.*
- "Every group must depend on 0.19·2^n bits" holds for the *family* of all 2^N sign states, not for a group with a short history.

**Conditions or target?** The proof uses three facts: all sign states can be made, those at distance N/2 are perfectly distinguishable, and each can be undone exactly. The file reads these off the quantum answer, which the theorem supplies. So W1 follows from the conditions only *through* the theorem; quantum theory is the target. Say so in the first line.

**W2. Right.** 14.7 bits against 12 at n=6, whatever the law.

**W3. Right.** I rebuilt it: Turán gives |A|² <= a(|A|+2e) in each level set, and Cauchy–Schwarz the stated form (300 random cases agree). It bounds H, not I(x;λ).

**W4. Right with changes.**
- Lower bound: probably improvable. A sign pattern on m cells needs only about 2^m/m contacts if enough blank cells are at hand (Lupanov, from memory). Then T contacts already force order T·log T bits, matching the list.
- "Saturates near 2^n" (the summary's wording) is safe only for the *lower bound on bits*. Known exact simulations use order n·2^n bits on average (Massar and others, from memory). The *number* of hidden states never saturates: supports of different states are never nested, so M preparable states need at least about log2 M hidden states, and M grows without end.

**(b) Candidate. Right with a real change.**
- The law is one-to-one, and undoing the *whole* group restores (ψ,y) exactly. But the order "in which cells became memory" is part of the state and is missing from it.
- **Undoing one record changes others.** Take two independent fair records m1, then m2 (with a copy). Undo m1 by acting on its own two cells only. The actual value of m2 then flips for **half of all y** (computed), with its copy, and with nothing touching either. The "0 of 3,000" test never undoes an earlier memory.
- No one inside notices: all copies change together and the chances stay quantum. So the candidate meets the conditions as *statistics*, but not "a record stays while another is undone" for actual values.
- *Repair (not worked out):* let y move too. The chance of each m2 value is unchanged by the undoing, so an even-preserving, one-to-one shift of y that keeps m2 exists for each single step. Whether these fit together, and whether undoing still returns y, must be shown.
- Also say that the order prefers a time slicing.

**(c) E. Right inside this model.** E persists and gives both limits. But the lengths |ψ|² do the work: E is the probability rule placed at the start, not an independent principle.

**W5. Right as written, not in the short form** "R unforeseeable answers need R bits from outside".
- The answers must be jointly unforeseeable *from the start of everything inside*.
- *Records made between:* if each answer is merely unforeseeable when asked, the claim fails. (i) Ask, undo, ask again: the candidate gives the same fair answer for ever from one bit. (ii) A finite inside can expel known bits, forget them and meet them again as surprises.
- With all records kept and nothing forgotten, the chain rule restores R bits.

**Verdict.** W1, W2, W3 and W5 stand. W4 needs its wording fixed. The candidate must not be said to keep records while others are undone.
