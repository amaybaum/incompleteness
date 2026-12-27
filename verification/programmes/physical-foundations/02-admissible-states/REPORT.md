# Decision report: Investigations 1 and 2a
## Origin of the admissible states · one bounded law for matter and light

26 December 2026. Private. No premise is adopted, changed or withdrawn. Nothing was changed on GitHub or in the manuscripts. No literature, no new data. Investigation 2b was not started, and neither was any successor.

**Status words:** *proved* (on paper) · *Lean* · *computed* · *argued* · *recorded* (from our earlier private work) · *open*. All investigators and critics are from one AI family. **There is no outside confirmation.**

**Tags for what a conclusion uses:** **[F]** fundamental OI requirement · **[P]** existing posit, mainly (viii) "every combination of cell contents exists" and (xiii) "second-order update" · **[M]** property of a named model · **[A]** other dynamics, compatible with [F], outside the selected lattice model · **[X]** additional physical assumption.

---

# 1. Results in short

| | Answer |
|---|---|
| **Investigation 1** | **Informative negative**, with one partial success for light. No single principle explains two of the four restrictions without already containing them. Examples separate them, and limits on knowledge are different in kind |
| **Your third mechanism** (all configurations allowed, constraint arises as an identity) | **Works for light's field equations and for signed charge. Fails for positive energy, area entropy and calm** |
| **Your alternative "the law restores it"** | **Possible in a closed world with total violation zero**, but only outside the selected update (xiii): the law must merge states (finitely many values) or shrink volume (real values). So far the restoring term is put in by hand |
| **Maximum entropy** | You were right: it forbids nothing by itself. One addition: with merging laws, the demand for an *unchanging* statistical law can remove states |
| **Investigation 2a** | **None of the three candidates deserves computation.** I advise against 2b |

**The most useful insight.** One of the restrictions we worried about, light's field constraint, needs **no special start, provided that nothing reads the cell numbers except through their curl** (in the version checked, without electric charge). Positive energy is the opposite case. If every combination of cell contents is allowed and energy is a sum of local amounts that vanish in a calm state, no surface can show it.

---

# 2. Investigation 1

## 2.1 The third mechanism: identities of emergent variables

**What works: light** *(the four equations: Lean, for every start and every commutative number system in which 1/3 exists; computed independently by three programs)*. Take the selected second-order rule with three numbers per cell, all starting values free. Define the fields as net curls of these numbers. Then **all four vacuum field equations hold, in net form, for every start**. For real values there are two transverse waves *(on paper, not in Lean)*. The third wave is invisible to everything that reads only the curls.
- *Uses:* [P] viii, x, xi, xiii; [X] three numbers that turn like a direction in space, coefficient 1/3, and **nothing may read the numbers except through their curl**.
- *What the critic narrowed:* "divergence zero" is contained in the word "curl". The real content is that the visible fields form a closed law of their own. The restriction moves from the *states* to the *contacts*. That is a restriction on the law, not on the start.
- *Not supplied:* electric charge (it is zero at every place in this version, not only in total), and calm. A second copy of the wave exists at the shortest wavelengths.

**What works: signed charge** *(proved; charge = outflow in Lean)*. Charge can be *defined* as net outflow. In an explicit local law charges then move and act back on the field, and every state is allowed. It uses unbounded whole numbers [M, A].

**What fails: positive energy** *(proved; Lean)*. Assume that all combinations of cell contents exist (viii), that energy is a sum of local, never negative amounts, and that a calm state has zero. If a surface shows the energy inside for **all** states, the energy is zero everywhere.
- *In plain words:* one can always hide a lump deep inside, and nothing at the surface changes.
- *It also holds* with errors smaller than the volume, for long-range definitions with bounded values, for observation over a limited time, and for merging laws after any **finite** time.
- *Two cases aren't covered:* energy that isn't a sum of local amounts, as in gravity; and counting only states that recur after unlimited time (2.2). The first is a narrow opening: if all combinations of cell contents exist, what the surface cells show is independent of the inside, for **any** kind of quantity *(proved, one line)*.

**Informative or empty?** Any quantity can be written as its own flux by a non-local formula. That is a new name, not an explanation. The two working recipes pass this test: the same recipe doesn't work for other quantities of the same kind. The criteria are the investigator's own. Signed charge isn't one of the four restrictions.

## 2.2 Kept, restored, or only escaped?

| What happens to a violation | Result |
|---|---|
| **Kept for ever** | in all laws with a local symmetry **and** equal response *(proved for real values, differentiable laws)* [A, X]. "Flux minus charge" stays constant at each place. **Zero isn't forced** |
| **Looks like an ordinary background charge** | one isolated violation does. **Typical** starts have a maximally uneven background. So this doesn't remove the need for a special start |
| **Restored** | impossible under (xiii) in a finite world *(proved; for real values: for bounded motion, apart from a set of states of volume zero)*. Possible in a closed world with total violation zero, by a "leak" term that lets violations spread and cancel *(proved; computed)*. Transverse waves in the linear model aren't damped |
| **Only escapes or spreads evenly** | in an infinite world, or in a region with a net violation, the leak merely thins it out. In a closed world whose total violation isn't zero, an equal remainder stays everywhere for ever. For positive energy in a closed world this remainder always exists and must be known. The critic insisted on this distinction, rightly |

**The most interesting open door: restoration plus recurrence.** Under a merging law many states never return. If only recurring states count, the constrained ones can be all that is left *(Lean, if a violation never rises and always falls later, and the law is one-to-one on the finite constrained set)*.
- *Exact example* [M]: on a small ring, 36 of 684 states recur. They are exactly the constrained ones. Without the leak all 684 recur *(my program)*. The investigator's larger version, with a second register for energy, gives 36 of 12,996; the critic's smaller one 19 end classes from 361 starts, one for each charge pattern.
- *Link to OI:* *Main* §1.2 uses exactly these recurring states for its finite reversible representative. But there it is a **choice of representation**, not a claim about nature. "Only recurring states are physical" would be an extra assumption [X].
- *Weakness:* the leak is built from the violation that it removes. **Without an independent reason for it, this explains nothing yet.** For energy there is a second weakness: the restored quantity is a register that nothing else in the law reads, and in the exact example energy is only a label. By our sealed rule that is no success for energy. Also: on the recurring states nobody can detect the leak; with finitely many register values, uniform violations can stay for ever, and a rule with one fixed finite alphabet for all sizes is **open**. The recurring states don't form a product, so (viii) holds only for the full space.

**Energy isn't delivered by symmetry.** In a law of form (xiii), the charge that follows from a symmetry acting equally on previous and current values always takes both signs, so it can't be a positive energy *(proved)*. A symmetry of shifts in time wasn't treated. If energy itself is the source in a reciprocal law, and only the matter energies move matter energy, then no energy moves at all *(proved, continuous time)*.

## 2.3 Statistics and preparation

- **Maximum entropy** gives every state that the conditions allow a positive chance *(proved)*. The conditions forbid, not the entropy. It can't choose its own set of possibilities either.
- **Correction by the critic:** posit (iv) also demands a law that doesn't change in time. For one-to-one laws, as in (xiii), that adds nothing. For merging laws it removes all states that never recur.
- **Preparation:** in the model with frozen violations, no device made of the same matter can bring a violating state into the readable class, at any cost. After one measurement of the fixed background, reading works; but that is only bookkeeping of what flows in and out. For few-state regions the price is a whole volume of ready cells *(proved, one-to-one laws)*.

## 2.4 Counting states, in your two senses

For readable energy with bounded flux *(proved, with bounds in both directions)*:

| What is counted in a region of side L | Growth of the entropy |
|---|---|
| Microscopic configurations | **volume**, because of closed flux loops |
| Different matter contents | **area × log L** |
| What the outside can see at one moment | at most area, in every local law, so no information |

The second row needs whole-number energies, one empty state, a limited number of contents for each energy, and no background. Readable energy itself is assumed here.

**A limit of our test that I found afterwards** *(not reviewed by the critic)*. We asked whether the *total* entropy follows the area. *GR* §2.3 needs less: only the **energy-dependent** part must do so. A volume part that doesn't depend on energy would be harmless. So "readable energy gives no area entropy" holds for the total count. **For the form that *GR* needs it is open**, but our bounds already say something. The matter contents of energy E in a region of V cells have entropy at most about E·log(V/E) (from the bound in the table's second row, with a fixed smallest energy unit). In *GR*'s de Sitter case E grows like the radius and the entropy like its square. So matter contents alone would give too little. What remains uncomputed is how the count of flux loops changes with energy. *GR* also needs a pure area without logarithm, a finite total system, and the slope given by the horizon law *(inference by the final reader; I checked the arithmetic, otherwise unreviewed)*.

## 2.5 Do the four restrictions belong together?

| | Kind | Best origin found |
|---|---|---|
| **Light, field equations** | condition on visible fields | identity, if only curls are read |
| **Light, calm** | low excitation | none found; the symmetry doesn't supply it |
| **Energy readable** | condition on states | kept or restored only as a register that nothing reads, put in by hand |
| **Area entropy** | number of states | partly from readable energy: matter only, and with an extra logarithm |
| **Limits on knowledge** | condition on what is *known* | none of the above |

**Knowledge is of another kind.** The others hold more easily when states are *removed*. Limits on knowledge need states to be *present*: something must remain unknown. So the other three together don't imply it *(proved by example)*. Whether the *largest* classes that obey them can also satisfy it is open. And if every cell keeps a hidden value given everything else, the number of microscopic states must grow with volume *(Lean)*. That is no conflict with area entropy if only *distinguishable* states are counted.

---

# 3. Investigation 2a

| Candidate | Equal limiting speeds | Verdict |
|---|---|---|
| **1. Links only, four equal axes, one of them short.** Matter = links along the short axis | free waves: difference = (rest frequency)²/12, so it shrinks with mass *(proved)*. With interaction, a remainder of about 10⁻⁵ stays for short rings, whatever the mass; the limit is 5·10⁻¹⁵ *(argued)* | **not passed.** Class not excluded. Its matter has spin one, not the spin of an electron |
| **2. Larger link field, broken by a separate order field** | one of the three polarisations keeps the order field's own speed, already without interaction *(proved)* | **falls,** if the order field is elementary. A composite one isn't excluded |
| **3. Time treated like space** | works only for a statistical weight, not for a step-by-step law | **falls** for local real-time laws in two or more dimensions with one common light cone: no symmetry of the net fixes a second speed *(proved)*. Not covered: symmetries that also mix the kinds of matter, and laws without a regime of small waves |
| *Control: tuned law* | split by every change of coupling *(recorded)* | – |

**General results**
- **Exchange needs charged light.** A symmetry can turn light into a *charged* wave only if the charges don't commute *(proved, Lean)*. Electromagnetism alone can't protect its charged matter in this way.
- **Protection depends on the state.** The recorded suppression assumes quantum-like noise. With equal energy in every wave it is lost, and light even gets a gap *(computed for one simplified loop)*. Which state OI's laws reach is **open**.

**Common energy-dependent correction (cosmic rays).** It is a separate problem, and **no candidate suppresses it** *(proved for free waves)*. Average relative reduction of the squared frequency, in units of σ(E/E_Planck)² (the reduction of a pulse's speed is 1.5 times as large). Candidate 2 lies between 0.13 and 0.30:

| OI's recorded rule | Candidate 1 | Candidate 3, scalar | Candidate 3, simple fermion |
|---|---|---|---|
| 0.13 | 0.18 to 0.30 | 0.80 | 3.2, against 0.80 for light |

The last column is a warning: **equal limiting speeds don't imply equal corrections.**

**Dependence on Investigation 1.** Candidate 1 needs a calm start, equal in all four axes, and quantum-like noise. The first is the restriction without any origin in section 2.5. The noise is nearest to the limits on knowledge, but isn't implied by them. Readable energy and area entropy aren't used. Candidates 2 and 3 don't survive, so they get no entry.

**Correction to my plan.** I had called the idea of late symmetry breaking "untested". Our records of 23–24 December had already examined it in part.

---

# 4. What each conclusion uses

| Conclusion | [F] | [P] | [M]/[A] | [X] |
|---|---|---|---|---|
| Light's equations as identity | – | viii, x, xi, xiii | – | three-number cells, 1/3, curls only |
| No readable positive energy on all states | – | viii | – | energy = sum of local amounts, calm state |
| Violations stay constant | – | form of xiii | real values [A] | local symmetry, equal response |
| Restoration impossible | – | xiii | finite world | – |
| Restoration possible | – | *breaks* xiii | law that merges states or shrinks volume [A] | leak term; closed world, total violation zero |
| Only constrained states recur | – | *breaks* xiii; viii fails for the result | finite world, merging law [A] | leak term; recurring = physical |
| Maximum entropy forbids nothing | – | iv | finite set | convex conditions |
| Hidden value everywhere → volume count | – | – | – | hidden from *everything* else |
| Signed charge as outflow | – | viii | explicit law, unbounded whole numbers [A] | – |
| Matter contents: area × log L | – | – | d ≥ 2 | energy readable through bounded whole-number flux, one empty content, boundedly many contents per energy, no background |
| Energy as its own source is frozen | – | – | continuous time [A] | reciprocal registers, relation kept on all states, only matter energies move matter energy |
| Price of preparation | – | – | one-to-one law, finite | – |
| Exchange needs non-commuting charges | – | – | [A] | link fields transform like the charges they couple to; the symmetry sends charges to charges |
| Candidate 1: remainder 10⁻⁵ *(argued)* | – | – | links only, ring of up to about 10 [A] | quantum-like noise; estimate from one scalar loop |
| Candidate 2 falls | – | – | [A] | elementary order field with its own strength |
| Candidate 3 falls | – | – | local, d ≥ 2 | one common cone, no mixing of species |

**The first column is empty.** None of our conclusions follows from the fundamental requirements alone; each uses at least one posit, model property or extra assumption. We have **not** proved that the restrictions can't come from the fundamental requirements. We found no such derivation.

---

# 5. Checks

| Finding | Critic | My own check | Lean |
|---|---|---|---|
| Light as identity | recomputed, narrowed | own program: 0 errors; two controls fail as they should | whole: four equations, any start |
| No readable positive energy | agrees, own proof first | my sealed expectation before the start | whole, both directions |
| Restoration and recurrence | agrees, narrowed | own program: 36 of 684; 604 starts restored | "only constrained states recur": whole; repair: ring of four |
| Counting | agrees, narrowed | proof read line by line | hidden-value count yes; area × log no |
| 2a: speeds and corrections | recomputed, narrowed | speed formula of candidate 1 rederived | parts |
| 2a: remainder 10⁻⁵, gap | critic's own, **unreviewed** | – | no |

- **My sealed expectation** was mostly right: charge yes, energy no; energy, calm and knowledge separate; probably no candidate for computation. I had expected "partial" overall; the critic's verdict is "informative negative". I hadn't foreseen the combination with recurrence.
- **30-minute rule:** all three branches had ended after about 8 minutes. No principle reached two restrictions without containing them already, so separating examples were completed.
- **Final reading:** a fresh reader compared the draft with the evidence and asked for 18 necessary and 13 smaller corrections. All were made, mostly missing conditions. The most important: the "restored" energy is a register that nothing reads.
- **Removed after criticism:** "knowledge limits exclude area entropy" (only for microscopic counts); "maximum entropy never supplies a restriction" (only for one-to-one laws); "genuine restoration" without the condition of a closed, neutral world; "recurrence is a fundamental requirement" (it is a choice of representation); σ limits from cosmic rays in 2a (only an illustration).
- **Exposure:** no closed content reported. Investigators worked only with copied files that contain no mention of Codex. I myself had seen one report by Codex before; none of it was passed on.

| Resource | Ceiling | Used |
|---|---|---|
| Elapsed time | 90 min | about 22 min |
| Agents, me included | 9 | 9, at most five at once |
| Computing | 600 s | 79 s |
| – Lean | 300 s | 72 s |

---

# 6. Recommendation

1. **Don't approve 2b.** No candidate has earned it.
2. **Don't look further for one principle behind all four restrictions.** Treat them separately. Light's field constraint can leave the list of problems about starting states **if** we accept that contacts read only curls; it then becomes a question about contacts. For light together with electric charge we have only a law with unbounded numbers. Light's calm stays on the list.
3. **If you want one next question, I suggest this one, on paper only:**

   > **Is there an independent reason for a local law to merge states in such a way that only constrained states recur?**

   It is the only route we found that might lead to readable energy without a special start. So far it restores only a register that nothing reads. The test is strict: the reason must not mention the violation, energy must act in the law, and one finite alphabet must serve all sizes. If none is found, the route is a repair by hand and should be closed.
4. **A small side task:** repeat the entropy count in the weaker form that *GR* really needs (2.4). For a fixed smallest energy unit, the matter part appears too small already (2.4, unreviewed); the open part is how the flux loops depend on energy. The answer would hold for this class of models only, not for horizons in general.

**Decision requested:** (a) stop here, or (b) let me prepare a short costed proposal for point 3, with point 4 as a small side task. Nothing would be carried out before you approve it. **My view:** option (b) is worth a short paper study, not more. The route has two known weaknesses, and nothing we found suggests in advance that it will succeed.
