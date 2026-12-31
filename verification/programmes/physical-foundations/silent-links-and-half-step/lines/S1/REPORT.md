# S1. Exclusion: must the hidden trace of a far act become visible when two linked pairs are compared?

## Answer first
1. **No, not from silence alone.** A small world with S = 4 in both pairs is silent for every group of readers, every order and every adaptive plan. Its law offers one contact with a half: ask it once. So every exclusion needs a premise about what B can *do*.
2. **With comparisons that are right, the exact dividing line is known.** *Right* means: the note XX (or PP) has with A's answers the same joint chances as the product of two separate answers. Then S > 2 is excluded exactly if B can bring about, on some kind of cell he compares with, the three signed starts w·x, w·p and w·x·p for one common start w. Exclusion is in Lean. The other direction is a construction in Lean plus a paper step.
3. **For two pairs this gives a sharper limit.** If *one* half carries nothing linked to A beyond its two digits, then min(S₁,S₂) ≤ 2, whatever the other half remembers. The signal is at least (S₁−2)(S₂−2)/2 [Lean]. This bound is reached: linear programming over all note tables finds it for nine pairs of values in one noise family [numerical].
4. **Where a world with S₁,S₂ > 2 escapes.** Both halves carry marks linked to A's question beyond the answers they would give, and three averages over these marks stay zero in everything any reader can bring about. With such marks only S₁·S₂ ≤ 8 remains (#2118).
5. **None of the conditions is a duty of every law.** Reversibility, trace-free copies, ordinary cells without marks and right comparisons are each extra. Quantum theory has right comparisons and fails the condition on w.

## Fixed before computing
- *Proposition sought:* silence + one closure condition + S₁ > 2 ⇒ S₂ ≤ 2, with a signal ≥ f(S₁,S₂).
- *Smallest example looked for:* half 1 has only its digits, half 2 any mark. *Counterexample looked for:* a table with a mark on half 2 only.
- *Rule:* an exclusion needs a proof, an escape needs an explicit table, and quantum theory must fail every excluding condition.

## Framework
A asks s or s′; then B acts. B's linked half is in a hidden state k (digits x, p that separate questions would show, and any marks). r(s,a,k): chances; no assumption on how A's question acts, so links without delay and state-dependent links are included. A **probe kind** is any kind of cell B can compare with the half. Its hidden content is g, with digits u(g), v(g) and any marks. A comparison is a table of chances for the two notes (n₁,n₂), given g and k. Seeds, controllers and other equipment are averaged in it, if they are independent of A.
**P** is the set of all attainable preparations of the probe kind: closed under B's acts, sorting by notes, mixing, help by other readers (a partner who tells his question and answer), old notes. All premises are linear in the preparation, so only the *linear span* of P matters. Nothing here needs a definite state to be attainable.

## Theorems (file `Exclude.lean`, no gaps, standard axioms)
**T1 `weighted` [Lean, U].** Let w be chances on the probe contents. Let the first comparison be right for the signed start w·u, the second for w·v. Then the mean of n₁n₂ in the signed start w·u·v moves by at least **S − 2** when A changes her question. *Reason:* for every g, k and sign, a(u n₁ ± v n₂) ≤ 1 ± u v n₁n₂; average with w.
**T2 `excluded` [Lean, U].** If both comparisons are right and silent on P, and w·u, w·v, w·u·v lie in the span of P for some start w, then S ≤ 2. **`one_known`:** one definite content in the *span* of P is enough. It needn't be attainable itself.
**T3 `converse` [Lean, C].** Let F, H, Z be functions of the content with mean 0 in every preparation of P, and u v Z − u F − v H ≥ m > 0 everywhere (0 ≤ m ≤ 1/4, sizes ≤ 1/4). Then a linked pair with S = 2 + 2m and right, silent comparisons exists. The table depends on a mark of the half that names A's question and answer.
**T4, the exact condition [proof from T2 and T3; checked on 12 finite cases].** *For finitely many contents, a pair with S > 2 and right, silent comparisons with P exists if and only if no w as in T2 exists.* Reason: the functions u v Z − u F − v H, with F, H, Z of mean 0 on P, form a linear space. By Gordan's theorem either it contains a function positive everywhere (T3), or some start w is orthogonal to it, which says that the three signed starts lie in the span of P (T2). For cells that are nothing but two digits: S > 2 is possible exactly if no definite content is in the span.
**T5 `two_pairs`, `two_pairs_signal` [Lean, U].** Two independent pairs, not necessarily alike, A's answers not necessarily even. Pair 1: single questions of B silent; what half 1 carries beyond its digits is unlinked to A's question and answer, given the digits. Half 2: any marks. Comparisons right for all A's questions and answers. If S₁ > 2 and S₂ > 2, then **(S₁−2)(S₂−2) ≤ 2η**, where η bounds the change of the mean of n₁n₂. At 2.83 in both, η ≥ 0.34. *Reason:* above 2, A's two questions and two answers span all four definite contents of half 1 (`spans`, copied from #2126). **So the far partner prepares the cell that B lacks.**
**T6 `sameness` [Lean for the inequality, U].** Two alike independent pairs and a contact that says "same" exactly if two halves are in the same hidden condition (out of n conditions, which fix x·p). Then its chance moves by at least (S−2)²/(2n). Neither known cells nor right comparisons are needed, but n makes this small.
*New against #2126:* there both halves had to be free of marks and the first note true. Here one unmarked half is enough, no note need be true, and T4 gives the exact line. I haven't searched the literature.
*Errors [proof]:* if the four sums "note times A's answer" are off by at most ε each, T1 becomes S − 2 ≤ change + 4ε.

## Which closure conditions give w, and must a law provide them?
| Condition | Gives | Must the law provide it? |
|---|---|---|
| a. A cell with both digits and all its marks known | w (one pair is already ≤ 2; #2129) | no. Ordinary sites in OI's fixed laws have it (now and before both known); quantum cells don't |
| b. x known, p known **and** "x = p" known on cells without marks | w | no; the first two alone don't give w |
| c. Both questions can be noted and the cell returned as it was | w from *any* start | extra. It follows if the laboratory is finite, contact loses nothing, the plan can be repeated and copies leave no trace (`look_and_undo`, #2149). Unknown seeds don't help |
| d. **One** half unmarked, and a partner with S₁ > 2 | w, by T5 | holds if the half is an ordinary site of a law "next = f(surroundings) − before" and nothing around it was touched |
| e. An act on **one** half that keeps x and p but renews every mark ("fresh cell for the used one") | w, by T5, if comparisons stay right afterwards | no. If marks sit on sites of their own that can be exchanged, the law offers it. If marks are carried by the digits' own site, not |
| f. One note cell is carried to both halves, and the disturbance depends on the note cell only | both notes are true, so signals for any marks | no, but simple reciprocal adding contacts have it |
| g. "Whatever acts on a cell can be probed with a prepared copy" | w only if "prepared" includes the marks, at least in the linear span | extra. Read as "x-known or p-known copies" it gives nothing |

## Mechanisms tried
| Mechanism | Silent | Who breaks it, and how he gets the preparation | Verdict |
|---|---|---|---|
| M1 ask-once world: shared even digit m; asking a fresh half shows m, spends it and tells the partner the question; the partner answers m + x·y | everything, S = 4 twice [proof; finite: 36,672 plans] | nobody within the law: no contact shows m earlier or compares halves | **survives**. Written in: rule, even supply, single use, pairs laid at the start. The law loses information. It isn't quantum |
| M2 digits only, true comparisons | single questions | B with XX and PP | dies (#2125) |
| M3 full mark on one half only | single questions | the same reader; pair 1 is his probe | dies, signal exactly as without marks |
| M4 flags on both halves (#2126) | the two notes, at 2.83 each | whoever renews one flag, or has one known cell, with right comparisons | survives until one of these is attainable |
| M5 fresh coin at each contact | both notes | nobody, but PP after XX is no longer right | outside the class |
| M6 secret seed inside the device | outcome of one question | ask, note, undo, ask the other | dies unless waste, loss or traces of copies |
| M7 one pair, S up to 4, beside cells with x known or p known | all | a second linked pair, or a cell with "x = p" known | one pair survives, two don't |

**Why M1 keeps silent [proof].** Whoever asks a pair first gets m. Whoever asks second gets m plus a digit the first asker already fixed. For a group holding one half this is an even digit, fresh and independent of all else. A group holding both halves knows the only question that matters. So the rest of the world never shows. Readers holding halves of different pairs, crossed partners and adaptive orders are covered. The computer check treats all groups and orders; for the plans of three outside halves it takes a sample.

## The place of escape in one sentence
*Every* kind of cell that can be compared with a linked half needs hidden functions F, H, Z whose average is zero in every attainable preparation, and which together never vanish. For unmarked cells "nobody can bring about a surplus of x = p" (Z = u·v) is enough. A linked partner with S₁ > 2 produces just this surplus. So linked halves need marks, on both sides, that cancel A's trace.

## Strongest objection to my own result
"Right comparisons" is the quantum-like premise, and it isn't implied by silence: M1 and M5 show this. The round's target asks only for S₁,S₂ > 2 and silence, so T5 doesn't answer it negatively. T5 also needs right comparisons *with A's answers separately*, independent pairs and A's question before B's two notes. Which cells count as "comparable" is decided by the law, and P may be hard to compute. T4 speaks of one round of two comparisons; longer plans can only make silence harder. T3's pair is a table, not a local rule.

## Smallest missing assumption
"At least one kind of cell that can be compared with a linked half has no hidden content that stays balanced in all attainable preparations." With right comparisons this excludes S > 2. Nothing in finiteness, determinism or silence yields it.

## Recommendation for depth
*Test for any proposed law:* list the contents of the comparable cells; compute the span of attainable preparations by applying all acts until it stops growing (at most as many steps as contents); look for w by linear programming (`exists_w`). No enumeration of plans is needed for this kill.
*Proposition to prove or refute:* "There is a finite cell law whose acts include asking x, asking p, XX, PP in every order with right notes, blank note cells, cells with x or p known, and the exchange of single sites, under which linked halves keep balances F, H, Z, with S₁ = S₂ > 2." *Smallest case:* contents (x, p, one mark). *Stop* if w appears in the span for every rule with one mark per half, or if a rule keeps the balances under all listed acts. First kill to try: exchange of the site that carries the mark (row e).

## Records
`Exclude.lean` (first part copied from #2126), `check.py` (about 1 s, ends "all as expected"), `lp.py`, `span.py`. LP values are numerical; M1 and the shared kick are exact. #2118's S₁·S₂ ≤ 8 agrees with the least signal max(0,(S₁S₂−8)/4) found here for marks on both halves in one noise family [numerical]. Computing: under 5 minutes.
