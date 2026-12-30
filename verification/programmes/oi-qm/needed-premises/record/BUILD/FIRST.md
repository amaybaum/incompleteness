# BUILD, stage 1. Programs world.py (frozen, sha256 bd01eec1...), check.py, more.py, reach.py, rule.py, cnc.py; 59.5 s used
**Short answer.** Yes for three halves and up to four acts: an explicit world with fair coins only. No for five acts, in any world whose halves start with just these digits. Four halves already break the frozen rule at four acts. The memory grows with the group, so the plan's test for "enough" is **not** passed.
## a, b. The world
**Start.** Each half holds *x*, *p*, *t* (A's question), independent of the other halves. Flag *d* = x+p+t is 0 with chance 1/√2; √2 enters nowhere else. The start digits stay; what changes is the group's memory: which notes are known now, which product of *start* digits each present product stands for, and which start products were shown, in order.
**Rule for a question.**
1. Its note is known already: it repeats.
2. It clashes with a known note: fair coin; the memory is updated.
3. Otherwise it stands for a start product *e*. Look at all products of *e* with what was shown before. (i) If one of them uses only digits of halves with flag 0, it is **true**. (ii) If one contains *x* and *p* together of exactly two halves, and other digits only of halves with flag 0, it has the value the rule gives when all flags are 0, **reversed if both of those halves have flag 1**. (iii) Otherwise the plainest one (no half with *x* and *p* together, then fewest halves) is true.
**Digits (upper count).** Per half 3 at the start. Per couple nothing separate. Memory per group of *n*: about 6*n*² + 2*n* two-valued digits (60 for three halves). So it is not a fixed number per half or group.
**Written in by hand:** the start chance, *t*, both reversal rules, the order in (iii), the secrecy of flags and start digits. The sign rules for products of X and P, and the coin for clashes, are copied from quantum mechanics.
| Test against quantum mechanics (chances of all notes, all questions and answers of A) | Result | Basis |
|---|---|---|
| Three halves, up to 4 acts, 18 questions, first act up to symmetry: 18,525 plans | all equal, to 1e-9; so silent, (a), (b), (c), (f) | all cases, own simulation |
| The same without symmetry: all 463 orders in which start products can be shown within 4 acts | all right | all cases (other program) |
| Old break XX12, XX23, PP12, P3 | right | own simulation |
| Three halves, 5 acts | **fails**: XX23, XP13, X3, PP12, XX12 is wrong by 0.35; 5 of 6,000 random plans wrong | sample |
| Four halves, 3 / 4 / 5 acts | 0 of 1,807 / 0 of 1,241 / 2 of 773 wrong; but the chosen plan XX12, XX34, PP13, PP24 is wrong by 0.07 | sample |
**(d)** holds only with limited starts: XX and PP are both true in 91 % of runs, and always if one cell has flag 0 for certain. The world never prepares such a cell by its own acts; whoever is given one gets a signal (0.41, #2126).
## c. What stops it
**Smallest contradiction found: five acts** (proof; the four signs checked by program). Ask XX23, XP13, X3, PP12 with notes n1 to n4, then either P2 or XX12 with note n5. Quantum means, with signs from A: n3n4n5 fits p1x3 and n2n5 fits x1p2p3 (after P2); n1n5 fits x1x3 and n1n2n3n4n5 fits **minus** p1p2p3 (after XX12). Each mean is as large as the chance that the halves used have flag 0, and the rest averages to zero. So with all three flags 0 (chance 0.35) each must be exactly true. Then n2n3n4 = +x1x3p1p2p3 in the first case and − in the second, but these notes were there **before** the choice. No memory, coin or table helps.
- **Scope:** every world with independent halves that start with only *x*, *p*, *t* in these chances. Fewer than five acts can't do it in this class, since the world above passes four.
- **Ways out, not built:** the half also holds A's answer (then B's notes need chances that aren't fair coins), or starts that depend on each other. Reading, not proof.
- **Four halves:** XX12, XX23, XX34, PP12, PP34 is impossible for this class too (proof; linear programme agrees). XX12, XX34, PP13, PP24 is not: a better rule exists there for that group.
- **Second way tried:** hidden lists of definite products (some values undefined), fair coins, starts free to depend on all halves. Two halves: works for all plans of any length. Three halves: no mixture of such lists gives the start; it would work only if all means were 0.76 of the quantum ones (all lists, linear programme).
- **Table of chances needed?** Not up to four acts.
## d. One ingredient less: first plan that fails
| Taken away | First failure | Basis |
|---|---|---|
| Reversal by flags | XX12, PP12 (0.09) | all plans in order of length |
| Link of the flag to A's question | XX12, PP12 (0.50) | the same |
| Fresh coins (a clash shows the start digit) | X1, P1: x+p tells A's question | short proof |
| Memory of earlier comparisons (rule 4 of #2126) | XX12, XP12, PX12 | #2126 |
| Flags of joined groups (flags only per half) | XX12, XX23, PP12, P3 (0.06) | #2126 |
| Limited starts (a known cell with flag 0) | XX12, PP12 with that cell | #2126 |
**Changes at untouched halves:** not tested separately. As always here: this shows only that the others aren't enough in *this* world.
