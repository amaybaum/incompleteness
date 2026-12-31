# Checking the two complete pasts

[Admission and fixed window](ADMISSION.md) · [Exact calculation](replay.py) · [Measurements](history.json) · [All out-of-reach differences](outside.tsv)

**Goal link (§A.47).** Do the supplied local successes have an earlier state of the same ready receiver? The decisive comparison is the whole pair at release, before crediting an arrival or write.

## Inputs and support

In the positive frame H = (2,0,1) with axes u,v,z in that order. For the negative channel exchange the first two coordinates and axes, retaining **both** channels in every run. Use [the turned clocks][vac]. At cut 0 all lags are blank. Each channel j supplies currents j at D, −j at S and T, zero elsewhere. At cut 9 vacancy has lag j at D and current j at R and U in each channel. Other slots are zero.

For sign x replace the matching H current at 9 by x. In the [small example][small] also supply lag 2x at L = B−2v and current 2x at K = L−v. The [full example][full] instead replaces the entire lag slice by the corresponding column of `TABLE` in [replay.py](replay.py), in channel x's coordinates, zero off the table. The negative column must be used explicitly. In particular, the additive inverse of −32768 still has representative −32768.

On the infinite cubic lattice write y for current and take cuts in lag, current order. For an ordinary integer sum s of six face currents at tick t use the [rounded Q rule][q]

$$
G(s)=\lfloor (s+1)/3\rfloor,\qquad
y_{t+1}=\rho(G(s)-y_{t-1}),\qquad
y_{t-1}=\rho(G(s)-y_{t+1}).
$$

Here ρ takes the residue modulo 65536 in [−32768,32767]. The second evaluation follows by solving for the subtracted slot. It is single valued even at wrap. Finite support at any finite time follows in either direction. The new slice is zero outside the subtracted slice's support and the face neighbours of the middle support. A sparse map omits only exact zeros. This bounds a calculation on an infinite carrier without asserting global finiteness or recurrence. The whole-pair inverse is the first use of reversibility. It supplies uniqueness in this model and gives no procedure for a local reader.

Recover slices 7 down to −1, advance the resulting pair to 13 and compare **every** reconstructed slice through 9. Check all steps in reverse. On a replacement reverse to the edited pair, restore the displaced entries and check the earlier prefix. The diagnostic replacements keep the earlier lag unchanged. Unlisted sites are never clamped.

## Release test

An allowed difference starts at coordinate sum at most zero on either slice −1 or 0. Each face step costs one tick. A lag first contributes at the same site to the next current. Thus a difference at slice t must have sum at most max(t,0) for t from −1 onward. For t ≥ 0, even a straight t-step path from slice 0 suffices for graph reach anywhere under this bound, since the starting half-space is unrestricted. This says nothing about the influence of that path. Test the lag of cut t at **slice t−1**. A paired cut reuses each interior slice twice.

| Complete state | Changed slots at cut 0 | Of these in source | Outside source at −1 / 0 | Matching H pair | Matching B pair | Matching A pair |
|---|---:|---:|---:|---|---|---|
| Vacancy | 0 | 0 | 0 / 0 | (0,0) | (0,0) | (0,0) |
| Small + | 22 | 1 | 11 / 10 | (1,0) | (0,−1) | (−1,0) |
| Small − | 22 | 1 | 11 / 10 | (−1,0) | (0,1) | (1,0) |
| Full + | 2764 | 919 | 1055 / 790 | (4424,0) | (0,−2392) | (−6837,0) |
| Full − | 2835 | 976 | 1063 / 796 | (4424,0) | (0,−2393) | (−6838,0) |

Each signed start already distinguishes the label on the protected pair of H sites. In channel order +,− the two lags in the full example are (4424,2483) and (2481,4424), against (0,0) for vacancy. The holders, bridge and actuator must start blank. **Both triplets fail at cut 0, already on the older slice.** No permitted source change alone can generate any of the four complete endpoints. The exclusion uses the unique complete inverse. A single bad past would leave other preimages open under a many-to-one update.

The last out-of-reach slice before 9 is 3 in each small run and 7 in each full run. For example, at (3,−1,3) in the signed frame the small example has −2x at 3 in place of zero. Its coordinate sum is 5. The [difference table](outside.tsv) records one row per such slice and site, including both release slices. The first three coordinates after `slice` use the common frame. Roles use the site names in [ADMISSION.md](ADMISSION.md) and `LOCAL`, then channel sign. C,E,F are the other bridge neighbours and X,V,N,M the other actuator neighbours besides B,S. L and K name the two small auxiliary sites. Shared roles are comma-separated. Other protected background is marked `exterior`.

A start counts a transition from a blank pair to a nonblank one over cuts 0 to 13. We report the initial occupancies separately. There is no observation of a transition into cut 0. The vacancy has no start. Each signed history has exactly B in the matching channel at 10 and A there at 11. **That list alone misses the pre-existing activity.** The supplied prefix at cuts 7–9, the two scheduled contacts and the local return through 13 all reproduce. For example on the active channel A has currents x,0,−2x at 11–13 and no intervening blank pair. In the [firing rows][acts] B reads H,R,A,C,E,F and A reads B,S,X,V,N,M, then each subtracts its own lag. The code checks those rows, the effect of each clock input and restoring X alone, B alone or both in the A equation. G is nonlinear, so no responses are added. The [other donor results][use] apply to the same short interval and inputs. The release failure blocks a forward acquisition interpretation throughout.

## Replay and controls

From this directory, with Python 3.12 on Linux and an absent output directory, run

```sh
timeout -s KILL 15s prlimit --as=469762048 --cpu=15 --fsize=4194304 --core=0 -- python3 -B replay.py scratch
cmp scratch/history.json history.json
cmp scratch/outside.tsv outside.tsv
```

Expect exit 0, control flags true, both `eligible` flags false and both files byte-identical. Keep the generated cache for the subsequent checks. It stores the five original fields by successive slices −1 through 13. In [history.json](history.json), `window` lists (slice, site) nodes on 8 and 9. Each run's `starts` stores (cut, channel) pairs. Costs are arrays indexed by cut 0 to 13. They count nonzero slots and sites, all slots differing from vacancy and the subsets on the 22 named receiver sites or the incident half-space. `firingInputs` names the output tick and channel, then gives the six currents and lag in the orders above.

* The 22 Q calibrations and seven synthetic event fixtures reproduce the [prior controls][cal] including their [structured digest input][json]. These check spread for both signs, square recurrence and cancellation, boundary values, the four local mixed comparisons with clean inputs, slot overlap, collisions, lag residue and early or duplicate acts. The first 22 include exact inversion. No synthetic trace earns a physical interpretation.
* With neighbours (1,1,0,0,0,0) the isolated inverse returns undetermined when the outer slot is hidden. Restoring 3 gives −2. The vacancy check compares every site through 13 against the published cycles. The [omitted-K control][late] uses both signs. With both bridges erased at 10 it gives starts at B12 and A13. A scorer blind to late starts would miss this failure.
* The 40 charged histories comprise those 29 calibrations, two omitted-K starts and their two edited continuations, one shared vacancy, four signed originals and two transfers of the holder pairs to vacancy. Each start includes its round trip. Each transfer handles both holders at 9 and reuses their equality between the examples. The isolated equation and substitutions in firing rows are local arithmetic. No new start is counted for them.

Whole-history SHA-256 uses ASCII lines with LF. For every cut t from 0 through its horizon emit `@t` with t replaced by the number. For all sites with either slot nonzero, in numeric lexicographic order, emit `i,j,k,lag,current` in decimal without spaces or a leading plus. See [the encoding][cal]. Digests support comparison. The rule, inputs and edits regenerate the states.

[vac]: https://github.com/amaybaum/incompleteness/blob/7f924aeeece995766c2de7c62f959c0c8751ac04/verification/programmes/oi-qm/reconstruction/quiet-receiver-914/VACANCY.md#L15-L52
[small]: https://github.com/amaybaum/incompleteness/blob/7f924aeeece995766c2de7c62f959c0c8751ac04/verification/programmes/oi-qm/reconstruction/quiet-receiver-914/RESULT.md#L78-L100
[full]: https://github.com/amaybaum/incompleteness/blob/7f924aeeece995766c2de7c62f959c0c8751ac04/verification/programmes/oi-qm/reconstruction/quiet-receiver-914/CURRENTS.md#L7-L57
[q]: https://github.com/amaybaum/incompleteness/blob/7f924aeeece995766c2de7c62f959c0c8751ac04/verification/programmes/oi-qm/reconstruction/propagation-gain-1913-20261213/RESULT.md#L11-L20
[acts]: https://github.com/amaybaum/incompleteness/blob/7f924aeeece995766c2de7c62f959c0c8751ac04/verification/programmes/oi-qm/reconstruction/quiet-receiver-914/RESULT.md#L114-L138
[use]: https://github.com/amaybaum/incompleteness/blob/7f924aeeece995766c2de7c62f959c0c8751ac04/verification/programmes/oi-qm/reconstruction/quiet-receiver-914/RESULT-REVIEW.md#L27-L38
[cal]: https://github.com/amaybaum/incompleteness/blob/7f924aeeece995766c2de7c62f959c0c8751ac04/verification/programmes/oi-qm/reconstruction/passing-signal-914/CONTROLS.md#L7-L31
[json]: https://github.com/amaybaum/incompleteness/blob/7f924aeeece995766c2de7c62f959c0c8751ac04/verification/programmes/oi-qm/reconstruction/passing-signal-914/controls.json#L1
[late]: https://github.com/amaybaum/incompleteness/blob/7f924aeeece995766c2de7c62f959c0c8751ac04/verification/programmes/oi-qm/reconstruction/quiet-receiver-914/RESULT.md#L102-L106
