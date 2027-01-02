# Second task: attack on MAIN (REPORT.md, Expand.lean, check.py)
Lean statements are correct. The meaning drawn from them in section 4 is too strong: I found reversible growing worlds. Files: `Opp2.lean` (Mathlib, standard axioms), `check2.py` (seconds).

## 1. Main faults
**F1. There is a reversible, onto, homogeneous growing world.** [Lean, `reservoir`] Put a stack of further cells below every site. The new cell (2r+e, m) takes the value of the old cell (r, 8m + number of e). This is a bijection of one fixed state set.
A shift by v becomes a shift by 2v. Every cell has q values and reads one cell. The uniform law is preserved. With finite-speed mixing added it has a horizon for all influences.
Theorem 1 does not apply, because the content per site is infinite. Theorem 2 applies with entering symbols that come from *below*, not through the surface.
In MAIN's own toy the patch then uses its full capacity for ever (rank 64 of 64, blanks: 8) and still forgets its old visible content (64, 29, 11, 2, 0) [finite].
A stack needs long jumps in depth. A tree with eight branches below every site does it with moves of one step; I checked the version with two branches in one dimension [finite, to depth 8].
Price: unlimited hidden content per site. That is OI's own hidden sector, not an exotic addition.

**F2. A special start is not forced.** Three separate errors:
(a) In a law that is one-to-one but not onto, *any* start is allowed. The *later* states are special, not the start.
(b) With a stack nothing is special at any time.
(c) Without a stack, insertion may depend on the state. On a half-line, 0→00, 10→01, 11→1 is one-to-one and onto (both sides are complete prefix codes). A uniform random start grows at every step, by 1.16, 1.48, 1.70, …, and also grows backwards in time [finite and numerical].
Here "most states have no past" is false as well. Limits: one dimension, a marked origin, no mixing. The uniform law is not kept.

**F3. "Links act ever more rarely" gives no horizon.** If a link acts infinitely often and then transmits, every influence crosses it in the end, however rare the action [proof]. In whole cells, finite total reach means finitely many hops.
So each link must stop *for good*. Then every patch ends as isolated cells. Way out (i), H1 §3.9 and the next step in §10 need this correction.

**F4. "OI as it stands has no microscopic horizon" is right for the stated rules, but the reason is wrong.** A bijection of one fixed state set can have a horizon (F1). So "either expansion is emergent, or the premise must be widened" is not a complete choice.
The true reason: OI's rules act on Z³ with a fixed law that is the same everywhere, has no clock and does transmit. For the state-dependent graph of SM §3.1 no rule is specified, so nothing follows. For partitions that move with the state, `no_loss` does not apply, since the region read must stay the same.

**F5. The covariance hypothesis is narrow, but it can be widened.** A factor k ≥ 2 per step fits no slow expansion. The same argument works for any growth L → L′ > L that repeats regularly [Lean, `slow`]: shift by L·v becomes shift by L′·v, for example one new layer per 10^60.
Still not covered: growth that varies in time or place, growth that depends on the state, irregular insertion, infinite content per site.

**F6. The toy is fair only for blank filling.** The share used does not fall "with every doubling". It falls to a floor (4, 8, 16) and stays. The control without insertion is full by definition. The missing control is new cells filled from a reservoir (F1).

## 2. Replacement wording
* **§1.2, last sentence.** "On a lattice with fixed cells and a law that is the same at every place and time and transmits, there is no horizon at all for them."
* **§1.3.** "A horizon for all influences has a price. Links stop for good, or new cells appear. If cells hold finitely many values, have no further store behind them, and are inserted in a regular pattern, the law cannot be one-to-one and onto [Lean]. A law that is onto then needs a reservoir of unlimited content per site, or growth that depends on the state."
* **§2, row 4.** "If a region of constant capacity loses a fact in such a world …"
* **§2, Correction, last sentence.** "Loss remains possible for a region that loses cells, for undetermined inflow, and for growing worlds whose update is not onto."
* **§3, noise vacuum.** "… an influence is at most exponentially small, and after a change by one unit the front along an axis survives with probability exactly 3^−t [proof, for fair independent remainders]."
* **§3, Bell.** Add: "This assumes that the outcome is fixed at the wing and that the report is not changed on its way."
* **§4, Theorem 1.** Replace by `slow` or add: "The same holds when a shift by L·v becomes a shift by L′·v, L′ > L ≥ 1 [Lean, `slow`]."
* **§4, Meaning, first paragraph.** "Suppose cells of a fixed finite alphabet are inserted in a regular pattern and are fixed by the old cells of the same space. Then the law is not onto: most states of the larger world have no past. A reservoir behind every site, or insertion that depends on the state, avoids this."
* **§4, first bullet.** "**The later states are special, not the start.** With blank new cells the used share of a patch falls to a small floor. With new cells from a reservoir it stays full, but the content no longer tells anything about the old visible content."
* **§4, second bullet.** "The uniform law is not preserved in such a world. With a reservoir it is preserved."
* **§4, third bullet.** "**OI's stated rules have no microscopic horizon**, because they act on fixed cells in the same way at every place and time and do transmit. For a state-dependent graph (SM §3.1) no rule is given, so the question is open. A bijection as such does not exclude a horizon."
* **§4, ways out.** (i) "Links that each stop for good; acting more rarely is not enough. The patch ends as isolated cells." (ii) "Old cells that carry more values and split. For growth without end this means unlimited content per site." (iv) "Symbols entering through the surface *or from a reservoir at every site*. In the second case influences between places still have a horizon, but the patch is not closed." New (v): "Insertion that depends on the state: one-to-one and onto examples exist in one dimension."
* **§7, permanent loss.** "undetermined inflow (also from a reservoir behind new cells), a region that loses cells, or a growing world whose update is not onto."
* **§7, counting law.** "derived for fresh independent inflow of full support under the rounded rule; otherwise selected as before."
* **§8, last sentence.** "Section 4 narrows that gap. It does not close it."
* **§10.** "Decide where the content of new cells comes from. Build the reservoir world with a wave-carrying rule on the visible layer. Test whether the wave horizon, the horizon of all influences, the counting law and conditions (C1), (C4) hold together."

## 3. Omissions
* H1 result 13: behind a horizon that nothing crosses inwards, (C1) and (C4) fail for the split inside/outside. This bears directly on GR §2.1–2.2. With a reservoir (C1) can hold, since hidden cells do affect visible ones.
* H2 Theorem 2: for wings that never compare records, Σ(S − 2) ≤ 8·H(hidden), under fair settings independent of the records.
* My finding on 3″: past settings can refill the hidden sector. Two hidden bits give S = 4 for ever with silence towards any one stored round. §8 records only the refutation.
* Contradiction left open: H2 uses 10^122 bits, H3's cell count is about 10^183. §5 should say that the first number is imported and that nothing here derives it.
* Cotler and Jensen: from memory, their isometry comes from the gravitational path integral, not from a smallest length. Check before citing it for that.

## 4. Checked and right
Theorems 1–3 as mathematics. Sections 5 and 6 agree with H2, H3 and my corrections. Section 9 is honest. The rows of section 2 are right, apart from the missing word "constant".
