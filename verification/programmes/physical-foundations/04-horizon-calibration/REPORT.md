# Report: does *GR*'s horizon calibration describe one consistent system?

26 December 2026. Private. No premise, manuscript or GitHub change. No literature. No successor started.

**Status words:** *proved* (on paper) · *Lean* · *computed* · *argued* · *recorded* (earlier private work) · *open*. Einstein's equations are taken as given, as *GR* does. A few published theorems (Birkhoff's theorem, the area law, the thin-shell condition) are used but not re-proved. All agents are from one AI family. **There is no outside confirmation.**

# 1. Answer

**It can, to first order. *GR* doesn't show it. We found no contradiction.**

| Question | Answer |
|---|---|
| Is there **one change of one system** with the needed slope? | **Yes, in the geometry** *(proved)*: Λ stays fixed and energy crosses the horizon. Size and sign are right |
| Does *GR* use that change throughout? | **No.** The formulas E = c⁴R/G and entropy ∝ E² compare **different universes**. For a probe at fixed Λ the correction terms in §2.3 are therefore wrong (the main one is about 10⁻¹²³). The slope isn't affected |
| Is the **counted energy** the energy of the first law? | *GR* **assumes it, inside H-count, without an argument**. This is the real gap |
| Can the count itself vary as needed? | Yes, under a condition *GR* doesn't state |

**Your expectation was right:** the algebra survives, with a stronger qualification about the physical energy. Your main worry was justified too: *GR*'s energy formula compares different backgrounds, and *GR* doesn't show that an embedded observer can bring the right change about. But the needed slope does exist within one system.

---

# 2. The energies and the right change

**The five energies you asked for**

| Energy | In *GR* | Status |
|---|---|---|
| Counted by hidden configurations | argument of the hidden count, §2.3 | clock and kind of change not stated |
| Conserved energy of the whole system | "conserved energy shell" | assumed, not constructed |
| Exchanged in visible transitions | energy e of a probe | position and clock not stated |
| In the first law | c²κ dA/(8πG) | clear, but *GR* doesn't say whether matter or Λ supplies it |
| Matter on each side | visible matter used in §7.3; nothing said about the hidden side | in a closed, spherical universe the hidden side must hold equal mass, to be counted only once. Wording of the sign inconsistent (section 7) |

**The three changes** *(proved; the first law at fixed Λ also in Lean, as algebra)*

| Change | Area | Slope (entropy against hidden energy, near zero matter) | Curvature of the entropy |
|---|---|---|---|
| Matter inside at **fixed Λ** | more matter energy inside = smaller horizon | **+β, as needed** | **−2β/E** |
| **Λ changes**, no matter | larger radius = larger horizon | +β | +β/E (*GR*'s value) |
| Only the clock is rescaled | unchanged | none | – |

- **The de Sitter sign problem is resolved here at large scale.** Matter energy inside and horizon area move in opposite directions. *GR* needs the energy of the *hidden* share, and that falls when the visible share rises. The two minus signs cancel.
- **E = c⁴R/G is a pure work term** of a changing Λ. No matter energy is in it. It is a label for a family of universes, not something a probe can exchange.
- **The correction factor in §2.3 is therefore wrong for a probe.** It should be exp[−βe²/E], not exp[+βe²/(2E)]. The slope doesn't change.
- **Clock:** e and the frequency ω must be read on the same clock. Then the probe's position drops out of ħ.
- **Zero point and conservation:** only energy changes count, so the zero is free. At fixed Λ, matter energy plus horizon energy stays constant *(proved for spherical symmetry)*; only the shares change.
- **Frame:** *GR*'s comoving energy equals the conserved energy at the centre and for matter at rest in the expansion, but not in general *(proved)*.

**Can an embedded observer bring this change about?** Only in part *(argued)*.
- Moving matter about *inside* leaves the horizon unchanged. Only energy that crosses it counts.
- Letting energy out is possible; it takes at least about one Hubble time.
- The reverse step, energy coming in from the horizon, has no source that *GR* names. In classical gravity the horizon area at late times doesn't shrink. *GR* needs steps both ways for its rate ratio.
- The calibration compares **states of equal total energy**. So it doesn't need an observer who steers the change, but it does need the slope condition H-slope, which remains untested.

---

# 3. What is counted when the horizon moves?

*GR* counts one boundary mode per area ε². Under an extra assumption (H-link) that is one per lattice link crossing the horizon. *GR* splits the lattice into a visible and a hidden part, but doesn't say whether the cut stays put when energy moves.

| Reading | Result |
|---|---|
| Fixed cut, every crossing link always counts | area can't change, **slope zero** *(proved; core in Lean)* |
| Cut follows the horizon | works only if interior cells that change sides carry almost no entropy; otherwise wrong sign *(proved in a simple class)* |
| Fixed cut, but **the number of active modes depends on the state** | **works** *(proved in a small model)* |

- *GR* never says "every link in every state", so the first row isn't a contradiction. Its formulas in fact imply that the count varies. But *GR* doesn't say which of the other two readings it means.
- **Independent switches fail near "all links active"** *(proved; step in Lean)*: switching one off *raises* the count, because there are so many choices of which one. The modes must switch in an ordered way, or only part of them may be active.
- **One mode is too coarse.** One mode costs about σ k_B T. Below that a whole-number count has no slope at all *(Lean)*, yet *GR* takes the slope at small energies. Something finer must smooth it.
- **Interactions** *(computed, 40 cells)*: the entropy per active mode then depends on energy, from 2.3 down to 0.2 nats. σ is a local slope, not a constant.
- **Shifted observer:** the *number* of links stays the same for a shift by whole cells, but most of the links are different ones. The conserved energy also changes with the observer's position.
- **Interior:** at a fixed cut it stays independent of energy only if its own energy has no spread. *GR* assumes the independence in H-count. Its "choice of energy zero" can't remove a spread. The slope itself can survive one.

---

# 4. The small-scale sign

**The suspected contradiction isn't one** *(proved for the kinds of mode listed)*.

| Hidden mode just beyond the horizon | Conserved energy | Slope |
|---|---|---|
| At rest on the lattice | positive, not tied to κ | right sign, wrong size |
| Moving inward at light speed | **negative** | **wrong sign** |
| One layer *inside* the horizon | positive, right scaling | right, if its price is supplied |
| Energy carried by the **horizon area** itself | positive | right |

The sign in row 2 is wrong if the count grows as such modes are excited. Such modes also break *GR*'s own stated first law, so they lie outside its conditions. The last row fits *GR* best: §2.2 already mentions a horizon boundary term. But then the energy isn't the sum of mode energies, and *GR* doesn't say what in the lattice carries it.

---

# 5. The gap that remains

**J1. In every exchange, the visible share of the lattice law's conserved energy must change by exactly the mass change seen at the horizon, on the same clock.** *GR* §2.3 writes this into its assumption H-count, without an argument.

It isn't a formality. That energy depends on the place of the observer, while a lattice law that treats all places alike doesn't keep such an energy by itself *(recorded; one exchange step in Lean)*. Whether any local OI law has it is **open**.

**Three smaller conditions**
- **J2, one payer:** the area pays for the matter only. No Λ-work in the same step, no second count of hidden matter.
- **J3, area is a property of the state:** each active mode means area ε², and everything else changes the count far less.
- **J4, smoothness:** the entropy has a slope below one mode.

J2 and J3 are contained in H-count if it is read strictly. J4 is hidden in *GR*'s smooth formula. **J1–J3 can hold together:** with the exact horizon prices put into a finite register, the critic got the right slope and the curvature −2β/E *(computed; controls failed as they should)*. But the first law is put in by hand there, nothing geometric moves, and the model's law isn't local. J4 and H-slope weren't tested.

---

# 6. Consequences for the five results

| Result | Verdict | What it now rests on |
|---|---|---|
| **Thermal calibration of ħ** | valid under named conditions; **justification missing for J1** | *GR*'s own list, plus J1–J4 |
| **Common ħ for all horizons** | valid under named conditions | the same at every horizon, plus equal ε and an equal entropy slope per mode |
| **Coefficient 1/4** | valid under named conditions | the same slope; σ cancels |
| **Discreteness scale** | valid under named conditions | fixes only ε/√σ. The lattice spacing also needs "all links active", which clashes with independently switching modes |
| **Wider gravity programme** | valid under named conditions | applies to the horizon parts. §7.3 uses the right change with the right sign. §§7.1–7.2 compare different universes, not states of one system. The quantum results of *Main* use none of this |

**No main number changes.** Only the tiny correction does. If the modes switch independently, the lattice spacing must also be restated. All five carry J1 and J4, because they share the same calibration.

---

# 7. Weakest repair (a proposal, nothing adopted)

1. *GR* §2.3: state that Λ is fixed, that the hidden energy falls by as much as the mass seen at the horizon rises, on the central clock, that this equals the exchanged energy **(assumed: J1)**, and that the area is a property of the state. Replace the curvature by −2β/E.
2. Keep E = c⁴R/G only as a label when comparing universes.
3. *GR* §3.1: the link count gives the density in the reference state, not the change in one exchange.
4. *GR* §7.3: heat is "taken from the boundary", not "delivered to" it.

**Price:** two conditions become explicit under all five results: J1, which is open, and J4. No result is lost and no main number moves.

---

# 8. Assumptions used

| Conclusion | Uses |
|---|---|
| Slope at fixed Λ | Einstein's equations, spherical symmetry, vacuum at the horizon [X] |
| Zero slope for fixed links | fixed cut, constant σ [M] |
| Moving cut fails with active interior | equal alphabets, flat slices, uniform weights [P/X] |
| Sign table | expanding frame, independent modes, known geodesics [X] |
| J1–J3 together | finite model, first law put in [M/X] |

We didn't derive any of this from the fundamental OI requirements. We found no conflict with them, but didn't test C2, C4 or locality in the model.

# 9. Checks

| Finding | Critic (alone first) | My check | Lean |
|---|---|---|---|
| Fixed-Λ slope, −2β/E | same result alone | own derivation and numbers | first order, as algebra |
| Work term | same result alone | own derivation | no |
| Three readings of the count | same two failures and same way out found alone | sealed beforehand | finite steps |
| Independent switches | agrees | exact count | one step |
| Small-scale sign | agrees; the author's headline narrowed | formulas read | sign rule |
| J1 | **critic's own result** | expected and sealed | only "equal steps = equal energies" |

- **Corrected after criticism:** "no classical return step exists" became "*GR* names no source"; "the sign fails" became "it fails for modes outside *GR*'s conditions"; "the positive sign is unnamed" was wrong.
- **Final reading:** a fresh reader asked for 17 necessary and 4 smaller corrections. All were made.
- **My sealed expectation** was right on the main points: the slope survives, the curvature comes from the wrong change, the fixed cut gives no slope, and the energy identification is unproved. I hadn't foreseen the coarseness of one mode or the failure of independent switches.
- **One slip:** an investigator opened the repository copies of *GR* and *Main* in its first command, before reading the rule against it. I checked the record. The investigator saw only section headings. Some lines from *GR* were also saved to a file; they contain nothing closed, and the file was never opened. No closed content was seen.

| Resource | Ceiling | Used |
|---|---|---|
| Elapsed time | 35 min | about 13 min |
| Agents, me included | 5 | 5 |
| Computing | 150 s | 19 s |
| – Lean | 60 s | 6 s |

# 10. Recommendation

1. **Record the result:** the calibration stands as a conditional consistency result, with J1 as its main unproved condition.
2. **Prepare exact wording** for the four repairs in section 7 as a private draft for the next release. You decide on each one.
3. **Don't search for a law with J1 now.** That would reopen the search for candidate laws, which you have suspended.
