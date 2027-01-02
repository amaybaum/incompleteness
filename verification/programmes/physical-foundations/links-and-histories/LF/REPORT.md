# LF: gentle comparisons give exactly quantum tables, for any number of bodies, checked in Lean

**Words.** *Table*: for each choice of what is asked of every body (nothing, X, Y or Z) the average of the product of the answers, times the share of runs. *Gentle comparison ZZ*: a question "equal or different in Z?" about two bodies that changes no average which fits with it. *Fits*: nothing or Z on both bodies, or X or Y on both. *Helper*: a fresh body. *Half turn*: an act on one body that exchanges X and Z and reverses Y. *Constant product s*: XX·YY·ZZ = s in every run. Tags as in the brief.

## Answer
1. **The strongest step that existed only on paper is closed.** Last time: "quantum tables for pairs: proof; for many bodies: proof with a standard gate theorem [published]". Now, for **every number of bodies**: if the rules below hold, every table is the table of a quantum state [Lean `quantum`]. No theorem on gates is borrowed any more.
2. **The rules can be met together, and quantum theory is the largest world that meets them** [Lean `quantum_world`, `largest`]. The table of every quantum state belongs to it [Lean `of_state`].
3. **The sign isn't put in.** With the same rules for s = +1 or −1, only −1 is possible, as soon as bodies can be prepared [Lean `sign`]. Last time Lean had only the limit 3; its violation was on paper.
4. **Without comparisons it fails** [Lean `without_compare`]: a world with all other rules has two bodies that agree in X, in Y and in Z. That isn't a quantum table.
5. **It is a reconstruction, not an explanation.** All rules are supplied, and most of the quantum content sits in the comparison rule. No rule has a physical cause here, and no device or observer is built.

## The rules of `quantum`, one by one (`World` in `Steps.lean`)
All rules speak about tables, that is, counts. No state, wave, amplitude or matrix occurs in them. The array of numbers used in the proof is only another way to write a table; it is read off again (`back`).

| Rule | About | Act an inhabitant must carry out | Used in the proof |
|---|---|---|---|
| `pos`: no chance is negative, each body asked along *any* direction | counts only; "average linear in the direction" is built in | single questions in all directions, on linked bodies too | yes |
| `prep` | act | add a fresh body, sure along any direction | one helper along X, one along any direction |
| `ask` | act and counts | ask one body, keep the runs with yes as a preparation of the rest | only along X |
| `turn` | act | a half turn of *one linked body* | only the newest helper |
| `compare` | act and counts | compare any two bodies, linked ones included, and sort by the answer | always helper and one other body |
| `scale` | none | a common factor of all shares doesn't matter | convenience |

*`compare` contains five demands:*
- (a) *gentle:* averages that fit, beside all other bodies, stay, answers taken together;
- (b) *repeats:* single Z answers afterwards agree with the comparison;
- (c) *constant product* (see below);
- (d) *sum rule:* a comparison averages like the product of the two single answers, for linked and sorted bodies too. This has no line of its own. It is hidden in the word "table": one number stands for both;
- (e) the same for every couple and every preparation.

**Is "constant product" one demand or three?** It is *one number s, demanded in two sets of three*:
- (XX, YY, ZZ) has product s;
- (XY, YX, ZZ) has product −s. This is the first demand again after a quarter turn of one body about Z.

Both are asked of the same act, beside all other answers. So it is one demand, if "in all letters turned about Z" is counted as part of it, and two if not. It isn't three: with ZZ read and a second comparison, the third is fixed. The second set is not derived from a turning act in Lean. "Turn, compare, turn back" might be another process than "compare"; the rule says that it makes no difference.

**Weaker than last time.** Free turning of linked bodies isn't needed: one half turn of a helper is enough. "All directions" is needed only of single questions and fresh bodies. Fitting tables beside others, the ball, and "what doesn't fit becomes 0" are results [Lean `gone`, `ball`].

## How it goes
1. *What doesn't fit is gone.* After ZZ, wrong pairs of Z answers never come. So, beside a sharp Z answer of one partner, the other is at the end of a sphere on which no chance is negative: no slope sideways [Lean `wrong`, `side`, `gone`].
2. *A comparison is a mask:* in the array only entries that fit the answer stay, unchanged [Lean `mask`].
3. *A helper gives a controlled sign:* add helper X+, compare with body i, half turn, compare with body c, ask X [Lean `sign_step`].
4. *Filters:* so each factor a + b·(±1 by the parity of a set of bodies) can be applied [Lean `filter`].
5. *Every vector without a zero is a product of such filters:* its logarithm is a sum over parities [Lean `parity`, `full`]. So all quadratic forms are ≥ 0; zeros follow by a limit [Lean `any`].

*The sign.* Three bodies sure in X, comparisons 1–2 and 2–3 with "equal". With s = +1 the runs "1 and 3 different" have share 0, yet the average of XXX over them would be ¼ [Lean `not_even`].

## Register (owner's section 15 D)
*Compiled by me; **not yet audited by anyone else**. Axioms: propext, Classical.choice, Quot.sound throughout. Output in `check.log`.*

| Statement | Assumptions | Theorem, file | Level | Applies to a physical model? | Gaps |
|---|---|---|---|---|---|
| every table of the world is a quantum table, n arbitrary | `World (-1)` | `quantum`, Main | 1 | no; rules about counts | cause of each rule |
| the rules can be met | – | `quantum_world`, Model | 2 | acts exist as maps on tables, devices don't | 3 and 4: no observers, no device |
| quantum theory is the largest such world | – | `largest`, `of_state`, Exact | 1 and 2 | as above | a smaller world may lie inside; that every quantum table can be *prepared* in each world with one starting body: proof (DX) |
| s = −1 | `World s`, s² = 1, a start | `sign`, Sign | 1; −1 is met by `quantum_world` with `start_Q` | no | the two sets of three are supplied |
| both together | the same | `reconstruction`, Exact | 1, met | no | the same |
| comparisons can't be dropped | – | `without_compare`, Exact | 2 | a counterexample on tables | `turn`, `ask`, `prep`: whether each is necessary isn't shown |
| audit: weaker premises for the starts, ¼ ¼ ¾ | see `AUDIT.md` | `starts_weighted`, `no_quarter` | 1 | any definite contents, finitely many | endless contents |
| audit: bounded stock forbids long rows | stock within ±B | `no_long_row` | 1 | device with a conserved stock | – |

*Existing theorem?* Close to published work. With local tomography it follows from de la Torre, Masanes, Short, Müller 2012, by another route. Parity readings with helpers as gates: Beenakker and others 2004. That filters of this type generate everything is familiar from graphical calculi for qubits [memory]. Mine: the proof without gates, the smaller list of turns, the machine check. I make no claim to originality; nothing was searched.

**Outside and inside.** *Outside:* each world of the rules lies inside quantum theory as far as tables go. *Inside:* inhabitants can count all of it, if they have the acts of the table above. *Connection:* rests on those rules. *Three origins:* unresolved; the rules don't say why a question doesn't fit. *Impossible:* X and Z sure at once. *Still possible:* comparisons that keep everything that fits. *Bell:* the rules allow S up to 2√2 and include a table that reaches it (`of_state`), so no contents of separate bodies can carry them; what links the bodies isn't said. *Silence:* every table allowed is a quantum table, so for separate answers its silence is the quantum one. Finite contents, reversibility and microscopic linearity aren't used. **Linear in the direction is used**, for the averages.

**Against the working hypothesis.** "Comparisons fit together" does give the quantum limits, once the comparisons are gentle with a constant product. It explains neither why such comparisons exist nor why averages are linear. So the theorem says where the explanation has to start; it doesn't give it.

## What is still only on paper
- *From #2184:* the step from networks to the four hypotheses of `network`; world W_t; filling the ball; that the ledger and laws M and W allow the exchange `ordinary` needs; that exactly all quantum tables can be prepared.
- *From #2188:* that the locks meet their hypotheses for any number of balls; the protection of the tape world; the ball from P (published classification); the linear chances from tilted helpers (needs calculus); that the premises of `odd_from_alike` hold together.
- *Here:* the *whole* state of several bodies is quantum only if tables say everything about it. Lean speaks of tables. The necessity of the single rules is open, comparisons apart. Likeness under later acts for any number of bodies wasn't treated separately: within these rules every later act is a map on tables, so equal tables stay equal by construction.
- *Falls:* last round's reading of `fair` (see `AUDIT.md`).

## Record
CPU about 237 of 280 s (220, raised by the coordinator). About 129 s of it were lost in two Lean runs that hung and that I stopped by hand; their time was read from the process list. Every run since has a CPU limit. `check.sh` reruns everything in about 32 s. First account: written before the work; its choice of route and its expectation about turns held.

## What an opponent should attack first
1. The sum rule inside the word "table" and the second set (XY, YX, ZZ): is the quantum multiplication of X, Y, Z simply written down here? In large part yes. What does remain derived: what becomes of the words that don't fit, positivity for all vectors, the sign, any number of bodies.
2. Gentleness *beside all other bodies* for linked and sorted preparations. How would an inhabitant check it?
3. `ask` and `prep` along every direction on linked bodies, with averages linear in the direction: that is where 2√2 comes from.
4. Is `turn` needed? One comparison alone doesn't see every wrong table.
5. Level 3: no device that compares gently is built anywhere.

*Files:* `Tab`, `Gone`, `Mask`, `Steps`, `Filter`, `Main`, `Model`, `Sign`, `Exact` (in this order), `AuditFair`, `AuditStarts` (.lean); `audit.py`, `check.sh`, `check.log`, `AUDIT.md`, `ACCOUNT0.md`.
