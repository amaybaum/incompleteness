# Causal finiteness: what a horizon imposes on an embedded observer

Research record. Conditional results; no manuscript, premise or status is changed. A1 stays retired and is not used.
Tags: **[Lean]** machine-checked, **[proof]** in the named report, **[numerical]**, **[reading]** interpretation.
K1: the observer's region is finite. K2: it has a causal horizon. K3: its information capacity is finite.

## 1. The answer
1. **A finite region alone does not replace a finite universe.** Each old consequence needs one more hypothesis, and they differ.
2. **OI's microscopic influences are not bound by the emergent horizon.** In a prepared background a changed cell is read at one cell per tick, √3 times the wave speed [Lean]. On fixed cells, a law that is the same at every place and time and transmits gives them no horizon at all.
3. **A horizon for all influences has a price.** Either links stop for good, or new cells appear. If the cells hold finitely many values, have no further store behind them and are inserted in a regular pattern, the law cannot be one-to-one and onto [Lean]. A reversible growing world does exist if every site has an unlimited hidden store behind it [Lean].
4. **A finite supply of hidden information limits Bell violations only towards a holder of all records.**
5. **Area limits exchange, not storage.** No area law for stored information follows from locality, reversibility and causal access.

## 2. Return and loss (`record/H1`, `record/OPP`)
| Statement | Needs | Tag |
|---|---|---|
| All contents of a region return at one common time if and only if the content is a function of a finite memory that updates itself | world map onto, finite content | [Lean] `common_return_iff` |
| No finite region of Z³ does this for all states under the rounded rule, q ≥ 2 | – | [proof] |
| A patch of constant finite capacity that nothing enters returns exactly and **loses nothing** | world map onto | [Lean] `no_transient`, `no_loss` |
| If a region of constant capacity loses a fact in such a world, something it does not determine has entered | world map onto | [Lean] `loss_needs_inflow` |
| Independent inflow of full support drives every finite region of the rounded rule to the counting law | fresh inflow | [proof] |

*Correction.* The first report on H1 said that a patch behind a strict horizon loses facts for ever in a reversible world. This is impossible when the update is onto (`record/OPP`). Loss remains possible for a region that loses cells, for undetermined inflow, and for growing worlds whose update is not onto. Also (H1, result 13): behind a horizon that nothing crosses inwards, (C1) and (C4) fail for the split into inside and outside. This bears on GR §2.1–2.2.

## 3. Speeds and horizons (`record/H1`)
* **Terraces** [Lean, `ride`, `one_cell`, `silent`]: for every q ≥ 2, one changed cell at distance T on an axis is read after exactly T ticks and not earlier. The opponent found that a flat edge at rest works too, so the reader need not know the preparation. The edge must exist along the whole way. One wrong cell near the way is mostly harmless; at 1 % wrong cells about a tenth of the readings at distance 7 survive [numerical].
* **The noise vacuum** suppresses this. Beyond 0.690 cells per tick along an axis (1.194 wave speeds) an influence is at most exponentially small, and after a change by one unit the front along an axis survives with probability exactly 3^−t [proof, for fair independent remainders]. The remainders are exactly fair for at most log₃ q ticks, so this is a statement for large q.
* **Hidden influences of top speed k** have a horizon k times larger; with unbounded reach there is none [Lean, `inside`, `outside`, `all_speeds`]. This assumes a preferred comoving frame and an expansion taken from general relativity.
* **Bell.** Wings that are read within a time τ and lie further apart than kτ obey |S| ≤ 2 under the hypotheses of Main §3.3, with or without a horizon. With a horizon and k < 2 some pairs obey it whatever the delay [proof]. This assumes that the outcome is fixed at the wing and that the report is not changed on its way.

## 4. New cells and reversibility (`record/MAIN/Expand.lean`, `record/OPP/Opp2.lean`)
**Theorem 1** [Lean, `slow`; the case L = 1 is `homogeneous`]. *Let A be finite with at least two values and L′ > L ≥ 1. Let f map configurations of Z³ to configurations of Z³ so that a shift of the old one by L·v becomes a shift of the new one by L′·v. Then f is not a bijection.* Locality is not assumed.
Proof. If f were a bijection, new configurations with period L′ would come one-to-one from old ones with period L. There are |A|^(L′³) of the first and |A|^(L³) of the second. ∎
**Theorem 2** [Lean, `box`, `box_not_onto`]. *If the contents of M new cells are fixed by N old cells and b entering symbols, at most |A|^(N+b) contents occur.* No regularity is needed.
**Theorem 3** [Lean, `forget`]. *A final patch content that is fixed by m old cells takes at most |A|^m values.*
**Theorem 4** [Lean, `reservoir`, found by the opponent]. *Put an unlimited stack of further cells below every site. Then there is a bijection of this one state set that doubles the lattice in the same way everywhere, with |A| values per cell.* The new cell (2r+e, m) takes the value of the old cell (r, 8m + number of e). It preserves the uniform law.

*Meaning.* The question "where does the content of new cells come from?" has three answers, and they give different worlds.

| New cells are filled | Law onto? | Uniform law kept? | Patch |
|---|---|---|---|
| from the old cells of the same space, or blank, in a regular pattern | no | no | the *later* states are special; the used share falls to a small floor: 4, 8 or 16 old values for 1, 2 or 4 mixing steps per doubling, for patches of 16, 32 and 48 cells [exact ranks, toy] |
| from a hidden store behind every site | yes | yes | stays full, but forgets its old visible content: 64, 29, 11, 2, 0 [exact ranks, toy] |
| depending on the state | possible: 0→00, 10→01, 11→1 on a half-line is one-to-one and onto [finite] | no | open |

* **OI's stated rules have no microscopic horizon.** The reason is that they act on fixed cells in the same way at every place and time and do transmit. For a state-dependent graph (SM §3.1) no rule is given, so the question is open. A bijection as such does not exclude a horizon.
* **A finite store lasts a finite time.** A stack of depth 8^n supplies n doublings of the lattice.
* **Rare links are not enough.** A link that transmits infinitely often is crossed in the end, however rarely it acts. Links must stop for good, and a patch then ends as isolated cells.

*Known.* Cotler and Strominger, "The Universe as a Quantum Encoder", arXiv:2201.11658, argue in quantum language that a fixed cutoff in an expanding universe asks for isometric instead of unitary evolution. Cotler and Jensen, arXiv:2302.06603, find isometric evolution for another reason, from the gravitational path integral. Theorems 1–4 are elementary; their use here is for OI's fixed bijection.

## 5. Lifetime supply of hidden information (`record/H2`)
* **Budget** [Lean, `budget`]. Hidden entropy ≥ sum over rounds of [ hidden information on the settings + (S − 2 − signalling)/2 ], given all earlier records of both wings. So with B hidden bits and no signalling the average of S over N rounds is at most 2 + 2B/N. One law for all settings is not needed. The one-round part is probably known. Without the clause on all records it fails: two hidden bits, refilled by the past settings, give S = 4 for ever with silence towards any one stored round [proof].
* **It does not end the violations for a small observer.** A hidden string of L bits, reused, gives S = 4 in every round and leaks on average at most m/L bit per round to all records of m bits together [Lean, `leak`]. The leak can be complete in m chosen rounds per period. The settings must stay fresh: in a closed patch of C bits, fair fresh settings end after C/2 rounds.
* **Weak point.** Both wings must read the string at any distance. No nearest-neighbour rule does that. This gives no mechanism for H-Bell.
* **Wings that never compare records** [proof]: the sum of (S − 2) is at most 8 times the hidden entropy, for fair settings independent of the records. The best constant is open.
* **Supply in time.** For a stationary record the lifetime supply is finite if and only if every run is exactly periodic [proof].
* **Resets** [Lean, `cycles`]: n cycles need carriers with at least |Y|^n states, unless the source itself undoes the copy.
* Orders of magnitude with imported gravity: horizon entropy about 10^122 bits, about 10^123 rounds at 2√2. The first number is imported. A count of cells in the same ball gives about 10^183, and nothing here leads from one to the other. **Not testable.**

## 6. Area, volume and gravity (`record/H3`)
* **Flow.** At most one symbol per boundary cell and tick crosses, for every rule of OI's form [proof].
* **Stock.** Under the linear rule a box of even length L is completely written and completely read through two opposite faces in L ticks, with the cells beside it prescribed [Lean, `write_any`, `read_any`]. Under the rounded rule a prepared store with 9 values in every seventh cell stays for ever without exchange [Lean, `store_for_ever`], but one wrong cell usually spoils a growing part of it [numerical].
* **Renewal.** Behind a channel of capacity A·log q per tick, records that must be renewable within T ticks obey N ≤ A·T, exactly attained by abstract devices [Lean, `records_iff`]. The coefficient is T. Two observers share it only if they share T, so it cannot supply gravity's constant.
* **Gravity.** A derivation along Jacobson's lines lacks six premises: a Lorentzian metric, a temperature, a conserved flux, an entropy that responds to heat, one constant for all observers, local equilibrium. The flow count of the lattice cannot be that entropy for a sharp planar cut [proof, on an imported heat balance]. The route from record capacity to gravity is closed as it stands. A route from a derived, correlated state is open.

## 7. What replaces the finite universe
| Earlier use of a finite universe | What it needs instead |
|---|---|
| recurrence of all contents | a finite self-updating environment, or a patch that nothing enters |
| recurrence of one content | an invariant law (Poincaré); the information need not return |
| permanent loss | undetermined inflow (also from a store behind new cells), a region that loses cells, or a growing world whose update is not onto |
| counting law | derived for fresh independent inflow of full support under the rounded rule; otherwise selected as before |
| finite hidden supply | exact periodicity, or a sealed supply; observable only with all records |
| finite capacity (K3) | an assumption or gravity; not a consequence of a horizon |

## 8. Errors found on the way
The opponent (`record/OPP/REPORT.md`) refuted: loss behind a strict horizon in a reversible world; the statement 3'' of H2; the noise statement (I) of H3; the claim that quiet stores are protected; "for ever" without fresh settings. A second attack (`record/OPP/SECOND.md`) refuted the coordinator's first reading of section 4 (`record/MAIN/REPORT-first.md`): that growth forces a special start, and that it is incompatible with OI's bijection. The first reports are kept unchanged. This report states the corrected forms.
**Shared hidden assumption.** All three reports treat a horizon patch as a fixed finite set of cells while taking the expansion from general relativity. Section 4 narrows that gap and does not close it.

## 9. Not shown
No microscopic OI rule with expansion. No route from a horizon to a finite capacity without gravity. No mechanism for Bell correlations. No prediction that can be tested. Whether terraces can be made and kept in the noise vacuum is open; if they can, emergent no-signalling is not exact in the rounded rule.

## 10. Next step
Decide where the content of new cells comes from. Build the world with a hidden store behind every site and a wave-carrying rule on the visible layer. Test together: the wave horizon, the horizon of all influences, the counting law, and conditions (C1) and (C4). The store is a hidden sector, so this is the version closest to OI. Whether it is physically acceptable is open: it needs one hidden cell for every cell that will ever appear.
