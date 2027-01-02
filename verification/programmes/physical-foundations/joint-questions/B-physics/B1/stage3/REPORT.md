# Equilibrium as the reason? (B1, stage 3)

**Words.** *Readable part r:* all records. *Hidden part:* the rest of the complete state. *Equilibrium family:* for each r one fixed spread E_r of the hidden part. *Out-of-equilibrium records:* the records may have any chances at all; only the hidden part, given r, follows E_r. *Floor:* what we demand of every E_r, for instance "never q and p of one body".

## Answer
1. **A sufficient condition** is closure: start from E_r, apply a contact, look at the records, find r′; then the hidden part has the spread E_r′, for every r and r′.
   - *Enough* [Lean `never_sharper`]: if every contact is closed, no plan ever knows the hidden part better than E_r for the last r. Plans may choose each contact by all earlier records.
   - *If it fails* for some reachable record, the spread found there is not the one promised [Lean `closure_needed`]; it may be sharper, wider or idle. It is an advantage only if a further available contact shows the difference. (`sharper_somewhere` proves only that *some* hidden content gets a better chance.)
2. **Closure says more than the ban:** records never *change* the spread belonging to them. It is enough for lasting ignorance, not necessary; necessary is only that the floor survives. By itself it explains little: every law has a closed family, if r lists everything found so far. Only the **floor** has content. It becomes an explanation where closure *and* floor follow from a property of the law that doesn't mention knowledge. I know three such properties (table), none of them in a law that also yields links or the sign by itself.
3. **It has a price.** In a finite one-to-one world closure at all records, for ever, means that nothing hidden influences a record [Lean `no_news` plus counting; finite: 2,928 small laws, no exception]. For a limited time it can: n fair yes-or-no answers need at least 2ⁿ hidden starting states. Only endless new answers, all remembered, need an **endless store**, or fresh chance from outside the law. This doesn't say that nature is finite or endless.

## Which laws meet it?
| Law | Closed family | Floor | Comes from |
|---|---|---|---|
| pilot waves | yes, if the family is fixed by wave, time and contacts as well as by the records: lumps spread as the wave's strength [memory: Dürr, Goldstein, Zanghì, "absolute uncertainty"] | yes | the flow carries this spread along; linear waves; records are lumps; the start and the wave on all bodies are put in |
| digit strings used up when read (law L of #2150) | yes for the strings: the rest stays evenly spread, if the record includes how many digits are spent [finite, up to 4 digits; the whole law not checked here] | yes | each reading consumes its digit. One contact that copies a hidden digit onto a hidden blank breaks it [finite] |
| reciprocal matter, linear contacts | yes, if each look at a record renews its p or uses it up; a look without kick breaks it [finite, BX] | yes, on the same condition: q and p never both [Lean for the algebra, main report] | linearity and kick-back |
| the same with a conditional contact and ordinary records | only with sharper spreads | **falls** after five contacts [Lean, main report] | – |
| mixing waves with background | the normal spread isn't kept: the meter that sorts quiet waves leaves a narrower spread [sample, B2] | **falls** as 1/K for K waves sorted [B2] | – |
| rounded rule | the even spread of all cells is kept, as for every one-to-one law | **falls**: a reader copies a cell without kick [Lean, main report], so a hidden bit becomes known | – |

**Even spread of everything isn't enough.** One-to-one laws keep it. But the question is the spread *given the records*, and a copy sharpens that. Ordinary heat leaves the demon free; he pays elsewhere.

**What it would take for the waves.** Either all weak bodies equally quiet, as a floor; or a meter that, whenever it shows "quiet", makes the partner quantity wild by the same factor. Linear contacts do the second. A contact that feels energy doesn't.

## Odd sign and silence together?
**Closure allows both; it forces neither.**
For an unread mark one needs a second form: *twins*, two hidden laws that no contact can tell apart. Any relation that is kept by every contact and every find, and that means equal total chance, makes its members indistinguishable for all plans [Lean `twins`].
- *Six-content law* (last question and answer, fresh digits): "equal averages x, y, z" is kept by asking and by the odd comparison, on either body, whatever the other holds [finite, every contact and content; for longer plans by `twins`]. So X±, Y± and Z± mixtures stay twins, the odd sign is exact, and a far act that only sorts bodies into these mixtures is silent. It has no link (S ≤ 2). "Same question?" breaks the relation [finite].
- *With a link:* the pair-wave toy of stage 2 has the odd sign by construction, S = 14/5, and silence while the lump's place follows the even spread.
- *Nothing forces them:* reciprocal matter has closure and the even sign; world Z is silent with S = 4 as long as its starting bit stays unknown [source: last round].

Given a law that keeps it and a start that has it, equilibrium explains why marks stay unread. Why the law keeps it and why the world starts there stays open. By itself it gives no sign, link or 2√2.

## Explanation or ban?
| Question | Answer |
|---|---|
| Is closure derivable from "one-to-one"? | no (copying) |
| From "linear", with reciprocity? | only if looks renew or use up the record; then the sign is even, and records can choose questions only if their own p is lost |
| From "consumed when read"? | yes, if nothing copies hidden onto hidden; that is a clause of the law |
| Why the spread E at the start? | open. Mixing towards it would be a reason [memory: Valentini]; I tested none. Closure only keeps it |

**Outside:** the complete state is definite and the mark exists. **Inside:** given closure, records follow E_r for ever. **Connection:** closure implies lasting ignorance; the reverse doesn't hold. **Supplied:** the family at the start, the law. Better equipment made of the same contacts changes nothing; one new unclosed contact can end it.

**What remains.** A single property that gives closure *and* lets records choose the next question. Linear waves on all bodies together have it. Of the local laws here only the one with consumed digits does, and there it is a clause.

*Reproduce:* `check.sh` (`close.py`, `Closure.lean`), log `check.log`.
