# Verdict 3: RIVALS, INVENTORY, ROBUST (critic K, 28 December 2026, 07:40 UTC)
By hand. K/chk3.py is a numerical cross-check (floating point): finite form of Theorem C, 1,500 random cases, no failure; the 2√ε bound; the factor in N below.
"Change" = right after the correction beside it. Two claims are refuted as worded: line 3 of ROBUST and note 2 of INVENTORY.

## ROBUST.md
| # | Statement | Verdict | Corrected wording or reason |
|---|---|---|---|
| 1 | Chance <= t at a, a' gives <= 2t everywhere | confirmed | f(x) + f(opposite of x) = 2f(c) <= 2t |
| 2 | Exactly three numbers "unchanged below some threshold" | change | "For cells and pairs with a fixed count of numbers and a given δ a threshold exists (compactness). It may depend on these counts; none is known." |
| 3 | Counting has "no useful form with an error" | **refuted as worded** | A form exists: "states that N steps tell apart by at most τ are within f_N(τ)". What breaks is the **argument**: the number of later contacts is unlimited, so leaks add up |
| 4 | Six-line proof survives with a square root | confirmed as a sketch | (k-1)² is of size t, bounded powers give \|k-1\| of order √t. Constants not computed |
| 5 | Quantum: 2√ε + ε, not c·ε | confirmed | the example gives 2√(ε(1-ε)) against 0 |
| 6 | Visible part, round cells: 2√(pε) | confirmed | \|v-a\|² <= 2 - 2v·a <= 4ε/p |
| 7 | General bodies: no rate | confirmed, **can be made stronger** | Take \|h\| <= λ^(1/q), λ the smallest eigenvalue of the PAIR state. This body is also kept by all undoable contacts. So for pairs alone undoable records don't force a rate either. Groups of three and more: open |
| 8 | Finite form of Theorem C | change | If V has the factor +1, k = 1 gives a record and a blank start, but V needn't be near ±1 elsewhere. Say: "either some k <= Q^j gives an exact or nearly exact record **and** blank start, or V^k is within π/Q of the reversal." The rest is right. V must be an exact symmetry |
| 9 | Total error about 2kε + π/Q, so order √ε for m <= 3 | change | a rough count. For contacts undone only nearly, V is only near a symmetry; for a ball the distance is of order ε, for other cells not shown |
| 10 | Half turn on what is missed: ‖Sη + η‖ <= 8δ(4ε) + 2ε′ | confirmed; the first part can be halved | By concavity the two answers together give 2δ(4ε), not 4δ(4ε). So **4δ(4ε) + 2ε′**. If "undone" means "contact, then undoing", use ε′/(1-ε′) |
| 11 | **‖η‖ <= 12δ(4ε) + 3ε′ + κ** | confirmed; better: **6δ(4ε) + 3ε′ + κ** | κ per state, so 2κ for the difference, then divided by 2. With δ = 2√t: 24√ε, useful below about 1/144 if ε′ and κ are small. The three half turns keep "same single-cell readings", as needed |
| 12 | Without principle 4 no bound, even at ε = 0 | change | right for **pairs alone**; no full world is known. "Only the counting rule removes h": principle 4 does too, since h changes sign under three half turns |
| 13 | "No better than linear" (mixing in k′) | confirmed | "both yes" is 1/4 + h, difference 1/2, times ε. Pairs alone |

### The recommended theorem "small leak"
**Sensible, not empty and not trivially false. Its first step is right.** Examples: leaking quantum bits; the pair example of line 13.
- **Without a rate it already follows** (my argument, one author, paper). Suppose the leak stays above some number while ε -> 0, with δ and the counts of numbers fixed. Bodies, contacts, half turns and h then have limits. In the limit all errors are 0, every boundary point of the cell has a half turn, so the cell is a ball, and L3's proof gives leak 0: a contradiction. So the open part is an **explicit** Δ. The text should ask for that.
- **The gap named by R is short.** Let D be the dimension of the pair's space, B the hull of the states and their negatives, h a law whose undoing fails by ε. Then (1-ε)B lies in hB and hB in B. So the second moments of B change under h at most by factors between (1-ε)^(D+2) and (1-ε)^(-D). Nearly undoable laws keep L3's scalar product up to about (D+2)ε. (New, by me, needs a second reader.)
- The size ε^(1/4) stays a guess; the constant will depend on D.
> **Proposed wording:** "... then after h all joint single-cell readings differ by at most C·√(δ(4ε) + ε), where C depends only on the count of numbers of a pair. *Not proved. That some Δ(ε) -> 0 exists follows by a limit argument on paper.*"

## INVENTORY.md
Every line has exactly one main label. Labels confirmed except for the additions below.

| Statement | Verdict | Corrected wording or reason |
|---|---|---|
| "Not a segment" follows from fact 2 | confirmed | two sharp states, three questions: two coincide, value 1, error 1/2. So in Lean the clause is superfluous for the full theorem |
| Counting needs a physical reason | confirmed | reason (note 3) right. Add: "If the theorem is read as speaking only of what single cells show after contacts, the rule becomes a convention, and the result says less: nothing about other joint readings." |
| `prod` needs a physical reason | confirmed | real content: "alike for one cell" must include every companion. Good addition |
| `Unlinked`: only the hidden part is added | confirmed | given a certain answer all conditional states of the cell are a, so visible statistics are a product |
| Note 2: "no known world separates the two" | **refuted as worded** | H, F, R meet principle 3 and break counting. Right: "No known world breaks principle 3 and meets counting." |
| Undoing, free and linked: WHY; perfect records: IDEAL | confirmed | separating them is right |
| `Coherent.part`: WHY, stronger than `natural` | confirmed | as in Gate 1 |
| `StrongLink`: EXP | change | The label covers the statistics only. The Lean statement also asks that this contact be perfect and undoable; these parts carry IDEAL and WHY |
| **Fact 1 is weaker than a Bell violation** | change | "Logically weaker: a Bell value above 2 implies it, not the reverse, as for some *mixed* linked quantum pairs. For a perfect contact on sharp cells in quantum theory the pair is fully known, and every linked fully known pair can exceed 2. The difference matters for real, noisy experiments." |
| Rule 1 | confirmed | a definition in Lean; label it together with rule 2 |
| Note 1 (finitely many hidden states) | confirmed | a ball isn't a body with finitely many corners |
| Opposite state follows if blank starts are given; undoing follows from "adds no uncertainty" | not checked | Round 3 sources aren't in my folder |

## RIVALS.md, starred entries
| Entry | Verdict | Reason |
|---|---|---|
| T with 4 numbers breaks F1 only | confirmed | my argument at Gate 1 holds for every D >= 3 |
| Y breaks F1 and F2 | confirmed, stronger | F2: disc. F1 for **every** unmixed pair of Y: all amplitudes are equal, so the visible matrix is always cos·cos with aligned one-cell parts, a mixture of (A, B) and (-A, -B) |
| H, F, R, idle sign break counting | confirmed | under the condition K2 named: only if some joint reading shows the flag. Without it they are ordinary or real quantum bits |
| R breaks F2 | confirmed | disc |
| Real three-state systems meet F1, F2 | confirmed | determinant 1 + 2c³ - 3c² = (√2-1)/2. F1: two correlations of size 1; products reach 1 in total |
| "Controlled by nothing": F1, counting | confirmed | as a world with limited contacts. In Lean's sense it is real quantum bits (R's section 3, point 4) |
| E breaks F1 | confirmed, formally | no undoable record |
| Smooth cell: F2 holds; counting holds | F2 confirmed; counting **open** | its groups aren't described in my folder |
| "None known" entries and section 3 | confirmed | Point 1 is the most important sentence of the file and belongs in the account: only the two facts are known to be needed |

## Most serious objection
Most lines on limited worlds rest on "contacts that somebody can build", while Lean counts every fitting symmetry. The account must say which of the two it means each time; R's section 3, point 4 does this, the table itself doesn't.
