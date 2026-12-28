# K1, verdict on the fourth assignment (helper cell)
Own attempt fixed first (OWN4.md, hash OWN4.sha). For 4.1 I had a full proof. For 4.2 I had the same word and stopped at "sign of the reversal on hidden numbers"; B's T3 closes that gap.

| # | Verdict | Reason | Layer |
|---|---|---|---|
| 4.1 | **CONFIRMED WITH CHANGE** | Two proofs with the same idea. B's text shows the helper's return only for a fresh recorder (product with the cell). For a pair that is already linked one more step is needed, below | Paper |
| 4.2 | **CONFIRMED WITH CHANGE** | T2, T3 (i) to (iii), T4 checked line by line: correct. Same gap about linked pairs. Hidden premises: any two cells may be in contact in the order needed; "contact" means an available law of two cells with a returned helper | Paper |
| 4.3 | **CONFIRMED WITH CHANGE** | Real bits: (2L), (R) yes, LT no; checked by hand. T: read P7 and reran B's exact check (3 cells): states differ, all pair states agree for the tested results. (R) holds in T: a reversal turns one vector, twice is nothing. But "T has no contact with d" is shown for laws MADE of contacts and turns. In the Lean frame every symmetry of the body counts as a contact; for that reading it's open | Paper + exact |
| 4.4 | see below | | |

## The gap about linked pairs, and its repair (mine)
A contact must act on *every* state of cell and recorder. Let q = probability that the helper is NOT back in its start. q is linear, q >= 0, and q = 0 on products. It could still be positive on a linked state if the pair had a hidden number that is lowest on products. Repair:
- **4.1:** S_b on the recorder is available. X + S_b X = 2 D X is a mixture of states with the recorder in b or b', and there q = 0. So q(X) + q(S_b X) = 0, hence q(X) = 0. No extra premise.
- **4.2:** the word uses only contacts, and every contact leaves "all cells evenly mixed" alone (g(c x c) = c x c). So every state that is made from products by contacts and mixing is part, with positive weight, of a mixture equal to c x c (take the opposite starts and the group average; helpers averaged too). There q = 0, so q = 0 on all such states. Premise to name: **the states meant are those that can be made from products by the available laws and mixing** (and limits). For a cell linked to anything and a *fresh* recorder no premise is needed; that is all the half turns use.

## Checks of T3/T4 that could have failed
- (iii) needs n1, i.e. "not a segment"; z is not 0 because laws are one-to-one; z is the difference of two states, so (2L) applies. The step "b is free, the left side doesn't contain b" is valid.
- (R) gives h(n) = h(BBn), so BB = 1; B isn't 1, fixes b, so it reverses a direction in N_b: a recording start, with b blank. Correct.
- (R) is used on hidden numbers only; it follows from LT with 5, and it is one instance of principle 4.
- Not circular: no roundness, no half turn, no d is used before T1.

## 4.4 Weighing
**(2L) is a plain statement and not d in other words, but it isn't independent of the target in the strong sense.**
- Plain: "whatever three cells have in common shows in two of them, once the third is read". Published as bilocal tomography (Hardy and Wootters, about 2010, from memory).
- Not d: classical bits have (2L) and not d; the step from one to the other takes the whole of T2 to T4.
- Test 3, strictly: given ALL the other principles, with 4 for all laws, d leaves only real or complex quantum bits (result 42, not rechecked), and both meet (2L). So with the full rest the two are equivalent. With only 1, 3, 5, b, c, e, f, R I know no proof of d => (2L): open.
- Test 2: observers who compare pairs can refute it, never confirm it. Being inside doesn't imply it: T has working observers and lacks it.
- The "two-recorder trace" is much nearer to d: it is the premise the proof consumes. Reformulation-like; keep it as a remark, not as the condition.

**Label:** 4.1 theorem without extra premise (d for one question = d for all, with helper). 4.2 sufficiency from an additional assumption, weaker than LT. 4.3 counterexample. No physical derivation.

**What the chain says.** A recorder that starts unknown takes a distinction away from the cell. The question is where it goes. If it can be found in single cells read together, the contact itself has a blank start. If it can only be found in pairs, a helper cell gives one. If it is hidden deeper, as in T, no helper made of available laws gives one. So the blank recorder comes from *nothing being hidden too deeply*, not from the observer being inside, not from undoing alone.
The arrow is one-way: "LT => (2L) and (R) => d with a helper". (2L) + (R) isn't necessary as far as is shown.

## Corrected wording
> **4.1.** Principles 1, 3, 5, contacts that can be undone also when linked, any two cells can be brought into contact in either role. If one sharp question has a contact with a blank sharp start, then every question that has a recorder working from every sharp start also has a contact with a blank sharp start, with one fresh helper cell that is returned unchanged.
> **4.2.** Principles 1, 3, 5; for every sharp question a contact with b, c, e, f; repetition, limits and fresh cells are allowed and any two cells can be brought into contact; (2L) for each choice of the third cell, the states of the other two given its readings fix the state of three cells; (R). Then, on all states made from products by these laws and mixing, every sharp question has an available contact with b, c, d, e, f, with at most one returned helper cell besides fresh ones.
> **4.3.** World T has everything in 4.2 except (2L), and no law made of its contacts and turns, with any number of helpers, has a blank recorder. Real quantum bits have everything in 4.2 but hide one number per pair from joint readings of single cells.

**Consequence for the main theorem:** 4.2 doesn't let `three_conditions` replace `Notes` by (2L): real bits meet (2L). Oddness (6) or something like it is needed again. Also, results 39 to 45 were proved for contacts of two cells; their use for contacts with a helper is not checked.

**Not checked:** P7's formula for conditional states beyond reading; D's programs; world Y beyond rerunning ychk.py; literature. No Lean for 4.1 to 4.3 seen by me.
