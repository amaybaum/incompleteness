# K1, verdict on the fifth assignment (`Clean`, `no_dice`, `Plain.clean`)
| Item | Verdict | Layer |
|---|---|---|
| `Clean` says what its docstring says | **CONFIRMED**, with the notes in 1 | Lean, read line by line |
| `no_dice` | **CONFIRMED** | Lean (three standard axioms, checked from the compiled file; no sorry). It cites `three_conditions` with exactly its hypotheses |
| `Plain.clean` | **CONFIRMED**, stronger than announced: no use of exact questions beyond the type, none of `Notes` or `Regroup` | Lean |
| "Undoing is a conclusion" | **CONFIRMED WITH CHANGE**: true, but misleading if it stands alone | reporting |

K1/Eqv.lean (compiled, 4.7 s): given `Exact`, `Notes`, `Regroup` and sharp a, `Nonempty (Clean X a) <-> Nonempty (Plain X a)`, with the *same* g; and `clean_hold`, the missing consistency control: one world meets all hypotheses of `no_dice`.

## 1. Field by field
- `g`, `ext`: one-way linear maps that send the body into itself. No inverse, no "if and only if". Undoing isn't there.
- `natural`: principle 5, for every system R. Named in the docstring. It must be named in the report too.
- `keeps`, `r`, `f`, `rec_*`: b and c. No blank start. Requirement a is the quantifier.
- Principle 3 isn't in it: it comes from `Exact` + `Notes`. Principles 4, 6 and d: nowhere.
- `known`: for ANY sequence of repetition numbers >= 1 for which g^n converges, the limit sends unmixed states to unmixed states. Constant sequences are included, so it covers every finite number of uses. It isn't vacuous. Acceptable reading of the sentence. Notes:
  - "Fully known" = "not a mixture" (extreme point) in the body of the pair, linked states included. Say so.
  - The limit part can't be tested by anyone; it is an idealisation. It is automatic if the unmixed states of a pair form a closed set (each finite use keeps them unmixed, so the limit does). So it only excludes odd bodies. Worth saying: it makes the clause look less artificial.
- `known_beside`: one use, next to ONE further cell, linked states of the three included. This is the strong clause. In quantum theory it already amounts to undoing: a reset keeps single states unmixed but not linked ones. In the proof it excludes the wiped recorder (`not_wiped`).
- **Not hidden undoing in general.** Classical bits: g(x,0) = (x,x), g(x,1) = (x,1) meets every field (every deterministic map does, also beside others and in the limit), records perfectly and can't be undone. So `Clean` without exact questions is truly weaker. Undoing follows only together with "not a segment" and `Notes`.

## 2. How to report it
Without the other conditions: undoable => adds no uncertainty (Lean), not conversely (classical example, paper). With them: the same contacts. So the new list describes exactly the same worlds as the old one. No world is gained.
**Honest label: weaker assumption taken by itself, equivalent to undoing given the other conditions; therefore a reformulation of `three_conditions`, not a physical derivation.** By the tests: 1 plain, yes. 2 no: nothing about being inside the world makes contacts add no uncertainty; ordinary measuring devices leak into their surroundings and do add it. 3 fails given the rest (proved equivalent). 4 not circular. 5 passes: ordinary copying into an environment.
What is gained: the condition no longer mentions an inverse or a time-reversed procedure, and the classical example shows where the work is done.
Don't say "no dice" or "deterministic" in the text: results of questions stay random; only fully known states stay fully known. "None of them about undoing" is true of the wording only; add the equivalence in the same docstring.
"Three conditions" is again a bundle: exact questions; notes; for every question a contact with b, c, principle 5, no added uncertainty (alone, beside a cell, in the limit); plus frame and exchangeable cells.
Purity-preserving laws are a known axiom (Chiribella, D'Ariano, Perinotti and later work, from memory). I don't know this use in print.

## 3. Wording
> Take a world made only of like cells, none a classical bit. Assume: every sharp state has its own exact yes/no question; joint readings of single cells reveal everything; and each such question can be recorded by a contact that keeps its statistics, treats a pair the same whether or not it is linked to others, and turns no fully known state into a mixture, also beside a further cell and in the limit of repetitions. Then the states and joint one-cell probabilities are exactly those of quantum bits (Lean). Undoing isn't assumed; it follows. But given the other assumptions, adding no uncertainty and being undoable are equivalent (Lean). So this is a plainer form of the same condition, for the same worlds.

**Not explained:** why the contacts of an observer inside the world should add no uncertainty at all, although real recording devices usually leak into their surroundings.

**Not checked:** the internals of `six_principles`; literature.
