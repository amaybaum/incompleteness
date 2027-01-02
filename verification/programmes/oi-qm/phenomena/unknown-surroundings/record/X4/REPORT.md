# X4. Opponent of W4: survival against recovery
Tags: [Lean], [proof], [finite], [numerical], [reading]. U universal, T typical, C construction, O open.

## 1. Answer
1. W4's Lean files are correct as mathematics. Its assumption for C1 and C2 ("every arrival has chance ≥ δ after every past") is **false** for the rounded rule [Lean `Border.excluded`].
2. The dichotomy is **not exhaustive**. A third case is missing: danger that fades while the device survives. Nothing excluded, no universal state, still intact for ever with chance 1/2 [Lean `Fade.lasts`].
3. With *free* neighbours the horn "functions under every arrival" is **empty** in the rounded rule, for every finite region (LO/U5, T6). The interesting half of C1/C2 has no example there.
4. A finite observer can state every past fact with its date, for ever, without error (library reader, below). "Permanent incompleteness" then reduces to: missing *now*, and missing *within a fixed time*.
5. For uniform surroundings the data favour "every order is broken at a bounded rate", but this is not proved. The key open object is a **finite shield**.

## 2. Statements against wording (task 1)
| W4 | Counting? | What is left without the counting |
|---|---|---|
| B1 `window`, `old_and_new` | yes | nothing; valid for any function of (state, arrivals) |
| `full_rate` | yes | near-tautology: if all tolerated arrivals are needed for new bits, none is left for old ones |
| B2 `revisit` | h *is* the window law | dividing by t. It also assumes a **constant** rate r of new bits |
| B3 `patience`, `on_demand` | yes | the speed limit: only cells within distance τ take part. Real content, elementary |
| B4 `no_name` | pigeonhole | nothing. It does not say that a date cannot be *shown* outside |
| C1 `dies` | no | probability; the assumption carries it (section 4) |
| C2 `never_certain` | no | the assumption says "every word can follow every past"; the conclusion is "so no word proves a past" |
| C3 `silent` | no | two lines of logic |
| C4 `cannot_tell` | no | real result about one device |
| D1 | no | ergodic theorem, not about observers (section 5) |

- **Tolerated arrivals.** In Lean, Wk is *any* finite set that contains the arrivals. No theorem links it to survival. It is a real property only where it is computed from the device (reader lane: spacing ≥ 4). "Survival enters through w" is [reading].
- **Wording error in answer 2.** "If all of the past is to come back, the gaps must grow in proportion to age" holds only for a constant rate of new bits. The library reader sees its whole past again in each round, new facts never end, and gap/age falls to 0 (0.093, 0.048, 0.025 at ticks 400, 1600, 6400) [finite]. Gaps must grow, by B3; proportion is not needed.

## 3. Mirror world and dated recovery (task 2)
- *Fair as a counterexample* to "a finite observer that reads for ever loses facts for good": yes. *Weak as an observer:* two register cells that pass everything on. No state of it counts as broken, so "survival" is empty. The return is done by the mirror. Nothing is asked, chosen or identified. The mirror cannot be damaged by law, so the order is hidden in the law, not saved.
- The missing date is **not essential**. In W4's own echo word the date of the bit at place n is the binary number n+1 without its last 1 and the zeros behind it [proof from `again`; check]. A binary clock outside shows it.
- **Library reader** [C; proof, finite]. Unknown facts a(0), a(1), … stand on a tape. The observer has a direction bit and a register bit. It walks from the wall to a marker. There it reads one new fact, moves the marker by one, turns, and walks back. At every tick it sends (direction, "at the wall", bit) into a lane that starts empty. The step is one-to-one and local.
  *Proof.* Facts are never changed. On walk m the lane receives the start sign and then a(0) … a(m) in order. So the k-th bit after a start sign is a(k): the date is readable from the output alone. Every fact is stated again on every later walk. ∎ Check: 3239 pairs, no error; reversed exactly.
  Conditions: tape and empty lane undisturbed, no device errors, falling rate of new facts. For a constant rate, a reversible many-tape machine with blank tapes should do [reading, Bennett].
- What is left: (a) at any moment all but C bits are missing [counting]; (b) within any fixed time all but a bounded part [counting + speed limit]. (c) Loss for good depends on preparation, device and behaviour.

## 4. The conditional theorem (task 3)
**Third case** [Lean, `Fade.lean`]. One-bit device, one arrival breaks it. Danger at tick n: 1/(n+2)². Every arrival has positive chance after every past (`μ_pos`), no state functions under all words (`no_universal_state`), and survival to tick n is (n+2)/(2(n+1)) > 1/2 (`lasts`). In general the *sum of dangers* decides (`upper`: ≤ e^(−ΣP); `lower`: ≥ 1 − ΣP). An observer that has survived long may have good reason to expect friendly surroundings.
**Weaker assumption.** "After every past that left it intact, a break within L ticks has chance ≥ ε" is enough for C1, same proof. It is then almost the conclusion ("it fails at a bounded rate") and must be shown for real surroundings.

**What holds in the rounded rule**
| Statement | Label |
|---|---|
| A cell whose other five neighbours are 0 cannot change: some arrivals have chance 0. Likewise in clean stripes one wrong side neighbour cannot spoil a cell | U [Lean `excluded`; stripes: proof] |
| Two infinite planes of zeros are a perfect wall against everything, for ever; one plane is not | C [Lean `quiet_wall`; finite] |
| Every finite region has an extreme cell where three outer ones instead of three outer zeros reverse the next step. No content of a finite region fixes its own next step | U [Lean `corner_decides`] |
| Free neighbours: any state of a finite region can be driven to any other, so each non-trivial function has a breaking word | U [proof, LO/U5 T6, not mine] |
| Real outside: every one of the 2^27 contents of a 3×3×3 box lets some outside change the history of its middle cell within 10 ticks | U for this box [finite; one of the two half-worlds, centre set at slice 0] |
| Uniform random start: chance that a cell keeps toggling T ticks (the behaviour of stripes). Danger per tick falls 0.219 → 0.079 at tick 60 and fits 0.073 + 0.37/T. For a 2×2×2 block 0.84 → about 0.14 | T [numerical, 2·10⁹ cells; tick ≤ 12 by a second program] |
| Order in uniform surroundings is eaten from outside: the middle of an n-box of zeros lives about 1.2 n ticks (n ≤ 24), of stripes about n/2. So T ticks cost about T³ prepared cells with these two contents | T [numerical] |
| One lane in otherwise clean stripes, wrong cells of density ρ (0.02 to 0.5): the danger of a first arrival does not depend on the length of the silence (0.148 per 4 ticks at ρ = 0.02, ticks 2 to 110) | T [numerical]; after silence both outcomes stay possible, ticks ≤ 14 [finite] |
- By my rule fixed before the run (fall by a factor ≥ 2) the uniform data count as "uniform ε doubtful". The flattening suggests a positive limit instead. Neither is proved.
- **Finite shield** = content of a finite box that keeps some cell's history the same for every outside. If one exists, the rule is not ergodic, and in uniform surroundings that cell is protected for ever with positive chance [proof]. *Proof.* The box has this content with positive chance. By recurrence it has it again, so the protected history h is periodic. The set "the cell's history is h or a later part of h" is carried into itself and has positive measure; in an ergodic world it would have measure 1. But a cell may keep still for n ticks and may toggle for n ticks, for every n, both with positive chance (boxes of zeros or stripes). A periodic h cannot contain both. ∎ Excluded for the 27-cell box only.
- Positive chance without a uniform ε: then nothing follows. Death, slow death and survival with positive chance are all possible.
**C2 with waiting** (3c). The bound is (|I|δ)^L. It goes to 0 unless every arrival is an independent fair guess, where it says "guess". An observer that waits for repetitions can make its error as small as it likes. So "never certain" is the ordinary uncertainty about *any* external record, also about facts it never lost. Its own memory is certain only because device errors are excluded by assumption. No scientific weight as a limit special to one's own past.

## 5. D1 (task 4)
The argument is correct: finite relative entropy gives absolute continuity, and an ergodic world leaves G almost surely. Remarks:
- It uses only μ(G) < 1. The same holds for a hot cup, a stone at its place, any fixed local pattern. **Trivial for observers**; it is the statement that every non-equilibrium state ends.
- The same theorem says that the device *comes back* infinitely often, with frequency μ(G). "Ends with probability 1" should read "is interrupted".
- "Infinite order" can be thin: two planes, not a filled volume. The mirror world shows that it can even be nothing where the law protects the device.

## 6. What may be said about OI (task 5)
> **Strongest defensible wording.** A finite observer that keeps taking in unpredictable facts at a constant rate has all but a bounded number of them outside itself at every moment, and within any fixed time it can get back only a bounded number. If all are to return, new and old facts share the same limited intake, so the waiting time must grow in proportion to age. Whether a given fact returns at all, and whether the observer can trust it, is decided by the preparation of its surroundings. If those surroundings can break every state of the device at a rate that does not fade, the observer does not last.

Conditions: finite memory; incompressible facts; constant rate; speed limit; for the last sentence the bounded-rate assumption, which is not proved for the rounded rule.
**Avoid:** (1) "Survival restricts recovery" as a law; both restrictions come from finite memory and finite intake, and a stone obeys them too. (2) "Either orderly surroundings or function under every arrival." (3) "Permanent incompleteness." (4) "It can never know the date." (5) "Never certain" as something special about one's own past. (6) "Endless observation needs a miracle preparation" as a fact about observers. (7) Applying C1/C2 to the rounded rule without the open step.

## 7. Next step
Decide the finite shield for the rounded rule: a proof that every finite content is penetrated (start from `corner_decides`), or a shield. A proof that the danger is bounded below for uniform starts would turn C1 into a theorem: *no* finite device lasts in uniform surroundings.

## 8. Account and files
About 10 minutes of computing. Border.lean (core), Fade.lean (Mathlib), lean.log; persist.cpp + persist2.log; plant.cpp + plant.log; box3.cpp + box3.log, hard.txt; lane.cpp + lane.log, lanex.py; shield.py (second program for the box; its SAT part timed out beyond T = 8 and is not used); check.py + check.log; RULES.txt. Controls: fresh fair arrivals give constant danger 0.250; one-plane wall fails; numpy and slow Python repeats.
