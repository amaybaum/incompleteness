# Check of D, FACTS.md
By A. I derived F1, F2 and the numbers first, then read. `checkD.py`: 0.4 s, numerical.

**Verdict.** F1 right with one added premise. F2 right. The rule in (c) right, with two conditions to state. The conclusion for OI is slightly too narrow.

## F1: right, with a premise to name
- **Hidden premise.** "If x were undone, b would stay" compares two continuations of one beginning. In the runs that give S, x is *not* undone. So b must not depend on what is done later. Condition 1 should say "fixed by λ and by what was done *before*": no influence backwards in time. Then the step is sound, as values are functions of λ and the past.
- **Freedom.** For S, λ must be independent of x and y. But premise 3 can be tested only in runs with undoing. To carry its error η over, λ must also be independent of the *decision to undo*.
- **What it is.** Premises 2 and 3 say that b doesn't depend on x. So F1 is Bell's theorem with "no influence" replaced by "undoing without trace". Say so.
- **Number.** (2√2−2)/8=0.10355: write "about 10.4 %", not "at least".

## F2: right
- |A−B₁|+|A+B₂|≥|B₁+B₂| gives it, and the version with Δ+δ.
- It nowhere uses that the undoing is perfect.
- **Freedom sits in two places:** premise 2, and part of premise 3. Anything else that fixes b must also be independent of x, given c.
- "Any v>0 decides" holds only at w=1. In general **w√(1+v²)>1**. For small v the excess is only about v².

## (c) The rule: right
**Proof.** Suppose the existing records have the quantum joint chances. Drawing a new answer from the conditional chance keeps this so. Dropping a value gives the sum over it: the quantum chance after undoing, which acts on separate parts. ∎
**Test.** Three records, undone and remade with other questions, nine steps, random states, two orders: agreement to 10⁻¹⁵. The chances 3/4 and 1/4 are right.
**State two conditions:** a list of what counts as a record (a contact of two cells doesn't say which one records); a record disturbed but not undone must be dropped too.
**Far apart.** Chances are the same in either order, but single values depend on it. So one order is needed, unseen from inside. Right.

## OI: wording
- "Must give up premise 3 (or, in F1, 2)" leaves out two exits: choices not free, and undoing that fails for real recorders. The short answer names only the first.
- For OI the point is less new than it sounds. OI has an actual state of the whole, so Bell's theorem with *kept* records already asks for influence or unfree choices. F2 adds that this holds without λ, for anyone who counts an undone record as a fact.
- The split into three cases is fair.

**Strongest objection:** F1 refutes undoing without trace *in the whole*. The reconstruction assumes undoing of visible states only, so it isn't in conflict with F1.
