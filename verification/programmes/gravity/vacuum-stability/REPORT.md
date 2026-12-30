# Vacuum stability: signals, interaction and recovery in one background

Research record. Conditional results; no manuscript, premise or status is changed. A1 stays retired and is not used.
Tags: **[Lean]** machine-checked, **[proof]** in the named report, **[finite]** exact finite computation, **[numerical]**, **[reading]** interpretation.
Rule, unchanged throughout: X(t+1,r) = (R(sum of the six neighbours) − X(t−1,r)) mod q on Z³, R(m) = floor((m+1)/3). q is the number of values per cell.

## 1. The answer
1. **Interactions are the obstacle, for q ≥ 5.** Where every single unit error stays on its site (values 2..q−3), six unit errors together already grow without bound [Lean].
2. **At q = 2 it is the other way round.** Where every single error stays on its site, every finite error stays in its box for ever [proof].
3. **One background now has signals, interaction and partial recovery**, at q = 2: a periodic arrangement of quiet rods with an empty line inside each. The line carries signals both ways, the signals act on each other, and every finite error on the line leaves it. Errors in the walls are not all repaired.
4. **Repair is export.** Damage that stays in a closed region never vanishes for good [Lean]. A repaired error must travel away.
5. **The good properties live at different q.** Containment is known only at q = 2 and 3. The law of isotropic waves is known only for large q. Whether they can meet is the central open question.

## 2. Growth of errors (`record/V1`)
| Statement | Tag |
|---|---|
| Unwrapped rule: every unit error stays on its site if and only if all neighbour sums are divisible by 3 | [Lean] `singles_iff_silent` |
| In every such background six unit errors on one slice change at least N cells at tick 10N; for the true rule if all values lie in 2..q−3 | [Lean] `stable_singles_unstable_six`, `six_errors_mod_q` |
| Four unit errors send off a finite pattern that travels for ever at (1,1,1)/5 per tick (a glider); any sequence of them on a diagonal is an exact history | [Lean] `four_errors_travel`, `train_ok` |
| Two unit errors interact if and only if they lie on one slice, have equal sign and L1 distance 2 (background values 1..q−2) | [proof] |
| The pair two steps apart on an axis grows: 42, 9 410, 130 792, 567 558 cells at ticks 20, 80, 160, 240 (q = 8, value 3). Endless growth is not proved | [finite] |
| A finite error is either exactly periodic or leaves every finite box | [proof] |
| For values 2..q−3 no density of errors gives a common bound on their reach. Half of flat space stays undisturbed for at least 0.36·p^(−2/3) ticks | [proof] |

*Limits.* At values 1 and q−2 growth is only computed. The six errors are not a source out of nothing: read backwards, the gliders come in, and the six cells are the turning point. Their damage grows only linearly.

## 3. Backgrounds with signals (`record/V2`, `record/V4`, `record/MAIN`)
**Sealed rods, q = 2.** A finite rod of ones carries signals at 1/3 cell per tick and computes NAND of two one-cell inputs, for every odd length from 11 [Lean, `nand`]. Two empty layers on each side seal a slab against any outside history [Lean, `firewall`]. With 2k+1 separately prepared rods and at most k faults, at least k+1 copies stay exactly right [Lean, `copy_ok`, `majority`]. This is independent copies and a vote by the reader. The seal works both ways, so the copies cannot exchange signals.

**The self-clearing line, q = 2.** The opponent found a rod with a cross-section of 5×5 cells and period 4 along its axis and in time. Its middle column is empty, and no cell of the rod reacts to that column.
* The content w of the middle column obeys w(t+1,z) = w(t−1,z) xor ( w(t,z−1) or w(t,z+1) ) [finite, complete local check]. This is a known soluble rule ("Rule 54", from memory).
* Signals run both ways at one cell per tick and set each other back by two cells when they meet.
* **Every finite error on the line splits into outgoing signals. Every fixed window is then exactly restored for ever** [proof; Lean in progress].
* *Correction.* Cells with x+y+z+t even and odd never influence each other under this rule. The first pattern (`record/V4/rod55.txt`) served only one half. In the other half some errors on the line blinked for ever. The pattern in `record/MAIN/rod2.txt` contains a shifted copy in the other half and clears both. In the coordinator's own 3-D run every random block of up to 25 cells on two slices left its window within 43 ticks and touched no cell of the rod [finite].
* Rods repeated with period 8 confine every finite error, wherever it starts, to a finite block of tubes [proof].
* **What fails.** Of 392 single errors in and around the first rod 200 grow along the tube (followed for 200 ticks). A changed wall cell can make the line emit signals without end. A signal that passes the place of an error is delayed, so the line heals and the message is not corrected. The rods are prepared. Nothing passes from tube to tube.

**Walls for q ≥ 4.** In no background is any layer immune to an arbitrary neighbour [proof]. A wall with damaged outer layers and a safe inside is not excluded.

## 4. Repair and its price (`record/V3`)
* **A device that repairs one error** [Lean, `device`, `self_repair`], q ≥ 5: a glider bounces for ever between two one-cell mirrors past a resting pair, period 96. If one chosen cell is wrong by one unit, the device returns exactly and the error leaves as a glider. It works at 13 of 24 times. Of 9 936 one-cell errors near the device 13 are repaired, 1 302 are harmless, 262 change it and 8 359 destroy it [finite]. It is a prepared scattering event, not general repair.
* **Repair never erases.** After n rounds the outside still holds the whole list of errors [Lean]. Repair of a family E within T ticks needs |E| ≤ q^(T·|boundary|) [Lean].
* **Contained damage returns.** With a time-periodic reference, a fault that was ever visible and stays in a finite region becomes visible again after any waiting time [Lean, `contained_returns`, `no_repair_inside`].
* **Outgoing change is necessary.** If every fault of at most k cells is repaired within τ ticks, a run that reads wrongly at tick s differs from the reference in more than k cells at all ticks before s − τ; for a memory that is its own mirror image in time, also at all ticks after s + τ [Lean, `repair_needs_growth`; second part proof]. The change must travel. It need not multiply: one error on the self-clearing line becomes two moving cells for ever.
* **Outside noise.** If independent noise with a uniform resting state hits every cell, every preparation is lost after a time of order log(size)/rate [Lean, `noise_wins`, `lost`]. This is known in kind. The rule has no such noise, and the theorems say nothing about disturbances the closed world makes itself.

## 5. Prepared and maintained
| Structure | Prepared | Maintained by the rule | Where the error goes |
|---|---|---|---|
| Sealed rods | empty space, rods, both slices, 2k+1 copies | containment | stays in the slab for ever |
| Self-clearing line | infinite rods, period 8 | the rod itself, clearing of the line | out along the line, for ever |
| Repair device | flat space, two mirrors, pair, glider, timing | the motion, removal of one error | out as a glider |
| Glider, six errors | flat space | motion | – |

No structure in this record arises unprepared.

## 6. What it means for OI [reading]
* The hypothesis that interactions between disturbances are the obstacle is confirmed for q ≥ 5 in flat and similar backgrounds. It is not a law for all backgrounds.
* A signal is a disturbance that travels. So a world with free signals cannot confine every disturbance, and repair needs exactly this travelling.
* "The rule" at q = 2 and at q = 8 are different worlds. The number of values per cell decides the sign of the answer.
* Earlier work (#2122) shows that a periodic background with an isotropic weak-field response has some one-cell errors that grow without bound. Together with section 3 this leaves two routes: a background that is not periodic, or waves carried by something other than the weak field of a contained background.

## 7. Errors found on the way
A fast search for gates reported false hits; a second program refuted them. "The gun is a source", "repair needs growth" and "single stability never gives general stability" were too wide and are corrected here. The claim that the first rod clears *every* error on its line was wrong for half of the cells; the pattern was repaired. First reports are kept unchanged.

## 8. Open
Whether at q = 2 some background carries signals and has no single error with unbounded damage. Whether walls with sacrificial layers exist for q ≥ 4. Whether any of these structures arises by itself. How a closed world that makes its own disturbances behaves.
