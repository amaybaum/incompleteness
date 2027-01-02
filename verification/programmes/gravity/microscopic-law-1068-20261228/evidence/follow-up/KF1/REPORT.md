# KF1: check of F1
Own programs, 8.3 of 20 s. Proofs: `PROOFS.md` (new results unchecked).

**F1's main answer stands.** Three supporting statements need changing.

## Verdicts
| Claim | Verdict |
|---|---|
| No listed principle demands weak fading | **CORRECT** (proved for the structural list; a reading of the text for the rest) |
| Quotations and table | **CORRECT AFTER A CHANGE** |
| Cells 24 Planck lengths wide | **CORRECT AFTER A CHANGE** (about 13 to 24; tension, not exclusion) |
| Imperfection ≥ 0.107 / 0.083 | **CORRECT** for equally spaced values |
| "It takes unequal hidden labels" | **WRONG** |
| At least about 10 digits per number | **CORRECT, but far too weak** |
| Coin construction | **CORRECT**; "no symmetry protects" goes further than the proof |

**1. Principles.** Every phrase I searched for (about 28) is in the papers, and no "H-" hypothesis is missing. I didn't check every verdict. Omitted passages:
- GR §4: a Planck-size ε "additionally requires σ of order one". Excluding other sizes "is open".
- GR §3.1 gives only σ ≤ ln q. F1's "entropy = logarithm of all states" is its own assumption.
- SM §3.1: 10⁻³ is the *weaker* cosmic-ray bound. The stronger, 10⁻⁶, would need σ below about 7.5·10⁻⁶. The paper leaves the interacting theory undecided.
- SM §6.5 matches at q ≈ 11, but "not a physical alphabet size".

σ = 1 and independence of q are assumptions, as F1 says.

**2. Cell size.** The permitted loss falls like 1/size: fewer ticks, but a larger wave number per cell. F1's 24.2 is right only for last round's recipe.

| Recipe | Digits per number | Cell, Planck lengths |
|---|---|---|
| Necessary, consecutive values (*new proof plus heuristic link*) | 42 | 13 |
| Fewer letters (*extrapolated from d = 2 runs*) | 95 to 97 | 20 |
| F1 | 141 | 24 |

OI doesn't exclude this. It is in **tension** with σ = 1 and with the cosmic-ray bound, which σ = 1 already violates 130-fold. If labels don't count towards area entropy, even Planck-size cells survive.

**3. The 0.107 / 0.083 theorem.** Reworked and right for every table. Offsets, half-integers, parity rules and odd or even d don't help. It needs four things:
- equally spaced values with equal weight
- independent slots, no rest particle
- sum and momenta kept in every cell
- collisions inside one cell

*Last round's gas* breaks only the first: all states count equally, but values near zero have more labels.

*Counterexample to the wider wording (simulated, exact best table for each case, d = 2):* whole numbers that become rarer away from zero, **each counted once, no labels**. With about 650 values the imperfection is 0.053, 0.065 and 0.054; the consecutive control stays at 0.40. So the bell curve can sit in the *reading* of the letters. F1's reply to its own best attempt ("plain alphabets tend to 2/5") therefore holds only for equal spacing. Its conclusion survives: no principle selects such a reading.

**New theorem** *(proved on paper, d = 2 and 3)*: for whole numbers with **any** weights and any table, imperfection ≥ constant/(range of values)²; the constant is 0.009 in d = 3. Reason: a sum not divisible by d can't be reversed exactly. The target then needs a range of about 10¹², so 41 or more digits for consecutive values.

**4. Coin.** Correct for one tick. No property that survives added travelling labels implies weak fading. Symmetries of the whole law, or a ban on added labels, remain open.

## Proved or heuristic
- *Proved:* both theorems, coin identity, structural part of the answer.
- *Heuristic:* every step from imperfection to real loss. Along diagonals the loss is zero for **every** table (last round), so imperfection alone doesn't fix it.
- *Not checked in detail:* F1's Proposition 6.

**Criteria** (many-valued gas): 1 missed; 3 first half extrapolated, second half missed. Nothing newly met.

## My failed predictions
- Values counted once were still at 0.24 to 1.55 for widths up to 32.
- 5 to 20 labels improved the result 1.3 to 2.6 times, not 6.

## Second round?
**No.** Better tables or alphabets change only the number of digits; no principle selects them. Approach 3 ends as a derivation from OI, unless F2 or F3 changes the setting.
