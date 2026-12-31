# D1: when does learning about a carrier have to cost something?

*Research record by one AI participant, no second reader. Nothing adopted; no premise or status changes.* Tags: [Lean] [proof] [finite] [numerical] [reading] [memory]; U universal, T typical, C construction, O open.

**Fixed before computing.** *Proposition:* where every contact is an undoable law of one kind of carrier, extracting information destroys a named ability, whatever apparatus is used. *Smallest example:* a carrier with two questions x, z and one fresh carrier. *Counterexamples sought:* definite digits; a carrier with an idle part; a classical world with small steps and few numbers. *Stop:* proof in a stated class, counterexample, or a smallest extra premise that survives.

## 1. Answer
- **As stated the proposition is false.** Reversible digits are one kind of matter with undoable contacts only. They copy and decide without any reaction.
- **It becomes true with one property of the world,** which I call *hidden mixtures*: two mixtures with the same averages of x and z are alike for every possible apparatus, although some carriers are fairly sure of both. The ability lost is then z itself. Nobody can hold x and z of one specimen in full, also not with helpers or later.
- **The bridge from OI's finite steps fails, with numbers.** A classical ring with finer and finer steps never becomes a world of few numbers. A gap of at least 0.093 remains.
- **A ban on knowing both digits does not survive logic.** If carriers have two definite digits and matter can copy, decide and undo, the ban breaks. So, in that class, such a ban can't be the source of the disturbance.
- **No reason was found why an observer needs hidden mixtures.** The stopping rule fired: a counterexample, and a named extra premise that isn't an observer condition. That it is the smallest possible one is not proved.

## 2. The disturbance theorem
**D1 [Lean `disturbance`, U].** Take four starts with averages (x, z) = (±c, ±c). An apparatus, however large, ends with two answers from one specimen. It shows x with share a and z with share b. If the even pair (++, −−) and the odd pair (+−, −+), each mixed evenly, differ for the apparatus by at most l (as a chance), then
> (a + b)·c ≤ 1 + l.

- With l = 0 and c > ½ nobody gets both in full. "Two answers" covers helpers, delay, return of the note, and a second observer who keeps a copy.
- **Exchange is no exception.** Whoever takes the carrier over may choose x *or* z. *Choosing* isn't lost, *keeping one and asking the other* is. For boxes this costs most: a + b ≤ 1.
- **Round carriers:** a² + b² ≤ 1 [Lean `share_circle`; known in quantum theory, memory]. If anybody keeps x in full, z is gone for all. It returns only if every copy of x is given back.
- **General rule for mirror-symmetric carriers with two numbers, if every mathematically possible question exists** [proof]: both shares are possible exactly if ax + bz ≤ 1 for all possible carriers.
- **"z certain leaves x open" isn't enough.** By the same rule the carrier |x| + |z| ≤ 1 shows both in full to one question.

**Rival.** Digits: a = b = c = 1, so l = 1. The question "do they agree?" shows what was hidden. **Smallest difference:** does such a third question exist?

**Where hidden mixtures can come from**
| Source | Result | Tag |
|---|---|---|
| Undoable copy into a note with one state per certain answer, symmetric carrier | certain x leaves one state only | [Lean, P1B `Undo`] |
| Finitely many classes, undoable laws, continuous time | some questions can't be asked together: if all could, every gradual law would do nothing | [Lean `no_flow`, U; near to Hardy, memory] |
| Preparation is limited, both digits definite | not stable, section 4 | [Lean] |

## 3. One contact gives the circle, without limits
**D2 [Lean `circle`, `score`; U in its class].** Carriers with two averages. Turning x over keeps z. Certain x leaves no z. *Two alike, separately prepared* carriers can meet in the copying contact, and if the second has z = 1, the old z of the first is found on it again. Then x² + z² ≤ 1, and so S ≤ 2√2 with any partner.
- *Idea in one line:* let (x, z) meet (−x, z). In the branch "x agreed" the carrier has z/√(1−x²) squared, which may not exceed 1. With an error e in that branch: z² ≤ 1 − x² + 2e [Lean `circle_error`].
- *Compared with P1B and XB:* no small tilts and no limit. "z certain leaves x open" is a result. Stadiums are excluded, since here the contact acts on two alike carriers, not only on a fresh note. The price is that stronger use of the contact.
- *"Found again" follows* if z = 1 is possible in one way only and the contact can be undone [proof]: a quiet second carrier stays as it is, so the first undergoes an undoable change of its own that keeps x.
- Carriers with more numbers: covered only if a mirror keeps x and z and reverses the rest [proof]. Otherwise O.

**The open form of the owner's hypothesis (XB).** *"One indivisible kind of carrier, separate questions fix joint states, all changes undoable; then copying and deciding imply S ≤ 2√2."*
- **Counterexample if "indivisible" only means "doesn't split into labelled kinds"** [proof, C]. Every carrier is a quantum bit together with a box part. This body doesn't split, separate questions fix joint states, copy and AND act undoably on the quantum bits. The box parts idle and reach S = 4, and x, z of the quantum bits still exclude each other.
- **Repair:** say "certain x leaves exactly one state". That excludes the idle part. With D2's further premises S ≤ 2√2 follows. Copying is used, deciding isn't. Classical digits pass too.
- **O:** carriers with more numbers; x certain in several ways without an idle part.

## 4. Definite digits can't keep a secret from matter that decides
**D3 [Lean `and_breaks`, U in its class].** Every carrier has definite digits (x, p). Contacts are one-to-one maps.
- *Copy:* a note takes over x. If the note's own p is 0 the source isn't touched. The note's p is even.
- *AND:* any one-to-one map that puts x₁x₂ on a third carrier; second digits and helpers may react in any way.
- *Then:* AND, copy the result, undo the AND. Either x₁ and p₁ (or x₂ and p₂) are known together better than evenly, or, given p₁ = p₂ = 0, **both digits of the note are known with chance at least 3/5**.
- All 256 sharp reactions were also enumerated: the least is 3/5, the usual reaction gives exactly 3/5 [finite]. For it, repeated comparison lifts 3/5 to above 0.999 in 12 rounds [finite].
- *Controls* [finite]: with additive contacts only, nobody passes ½ (random circuits, three carriers). Round carriers survive: the third ends at (0.8, 0.6), on the circle.

**Meaning.** Copying and deciding, two abilities of observers, do exclude one rival: definite digits *with* a ban on knowing both. They don't exclude definite digits without a ban. **Limits.** Two digits per carrier. The undoing must be possible for somebody. If AND is done by reading and throwing away, the ban holds, but then a contact isn't undone by anyone. Digits whose answers depend on other carriers, or on the whole set-up, aren't covered.

## 5. The bridge from finite steps
XR: contacts gradual + finitely many accessible numbers + own complete states can't hold together. OI's own kind of law has finite steps and values. Does it look like the first two from afar?

**D4 [Lean `step_times_number`, U].** Let all questions of a classical carrier be askable together, with d classes, and let an undoable step change no chance by more than δ. If the start can ever be turned into one that is told apart from it with certainty, then **d·δ ≥ 2**. A ring reaches equality.
**D5 [Lean `gap`, `gap_number`, U].** A classical carrier is turned by eighths, x is certain at 0° and 180°, z a quarter later. If three numbers (1, cos, sin) describe all answers up to l, then **l ≥ 0.093, whatever the step size**.

| Ring of N places [numerical] | 16 | 64 | 256 | 1024 |
|---|---|---|---|---|
| step δ | 0.191 | 0.049 | 0.012 | 0.003 |
| x alone or z alone against a round carrier | exact | exact | exact | exact |
| four readings in a row, carrier replaced each time | 0.107 | 0.020 | 0.005 | 0.001 |
| x and z together: alternating mean of "agree" (0 if mixtures are hidden) | 0.414 | 0.414 | 0.414 | 0.414 |
| least error of any three-number description found | 0.207 | 0.211 | 0.211 | 0.211 |

**What happens to undoing and disturbance.**
- In the ring world a reading can *exchange* the carrier for a prepared one. That is one-to-one. It gives gradual turns, three numbers and full disturbance, up to an error that vanishes with the step.
- The old carrier still knows z. Whoever can undo the reading must hold it, and then can also ask it. **So undoing and hiding exclude each other there.** Few numbers appear only as long as the old carrier never returns.
- Without any hidden part, small undirected steps in the chances can't exchange two answers at all: some answer is wrong with chance ≥ ½ [proof: the determinant stays ≥ 0].

**Which of the three does an observer in OI give up?** At the level of the rule: gradual. At the coarse level: few numbers. Nothing forces him to give up own complete states.
**Finite memory doesn't help.** It says d is *finite*. A contradiction needs d < 2/δ, that is *few*. A ring carrier holds one bit safely and still has N classes, so "holds one bit" doesn't mean "few numbers" either. A digital observer also doesn't need gradual control.

## 6. Sectors
**S1. A sector that never acts back and can't be read** [proof; Lean core P4A `joint_fst`, U]. All chances of accessible experiments stay the same, even if the sector copies everything. *So it defeats only the uniqueness of the ontology, not operational selection.*
**S2. A classical sector that observers can read** [proof, uses P1B 6B with XB's extension].
- By undoable contacts its labels learn nothing about indivisible non-classical carriers; they can only steer them. If a reading writes x into it for good, z is gone (D1).
- Mixtures over labels don't raise S above 2√2.
- *So it defeats "every accessible carrier has exclusive questions", but not "all accessible chances are quantum-compatible".*

**S3. A beyond-quantum sector that observers can use** (box part, S = 4): *operational selection fails.* It is excluded only by a clause about every accessible carrier.
**Extra gain:** if mixtures are hidden from a sector as well, it can't learn without leaving a visible loss of z. A sector may know everything unnoticed only if it has access that observers lack.

## 7. Assumptions
| Assumption | Standing |
|---|---|
| Chances of mixtures are averages | derived if chance is ignorance |
| Laws act alike in company; no influence between separate parts; undoable contacts | extra (OI undoes only the whole) |
| **Hidden mixtures** with c > ½ | extra; means that two averages say everything about x, z and their joint answer; not quantum by itself (boxes have it) |
| Contact of two alike carriers that gives z back | extra, **half of a quantum gate in disguise** |
| Certain x leaves one state | motivated by undoable copying, else extra |
| Copy and AND; continuous time (`no_flow` only) | motivated by observers; extra, OI has ticks |

## 8. Strongest objections
1. D1 is close to a definition: "not askable together" *is* the disturbance. Its use is only that it holds for every apparatus and has an error term. The physics sits in the hidden mixtures.
2. D3 covers worlds with two local digits. Bell's theorem already limits such worlds once S > 2 is reached. D3 needs no separated parts and no S.
3. D2 uses the table of a quantum gate on product starts.
4. D5's bound isn't sharp (0.093 against 0.211 found), and needs a turn by eighths. Known work was not looked up: joint askability of unsharp spin questions; Spekkens' toy model and the missing AND; Hardy's continuity; hybrids of classical and quantum matter.

## 9. For the central question, and recommendation
- One kind of matter, undoable contacts, copying and deciding don't select quantum behaviour. They exclude worlds of box carriers alone (P1B), and two-digit worlds with a ban. **Digits without a ban stay.**
- What separates is a prohibition about the world: *few averages describe everything that can ever be found out, although the carrier turns in small steps*. D5 gives it a testable form: answers that fit three numbers better than 0.093 can't all be askable together. No observer need for it was found.
- **Recommendation: consolidate** D1, D3 to D5 and the sector statement after a second reader. **Stop** deriving few numbers from finite memory or fine steps. **Redirect** to one question: can OI's hidden sector enforce few averages against *all* apparatus? D3 and D5 speak against it, in their classes, as long as every part keeps own definite digits and contacts can be undone.

## 10. Evidence
`Disturb.lean`, `Circle.lean`, `And.lean`, `Steps.lean`: Mathlib, no `sorry`, standard axioms only. `check.py`: about 1 s, "all as expected". On paper only: "found again follows", the mirror case, the counterexample with an idle part (its score is checked), S1 to S3, the passage from contacts to the Lean statements.
