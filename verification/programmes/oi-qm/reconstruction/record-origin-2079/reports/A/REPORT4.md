# Report A4: can "every state is made from products" replace local readings (LT)?
**No.** An explicit world with real quantum bits and tags has everything asked for, and its contacts can't be undone. What can replace LT for e and f is a "nothing covert" premise for laws of several cells.

| | Statement | Label | Checked |
|---|---|---|---|
| R | Tagged real bits: 1, 3, 5, a–d, P (pair, beside any number of cells, limits), every state made from products by the laws. e fails | **counterexample** | paper; pair contact exact (check4.py) |
| B1 | 1, 3, 5, b, c, P, without LT ⇒ repetition returns all products of sharp cells, also beside others | theorem | paper |
| B2 | B1 + NC ⇒ e and f. NC: a (limit of) law(s) that returns every product of sharp cells does nothing at all | conditional theorem, **weaker assumption** than LT | paper |
| C | Parts that no inside test ever sees can be divided out; 1, 3, 5, a–d survive, P not automatically, LT not at all in general | partly proved | paper |

**How R works.** Every contact writes its own tag on the two cells. The tag shows only through the one number of a real pair that single-cell readings miss. Products don't have this number, so they carry no tag, and principle 3 is safe. Two types of contact make two different states from the same product; the next contact makes them equal. This differs from H: here ordinary contacts, all obeying P, make the tags.

**On the proof idea in the task.** The span of reachable states does not behave as under LT: B1 controls the contact on products, but not on what other contacts made.

**Could an inside observer notice that LT fails?** Means assumed: all available laws, fresh cells, single-cell readings, exact statistics, repeated preparation.
- Differences she can never notice ("silent") may be divided out. In R this removes the tags and leaves real quantum theory, where contacts can be undone. So **R is a counterexample only if the world has a joint reading, not built from laws and single-cell readings, that sees the tag** (the frame allows it), or if one counts silent differences as real.
- But she can notice a failure of LT itself. In real quantum theory two states agree in all joint single-cell readings, and one contact makes them differ openly. So "divide out what can't be noticed" is **no reason for LT**. It would be one only together with "what local readings miss never comes to matter", which is nearly LT.
- Real quantum bits, untagged, have 1, 3, 5, a–f, P and MADE, with nothing silent. So no argument from these premises can give LT.

**Attack on my answer.**
- R has two-number cells. I have no such world for three-number cells: there products of complex quantum bits already span the pair, and tags would have to hang on something else. So "MADE suffices if a cell has three numbers" is **open**.
- After dividing out silent parts, does P (read in the smaller world) give e? In R yes; in general **open**. It would need NC there. I have neither proof nor example.
- NC speaks of all states and limits, so she can test it only through its consequences. It is close to principle 4, which speaks of half turns of one cell only.
- B1 assumes principle 3 separately, since it came from LT before.
- MADE for R uses the known fact that the contact and turns generate all real turns.

**Five tests for NC:** 1 yes; 2 partly: a violation is a law that acts only on what products can't show; no reason from being inside; 3 no short equivalence with e (P and a page of proof are needed); 4 yes; 5 yes (R violates it). Label: weaker assumption, not a derivation.

**From memory already published:** failure of local tomography in real quantum theory (Wootters; Hardy and Wootters); generation of real n-bit turns by such gates. The tagging is, as far as I know, only an example for this question.

**Lean:** nothing new in this task. **Not read:** D's folder (the task describes H; permission to open it wasn't stated), so no comparison beyond that description.

**Next step.** Decide whether silent differences count. If they don't: prove or refute NC in the divided world, first for real bits plus any extra numbers.
