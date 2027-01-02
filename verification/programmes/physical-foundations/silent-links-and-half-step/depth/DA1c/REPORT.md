# DA1c: silent links in a one-to-one law with bounded reading

*Corrected version of DA1 after the review OX; where they differ, this text holds. The points of the second review ([`review/OX/SECOND.md`](../../review/OX/SECOND.md)) are entered in the text by the coordinating session.*

## 1. Answer
**Yes, with bounded reading the exclusion is a theorem.** Take a one-to-one law in which each answer reads at most k cells, however far away, and each contact reads and changes at most k. Let inhabitants be able to exchange any content with a known one, *the cells used by contacts included*, and let contacts leave nothing dead. Then late pairs have S ≤ 2, or some group gets a message [Lean for the joining; geometry, room and time by proof]. The protocol needs at most 2|H|k exchanges (|H| = number of contents of B's half). For one pair whose partner is known, the size of the world doesn't enter. Cells used by B's contacts come on top, at most |H|k for each kind of contact.
**So nobody has to be forbidden anything, but a silent world with S > 2 must break one of the listed conditions.** Section 4 lists all of them, each with a world that uses it. None is forced by determinism, finitely many values or silence.

## 2. The theorem (`Joined.lean`)
A asks (setting x, answer a). B asks later, before ordinary news can arrive. B's half stands in a laboratory of known contents. Look at the world at one tick s just before B's ask. Version v of the experiment has the first v exchanges made.

| Hypothesis (name in Lean) | Meaning |
|---|---|
| `Chances` | hidden contents have fixed chances. They don't depend on settings, on the version played, or on the run |
| `Lasting` | both records are definite and are still the same when they meet (in Lean B's record *is* his answer) |
| `Bounded k` | an answer uses only the cells it reads, at most k. Which cells may depend on the state |
| `Exchanged` | after the last act the cells that matter hold known contents. *Waste, notes, plans and version choices stand elsewhere, with any contents, x included* |
| known cells at contacts (built into `FarSilent`, `NoDead`, `NotesSilent`) | every far cell that a contact reads or changes holds a known content. *Without this row the list is too weak in words:* world Q (`review/OX`) meets all others with S = 4, because one far cell with an unknown digit takes part in B's contact |
| `OneToOne` | each contact is one-to-one, far cells included |
| `NoDead` | any two contents of the half are told apart by some chain of contacts with known devices |
| `ActsSilent` | the group that holds both records sees no single exchange |
| `FarSilent` | nobody at far cells with known contents sees that B has made a contact |
| `NotesSilent` | no yes/no digit of B's notes, for any plan, shows x |

**Main theorem `no_silent_link`** [Lean, U]. *All nine together exclude S > 2.*
**`message`** [Lean, U]. The first six and S > 2 give at least one of: (1) one single exchange moves a correlation of the records by at least (S − 2)/(8m), m = number of exchanges; (2) a digit of B's notes moves with x by at least (S − 2)/4; (3) B's contact changes a known far cell.
**`fair_ok`** [Lean]. The nine can be met together, with S = 2. There x sits in a cell the link looks at, is exchanged away, and lies in the waste. So the premise isn't empty: it doesn't clear everything outside the half. A stronger example is `busy_ok` in `review/OX/Witness.lean` [Lean]: all nine hold, S = 2, and x changes B's answer in every run with y = 1. Far influence is allowed; S > 2 is excluded.
**`cells_card`** [Lean]. m ≤ 2|H|k.

*Why it works.* The cells looked at are found from the law and the known pattern alone. With the pattern there, the answer depends on the half only, whatever stands elsewhere. So notes and waste do no harm. One plan reads the half completely. It also shows the digit "would B's two answers differ?", and S − 2 is at most twice the change of this digit's chance.
*What counts as a content of the half:* only contents that really occur at some stage in the laboratory. Then (3) happens with positive chance; no lower size is given for it.

**With errors, `bound`** [Lean, U]. S ≤ 2 + 4mη + 8β + 2ε + 4γ. η: change by one exchange. β: chance that some cell of the pattern isn't as planned. ε: change of the digit in the notes really seen. γ: chance that these notes differ from those of exactly known devices. If each known cell and each device is wrong with chance at most δ, then β ≤ mδ and γ ≤ Dδ, with D ≤ (|H| − 1)² contacts per plan [proof]. For |H| = 5, k = 2 a message remains if δ is below 0.0037. *So "known" needn't mean exactly known. It must be known well enough.*

## 3. Protocol, room, time and runs
1. **Before:** B's half is brought into a laboratory with known contents. Holders go to the cells of the pattern: those the law would look at for each y and each content of the half, if they held the pattern. Cells used by B's later contacts are added: at most |H|k for each kind of contact.
2. **After A's ask, version v:** holders 1 to v put the known content in. The old contents leave through cells outside the pattern. A's notes and all plans are kept outside it too.
3. **Asking runs:** B asks y. The records of a and b meet beyond the reach of the exchange. Versions v and v + 1 are compared.
4. **Reading runs:** version m, then B reads the half by the fixed plan instead of asking. Known far cells are read as well.
5. **Message:** the holder found in calibration acts or doesn't; or A chooses x; or B makes a contact or doesn't.

**Room** [proof; finite]. From a cluster of m cells a free cell is at most m steps away. Clearing from the outside inwards takes at most c·m² ticks, where c is the time of one exchange or move. At least m free cells are needed, plus room for notes.
**Time and distance** [proof; numerical test]. Let the exchanges start s₁ ticks after A's ask, B ask at tick t and distance |b| > t. With round ordinary news and two or more dimensions, a change is noticed beyond its own reach unless it lies near the path from ask to ask. All such places lie within (t − s₁)|b|/t of B. If |b| ≤ 2t, a laboratory of radius 2(cm² + 1) is enough. Its known cells need no exchange: if A's ask changes one, B sees it by reading. So m doesn't grow with the laboratory. Delays of more than cm² ticks are needed.
**Runs for 1 % error at 2.83:** 3436·m² for one exchange, 215 for B's notes [proof, Hoeffding].

| \|H\| | k | m at most | runs, exchange | runs, notes |
|---|---|---|---|---|
| 4 | 1 | 8 | 2.2 × 10⁵ | 215 |
| 5 | 2 | 20 | 1.4 × 10⁶ | 215 |
| 16 | 10 | 320 | 3.5 × 10⁸ | 215 |

The table counts the cells of answers only. With three kinds of contact, |H| = 5 and k = 2, m is 50 and the runs are about 6 times as many. The numbers hold for a holder who is already known; finding him first costs about 4 × 10⁹ runs in that example by a simple bound.

*Test* [finite]: 1,239 random laws with S > 2, chains of one or two cells, x written into cells and half. Each gave a message of at least the stated size.
**Records from bounded writing** [Lean `copies`]. If an ask changes at most k cells, 2k + 1 copies of a definite record keep their majority. `Lasting` follows if this limit covers everything that happens until the records meet.

## 4. All ways out for a silent world with S > 2
The list is complete for deterministic worlds with one shared start: it is the list of hypotheses. "Lean" means that all other hypotheses and S = 4 are proved in this model.

| Way out | Example world | Open for quantum theory's completions? | Open for OI's laws (Main 3.3, SM 3.1)? |
|---|---|---|---|
| 1. The question destroys information | S1's M1, world A [Lean `loss_ok`] | yes; S4's world does it | no: next = f(present) − before is one-to-one |
| 2. Dead contents | W6's marked dust [Lean `dead_ok`] | yes in principle | hardly, but only for readers who know the neighbouring cells; so this rests on way 3 |
| 3. Some cell that takes part in a contact, a device or another, isn't known well enough | world C with a fair cell e [Lean `fair_cell`]. If e is known, A sees B's ask (`mask_ok`) | yes; Bohm's theory [memory] | **yes** |
| 4. The exchange can't be made: small teams, no free room, no such contact, too little time, the link moves along with what is exchanged, or the pair fails in known surroundings | S2's code and dust; [Lean `stuck_ok`] | not from small teams or short delays alone: quantum silence holds for all teams and delays | **yes** |
| 5. An answer or a contact reads without bound | P, the link looks into the past [Lean `past_ok`, `past_unbounded`] | yes; a law that uses the whole wave function [memory] | no with long edges of bounded degree and answers that take a fixed number of ticks; **yes** if that number grows with distance, or for "an equivalent nonlocal response map" |
| 6. Either record is rewritten or not definite | R [Lean `rewritten_ok`] | yes; theories without single records [memory] | not shown to be closed |
| 7. An exchange breaks the link, but nobody beyond its reach can see this | one dimension, x on A's first news; [Lean `seen_ok` for the change of S] | no: quantum S > 2 doesn't need one dimension | not by dimension. News on a diamond-shaped lattice cone is an open gap |
| 8. Settings, versions or chances depend on hidden contents or on the run | trivial tables | outside this question | set aside in Main 3.3 (b) |

`told_ok` [Lean] shows that silence of B's notes is needed as well: x lies openly in the half.
**Limits of ways 4 and 5.** World P with a look-back of at most T ticks reads finitely many cells. It lives only for delays up to T. If S > 2 is demanded for *every* delay, it is excluded. The same holds for links that work only within a fixed time.
**Several ways together** are possible. Ways 1 and 2 aren't the same thing: merging dead differences can leave a law that is still one-to-one.
**Quantum theory itself.** B's half has no measurement that shows whether his two answers would differ. This doesn't tell which way a completion takes. That the quantum state changes one-to-one says nothing about the hidden law.

## 5. What this says about OI (research only)
"Hidden means elsewhere, where someone else may live" isn't enough for silence. With long edges of bounded degree and the one-to-one rule, a Bell pair that works at every delay needs way 3 or 4, or answers whose duration grows with distance, or records that don't last. No inhabitant may have contents known well enough at the places that matter, or there is no room, time or contact for the exchange. In SM 3.1's rule known patches die after some ticks (S5), which points to way 3. But then lasting notes must be possible without well-known devices. This is not shown. If the preparation supplies an unbounded response map instead, way 5 is open. H-Bell is neither proved nor refuted. The gap for lattice news also remains.

## 6. Strongest objections
- The theorem needs the pair to work in a laboratory with known contents and after long delays. A world may simply not allow that. This is way 4, and it is a real physical question.
- The hidden link to x is at least 0.128 bit per use at 2.83 for **even** settings only; for uneven settings it is smaller.
- The Lean worlds in section 4 are the smallest models of each way: a half, cells and contacts. P and R as contacts plus a link rule are in OX, world A as a cell rule is in DA1. World C isn't a cell rule.
- Geometry, room and time aren't in Lean. They enter through `ActsSilent` and `Exchanged`.
- "NoDead" speaks of chains of any length, and of finitely many contents. The plan has at most (|H| − 1)² contacts, and they must fit in before A's news arrives, so |b| − t must be large enough.
- Everything is known piecewise: joint notes give S ≤ 2; automata without merging can be read completely [memory]. The joined statement with waste and notes left lying about is the new part, as far as I know.

## 7. Smallest missing assumption, and next step
For a one-to-one law with bounded reading and S > 2 at every delay, what is missing is a reason why **notes last although no contents are ever known better than the error δ of section 2 allows**.
*Next proposition:* find a contact table, one-to-one and closed under all combinations, with lasting visible notes and an unknown even digit in every device, or prove that lasting notes always yield a well-known cell. *Stop* at either.

**Files.** `Joined.lean` (all Lean statements, no gaps, standard axioms), `check.py` (1 s), `check.log`.
