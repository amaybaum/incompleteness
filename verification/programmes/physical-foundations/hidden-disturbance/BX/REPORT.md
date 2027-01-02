# BX: attack on line B (B1 and B2), 2 January 2027

Own programs `attack.py`, `attack2.py`; `check.sh`, `check.log`. CPU 2.5 s. One AI instance; not an outside review. I read B1's and B2's reports, programs and theorem statements. I did not run their Lean files again.

**Verdict.** No theorem fell. B1's protected kind of matter holds, and its weakest clause can be made weaker. What falls is wording. Two of B1's headlines are too wide, and one sentence is false: an inhabitant *can* count the kicks. In B2, "counting proves change" needs assumptions that the answer leaves out, and its ½ needs one more. The two lines speak of different changes and must not be added up.

## B1
**1. HIGH. The kick itself can be recorded.** In B1's own law the meter's p goes over to the body unchanged. Read the *meter's* p afterwards: the record tells in every single run whether the body was kicked [finite, 8 of 8]. This needs no clash. An inhabitant can calibrate it on bodies whose p was known. What stays hidden is that the kick makes a difference, not the kick.
> Replace "no inhabitant built from the law's matter can count it" by: "no later answer of the body shows it. Whoever knows the law can read the meter's p and learn in which runs the kick occurred. What stays unknown is the value that was kicked."

**2. HIGH. "Whatever the mechanism … contents that everybody finds equally likely" is false.** The theorem is relative to a spread m that the contact keeps. If m is the actual spread, its condition is empty. Counterexample in B1's own linear law: the meter reads b, b changes places with a spare made the same way, and the spare leaves. Repeatable. With lean ½, p of b has changed in 3/8 of the runs and its law is the same for *every* lean. The joined contents have chances ¾ and ¼ [finite]. So `own_kind` ("exactly when even") holds for added kicks only. Its converse isn't in the Lean statement either, though it follows at once.
> "For contacts that add an independent kick, or that keep the even spread of what is accessible: a change is invisible in the whole accessible law exactly if it joins equally likely contents. A contact that *replaces* contents by others from the same spread hides its change for any spread."

"Acts by itself on what is accessible" is the other large assumption. At the level of complete contents and a one-to-one law the theorem says only μ(πx) = μ(x).

**3. MEDIUM. Unbounded momentum.** Right for an added kick independent of p. That class is natural: if a reciprocal contact leaves q exactly as it was, the kick must be an added one [proof]. But a contact that mixes, p′ = a·p + c·p_m with a² + c² = 1, keeps a bell-shaped spread for ever and changes p. And "still sees it in the counts" has a price: for width s and kick k at least about 0.6 (s/k)² runs, and for a kick of either sign about 1.2 (s/k)⁴. With k/s = 1/100 that is 6·10³ and 10⁸ [numerical]. This is the same kind of protection as a lean b, which B1 counts as partial.
> "An independent added kick is never *exactly* hidden by a normalisable spread. It is hidden up to about (s/k)² runs, or (s/k)⁴ if its sign is random. In ordinary mechanics exact hiding needs a closed quantity, a limitless spread, or a contact that mixes instead of adding."

**4. MEDIUM, in B1's favour. First readings can be hidden too.** With fewer facts known than possible, the kick of *any* question that fits all known facts is invisible, also if its answer was open: 15 of 15 and 90 of 210 cases for two bodies [finite]. So "again" in the answer is too narrow, and section 7 ("exactly if the answer was certain") drops the condition "as many facts known as possible".
> "A kick is hidden exactly if the question fits every known fact. Only if as many facts are known as possible does this mean that the answer was certain."

**5. Carriers: the attack failed, and the clause can be weakened.** *Before* the decision the carrier may meet anything, any number of times: 71,280 outcomes, none exposes [finite; for any number of bodies: sorting by q_e and forgetting p_e keeps an even spread, then the act is linear, proof]. Reading the carrier's q after the decision is harmless too [proof: it kicks only the carrier's p, which is forgotten]. Between deciding and leaving, a second contact with the decider or a look at the carrier's p breaks half-knowledge. **One** decision without trace is enough to expose a body of three [finite]. "Only carriers decide" can go: a body may decide directly, as often as it likes, if *one* copy of the deciding fact is out of reach (16,320 cases, none exposes) [finite; same proof].
> "Clause needed: a fact that decides has at least one copy that nobody gets back. Further copies, earlier contacts and reuse of the decider do no harm."

This is a physical condition on copies. But nothing in B1's law stops an uncopied body from deciding. As it stands the clause is an operation forbidden by name (protocol rule 4), and the origin table must say so: "never q and p of one body: supported, *given two supplied clauses*". "They carry it" holds under these clauses only. "Out of reach" is relative: two groups that pool their carriers fall under the break.

**6. MEDIUM. "Some ignorance at the start is always supplied" [proof]** covers chances over many possible starts. In a deterministic world there is one start, and inhabitants count frequencies within it. Whether one definite start can look even to inhabitants with limited memory isn't touched.
> "If chances mean a spread over starts, …; whether counts within one definite history can do it is open."

**7. LOW. Sorting.** "No plan … fewer than about 1/b²" holds only for plans that succeed with fair chance. From lean 0.01 a rare but flagged success needs 148 bodies that all agree [proof].

**8. `no_record_foretells` is right and sharp, also in quantum theory:** two separate bodies along (1,1,1)/√3 have all nine averages ⅓, so the best guess is right ⅔ each time. It isn't the three-body sign argument. It is the Peres–Mermin square of last round's six-run bound, without definite contents. Gentleness *given the record* is an assumption close to the conclusion.
> "A record either leaves one of the nine guessed right at most 2 times in 3, or the reading isn't gentle for those who hold it."

**9. Clash d.** Right: size and clash are the only conserved amounts of a set of known linear facts [finite for 1 and 2 bodies; any number: Witt's theorem, memory]. Limits: two-valued bodies and facts known fully or not at all. Leaning or continuous spreads have more such amounts. "n needs d ≥ n" presupposes records that fit together; a linked partner "knows" both with d = 0. d is half the rank of the commutation matrix, known from stabiliser codes; the world is the half-known toy theory with classical control [memory]. Say "known".

## B2
**10. HIGH. Counting alone proves no change in the bodies.** `one_run` is right and covers deterministic and random worlds. Its assumptions: each question has *one* answer in each run; something exists (contents) on which all later chances depend; fresh devices; a question is the same act in every run; the start doesn't depend on the run. Devices that share a note give χ = 6 with untouched bodies and fair averages. B2 then counts the note as contents. So the theorem says exactly "something remembers", with an amount; for the six runs this is the known 4 against 6. An inhabitant can't rule out notes by exchanging devices. So χ > 4 shows no protected matter, while χ ≤ 4 is necessary for matter that is only read off.
> Answer 3: "Counting right products proves: either the contents (bodies, devices or surroundings) change within the run, or one of these fails: one answer per run, complete contents, fresh devices, same act in every run, start independent of the run. It doesn't say what changes, or that a body does."

**11. MEDIUM. κ counts any change, however tiny, as a full one.** A stronger bound holds: with Δ for the change of an average since the start of the run, **Σ over runs of [½E|Δ_second| + ½E|Δ_third| + W] ≥ 1** [proof: replace first the third, then the second question's chances by those at the start; each step costs at most half of |Δ|; 60 random worlds agree, sample]. Use this form; it excludes "arbitrarily small changes do it". Quantum theory with the wave as contents satisfies both, far from the limit: Σκ = 5 to 6, by size 2.5 to 3.7 in the cases tried [numerical]. If the wave is only knowledge, "change" is only new knowledge. So the table's "change is real in single runs" needs "if contents are things in the world".

**12. HIGH. ½ per full comparison needs more than the answer says.** `alike_half` assumes that *at given contents* each comparison averages the product of two local values. Without it the bound is 0: fair independent bodies with signs h, k and XX = hh′, YY = kk′, ZZ = −hh′kk′ have product −1, obey the sum rule, and nothing changes [finite].
> Add to answer 4 and to the table: "if, at given contents, each comparison averages the product of a value of each body".

**13. Amounts rebuilt.** 1/5: all 2¹⁵ lists, least 3 of 15 [finite]. (n−2)/(2(n−1)): right for even n. ½ − 2^(−n/2): right from n = 2; own count gives 0.167 and 0.257 for n = 3, 4. LOW: `change.py` prints 0.161 and 0.256, because its number of runs is D⁴/2 instead of (D⁴ + D²)/2; the bound stays valid. I didn't rebuild the optimal model itself.

**14. `reach`.** Right for chances at given complete contents. It is violated "local causality", no more: it doesn't separate dependence on a distant *act* from dependence on a distant *answer* (protocol rule 7). In quantum theory the third answer merely becomes certain.
> "Chances of bodies not yet asked differ from those at the start. With settled answers this is an influence of distant acts; with random laws it may be dependence on distant answers only."

**15. Levels table: agreed, with three notes.** (a) 5 − 6g is right. It holds for unsorted averages as well if all four sorted groups are kept with their signs, since the inequality can be averaged over them [proof]. (b) "Only two named averages" are two quantities in three conditions. (c) "2√2 and ball need none" holds because "one run reads all comparisons rightly" is assumed instead. Say so; the need has moved, not gone.

**16. Twins.** The Lean proof takes the relation to be "no plan distinguishes". So the theorem rewords hiding and gives no reason in the law. Strike "the exact form of 'hidden for a reason in the law'"; write "a test for a proposed reason".

## Do B1 and B2 fit together?
- No contradiction, but **two different changes**. B1's kicks touch only questions that don't fit with the one read; for questions that fit nothing changes, κ = 0. B2's change concerns the *fitting* questions still to come in the run, forced by the odd sign. B1 hides the first kind in an even-sign world. Nobody has hidden the second kind for a reason in the law.
> Joint sentence: "Hiding is explained, given supplied clauses, only for kicks that the odd sign doesn't need."
- *New levels.* B1's matter meets **G6a** trivially, in every single run. It meets **G6b** only after the first reading has a copy out of reach: if p was known and the first meter is still in hand, the second reading shows. Section 7 must be rewritten in these terms.
- *Same theorem twice:* B1 `change_needs_ignorance` is B2 `balance` (2(1 − g) = 1 − |m|). B1's `no_record_foretells` is stronger than B2's Σ(1 − |m|) ≥ 1: if products are right, *one* run already has Σ(1 − |m|) ≥ 2, so ≥ 1 for its two later questions, without settled answers. Keep B1's form.
- Covered-or-seen gives identical laws, hence twins at once. Twins are wider: laws may differ where nobody can ask.

## Left open
Whether a law can make "a deciding fact has a lost copy" come true by itself; whether one definite history suffices (6); the optimal model and the Lean proofs were read, not redone.
