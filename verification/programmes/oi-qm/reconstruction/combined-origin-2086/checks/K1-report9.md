# K1, ninth round: replaceability instead of "unlinked"
**Verdict. (i) is right. (ii) is right: the handedness world is a world.** I proved (i) before reading; the exact world of (ii) I checked after reading. Paper only; `hands.py` not rerun.

## (i) Replaceability
*My proof.* Call z null if no procedure (contacts, their undoing, one-cell laws, separate groups added, single-cell readings on the way and at the end) shows it. Null vectors stay null under all of these, so states modulo null form a world:
- products and conditional states pass over, as adding groups and reading are procedures;
- a contact keeps the finite-dimensional null space, so its inverse does too: undoing survives;
- one-cell states, R1, R3 to R5 don't change.

In this world the principle *is* R2. My round 7 gives n quantum bits. ∎ E's proof is the same and right.

**Is "exchange" a law?** Yes: throw away and prepare a is a constant one-cell law, legal in every world.
**Where is it used?** Once: to get R2 among the classes.
**Real quantum bits:** it holds, since a pure cell is a factor. So it isn't LT.
**What it is:** exactly R2 without its unobservable part; also a weak case of AC ("do nothing" against "replace by a", only for a cell in a).

## (ii) The handedness world
Checked by hand, one quantum state per choice of relative hands:
- *Three cells:* four sorts. Reading one cell adds the two sorts that agree on the rest. Consistent and positive.
- *Products:* all relative hands equally likely: bilinear, independent of brackets and order, and reading one factor returns the other.
- *Contacts in company:* one unitary per sort, fixed by the hands of the two cells only. Undoable, act beside others as alone. Gradual paths and quiet starts exist too. So conditions 2 to 5 of the five-condition theorem hold too.
- *Rule 2:* right. In each sort J is only a phase. It turns the recorder a quarter, in a sense given by the relative hand; two cells give a half turn or none. The cells stay as they were, so tables can be read for each sort.
- *R2 fails; (b) holds:* with the cell surely in a the contact does nothing.

My round-7 table missed this world. The theorem there isn't affected, as R2 fails.

**Another failed substitute:** "separate sharp cells form a complete pair". Let products always have equal hands and keep opposite hands as extra states: R2 still fails.

## Line by line: additions
1. "Everything" means what cells can show. A joint device that isn't built from contacts and cells isn't covered.
2. *Improvement:* it is enough to ask the principle for states that observers can **make** from fresh cells, with readings. The conclusion then holds for those.

## Fit with the five-condition theorem
- **R1 isn't assumed there,** so say: *cell states that no reading of the cell tells apart are one state.* Otherwise passing to classes could spoil the quiet start.
- **"Every boundary state is extreme" follows,** if the principle is asked for all *boundary* states. Let b=½(x+y) and X=½(x⊗p+y⊗q). Exchanging the cell gives b⊗½(p+q), and joint readings notice. If it is asked only for *extreme* states, this stays separate, and three-level quantum systems survive.

## Best honest version
> *Frame; cells are described by what their readings show. (1) A cell that is in a boundary state can be exchanged for a fresh one in that state, and no later procedure shows it. (2) One question is certainly "yes" in some state a and certainly "no" in some a'. (3) One contact keeps its chances, records it perfectly from a sharp start, acts on linked cells as on free ones, and can be undone. (4) A continuous path of such contacts joins it to "nothing". (5) From some sharp start other than a, a' the recorder ends the same for both answers.*
> *Then everything that contacts, one-cell laws, fresh cells and single-cell readings can show about n cells is exactly what n quantum bits show.*

In words: **a fully known cell has no memory.**

## Objections
- "In a boundary state" is itself never certain in a laboratory; each test covers one procedure.
- (1) still contains "a cell can't be half known".
- OI doesn't give (1): a hidden state may remember.
