# Second check 5: direction 10 after critic K1

Processor time 0.9 of 40 s. One sealed sheet; every prediction held. Proofs in `PROOFS.md`, unreviewed.

## 1. K1's points
**(a) Blindness. K1 is right.** T5(a) stands. Its use as "necessary for protection" was wrong. Correct theorem:
> Blind ⇔ slopes respond identically in every state. Blind ⇒ the speed is that of the linear part. The same speed follows if the law is blind only *after a local one-to-one change of contents*.

- K1's law C⁻¹AC is of the second kind. Its response differs from the free one, but the extra term doesn't grow with the ticks. Only a growing term shifts a speed.
- I know no condition that is both necessary and sufficient.

**(b) Wave rule. K1 is right**; the proof assumed spinors. A stronger statement *(proved)*:
> No **norm-keeping** two-component kind with the twelve exact turns of the tetrahedral group has a round light cone, however the turns act on it.

The wave rule escapes: it keeps no plain norm.

**(c) Partner light at (π,0,0). Right.** It is avoidable, see 2.

**(d) Phase symmetry of the whole tick. Right, and essential.** *Counterexample to T1 without it:* add on-site turns between ψ and σ_yψ*, by +δ and −δ around two steps of the Weyl walk. Everything else in T1 remains, also norm and masslessness. Yet c = 2cos δ per tick *(proved; computed 1.5297 at δ = 0.7)*.

## 2. Protection by symmetry
**Can the partner be nowhere light? Yes** *(proved; computed on a grid)*.
- Two waiting partners at ±θ: light waves exist exactly where the original has them, equally many. Valid for *any* carrier.
- For the Weyl walk a version that *never waits* exists too.

| Version | c′ predicted = computed | lowest partner frequency |
|---|---|---|
| waiting | 0.873 | 1.17 |
| never waiting | 0.915 | 1.53 |

**General statement:**
> Take any norm-keeping linear carrier with any symmetries that act inside a cell or move the net, with phase and tick reversal. If gapped partners of the same type and label are allowed, a small change keeps all of this and lowers c. So such symmetries never fix the speed by themselves. A complete list of contents, with the light wave alone in its symmetry type on an axis, is a sufficient addition: the speed there is whole.

- *Blindness doesn't replace the list.* All linear laws are blind, the changed ones included. It protects against the *state*, not against a change of the *law*.
- Not covered: symmetries mixing place and tick, such as boosts.

## 3. The Answer I would sign
> For real-valued contents on a cubic net:
> - *Counting can fix a speed.* If each kind has two spinor components, exact half-turns, its own exact phase symmetry and finite reach both ways, its weak waves move a whole number of cells per tick along each axis. For the value one, short reach must be supplied.
> - *Symmetry alone can't.* A gapped partner of the same type and label shifts the speed. All symmetries stay, and no light wave is added.
> - *Exact cubic symmetry* forbids a norm-keeping two-component kind with a light cone.
> - *Noise:* in my Weyl world on-site interaction lowers the speed at second order in every time window computed. The long-time value is open.
> - *Blindness to level and slope* suffices against noise, but isn't necessary. It doesn't protect against partners.
> - *Open:* a truly scattering, norm-keeping, fully translation-invariant law that protects the speed.
>
> So #2030 isn't solved. Counting can *supply* a common speed under listed conditions. None follows from OI.

*Strongest objection to section 2:* partners are extra contents. For a fixed list with repeated types I still have no general theorem.
