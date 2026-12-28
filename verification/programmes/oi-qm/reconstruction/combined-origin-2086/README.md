# Can sustained embedded observation explain quantum mechanics?

Result of the combined programme on issue #2086, 28 December 2026. Research records: no premise is adopted, nothing in the manuscripts changes.

## In short

**The mathematical gap is now small; the physical one is not closed.** Five conditions are enough to leave exactly quantum bits, for any number of cells:

> 1. A fully known cell has no memory: it can be exchanged for a fresh one, and nobody ever notices.
> 2. One question has a certain "yes" in some state and a certain "no" in another.
> 3. One contact records it, and the contact can be undone.
> 4. The record arises gradually.
> 5. The recorder can also be set, by some other start, to record nothing.

Nothing is assumed about entanglement, about the number of questions, about other states, or about how readings of parts determine a whole. All of that follows. The proof stands on paper and was checked by others; Lean covers it except for one step (that the record itself connects the states). PROOF-MARK

Conditions 2 to 5 describe one controllable recording apparatus. Condition 1 is about the world. OI gives none of the five.

## What was found, in order of weight

1. **One question and one gradual record are enough** (Lean, with connection between states assumed; that step is on paper). See `RESULTS.md` 1 and `PROOF.md`.
2. **Readings of single cells determine every group: now a conclusion** (Lean). Most reconstructions assume it. The reason: a second cell can decide about a step that only a hidden link would feel, and it notices nothing.
3. **Links and three numbers come from the way a record begins** (Lean). A recorder that can be set to record nothing, and that then learns bit by bit, can't do so without links or with only two numbers.
4. **Deciding forces a continuum.** If a cell can decide whether a record is made, and no trace is left when nothing is recorded, a cell has endlessly many complete states (core in Lean). Finite worlds can only approximate it.
5. **No world made of separate hidden parts can meet the conditions**, if choices are free (Lean).
6. **The whole must remember exponentially much**: later answers must depend on at least 0.19·2ⁿ bits about how n cells were prepared, though only n bits can be read. No fixed number of hidden bits per cell suffices (`WHOLE.md`).
7. **Undoing can't be dropped.** Without it, cells with four, five or more numbers survive (Lean).
8. **Protection comes from the start and from outside, not from the law.** A one-to-one law keeps restricted knowledge but can't create it. A machine was built in which one unchanging rule decides, renews its apparatus and restricts what anyone inside can know. It has no Bell value above 2.
9. **The threshold claim about surroundings isn't right as reconstructed.** A corrected criterion is in `FORMATION.md`.

## Seven answers

**Which previously assumed properties of quantum mechanics have now been explained?** *Explained* here means derived from other conditions that are themselves assumed. Entanglement; three balanced questions; three numbers per cell; exact questions for all other states; that all complete states can be reached from one another; that readings of parts determine the whole (local tomography, which separates complex from real quantum theory); the continuum of states. None has been explained from OI alone.

**Which reconstruction conditions follow from OI itself?** Almost none. If chance is ignorance of the hidden state, OI gives mixtures, linear chances and ordinary states after a result. It gives undoing for the *whole*, not for the part an observer sees.

**Which require additional physical assumptions?** Like cells with finitely many numbers; no usable influence at a distance; one exact question; undoing of the visible part; a quiet start and gradual contacts; and that a fully known cell has no memory. `ASSUMPTIONS.md` lists what each means in a laboratory.

**Can the same underlying physics produce both quantum-compatible and quantum-incompatible observations?** Yes. The same one-to-one law gives restricted knowledge from a balanced start and prohibited knowledge from another start. Quantum behaviour is then a property of the start and of what is supplied, not of the law alone.

**What prevents an embedded observer from acquiring prohibited information through additional apparatus?** In the worlds studied: no apparatus inside starts with it, and the law keeps the total. Any number of additional cells changes nothing. The protection fails as soon as one supply with both complementary bits known comes in, or as a consulted record's partner returns. OI doesn't exclude this.

**How close are we to a genuine physical derivation of quantum mechanics?** For the mathematical part, close: five short conditions leave only quantum bits. For the physical part, not close: no known world, except quantum theory itself, meets the list, and no reason is known why ours should. Dynamics, particles, fields and measurement as an event aren't addressed.

**What is now the single most consequential investigation?** One world with everything: a one-to-one law on a whole with an influence at a distance that nobody can use, balanced from outside, whose observers have undoable, gradual records that can be set to record nothing. Either it exists without quantum amplitudes put in by hand, or their use is forced. See `NEXT.md`.

## Where to read

| Question | File |
|---|---|
| Statements and their standing | `RESULTS.md` |
| The main proof in one piece | `PROOF.md` |
| What the whole must contain | `WHOLE.md` |
| What depends on what | `MAP.md` |
| Physical meaning of each assumption | `ASSUMPTIONS.md` |
| Errors, larger apparatus | `ROBUSTNESS.md` |
| The machine | `AUTONOMY.md` |
| Observers, surroundings, the threshold | `FORMATION.md` |
| Lean coverage | `LEAN.md` |
| Who checked what, how to rerun | `VERIFY.md`, `CORRECTIONS.md`, `SHA256SUMS` |
| Pull requests, #2076 | `INTEGRATION.md`, `HANDOVER.md` |
| Limits and use | `RESOURCES.md` |
| Next decision | `NEXT.md` |

`plan/`, `first-attempts/`, `follow-ups/`, `checks/` and `programs/` hold the working record, with superseded statements left as written.

Kept apart: the suspended programme of #2061, the reserved question of #2064 and the original blind comparison of #2067. None of their material was used. Four private files on the earlier work didn't arrive; what concerns them is a reconstruction, not an authentication.
