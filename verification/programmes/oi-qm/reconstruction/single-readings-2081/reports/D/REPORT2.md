# D: second report
Paper, one author, no critic; small exact check c2.py. Proofs in PROOFS2.md.

1. **A's theorem holds under my attack.** Two additions:
   - **With a blank recorder a cell has 2 or 3 numbers. UNEXPECTED.** Short proof: a recorder can have only one blank axis, but turning the recorder between two contacts makes m-2 of them. No principle 4, no assumption about groups. So A's conditions give three numbers directly. *Label: theorem.*
   - **NUR can be replaced by two facts that single experiments can show. UNEXPECTED.** F1: a contact makes a link stronger than chance (excludes T). F2: three questions exist, each leaving the others 50:50 (excludes real bits). With 1, 3, 5, undoable records for every question and "nothing covert" they give LT and quantum bits. *Proposed label: weaker assumption; LT is then confirmed by facts, not explained.* It rests on Theorem C, T1, T2 of Round 3, K1's helper repair and A's theorem 2.
2. **Correction to my first report, result 4.** Its hypothesis about strong links was false in quantum bits, because I asked it of contacts that record from every start. F1 repairs it.
3. **Worlds that break one hypothesis**

| Hypothesis | World | LT |
|---|---|---|
| 1 | real quantum systems with three distinguishable states | fails |
| 3 | quantum bits with an idle hidden sign per pair | fails |
| every question | real bits with one single contact | fails |
| c | real bits whose contacts do nothing | fails |
| e (and with it f) | round cells without links, read and turn | holds, but no links |
| NUR | real bits, T2, T4 | fails |
| 5, f, principle 4 | none found that breaks only this one | open |

4. **The number.** Six unknown starts; "recorder unchanged" means a, "reversed" means a'. Every quantum procedure is right in at most **5/6** of the cases, and ordinary contacts reach it. T with three or more numbers reaches 1. Real bits also reach 1, but only averaged over their own starts.
   - **An inequality that quantum bits meet and real bits violate can't exist**: real bits are a part of quantum bits. They are caught only by what they lack (F2, or independent sources).
   - NUR speaks of all contacts: experiments can refute it, not confirm it. F1 and F2 can be confirmed.
5. **Reason for NUR: none found.** "Some pair always answers oppositely, none always equally" gives it in one line and is false in both rivals, but is a reformulation.

**Weak points.** F2 needs to know that the thing tested is one unlinked cell. 5/6 uses quantum theory. The row for hypothesis 1 reads "sharp" as "fully known".
**From memory, unchecked:** the best chance 2/3 to reverse an unknown quantum bit (Buzek, Hillery, Werner, about 1999), with optical experiments (De Martini and others, about 2002).
**Next step.** Critics: PROOFS2 sections 1 and 2. The lemma "one blank axis" is short enough for Lean.
