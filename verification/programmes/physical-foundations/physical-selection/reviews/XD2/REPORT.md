# XD2: opponent's report on D2 (composition) and D5 (cost of a signal)
*Research draft, nothing adopted. One AI reader, author of neither. My own additions have no second reader.* Usual tags.
## 0. Verdict
| Claim | Verdict |
|---|---|
| D2 Theorem X, Lemma Q⁺, ball, `cancel` | **stand** [Lean, rebuilt here under 4.33.0, standard axioms]. The prose list of inputs is incomplete (1.1) |
| D2 "composition gives neither (1) nor complex cells" | **stands**; one step for twin bits needs an argument that is missing (1.4) |
| D2 "one gradual undoable contact joins two kinds" | **stands with its full hypotheses, false as shortened.** "Gradual" isn't needed (1.3) |
| D2 "(1) = (E) + (H)" | **a true equivalence** in the frame (1.5) |
| D2 section 5, "correction to XR", own-state counterexample | **fails at the second question** (1.6). Serious |
| D5 lower bound T1, T1′, row T2 | **stand**. The lower bound is a known bound plus one easy step (2.1) |
| D5 thresholds 3 to 6 | **stand**; one sentence of the proof is wrong as written (2.3) |
| D5 "prepare / build the way" | **misleading**: in empty space nobody can build it later (2.2) |
| D5 classification | counts right; 112 of 256 entries rest on finite runs (2.4) |
## 1. D2
**1.1 Lean against prose.** `no_quiet_plane`, `three_numbers` and `ball` say what the report says. The Lean text also uses these inputs, which the report's list omits or weakens:
- *"Products faithful in both factors" is too weak.* Lean needs the product map to be injective on **tensors** (`inj`). Multiplying polynomials is faithful in each factor and isn't injective [exact]. F1 (separate readings multiply) gives the strong form, so nothing breaks.
- One-cell laws act on pairs, on either side (`left`, `right`). The state of a part is linear in the pair state (`part`). Laws of a pair keep the state set in both directions.
- Both cells share one body, one centre, one scalar product and one group G. This is "like cells" in full.
- F3 is asked beside *every* sharp state and for *every* pair law, not only for the contact at hand.
- Theorem X in Lean covers one pair. Groups, b′ = −b and the bits themselves are on paper; the report says so. No Lean model shows that the inputs can be met; by hand, quantum bits meet them all.

**1.2 Is every hypothesis needed?** Worlds that miss only the named one:
| Missing | World | Numbers |
|---|---|---|
| (1) | real three-level cells | 5 |
| gradual (or "starts from nothing") | real bits, sudden flip | 2 |
| undoable | ask, forget, turn the recorder; unlinked mixtures | any |
| quiet state | real bits, gradual controlled turn | 2 |
| recorder is turned differently | no contact at all | any |
| w ≠ b, b′ | same-axis world S, built explicitly | 5 |
| **F3** | **world S with crossed axes and no one-cell laws** | **5** |
World S: ball with states (p, v), v in C². The contact turns v by ±θ according to the other cell's p = ±1. Its state set is all mixtures of turned products; (1) holds because a reduced state is sharp only at a pole or without a link [proof, numerical]. The last row is new: *the Lean theorem fails without F3*.
- **Classical worlds always miss at least two.** The classical bit isn't gradual and has no third sharp state. Finite classical cells with more states, and toy digits, aren't gradual and fail (1). The rotor needs infinitely many numbers.
- **"w ≠ b, b′" is weaker than it looks** [proof, new]. Turn the recorder by a one-cell law g before and after the contact: the quiet state w becomes gw. So it is enough that *some* one-cell law moves w off {b, b′}. This is a demand on the turns of a cell, not on the contact.

**1.3 Joining two kinds.** I looked for a gap and closed three:
- *Hands.* Mirroring all cells of one kind keeps its own flips unchanged. Contacts of both hands between the same kinds give negative chances, so the hand is one sign per pair of kinds. In a chain of kinds, the last pair is then fixed.
- *Split pair spaces.* Step 9 of #2087 works in mixed groups with a recorder of cell 1's own kind. It needs (1) for hidden links in mixed groups, which is a named premise.
- *b′ = −b* isn't shown for mixed pairs. It follows: otherwise the cell isn't turned at all beside w and w′, and the second half of Q gives X = 1.

The short form in "Answer" 3 is too short. Needed: **the contact leaves two sharp states of one kind alone and turns the other kind differently for them; (1) and F3 hold in mixed groups.** Contacts that only turn each cell by itself join nothing. For contacts that leave no sharp state alone (partial exchange) nothing is proved.
*Stronger* [proof, new]: a single **sudden** undoable contact of this type is enough. The turns made form a normal subgroup of SO(3), and SO(3) has no proper one. Check: 18 motions become 63.

**1.4 The two counterexamples.** Real three-level cells: all demands hold for any number of cells; exact questions are orthogonal, and the third level is quiet. Twin bits: laws keep the set for any number of cells. But "a contact for *every* two complete states with opposite certain answers" depends on which questions a cell has. The exchange operator is a sound yes/no question of one twin cell, with a certain "yes" and a certain "no" that aren't orthogonal, and no contact can leave both alone. It is excluded only by F1: beside linked partners its answer leaves the rest in an impossible state (smallest value −1/4). Then all questions are ordinary quantum ones and the claim holds [proof]. The report should say this.

**1.5 (1) = (E) + (H).** Both directions hold [proof; (1) ⇒ (E) is Lean `Frame.ext`]. Used: products, mixtures, a partner with at least two states. If separate readings find everything, (H) is automatic and (1) is just (E). So for twin bits only (E) fails.

**1.6 The own-state counterexample.** D2 answers XR with a cell that has an angle and a hidden λ, evenly spread. It checks **one** question. As described, the recorder sorts λ.
- *Exact:* angle 90°, answer "yes". Then a quarter turn gives "yes" with chance 1 one way and 0 the other way. Quantum: 1/2 and 1/2. Eight starts show eight independent functions; three numbers allow three [numerical].
- *General* [proof, new]. *Let every answer be fixed by the cell's own state, let asking leave this state alone, let the cell show finitely many numbers. Then no gradual motion changes any chance.* Reason: μ(AB) for products A, B of answers has finite rank, so there are finitely many different answer functions; along a gradual motion they change continuously in the mean, so they are constant.
- So "λ can't be prepared" is no way out: the recorder prepares it. The way out is that **asking disturbs the own state**. Then each sharp question needs fresh λ, and the used one goes into a memory nobody reads. That costs exactly the hidden memory that D2 calls demanding for OI. For linked cells Bell applies in any case.
- *Consequence:* XR's corollary holds with one added clause (asking doesn't disturb). "XR's argument doesn't refute OI" may stay, but for this reason, not for the one given.

**1.7 `cancel`.** Correct. "Only one state with a certain no" can't be dropped: a classical three-state cell has no cancelling [exact]. So the lemma says nothing for cells that fail (E), such as three-level cells. The headline names this price; the consequence should be added. "Gradual" isn't in the Lean text; it only supplies the half-way state.
## 2. D5
**2.1 T1 and novelty.** N and "signal" in Lean agree with the prose. N is the longer of two lists; repeats in a list only weaken it. The bound holds for the larger start, so also for the union. Receivers may sit beside the axis, both starts may be anything at x ≤ 0, the law may change in time. I found no trick: 1500 random pairs, none against it [finite].
**Plainly: the core is known** [memory; literature not checked here]. It is bootstrap percolation with threshold 2: N sites span a box with edge sum at most 2N−2, and least filling sets of [n]^d have ⌈d(n−1)/2⌉+1 sites. New are only: (a) the history of a reversible silent law never leaves that closure, two lines; (b) the extra neighbour at the receiver; (c) the row that attains it. (c) is the real content. D5 doesn't mention bootstrap percolation; it must.
- "Distance" means the difference in x. For a sender that is one cell at 0 and a receiver r the same proof gives N ≥ ⌈|r|₁/2⌉+1, up to three times more on a diagonal [proof].
- `Row.lean` builds under Lean 4.37.1. Under 4.33.0, the version pinned in the repository, `attained` **fails** (unknown name `ite_eq_left`). With `if_pos` it builds under both.

**2.2 "Preparing the way".** The Lean lemma `run_out` says more than the report uses: *nothing ever leaves the boxes of the start.* N includes the observer and all tools. So a finite body in empty space of a silent law can never act beyond edge sum 2N−2, at any time. "They must first have built or found the way" should read "the way must be there from the start". This makes the statement sharper and removes the picture of a cost that can be paid. "Unsuitable as the vacuum" needs the added wish that signals be free; it isn't a result.

**2.3 Thresholds 3 to 6.** The surface argument is right, for laws changing in time too. A difference must pass every layer, so some history has j neighbours there. The arithmetic gives 1, 7/4, 13/5, 7/2 [exact]. One repair: "j−1 cells show at least 6, 8, 10, 12 faces" is false for four cells as such (a 2×2 square shows 8). True is: a cell with j−2 neighbours in its layer covers rows and columns that force 6, 8, 10, 12, whatever is added. Attained per cell of way: threshold 2; threshold 3 by finite runs.

**2.4 The 256 pairs.** Counts 96/96/64, 4 inert and 4 confined are right. Confinement is a proof for every size: a cell just outside an octahedron sees at most 3 cells inside. Kind of evidence:
- *For all D:* the bound for 96 silent pairs; the loud 96 (I checked the front argument by hand); 4 inert; 4 confined.
- *Finite runs only:* that 92 silent pairs carry signals over long ways, except the 40 pairs where count 2 acts at every tick (there the row works for all even D, since no cell in it sees more than two neighbours); all **60** mixed pairs. Not proved for the 60: growth without end, hence constant cost, apart from the 5 mover laws and mirrors.
- My second program agrees: all 60 still spread at tick 150, reach 38 to 99 cells [numerical]. The four confined pairs don't spread.
- The summary "mostly of constant cost by computation only" should be "still spreading at the end of all runs".

## 3. Wording I can defend
> *D2:* In the frame, one gradual undoable contact with a third quiet state forces three numbers, if boundary states are unlinked and contacts with fresh cells act as laws of one cell. As the Lean theorem stands, neither condition can be dropped, and composition doesn't supply the first.
> *D5:* In otherwise empty space of a silent law, N occupied sites never act beyond the box they span. This is the known threshold-2 bound. For the rounded rule it is attained by a row, for every even D ≥ 4.

## 4. Strongest objections to my own part
World S with crossed axes meets the Lean frame, but it isn't symmetric under exchange of the cells. If exchange is added, as in #2087, I haven't decided whether F3 is still needed. The general statement in 1.6 assumes that asking leaves the own state alone, which few defenders of hidden states would grant. The novelty verdict in 2.1 is from memory.
**Recommendation.** Keep Theorem X and T1/T2 after the wording changes. Withdraw D2's own-state counterexample or restate it with disturbance. Repair the name in `Row.lean`. No further work on constants.
**Files.** `check.py`: 19 checks, about 1 s, all as expected. No Lean file: nothing hung on one.
