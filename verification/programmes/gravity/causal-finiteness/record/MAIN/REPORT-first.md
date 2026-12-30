# Causal finiteness: what a horizon imposes on an embedded observer

Research record. Conditional results; no manuscript, premise or status is changed. A1 stays retired and is not used.
Tags: **[Lean]** machine-checked, **[proof]** in the named report, **[numerical]**, **[reading]** interpretation.
K1: the observer's region is finite. K2: it has a causal horizon. K3: its information capacity is finite.

## 1. The answer
1. **A finite region alone does not replace a finite universe.** Each old consequence needs one more hypothesis, and they differ.
2. **OI's microscopic influences are not bound by the emergent horizon.** In a prepared background a changed cell is read at one cell per tick, √3 times the wave speed [Lean]. On a lattice with a fixed set of cells and a fixed law there is no horizon at all for them.
3. **A horizon for all influences has a price.** Either links act ever more rarely, or new cells appear. New cells at a fixed number of values per cell cannot come from a law that is one-to-one and onto on all states [Lean]. The world then starts in a special state, and a patch forgets almost everything.
4. **A finite supply of hidden information limits Bell violations only towards a holder of all records.**
5. **Area limits exchange, not storage.** No area law for stored information follows from locality, reversibility and causal access.

## 2. Return and loss (`record/H1`, `record/OPP`)
| Statement | Needs | Tag |
|---|---|---|
| All contents of a region return at one common time if and only if the content is a function of a finite memory that updates itself | world map onto, finite content | [Lean] `common_return_iff` |
| No finite region of Z³ does this for all states under the rounded rule, q ≥ 2 | – | [proof] |
| A patch of constant finite capacity that nothing enters returns exactly and **loses nothing** | world map onto | [Lean] `no_transient`, `no_loss` |
| If a patch loses a fact in such a world, something it does not determine has entered | world map onto | [Lean] `loss_needs_inflow` |
| Independent inflow of full support drives every finite region of the rounded rule to the counting law | fresh inflow | [proof] |

*Correction.* The first report on H1 said that a patch behind a strict horizon loses facts for ever in a reversible world. The opponent showed that this is impossible when the update is onto. It remains true for growing worlds (section 4), where the update is not onto.

## 3. Speeds and horizons (`record/H1`)
* **Terraces** [Lean, `ride`, `one_cell`, `silent`]: for every q ≥ 2, one changed cell at distance T on an axis is read after exactly T ticks and not earlier. The opponent found that a flat edge at rest works too, so the reader need not know the preparation. The edge must exist along the whole way. One wrong cell near the way is mostly harmless; at 1 % wrong cells about a tenth of the readings at distance 7 survive [numerical].
* **The noise vacuum** suppresses this. Beyond 0.690 cells per tick along an axis (1.194 wave speeds) an influence is exponentially small, and at the front it is exactly 3^−t [proof]. The remainders are exactly fair for at most log₃ q ticks, so this is a statement for large q.
* **Hidden influences of top speed k** have a horizon k times larger; with unbounded reach there is none [Lean, `inside`, `outside`, `all_speeds`]. This assumes a preferred comoving frame and an expansion taken from general relativity.
* **Bell.** Wings that are read within a time τ and lie further apart than kτ obey |S| ≤ 2 under the hypotheses of Main §3.3, with or without a horizon. With a horizon and k < 2 some pairs obey it whatever the delay [proof].

## 4. New cells and reversibility (`record/MAIN/Expand.lean`, `check.py`)
**Theorem 1** [Lean, `homogeneous`]. *Let A be finite with at least two values. Let f map configurations of Z³ to configurations of Z³ so that a shift of the old configuration by v becomes a shift of the new one by k·v, with k ≥ 2. Then f is not a bijection.* Locality is not assumed.
Proof. If f were a bijection, a new configuration with period k would come from an old one that does not change under any shift, that is, from a constant one. There are only |A| of these, but at least |A|² of the others. ∎
**Theorem 2** [Lean, `box`, `box_not_onto`]. *If the contents of M new cells are fixed by N old cells and b entering symbols, at most |A|^(N+b) contents occur.* For N + b < M most contents never occur. No homogeneity is needed.
**Theorem 3** [Lean, `forget`]. *A final patch content that is fixed by m old cells takes at most |A|^m values.*

*Meaning.* Suppose the number of values per cell and the cell size stay fixed while space grows. A law may still be one-to-one, but it is not onto: most states of the larger world have no past. Three consequences:
* **A special start is forced, not assumed.** In the patch the share of the capacity that is used falls with every doubling. In a toy model with blank new cells the patch content comes to depend on 4, 8 or 16 old values for 1, 2 or 4 mixing steps per doubling, whether the patch has 16, 32 or 48 cells [numerical, exact ranks]. Without new cells nothing is lost (control).
* **OI's counting law does not survive on such a world.** The uniform law on all states is not carried into the uniform law on all states of the larger world.
* **OI as it stands has no microscopic horizon.** Its law is a bijection of one fixed state set. So either expansion is emergent on a fixed set of cells, or that premise has to be widened from a bijection to a one-to-one map.

*Ways out, stated openly.* (i) Links that act ever more rarely on fixed cells: reversible, with a horizon, but the law depends on time or on a clock in the state, and the patch shrinks to few cells. (ii) Old cells that carry more values and split. (iii) Insertion that is not the same everywhere: Theorem 1 does not apply, Theorem 2 does. (iv) For a cube with N + b ≥ M the entering symbols can make up for the growth. This needs inflow through the surface comparable with the volume, so there is no strict horizon.

*Known.* In quantum language this is the argument of Cotler and Strominger, "The Universe as a Quantum Encoder", arXiv:2201.11658, and Cotler and Jensen, arXiv:2302.06603: with a fixed smallest length, evolution in an expanding universe is isometric and not unitary. The classical statements above are elementary counting. Their use here is for OI's fixed bijection.

## 5. Lifetime supply of hidden information (`record/H2`)
* **Budget** [Lean, `budget`]. Hidden entropy ≥ sum over rounds of [ hidden information on the settings + (S − 2 − signalling)/2 ], given all earlier records of both wings. So with B hidden bits and no signalling the average of S over N rounds is at most 2 + 2B/N. One law for all settings is not needed. The one-round part is probably known.
* **It does not end the violations for a small observer.** A hidden string of L bits, reused, gives S = 4 in every round and leaks on average at most m/L bit per round to all records of m bits together [Lean, `leak`]. The leak can be complete in m chosen rounds per period. The settings must stay fresh: in a closed patch of C bits, fair fresh settings end after C/2 rounds.
* **Weak point.** Both wings must read the string at any distance. No nearest-neighbour rule does that. This gives no mechanism for H-Bell.
* **Supply in time.** For a stationary record the lifetime supply is finite if and only if every run is exactly periodic [proof].
* **Resets** [Lean, `cycles`]: n cycles need carriers with at least |Y|^n states, unless the source itself undoes the copy.
* Orders of magnitude with imported gravity: horizon entropy about 10^122 bits, about 10^123 rounds at 2√2. **Not testable.**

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
| permanent loss | undetermined inflow, or a growing world with a special start |
| counting law | derived for fresh inflow; otherwise selected as before |
| finite hidden supply | exact periodicity, or a sealed supply; observable only with all records |
| finite capacity (K3) | an assumption or gravity; not a consequence of a horizon |

## 8. Errors found on the way
The opponent (`record/OPP/REPORT.md`) refuted: loss behind a strict horizon in a reversible world; the statement 3'' of H2; the noise statement (I) of H3; the claim that quiet stores are protected; "for ever" without fresh settings. The first reports are kept unchanged. This report states the corrected forms.
**Shared hidden assumption.** All three reports treat a horizon patch as a fixed finite set of cells while taking the expansion from general relativity. Section 4 is the answer to that gap.

## 9. Not shown
No microscopic OI rule with expansion. No route from a horizon to a finite capacity without gravity. No mechanism for Bell correlations. No prediction that can be tested. Whether terraces can be made and kept in the noise vacuum is open; if they can, emergent no-signalling is not exact in the rounded rule.

## 10. Next step
Ask whether expansion can emerge on a fixed set of cells: a reversible law with a clock in its state that makes links act more rarely, tested for a wave horizon and a horizon of all influences at once.
