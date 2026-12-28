# Tables of single-cell readings: R6 isn't needed at all
28 December 2026, strand E. Paper proof by one author, **no critic yet**; the word of contacts in step 2 checked exactly (`tables.py`). Such a strong result needs an attack first.

**Headline.** While looking for a world with R1–R5 *and* hidden numbers I found that **none exists**. The frame and R1–R5 already give local tomography. So the theorem about tables holds in a stronger form: the tables *are* the states.

## Theorem
> *Frame, exact questions, a sharp cell is linked to nothing, undoable perfect records of every sharp question (acting on linked cells as on free ones), strong link, three balanced questions. Then for every n:*
> (i) *joint single-cell readings fix the state of n cells;*
> (ii) *the tables of all states are exactly those of the density matrices of n quantum bits;*
> (iii) *every law, and every reading of any kind, depends on tables only.*

*Not assumed:* the two rules, "nothing covert", local tomography, anything about joint devices.

## Proof
The account's steps 1–9 use no rule: m = 3, every question has a record with a blank start, half turns S_a, and laws of a pair keep visible numbers visible. X is any state of (cell 1, rest R). H: its numbers that no reading on cell 1 joined with any on R shows. Induction on R: R itself hides nothing.

**1. Three contacts.** Let 1 be the cell, 3 a fresh recorder. Turn the recorders so that contacts for x, y, z have the same blank axis w and act on the recorder as nothing (answer yes) or as the half turn about w (no). From w a contact gives AX⊗w, from w′ it gives A′X⊗w′, with S = A′A⁻¹. Do A⁻¹ on cell 1 first. Then, beside any R,
X⊗w → X⊗w, X⊗w′ → S X⊗w′.
Do this for x, y, z in turn; call the whole G, and J = S_zS_yS_x. So
**G(X⊗w) = X⊗w, G(X⊗w′) = JX⊗w′.**

**2. The recorder ends sharp from r too.** Let r, s be perpendicular to each other and to w. Hats are directions. On the free pair:

| contact | takes |
|---|---|
| first (x) | c⊗r̂ → x̂⊗r̂ |
| second (y) | x̂⊗r̂ → ±ẑ⊗ŝ |
| third (z) | ẑ⊗ŝ → c⊗ŝ |

For the second line: the contact sends (sharp x)⊗r to a fully linked state whose table has the entries (x,w) = (y,r) = 1. It is visible and has S = 3 (step 9), so one entry (z,s) = ±1 remains. So for cell 1 in c, the recorder goes from r to s or s′: sharp. The recorder's end state is linear in the cell's state and sharp at the inner point c, so it is the same for *every* state of cell 1.

**3. No trace, so no action.** Beside R the recorder's own state is the same as without R. So it ends sharp, hence unlinked: G(X⊗r) = X₁⊗s, G(X⊗r′) = X₂⊗s′ (or s, s′ exchanged). Now r + r′ = w + w′ = 2c. So
X⊗w + JX⊗w′ = X₁⊗s + X₂⊗s′.
Compare the parts along ŵ and ŝ, which are independent: **X = JX**.

**4. End.** Each half turn reverses H (step 9; here R hides nothing), so J = −1 on H. Hence H = 0. By induction this is (i). Steps 10 and 11 of the account give (ii). (iii) follows: states and tables are the same thing. ∎

**In words.** Three half turns do nothing to a free cell. Let a recorder decide whether they are done. Then the recorder only turns by itself, by a quarter. If the turns changed a hidden link, the recorder would have to become linked. It ends sharp, so it can't.

## Your questions
- **Which laws?** All laws, also those that can't be undone. Mid-way readings: all.
- **Joint devices** can show nothing that compared single-cell readings don't fix.
- **The quantum pair with an idle number h, |h| ≤ λ,** is fine as a pair but *doesn't extend to three cells*. There X = c⊗c+h would give X ≠ JX.
- **Local tomography** is then not a convention or a rule, but a consequence of R1–R5. It remains conditional on their exactness.
- **Other worlds agree.** Real quantum bits have only two perpendicular questions; no odd word of contacts leaves the cell alone (checked to length five). World T has no blank start. Flagged pairs, hidden triples and the idle sign break undoing or R2.

**Weaker version, if a gap is found:** without steps 1–4, tables still evolve by themselves for all laws built from contacts, one-cell laws and fresh cells, with any mid-way single-cell readings. This is in Lean already: `Pair.contact_hidden` with `Count.doing_hidden`.

## Where to attack
1. Step 2, second line, uses step 9 for pairs.
2. Step 3 uses R2 for a recorder beside *linked* cells, and exact undoing in company. Both are assumed, but strong.
3. A⁻¹ must be a law beside R.

## Lean
No quotient world is needed.
- *Have:* blank starts and m = 3 as in `CellsTwo`; A, A⁻¹: `Record.fwdR`, `bwdR`, `fwdR_bwdR`; step 1: `Contact.after_neutral`; recorder beside R: `Contact.after_margR`; step 3: `Unlinked.right`; step 4: `Record.turnR_hidden`, `cell_fixed`; step 2: `Pair.contact_hidden`, `Pair.sharp_visible`, `Pair.gram`; words: `Contact.mul`, `Contact.inv`, `Coherent.part`; end: as `sep_of_rules`, `notes_of_rules`, `Full.six`, `six_principles`.
- *New:* (a) the pair fact of step 2; (b) G as one law beside R; (c) `J = 1` beside R. It replaces `covert` in `nothing_hidden`.

**Also:** with `three_of_gradual` this would remove the two rules from `bits_of_gradual`.
