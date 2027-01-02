# CX on `Chain.lean` (C1) and M4 (SX)

**Verdict.** The theorem is right and its premises can hold together. The sign isn't fed in. "Five of eight rules *derived*" says too much: they are *replaced* by order-free acts and three contact laws. And as it stands, the second face isn't a law about one body; I prove a version in which it is [Lean `Weak.bench_odd`].

## Must change
1. **"Contact laws for one body and a settled helper" isn't what Lean asks.** `nothing` and `half` are equations between *whole preparations*: whatever else is linked to the body or the helper, nothing later differs. That already contains gentleness beside others. *Repair:* `Weak.lean` drops half turns and these laws and asks only a count on one body and the helper, `face2`: helper settled + in its second letter, the body's other letters answer as before; settled −, reversed. The rest of C1's proof stands unchanged. → Cite `Weak.bench_odd`, and write: *"The laws are counts on one body and the helper. They are asked in every preparation, so also for a body linked elsewhere, in sorted runs, and for a helper just used and still linked."*
2. **Silence isn't a gain.** P1 together with "every question has one of two answers, asked or not" *is* silence. → *"Silence is contained in P1. Four rules (sum rule, both gentle rules, repeatable) and the turn beside others follow from P1, the contact laws and a fresh helper. This replaces demands on linked bodies by others; it doesn't make them free."*

## Should change: name what is supplied silently
3. *A fresh helper for every comparison.* Exchanging it changes no count on the bodies and shows no order with questions to them (`sf`, `freshTot`). Its independence isn't assumed and isn't needed.
4. *Closure.* Every act, every sorting and every joining of runs leads to a preparation for which all laws hold again. This is where "for linked and sorted bodies" enters.
5. *`xk`:* reading the helper's second letter before or after the contact makes no difference. These two acts touch the same helper, so this isn't P1 but part of the contact law.
6. *The constant product* is asked of **all** preparations of all three pairs, read in the order XX, YY, ZZ. Not supplied, and worth saying: nothing on repeated single questions, nothing on the order of two contacts.

## Confirmed
- **All premises hold together.** Quantum theory, three bodies and a helper, contact = controlled-NOT: every linear premise on a basis of all preparations, `face1` on all settled helpers, positivity by positive matrices. X sure on three; every product −1 [finite, exact; not in Lean]. This replaces "rests on quantum theory [proof]".
- **Neither "X sure" nor "constant product" is the sign, nor both together.** *One heap* (two heaps with handedness + only) has both, P1 and both faces, and every product is **+1** [finite]. It lacks only the quarter turn, which reverses handedness.
- **What each even or signless world breaks:**

| World | Breaks |
|---|---|
| two heaps | only the constant product |
| one heap | only the quarter turn |
| careful links | P1 |
| fresh links | the contact law: no such contacts exist there, since its comparison forgets Z of its own pair |

  I have no world that breaks only the second face, and none that lacks only "X sure". So write *"needed"* for the first three entries, and don't claim it for these two.
- **Own contents.** `bench_odd` says nothing about the sign in two heaps, since its product isn't constant. The other theorems of the file do apply and give it the five rules. Conversely, own contents can't have all eight rules (last round), so *on every bench with own contents the product varies or X can't be made sure* [proof]. Two heaps is no accident.

## The two arguments for the sign (C1 and SX M4)
*For both texts:* "C1's argument needs only contacts of two partners and a quarter turn, and no ban on exposing a body, but its laws are averages demanded of every linked and sorted preparation, and it needs X sure and a constant product. SX's needs only what can or can't happen in one experiment, without chances, quarter turn or a sum rule for linked bodies, but it supplies stronger equipment, a switch by which one body decides whether two others meet and whose recoil can be read, and forbids records on two bodies from exposing the third."
Neither implies the other. Both use a constant product; SX can trade it for one sum rule on an unsorted pair.

*Files:* `weak.py` (writes `Weak.lean` from C1's file), `Weak.lean`, `bench.py`, `weak.sh`, `weak.log`. CPU for this part about 50 of 120 s.
