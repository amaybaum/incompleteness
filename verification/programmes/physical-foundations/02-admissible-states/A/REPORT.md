# Branch A: can a restriction be an identity of derived variables?
Proofs: PROOFS.md. Lean: A.lean, A2.lean. Check: chk.py (0.24 s). Unreviewed.

## Answer
**For light's field law: yes. For signed charge: yes. For positive energy, area entropy and calm: no. For "only one of two partners is known": it isn't that kind of statement.**
One freedom, posit (viii), decides the "no" cases: deep cells can be filled at will while the surface stays calm.
**No strong success. Partial:** the net identity "a boundary has no boundary" gives light's constraint, readable signed charge and a readable *lower bound* on energy.

*Located* = depends only on cells within a fixed distance.

## Findings
**1. What a surface can read** *(proved)* [P viii; X energy is a located sum]. All product states allowed, calm state 0 with density 0. Exactly those located densities are readable, for every cube, whose total is zero for *every finite disturbance*. So no body made in calm surroundings carries readable energy. If also the density is nowhere below its calm value, it is constant on all states *(Lean, any set of places)*.
- *Drop positivity:* div of free link numbers, readable and not constant.
- *Drop the true sum:* energy modulo q is readable.
- *Drop "all states":* energy-report F1 (recorded).

**2. Errors grow with volume** *(proved; core in Lean)* [same]. If n separated lumps of energy ε fit deep inside, some state is misread by at least nε/2. Watching for T ticks only removes a layer of depth speed × T.

**3. Non-located definitions** *(proved)*. Flux as a sum of link values, positive located energy, all states:
- its dependence on distant cells must fall no faster than 1/R^{d−1}, the inverse square in space;
- bounded by K, it fails for large regions **however it is defined** *(Lean)*, whole history included;
- if such a flux is to be *found* at its place, "flux = function of the contents" is itself a restricted class: a new name, not an origin.
- Accumulated flow gives changes, never the start value.

**4. Area entropy and calm** *(proved)* [viii]. A located quantity on cells of the same net is either constant or shows at least 2^(const × volume) patterns with fixed surroundings. Any disturbance can be dense. *What escapes:* emergent places that outnumber the micro cells feeding them (finding 7).

**5. Light as an identity** *(proved; 378 exact tests, no failure)* [P viii, x, xi, xiii, A5; X three numbers per cell turning as a space vector; coefficient 1/3 in the micro rule, which SM.md:246 doesn't grant; devices read curls only]. Take the selected rule for w = (w₁,w₂,w₃), coefficient 1/3 modulo q. Set G = curl w, B = curl G, E = −(change of G). Then for **every** start: div E = 0, div B = 0, and both remaining vacuum Maxwell equations hold in net form. Two transverse waves per wave vector. The third micro wave gives G = 0.
- *Interactions:* every coupling that reads w only through its curl leaves the derived world closed [A: breaks additivity, can break "no own value"]. Rounding each component exposes the third wave (20 of 20 tests).
- *Price:* **no net electric charge can exist** in it, by finding 1. A second, rapidly alternating copy of the wave exists near the corner wave vector. Calm isn't supplied.

**6. Moving charges, Gauss's law as an identity** *(proved; 813 charge moves tested; control passes)* [M, A]. Free whole numbers on links, charge *defined* as net outflow. In an explicit local one-to-one law charges hop, steered by the magnetic part, and act back on it. "Charge ≥ 0" would be a restriction again. **Energy floor:** for energy = |charge| + anything ≥ 0, |flux| ≤ energy inside, in every state. It says nothing about neutral matter.

**7. One principle that reaches two, but fails the seal** *(proved)* [X; leaves viii and x for emergent places]. "Derived values inside are fixed by those on the shell" gives area entropy and readable energy, with all micro states allowed. Example: a two-dimensional law, with its past drawn as a third direction. But it writes *everything* on the surface, so it contains the wanted restriction, and it forbids any change confined to the interior.

**8. Limits on knowledge** *(argued)* [X contact list, preparation]. In each state both partners have values. Blank devices and free copying contacts record both. An identity gives "never readable" (finding 5's hidden wave), not "one or the other".

## Informative or empty?
An identity is informative if:
1. each variable is located;
2. the recipe *fails* for some other density of the same kind;
3. both sides act separately in the law, or are read by different contacts;
4. the derived variables evolve by themselves.

| Example | 1 | 2 | 3 | 4 | Verdict |
|---|---|---|---|---|---|
| Curl fields (5) | ✓ | ✓ most fields have divergence | ✓ | ✓ if curls only are read | informative |
| Charge = outflow (6) | ✓ | ✓ fails for positive densities | ✓ | ✓ | informative |
| Long-range flux of any density | ✗ | ✗ works for all | ✗ | ✗ | **empty** (control passes) |

**Do local interactions leave identities intact?** Yes, under every law. But that the hidden part *stays hidden* needs an extra rule, "read only the curl": local symmetry under another name.

**Violating states.** They don't exist (1). In law 6 without hops, charges are frozen background (4).

**Tags.** [F] alone gives none of this. The "no" results consume (viii), locatedness, a calm state, and partly positivity; not reversibility, linearity or conservation.

**Level of failure.** Excluded: origin I for E, S and calm, for located variables on the micro net. Not excluded: kept classes, preparation, typical states, other emergent places.

The selected rule's own kept energy (SM.md:352) isn't readable: one disturbed cell carries 1.

## Weakest points
- "Located" and "energy is a sum of cell values" carry finding 1. Gravity's total energy isn't such a sum; for it only this holds: what free surface cells show is independent of the inside.
- Finding 5 has no charge; finding 6 has charge, but no light-like bodies or stable matter shown.

## Most worth a Lean check
1. Finding 1 as an equivalence: readable for every cube ⟺ every finite disturbance has total zero.
2. Finding 5: the four net equations for all w.
Already in Lean (A.lean, A2.lean): `positive_readable_constant`, `planted_le_error`, `bounded_flux_no_volume`.
