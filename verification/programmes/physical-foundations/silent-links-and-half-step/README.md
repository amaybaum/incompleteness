# Silent links and the half-step: two parallel investigations

**Status: complete, for the owner's decision.** Research record. No premise, manuscript or status change. A1 stays retired. Successor of #2149 (`research/deterministic-carriers`), accepted by the owner as research at `c3c6acd7057b1070e678aff3c115637c04b31526`; it stays open and unmerged with all its qualifications.

**Goal link (§A.47).** #1973 M1 to M4, with #1958, #2104, #1060 and #2003. Decisions served: can links without a speed limit stay unusable for messages, for reasons found in the law; and does the law supply the local operation that selects the quantum sign rule?

## Authorization

Owner (`amaybaum`), coordinating Claude session, 31 December 2026, received after 14:41 and before 14:48 UTC. Extracts, verbatim:

> I authorise immediate execution of two parallel BFS–DFS–Lean investigations within one coordinated research round.

> Can a deterministic microscopic world with finitely many values per site support influences without a universal speed limit while preventing physically admissible embedded observers from exploiting them for communication?

> Can the half-step identified in #2149 arise naturally from classical microscopic dynamics and physically realisable operations?

> Do not assume that a common mechanism exists. Investigate that possibility after the independent first-stage results are recorded.

> An attack requiring a particular preparation must demonstrate how an embedded observer can physically produce it. A defence requiring an inaccessible preparation must explain why the dynamics prevents its production.

> A negative result closes only the class covered by its hypotheses. Do not infer the impossibility of all finite-alphabet deterministic worlds from the failure of a particular family of mechanisms. Any proposal to adopt a new foundational premise requires my separate decision.

> Research only. No manuscript changes. No premise changes. No merges or releases. No administrative closures. No special workflow dispatches or freezes. Preserve all previously retired assumptions. Preserve all suspended and protected investigations. Keep gravity paused. Defer outside specialist review and the computing-capacity calculation.

## Work package (WP-2, §A.51)

| Item | Content |
|---|---|
| Writer | the coordinating Claude session; nobody else writes on the branch |
| Branch | `research/silent-links-and-half-step`, from `main` at `5a0513a8b6ec601e44b0d771f054cae488fde2f2` |
| Paths | `verification/programmes/physical-foundations/silent-links-and-half-step/` |
| Operations | commits and ordinary pushes on this branch; one draft pull request; comments on it and one record on #1973; only the automatic checks of drafts |
| Resources | as in #2149: seven independent first lines, each at most 40 minutes of computing; at most nine participants at a time; then depth, opponents, final reader |
| Split | about 75 % for investigation A, 25 % for B |
| Stop | per investigation: a credible construction, a meaningful exclusion theorem, the smallest missing physical assumption named precisely, or evidence of unjustified fine-tuning. Also: a mismatched head, protected material needed, or a step that needs a premise decision |

Not opened or used: #2061 and #2073, #2064, the blind part of #2067, neutrino material, and all other protected comparisons.

## Definitions fixed before the calculations

- **World.** Sites with finitely many values each, one deterministic law. The law may contain links between far sites that depend on the state. Kept apart: finitely many values per site; a finite carrier; finite memory of an observer; a finite universe; a finite speed.
- **Observer, reader, setting, record.** Patterns of the same sites under the same law. A **reader** may hold any region it can occupy; *several readers may cooperate*.
- **Admissible preparation.** What such patterns can bring about, including sorting runs by earlier records. The only thing taken as given is a stated law of the start. "Nobody may read this" isn't a reason.
- **Five achievements, reported separately:** (1) a far dependence exists; (2) a far act changes a microscopic state; (3) it changes observable frequencies; (4) an embedded observer can use the change to send a message; (5) the results have one quantum description.
- **Silent.** For a fixed receiving procedure, the joint frequencies of everything the receivers can hold before ordinary news could arrive (outcomes, times, misses, failures, old notes, extra equipment, later acts) don't depend on the far act. What shows only after reunion is listed separately.
- **S** is Bell's value: at most 2 without far influence, at most 2.83 in quantum theory, at most 4 in general.

## Decision rules

**A.** *Construction:* one law, two independently prepared linked pairs, S above 2 for both, every run counted, settings independent of the start, silent for every arrangement of three readers and for cooperating readers, with each restriction on preparations derived from the law and a stated start. *Exclusion:* a proof that in a named class some comparison, act or combination always signals or keeps one pair at 2. A mechanism may be silent and still not quantum; that is reported, not hidden.

**B.** Three outcomes are kept apart: the half-step can be programmed; it is available under the common law; it is required under conditions that have their own justification. The unsigned exchange (X to Z, Z to X, Y kept) is the opponent. A condition that already contains the quantum sign doesn't count.

**Controls.** Negative: the silent table 1, 1, 1, ½, which no quantum system produces. Positive: the silent three-laboratory table of #2149 (review X2), which is exactly quantum.

## First stage: seven independent lines

Each line worked without the others' results. The coordinating session rebuilt every check script and proof file. All Lean files compile without gaps on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). **These are first returns.** What opponents corrected afterwards is stated in the section *Second stage*. No common mechanism was looked for at this stage.

### A. Silent links between far places

| Line | First result | Limits |
|---|---|---|
| [S1](lines/S1/REPORT.md) exclusion | Silence alone doesn't force one of two pairs down to 2: a world with S = 4 in both is silent for every plan. If comparisons of two halves are *right* (they agree with the separate answers), S > 2 is excluded exactly when certain starts lie in the span of what readers can prepare. With one half free of hidden marks, (S₁ − 2)(S₂ − 2) ≤ 2 × signal [Lean]. | "Right comparisons" is an extra demand; no law must provide it. |
| [S2](lines/S2/REPORT.md) construction | A secret spread over the whole world as a parity: any team with too few places learns nothing, exactly [Lean]. S = 4 in both pairs. It works for questions in the same tick. For late questions: if every place can be read or reset by somebody, S ≤ 2 + 4η + ε, where η and ε are the traces left [Lean]. | Uses run out with the unknown digits. Shared secret, partner rule and common tick are written in. |
| [S3](lines/S3/REPORT.md) reachable preparations | S ≤ 2 + 2 × the chance of contents outside the span of attainable preparations. A balance (*veil*) that one step of the law preserves is never pierced by any record, plan or equipment [Lean, any deterministic law, links of any range]. A small world with S = 4 in both pairs uses it. | That the balance lasts is derived. That it holds at the start isn't. In a finite one-to-one world such a veil leaves no chance events [Lean]. |
| [S4](lines/S4/REPORT.md) quantum compatibility | **World W**: one deterministic law, finitely many values per site, links of any length. S = 14/5 for each of two independent pairs, again after crossing partners, and one Hilbert-space description of all its tests. | As first coded it could signal along a crowded row; the corrected law in [`depth/W`](depth/W/REPORT.md) is silent. The chance table is quantum theory entered by hand. An equally silent twin has S = 4. No contact shows, copies or sets a hidden content, by the author's rule. |
| [S5](lines/S5/REPORT.md) attack | If S > 2 stays silent after every history, n runs need at least 2ⁿ hidden starts [Lean]. Known, reused or closed supplies give a message; so does a touchable far cell that decides who is linked with whom. | A world built to block all of these survives, with six written-in features. |

**The five achievements in the corrected W:** a far dependence exists: yes. It changes a microscopic state: yes, in the same tick. It changes observable frequencies beyond ordinary news: no, for mutual links and even waiting digits at the start, and because no contact shows, copies, sets or removes a hidden content or distance. A reader can send a message: no, under the same conditions. One quantum description: yes.

### B. The half-step

| Line | First result | Limits |
|---|---|---|
| [H1](lines/H1/REPORT.md) origin | A push that turns a small body in equal ticks has a half-step: stop it half-way. But that world is ordinary, so **the half-step alone doesn't give the quantum sign.** Together with a second demand it does, already for two carriers: *the product sign belongs to the question, never to the carriers or their past* [Lean]. | The second demand isn't derived from motion. |
| [H2](lines/H2/REPORT.md) sign-free opponent | A sign-free world with three digits per carrier has an exact half-step. The second demand in plain words: *two joint answers fix the third.* Each demand alone is met by a sign-free world, both together by none with stored answers [Lean]. Three ordinary questions with one helper already make the exchange, so the half-step reads the sign and doesn't explain it. | The table of questions that exclude each other is supplied. |

**Correction to #2149.** Its sentence that one demand on one carrier would decide holds only inside its own family, where the sign depends on the tests alone. Outside it, H1 and H2 found counterexamples independently.

## Second stage: depth, common mechanism, opponents

The consolidated answer is in [`ASSESSMENT.md`](ASSESSMENT.md). Every script and Lean file named here was rebuilt by the coordinating session; no gaps, standard axioms.

### Silent links in depth

| Record | Result | Limits |
|---|---|---|
| [Corrected W](depth/W/REPORT.md), reviewed twice in [OA](review/OA/REPORT.md) and [its second part](review/OA/SECOND.md) | S = 14/5 for both pairs with settings made inside the law. No signal beyond the ordinary speed of two places per tick in 21,096 exact runs, in the opponent's own model, or by proof. | An existence result. Two start conditions and two prohibitions are written in. |
| [One kind of matter](depth/DA2/REPORT.md) (law L), reviewed in [OL](review/OL/REPORT.md) | Devices, tested halves, sources and readers are the same carriers with **one** deterministic contact. S = 9/4 for two pairs in one run. Silent for every finite plan of the whole world whose decisions use only records, fine digits counted [Lean `silent_exact`]. No recipe can make a carrier whose next digit is known: that is derived from the contact and the start. | That secrecy isn't what makes L silent; the law of chances is chosen so that far contacts exchange. A contact shows only its result; that is chosen too. Endless digits per carrier are needed. The quantum value is one whole number put in by hand; the next one gives an equally silent S = 3. |
| [Exclusion with bounded reading](depth/DA1c/REPORT.md) | One-to-one law, answers and contacts that use at most k cells at any distance, contents (those used by contacts included) that can be exchanged with known ones, nothing dead, lasting records: late pairs have S ≤ 2 or some group gets a message [Lean `no_silent_link`]. The conditions can be met together with S = 2 [Lean]. Eight ways out are listed, each with an example; for some it is only a model in which that one condition fails. | It isn't a theorem about all finite-alphabet worlds. Room, time and geometry are on paper. |
| [Opponent OX](review/OX/REPORT.md) | Found a one-to-one world with known devices and readable cells that is silent with S = 4: its link reads the past of a whole region. The [second reading](review/OX/SECOND.md) added a missing condition to the words of the corrected theorem and a better example that meets all conditions. The earlier list of four ways out ([DA1](depth/DA1/REPORT.md)) was therefore not complete. | That link reads without bound. |

### The half-step in depth

[Additive capacity](depth/HD/REPORT.md), reviewed in [OB](review/OB/REPORT.md) [Lean]: *no single test tells apart more than 2ⁿ preparations of n carriers.* With repeatable, order-free questions and excluded questions left open, two compatible answers then fix the third by one constant. With a half-step on one carrier, no stored list of answers is possible, and for three carriers the Pauli rule follows. A simple local law has the capacity for every n and no half-step; another world has the half-step and lacks the capacity. Given the other conditions, capacity is equivalent to the second demand, and the half-step is equivalent to the quantum sign: a translation, not an origin. No law with both was found that doesn't have the sign written in. For three parted carriers both together exclude laws in which each carrier answers from its own question only.

### Common mechanism

[Remove-and-vary test](common/REPORT.md). Keeping the hidden push, the hidden contents and the overwriting fixed, silence with S = 2.8 stays while capacity, half-step and sign go on and off. A silent world with **S = 4** has capacity, half-step and the opposite signs as well. An uneven push gives a signal and leaves half-step and sign untouched. **No common mechanism was found**, and the proposed ones are ruled out as stated. There is one shared ingredient, questions that disturb each other, and one arrow each way: silence with S > 2 forces such disturbance, S − 2 at most the disturbance summed over two settings [Lean `kick`]; capacity and half-step on three parted carriers force a far influence. Neither arrow contains the sign.

## Known work found so far

See [`literature/notes.md`](literature/notes.md). Closest to A: Valentini (2002), who shows for two wings that signals appear exactly off a balanced start, up to special cases; Dürr, Goldstein and Zanghì, *absolute uncertainty*; Bendersky and others, who show that computable outputs give a signal; Wood and Spekkens on fine-tuning. Closest to B: Coecke, Edwards and Spekkens, whose group with four elements against its rival with two times two is nearly our half-step against the unsigned exchange. Credit for these ideas is theirs.

## Running it

Each folder with calculations has a `check.py` (Python 3 with NumPy, S1 also SciPy) that ends with "all as expected". `control/qcompat.py` is the quantum test used by S4. Lean files need Lean 4 with Mathlib unless they have no import; `S3/World.lean` also imports `S3/Veil.lean`, and `depth/HD/Three.lean` imports `Capacity.lean` and `Selection.lean` of #2149 (`deterministic-carriers/depth/CO`), `review/OB/Together.lean` imports `Capacity.lean`, `review/OL/Bridge.lean` imports `depth/DA2/Depth.lean` and `Links.lean`, and `review/OX/Witness.lean` imports `depth/DA1c/Joined.lean`.

---
_Generated by [Claude Code](https://claude.ai/code)_
