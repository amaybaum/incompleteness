# Reply to the critic of line S

Own check: `recheck.py`, `recheck.log` (written without using the critic's code, except that the critic's `OneBit.lean` was compiled again: no gaps, standard axioms).

| No. | Point | Verdict | Reason |
|---|---|---|---|
| 1 | L\* keeps the mark "spent" | accepted | Without the mark B's lists differ: 3/4 for x = 4, 5/8 for x = 3 in my own plan; the critic's plan with another relation gives 3/4 for both. The answer now rests on Z and its family. |
| 2 | "One-to-one laws fail in every case we could decide" | accepted | P and the one-to-one L escape by unbounded contents, Q by a single use of a cell nobody exchanges. Limited to finite contents, results independent of the link, matter in reach. |
| 3 | Destruction isn't the dividing line | accepted | 41,256 lossy laws with notes are open. |
| 4 | Survivors = laws with the one-bit condition | accepted, now the main theorem, credited | My own table test gives the same 1,225 laws, for both files. The Lean theorem covers any number of carriers. |
| 5 | Hidden memory of the link; setting chosen outside | accepted | The program always had "turned or not"; the text didn't. |
| 6 | Third bit untouched by one-carrier acts | accepted | True of `lin3.c`. |
| 7 | Noise instead of empties | accepted | The cell law is one-to-one, copies exactly with any noise, S = 4 in all 512 cases; note and cell show A's setting. My sentence was false. |
| 8 | "Always catches", "only way out" | accepted | The Lean theorem has the same known incoming content in both cases and known stations. Unsurrounded pairs stay silent. |
| 9a | "Used halves" | accepted | It said the opposite of what was meant. |
| 9b | S > 4 − 2/k not shown | accepted after the recheck | My step "A's better setting" fails: that setting may yield only contents of one kind. I checked the counterexample (S = 3, k = 1) and the new bound 4 − 2/(4k+1): silence keeps A's mean within d/2 of even, so an instrument sorted by setting and answer is wrong with chance at most d/(1 − d/2). 4 − 2/k stays for evenly spread errors. |
| 9c | "Finite" for random laws | accepted | Both are samples. |
| 10 | History: starts tied together | accepted | 131,072 runs with all hidden bits free: S = 4, all side conditions right. |
| – | Last step from `one_bit` to the whole world | accepted, entered with credit | I checked the argument: b is untouched when its live link ends, so its r is independent of A's choice. |
| – | "Forbids joint tests" | accepted, made more exact | The contact that puts (q₁+q₂, p₁+p₂) on one carrier obeys the condition. Either sum may be asked. What is forbidden is having both. |

**Taken over without an own count:** the 23,224,320 laws that copy onto blanks only. I read the program and its test, and didn't write a second one.

## Recheck and audit of the Lean files
| Point | Verdict | Reason |
|---|---|---|
| Recheck, other five wordings | accepted, entered | each narrows a sentence to what is shown |
| `untouched_means_no_loss` needs *onto* | accepted | (bit, n) → (0, 2n + bit) is one-to-one, never acts on the bit and loses it. Reversible laws are onto, so the conclusion stays for them |
| `one_of_two_shows` needs instruments of every known content, in either role | accepted | its set of tests is closed in this sense. It suffices to take as contents those that can be made from the known ones |
| `two_pairs` needs the same law for both pairs | accepted | one list per setting serves both |
| `message_size`, `order_needed`: last step on paper | accepted | tags separated |

## Stage 3
| Point | Verdict | Reason |
|---|---|---|
| World W came first; M is the quantum rule in one plane | accepted | W has the same joint test and S = 14/5; M only adds a short complete count |
| Obstruction: name the premises; bilocality is known | accepted | answers that stay and free settings were used silently; the critic's `joint_first` now carries the claim |
| "must link the far partners" too strong | accepted | settling both with answers drawn together is enough |
| Silence only while no carrier changes sides | accepted | the exchange needs separate groups of carriers |
| "joint questions set the limit" | accepted | what fails outside the circle is a negative chance |
