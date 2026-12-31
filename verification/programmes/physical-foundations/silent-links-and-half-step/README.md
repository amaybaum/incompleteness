# Silent links and the half-step: two parallel investigations

**Status: in progress.** Research record. No premise, manuscript or status change. A1 stays retired. Successor of #2149 (`research/deterministic-carriers`), accepted by the owner as research at `c3c6acd7057b1070e678aff3c115637c04b31526`; it stays open and unmerged with all its qualifications.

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

Each line worked without the others' results. The coordinating session rebuilt every check script and proof file. All Lean files compile without gaps on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). **These are first returns.** They haven't been reviewed by a separate opponent yet, and later stages may correct them. No common mechanism was looked for at this stage.

### A. Silent links between far places

| Line | First result | Limits |
|---|---|---|
| [S1](lines/S1/REPORT.md) exclusion | Silence alone doesn't force one of two pairs down to 2: a world with S = 4 in both is silent for every plan. If comparisons of two halves are *right* (they agree with the separate answers), S > 2 is excluded exactly when certain starts lie in the span of what readers can prepare. With one half free of hidden marks, (S₁ − 2)(S₂ − 2) ≤ 2 × signal [Lean]. | "Right comparisons" is an extra demand; no law must provide it. |
| [S2](lines/S2/REPORT.md) construction | A secret spread over the whole world as a parity: any team with too few places learns nothing, exactly [Lean]. S = 4 in both pairs. It works for questions in the same tick. For late questions: if every place can be read or reset by somebody, S ≤ 2 + 4η + ε, where η and ε are the traces left [Lean]. | Uses run out with the unknown digits. Shared secret, partner rule and common tick are written in. |
| [S3](lines/S3/REPORT.md) reachable preparations | S ≤ 2 + 2 × the chance of contents outside the span of attainable preparations. A balance (*veil*) that one step of the law preserves is never pierced by any record, plan or equipment [Lean, any deterministic law, links of any range]. A small world with S = 4 in both pairs uses it. | That the balance lasts is derived. That it holds at the start isn't. In a finite one-to-one world such a veil leaves no chance events [Lean]. |
| [S4](lines/S4/REPORT.md) quantum compatibility | **World W**: one deterministic law, finitely many values per site, links of any length. S = 14/5 for each of two independent pairs, again after crossing partners, silent for every reader made of its visible cells, and one Hilbert-space description of all its tests. | The chance table is quantum theory entered by hand. An equally silent twin has S = 4. No contact reaches the waiting digits, by the author's rule. |
| [S5](lines/S5/REPORT.md) attack | If S > 2 stays silent after every history, n runs need at least 2ⁿ hidden starts [Lean]. Known, reused or closed supplies give a message; so does a touchable far cell that decides who is linked with whom. | A world built to block all of these survives, with six written-in features. |

**The five achievements in W:** a far dependence exists: yes. It changes a microscopic state: yes. It changes observable frequencies: no. A reader can send a message: no, unless someone knows a waiting digit. One quantum description: yes.

### B. The half-step

| Line | First result | Limits |
|---|---|---|
| [H1](lines/H1/REPORT.md) origin | A push that turns a small body in equal ticks has a half-step: stop it half-way. But that world is ordinary, so **the half-step alone doesn't give the quantum sign.** Together with a second demand it does, already for two carriers: *the product sign belongs to the question, never to the carriers or their past* [Lean]. | The second demand isn't derived from motion. |
| [H2](lines/H2/REPORT.md) sign-free opponent | A sign-free world with three digits per carrier has an exact half-step. The second demand in plain words: *two joint answers fix the third.* Each demand alone is met by a sign-free world, both together by none with stored answers [Lean]. Three ordinary questions with one helper already make the exchange, so the half-step reads the sign and doesn't explain it. | The table of questions that exclude each other is supplied. |

**Correction to #2149.** Its sentence that one demand on one carrier would decide holds only inside its own family, where the sign depends on the tests alone. Outside it, H1 and H2 found counterexamples independently.

## Known work found so far

See [`literature/notes.md`](literature/notes.md). Closest to A: Dürr, Goldstein and Zanghì, *absolute uncertainty*; Bendersky and others, who show that computable outputs give a signal; Wood and Spekkens on fine-tuning. Closest to B: Coecke, Edwards and Spekkens, whose group with four elements against its rival with two times two is nearly our half-step against the unsigned exchange. Credit for these ideas is theirs.

## Running it

Each folder has a `check.py` (Python 3 with NumPy, S1 also SciPy) that ends with "all as expected". `control/qcompat.py` is the quantum test used by S4. Lean files need Lean 4 with Mathlib unless they have no import; `S3/World.lean` also imports `S3/Veil.lean`.

---
_Generated by [Claude Code](https://claude.ai/code)_
