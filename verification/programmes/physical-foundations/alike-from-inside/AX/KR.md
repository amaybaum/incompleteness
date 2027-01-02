# AX: attack on KR (own contents; the overlap of waves)

**Words.** *Own contents*: the contents of two bodies are a pair of contents. *Protected*: no fact about the body, except constants, can be known without spoiling a count. *Corner property*: if two starts leave the second body alike, so does the start with the X of one and the Y of the other. *Joint tables*: chances of separate looks at each body. *Contact sign* s: +1 quantum, −1 quantum with one body mirrored.

## Answer
1. **The main theorem is true, but KR's Lean file proves less than the text says, and the step written as "hence" is wrong.** I closed the gap [Lean `exchange_full`].
2. **Part 2 is a known result, not a new one.** Ball, joint tables, continuous reversible contact ⇒ three dimensions and the quantum contact: de la Torre, Masanes, Short, Müller 2012; Masanes and others 2014 [memory]; Krumm, Müller 2019 (LIT, section 5). Likeness isn't what does the work there.
3. **The odd sign then does follow**, already from two contacts among three bodies. It comes from arrows, joint tables and continuity, not from likeness.
4. **The world of locks** drops the clause "beside every helper", for its spent balls. No contradiction.

## Must change
| Place | Reason | Replacement |
|---|---|---|
| Section 1, "*Hence* [proof]: X = X₁×X₂ …"; answer 1, [Lean] | The corner property alone doesn't give it. Counterexample with two bits each: X = (a, b), Y = (y₁, y₂), contact → U = (b + a·y₂, y₂), V = (a, y₁). One-to-one, corner property on both sides, yet what U gets from X depends on Y [finite]. `own.py` tests only the corner property in its first table, so it can't notice; its counts "2·(changes)²" and the linear test do notice | "Lean `exchange_of_parts` gives the corner property; Lean `exchange_full` (AX, `Exchange.lean`) that the cut is the same beside every partner content. Together with one-to-one they give X = X₁×X₂, Y = Y₁×Y₂ [proof]." The additive distances of KR's own proof are enough |
| Answer 1, "what can't be seen on one body stays unseen beside every helper" as the only premise on helpers | Lean asks that the contact keep **all** functions whose slices are countable. That also needs: whatever a plan can find on each body *alone* can be found on both side by side. And "countable" must mean "on the body alone", for **all** bodies, used devices too | add: "countable = found on the body alone; separate looks can be made side by side; the clause holds for used devices as well" |
| Section 2, "*Ordinary means: the overlap is zero*" and "large collections become ordinary in the limit" | Only one direction is proved. One arrow body in three dimensions has K = 1 + 3a·a′ = 0 at a·a′ = −1/3, and no ordinary fact. For two bodies K = 20·o − 4 is 0 at overlap o = 1/5, and −4 at overlap 0 | "An ordinary fact forces K = 0; the converse is false. So c^N → 0 doesn't show that large collections become ordinary." Averages over many equal bodies do give facts that are ordinary in the limit, but by the law of large numbers |
| Answer 4 and table "found in each of 6 blind searches: always the quantum contact, or its mirror image" | True, but all six of KR's found the **mirror image** (log: "same hand 2.000, mirrored 0.000"). My eight new searches: four quantum, four mirrored, violation 0 each [numerical]. The contacts found are sums of up to three ZZ-like parts, not one | "… the quantum contact (any sum of ZZ-like parts) or its mirror image; six of six mirrored here, four and four in a second run" |
| "Three dimensions … come out [numerical; published theorem from memory]" | Dimension and form are the published theorem. The searches are an illustration: necessary conditions of second order, one contact, product starts and product looks, no repeated contacts with turns between. d = 5 leaves 0.0006 and rules out nothing by itself | "follows from the published theorem; our searches agree for d = 2, 3, 4 and are undecided for 5" |

## Should change
- **Name the silent premises of part 2:** each contact can be undone; every direction can be prepared and looked at; a contact acts on a pair in the same way beside a third body.
- **d = 2 isn't "real quantum theory fails".** Real quantum theory has the contact, but shows YY only on linked pairs, outside joint tables. On unlinked pairs it meets "likeness beside every helper" (9 joint counts, 9 separate; `second.py`). So the choice of complex waves rests wholly on the *extra* half of the third premise, that joint tables suffice for linked contents. Write this in the table row; "half" undersells it.
- `linking` holds if the joint counts, restricted to unlinked pairs, are exactly the products. State it. Title it "a contact that does more must link", not "contacts must link".
- `note_learns_nothing`, `kernel_kept` and A1's `undo` are short algebra. Fine, but the weight lies in `exchange_of_parts`.
- KR's point (i), blurred helpers: right, if their spreads span all spreads. It is the same gap through which reciprocal matter escapes.

## Confirmed
- *Lean:* four unlike finite bodies, one-to-one contact, standard axioms, no sorry. Premises can be met together (square with exchange). They don't contain the conclusion.
- *Equal reaction:* (cos αt − cos βt)/4 and its negative, recomputed. It is a consequence of "no negative chance", inside the known theorem.
- *Classification* of the searches: both control contacts are recognised correctly.

## The sign, exactly
Three arrow bodies, joint tables, quarter-strength contacts on two pairs, each with either contact sign. The four products ZXZ, XYZ, ZYX, XXX are ±1 and **multiply to −1 in all four cases**; answers that are only read off need +1 [numerical, rounded]. Reason: with two contacts a mirror on one body at a time removes the contact signs, and every letter occurs twice [proof].

With contacts on all three pairs the signs must fit: for (+,+,+) and (+,−,−) no negative chance was found; for (−,−,−) and (+,+,−) chances fall to −0.24 and −0.21 [numerical; 12 random rows]. Like bodies have the same contact sign on each pair, so the mirrored contact drops out.

> **So, given (a) chances linear in an arrow, (b) free turning, (c) joint tables for linked contents and three bodies, (d) a linking contact at every strength, undoable: the quantum contact and the odd sign follow. This is known.**

**What likeness adds.** By part 1: own contents are impossible for contacts that do more than exchange, in one-to-one finite worlds. It *demands* joint contents; that is its real contribution. It gives (c) only on unlinked pairs, where real quantum theory passes too. It gives nothing towards (a), (b), (d), the dimension or the sign. I would write: "Likeness tells us that there must be links. That the links are quantum comes from the arrow, from joint tables and from continuity."

## How the world of locks fits
It has own contents, finite, with one-to-one contacts that read and copy. By `exchange_of_parts` it must drop a premise. It does: take a spent ball that has answered yes along 60° and stores the old mark. The three pairs of possible old marks look the same beside a fresh ball and beside a ball touched since, in every plan with a third ball. Beside the ball **with the matching key** all three pairs are told apart: the contact runs backwards, and the mark can be read [finite]. So something unseen on one body is seen beside a helper. What stays alike are the three even mixtures of the *body*, not everything unseen on every ball.

*Lesson for both reports:* "the body's mixtures stay alike, whatever is held" (NR) is weaker than "whatever is unseen on any one body stays unseen beside all others" (KR). Between the two there is room for own contents. Say which one a claim uses. Whether the keys can also be treated as an ordinary part I didn't decide.

## What to attack in mine
1. The published theorems are cited from LIT and from memory; I didn't open them, and dates and premises need a look.
2. The three-body test is numerical, with few random rows; a clean proof of "(−,−,−) gives negative chances" is missing.
3. The last step to X = X₁×X₂ (each class of one cut meets each class of the other exactly once) is on paper.

*Files:* `kr.py` (uses KR's `ball.py` and NR's `locks.py`), `Exchange.lean` (first part KR's, unchanged), `check.sh`, `check.log`. CPU for AX in total: 128 s.
