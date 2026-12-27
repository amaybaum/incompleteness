# A3: is OI's gravity argument circular?
Files: PROOFS.md (T1–T9), graph.csv, nodes.csv, graph.py, Graph.lean. Unreviewed. "Lean" concerns our table; how the papers' lines are read is argued.

## 1. Answer
**The Planck's-constant argument in GR.md isn't circular. It isn't a derivation of gravity either.** It takes the metric, G and the horizon's first law as inputs. It turns them into *one* equation: 4Għσ = c³ε².

**The suspected cycle isn't in any paper.** It needs three added steps. Its first arrow is wrong for exact de Sitter space: unequal speeds give the same period there (T3).

**Three real circles threaten once routes are combined:**
1. G → ħ → G. It is the identity map; it fixes nothing (T2).
2. Classical horizon temperature → field equations. That temperature was *made from* the first law. Used at all local horizons, that law *is* the field equations (T1). Substratum.md:369 and 391 can be read this way.
3. Field equations → one speed. The field equations presuppose it (SM.md:174) and contain it (T6).

## 2. Findings

**F1. No loop in what the papers derive.** *Lean on our table; reading argued.* Hypotheses: metric, G and measured ħ supplied, as stated (GR.md:160, 162, 344, 700; SM.md:104). Treating the open programme "metric from the network" as a claim adds one loop through d = 3.

**F2. First law at all local horizons ⇔ field equations.** *Proved (T1), known in substance.* Needs smooth metric, symmetric conserved source, constant G. Temperature and entropy cancel for every ε and σ. Dropping conservation: Λ needn't be constant. It doesn't say that the *de Sitter* first law contains the field equations; that is only one number.

**F3. One equation.** *Proved (T2).* The ħ relation, ε = 2√σ l_P, S = A/4l_P² and "Jacobson's G equals G" are the same statement. The idea "G, ħ, ε are unknowns with a unique solution" is **refuted**. With measured G and ħ, only ε²/σ is unique. GR.md:158 and 310 say this correctly.

**F4. ħ on exact de Sitter doesn't need a common speed.** *Proved for free test fields (T3).* Each species keeps its own cone; all see the period 2π/H. Counterexample where it fails: black holes, period ∝ 1/c_s³; flat local horizons. Interacting species: open.

**F5. The list of conditions in GR.md:88, 632 is longer than its own proof needs.** *Proved (T4).* Local boosts, H-frame and H-Hawking are possible *reasons* for H-slope, not further premises. For the ħ relation on exact de Sitter the open Lorentz problem therefore isn't a demonstrated obstacle.

**F6. The sphere average isn't enough for field equations.** *Proved (T5).* The single-link entropy count depends on direction (GR.md:104). In the local argument it would permit only vacuum-energy "matter". Isotropic entropy density is a separate input.

**F7. Field equations contain one speed for species that exchange momentum.** *Proved at leading order, near flat space (T6); content known.* Without exchange: speeds may differ. So SM.md:132 (gravity's cone fixed, matter speeds shifted) can't hold together with exact field equations unless the shifts vanish *(argued)*.

## 3. The loops

| Loop | Where | Verdict |
|---|---|---|
| ε → size of correction → H-Hawking → ħ → ε | papers, sizes only (GR.md:160, 658) | simultaneous constraints **with** established solution, given cell ≪ horizon (T7) |
| ε → "mass/M_Pl" → speeds → boosts → ħ → ε | papers, sizes only (GR.md:658) | loop disappears if M_Pl is written as inverse cell size. The suppression itself is unverified |
| T_cl → field equations → first law → T_cl | one reading of Substratum.md:369, 391 | **genuine circle** in that reading; none if T = ħκ/2πc with independent ħ |
| G → ħ → G | combined; GR.md:160 notes the reversal | constraints **without** a selected solution |
| speed → field equations → wave → speed | combined; GR.md:162 leaves the wave open | **genuine circle** if offered as derivation |
| metric → cut → quantum fields → field equations → metric | combined; GR.md:350 blocks it by a supplied metric | de Sitter: consistent, nothing selected (T8); else open |

The suspected cycle merges the second-last loop with a detour through ħ. With measured ħ the detour isn't needed.

## 4. Same content, different names

| Pair | Relation |
|---|---|
| First law, all local horizons / field equations | equivalent (T1) |
| First law, de Sitter / field equations | weaker |
| ETA (S = σA/ε²) / H-count | weaker: H-count adds finiteness, energy shell, silent deep sector |
| Sphere average / one η at every local horizon | weaker (T5) |
| H-slope / H-balance / H-spectrum | increasing strength (GR.md:86) |
| H-spectrum / H-Hawking (ii) | same idea; (ii) only at the cut-off |
| Common speed / symmetric conserved source | the source implies it for exchanging species (T6) |
| Equivalence principle / source coupling "G3" | first is contained in second; both open |

## 5. Minimal inputs
**For the ħ relation: five.** Nearest failure when dropped:

| Input | Failure |
|---|---|
| Exact de Sitter horizon | today's expansion: factor 0.775 (GR.md:56) |
| First law there, with G | theories with other horizon entropy *(argued)* |
| H-count | deep sector holding a share δ: factor 1−δ (GR.md:58) |
| Symmetric detailed balance | dynamics without reversal symmetry (GR.md:678) |
| H-slope, identified transitions | α-vacua: factor (1−r)/(1+r) (GR.md:72) |

**For field equations by Jacobson's route: four**, plus measured ħ. G is then an *output*.

| Input | Failure |
|---|---|
| Smooth Lorentzian metric that responds | ordinary fields on a rigid network |
| One isotropic η at all local horizons | link count (T5) |
| T = ħκ/2πc at all local horizons | other states; species with another cone (T3) |
| Symmetric conserved source | exchanging species with two speeds (T6) |

OI derives none of these four. The curvature step also fails for hop distance (SM.md:164). Λ remains free.

**For one speed:** any of: H-weight; component symmetry with suppressed running; a two-mode massless wave of independent origin.

**Smallest cuts of the combined graph:** treat the field equations and either G or ħ as given. One alone isn't enough (Lean for G, computed for ħ).

## 6. Three ways out

| Way | Evidence |
|---|---|
| Independent principle | H-weight gives one speed without gravity (SM.md:142). It isn't derived, and free finite-range rules can't realise it exactly (SM.md:148). |
| Common mechanism | none in the texts. A hint: field equations, one speed and energy readable at a boundary all follow from one property, a conserved symmetric source tied to geometry. That makes A1 the decisive test. |
| Consistency only | **present state**, proved for G–ħ |

## 7. Quantum assumptions
*Needed:* H-slope and thermal states; ħκ/2πc; emergent fields; soft theorem. *Not needed:* first law, T1, entropy count, T_cl, detailed balance (with reversal-even states).

## 8. Weak points
1. F1 rests on my reading. The strictest reader could count sizes as premises.
2. T3 covers free fields on a fixed background.
3. Side finding: GR.md:58 uses varying Λ for the second derivative; at fixed Λ it is −2β/E, not +β/E. ħ is unaffected.

**Level:** reconstruction argument, not framework. **Next step:** let every text say whether G or ħ is the input, and which temperature Substratum.md:369 means.

**Exposure:** none of closed content. Before reading the rules I listed GR.md's section headings and word counts from the repository copy; nothing from it was used.
