# A: slope and shape of the energy-dependent entropy
**Answer.** The claim "bounded cells, local, fixed step ⇒ slope O(log V)" is **false**. The dividing line isn't locality. It is whether a typical hidden state can lose one step of energy by a *local* change. If yes, the slope is logarithmic. If a step can only be paid back by rearranging n cells at once, the slope can reach n·ln q. GR's slope needs n ~ R: a line. Local systems with s ~ E² exist. There the entropy fills an area and the energy sits on its rim. That is H-count's form only: the area is a patch inside the system, not the horizon's. All own, one author.

**1a. Slope**
1. **Dividing line** *(proved; counting core in Lean `descent_bound`)* [M]. Let f be the share of states at E+δ that can lose δ by one of at most M local changes. Then s(E+δ)−s(E) ≤ ln M + ln(1/f). M is a power of the size, so f = 1 gives log V. This covers independent cells, removable quanta and flux with values in a finite group. *Backwards:* if bδ ≫ ln M, nearly no hidden state can hand over δ locally. A step ~1/R escapes, but the 1/R is put in [X].
2. **Counterexamples, fixed step, at most range 1** *(proved)*:
   - *Chains* (one poor phase A, one rich phase B, cost only at A|B): one step unlocks a line: slope L·ln g/2J. All states allowed.
   - *Closed rings of odd length*, homogeneous, nothing pinned, all states allowed: slope ≥ (L/2)ln g at the first step. For even length it is gone.
   - *Droplet of B in A, plane:* s = (ln g/16)E² + O(E ln L). The slope grows with E.
   - *One marked cell and a hard rule:* one step unlocks the whole volume.
   - *Directed conserved lines* (hard rule): one line per unit, slope ∝ L.
3. **Flux with loops.** Group-valued: the volume of zero-energy states cancels exactly, slope log *(proved)*. Whole-number bounded flux: log-like for L ≤ 7 *(computed)*; general bound **open**. The removal line matters only if it carries multiplicity.
4. **Constant slope:** entropy and energy on the same surface at a fixed price per cell *(proved)*. Always: average slope ≤ N ln q/(E−E₀). So slope ~R on N ~ R² cells requires E ≤ const·R: with non-negative terms and fixed step, only a share ~1/R of the cells carries energy *(proved)*.

**1b. Shape**
5. **Limit on convexity** *(proved by cut and paste)*. All states allowed, side L, dimension d: s ~ E² can hold only over an energy range ≤ const·L^(d−1). For a surface layer of side R: const·R. GR's E ~ R is just the largest order allowed. With hard rules there is no such limit. Independent cells with gapless log-concave levels: exactly concave.
6. **One system or a family?** GR.md:58 needs both. P(i) ∝ Ω_H(E−e_i) is one system. s″ = β/E is read off the family E ~ R. *(Proved, Lean `half_slope`:)* if each fixed system is concave from E = 0 and s ~ E² only along the family, the shell slope is at most **half** the family slope. The chains reach this half, up to logs. Reading the first law off the family then gives ħ wrong by at least 2. The droplet has equal slopes, because its area is an inner variable.
7. **Fixed Λ.** There the horizon is concave in the energy it hands over, with the full slope β. No conflict with 6: E = 0 isn't on that curve. The calibration needs the slope β on one shell, not convexity.
8. **Changing area is indispensable** if σ and the constant are fixed: s′ ≠ 0 iff A changes with E. So A must vary *within one system*. The fixed boundary of a fixed region can't.

**The droplet against H-count**
| | droplet | H-count |
|---|---|---|
| entropy | inside the patch, ln g per cell | σ per boundary cell |
| energy | on the rim, a line | horizon first-law energy; none in the deep interior |
| A | area of the patch | area of the horizon |
| surroundings | pinned poor phase needed | closed surface, no rim |

On a closed surface this law gives one jump of volume size or almost nothing, not E² *(proved for all-B and for one pinned cell)*. dE ∝ dA/R holds there only because rims grow like R.

**Four quantities.** T: a volume in every example. s: above. D, if only walls or contents can be read: ≤ E·log. *The growing slope is carried by labels that wall readings don't distinguish.* Counting them uniformly is an assumption about probability [X].

**What a small visible part sees** *(computed, exact counts, L = 12, g = 16)*. ln P at e = 4, 8, 12: −52.1, −98.8, −140.0. GR's formula −be+be²/2E: −52.0, −98.6, −139.6. In a bath the droplet is unstable: everything goes to the empty or the full end. It needs the energy shell and a small partner. The chains are concave *(computed)* and stable, in a narrow temperature window.

**What this doesn't say.** No law of OI is shown to have such phases; the examples are counterexamples only. Whether their motion visits the whole shell is open. Level of failure: the slope claim, for the *class* "bounded, local, fixed step". Nothing against [F].

**Least added conditions for GR's slope in this class:** (i) most shell states have no local descent of a fixed step, or the step shrinks like 1/R; (ii) A varies within one system; (iii) uniform weight on undistinguished labels.

**Worth a check:** Theorem 1 (Lean done), Theorem 3: Ω(E₁)Ω(E₂) ≤ (L+1)·W², W = states within 2D of the mean energy.
**Weakest points:** pinned surroundings or odd length in the counterexamples; bounded whole-number flux open.
