# Proof inventory and independent replay instructions

**Goal link (§A.47).** For #914 F1, separate the physical path assumptions from the restrictions a kernel can verify. The [argument](RESULT.md) states what the gates do, how to interpret the trials and what remains conditional. This file records the author checks. Independent review and replay must be recorded against the immutable revision on the guiding draft.

## Reproduce the proof checks

Take these three modules and the unchanged [G dependency](../register-incompatibility-914/RegisterIncompatibility.lean) from the same revision. Use a clean directory containing only the four sources, with no precompiled artifacts or external packages. Use the [Lean 4.33.0 release](https://github.com/leanprover/lean4/releases/tag/v4.33.0), Linux x86-64 asset SHA-256 `4b3fb03c29a1e0a253fb1d11f9bae3725f19a0dc6fc09b3ea16d2c9df3349e2c`. No project build. In order, with the release binary on the path and its original standard library, run

```sh
LEAN_PATH=. lean -DwarningAsError=true -j1 -M3000 -o RegisterIncompatibility.olean RegisterIncompatibility.lean
LEAN_PATH=. lean -DwarningAsError=true -j1 -M3000 -o Flight.olean Flight.lean
LEAN_PATH=. lean -DwarningAsError=true -j1 -M3000 -o Access.olean Access.lean
LEAN_PATH=. lean -DwarningAsError=true -j1 -M3000 -o Borrow.olean Borrow.lean
```

Require clean exit for each and compare the full declaration reports below. The digests of standard output with standard error joined are provided for this invocation on the named distribution. These are source and text digests, independent of paths recorded in binary products.

| Module | Source SHA-256 | Author output SHA-256 | Reports |
|---|---|---|---:|
| RegisterIncompatibility | `26476cc14809cdf819ba63c2c019b6e3736509b6b03d770f2a0d7e79af81f947` | `6b01bda5e660fbeb4339834adda707c04005c29f9e620873fd22ebf42aaa49cb` | 111 |
| Flight | `b8ab42a6722d10548be3ef810ef2144ec8b797825e747937514f547ac5ff5486` | `e380bb7e0fcc218fa321b299eefb34f6a6a6d83df255d0870a12b803cdc3dd67` | 16 |
| Access | `f16d29e8ccaf4cb019177054fbfb0cc2dc61ecfe50404359708625fc962738a7` | `7e7b6d46e6f4cf039d27e9e351c8469aa1f673b6d8ea6fff4f8c22391617457e` | 13 |
| Borrow | `e1b63e2f75f332be417b3b861e90b83e3502ccd8e13ee33e17b43691ad1011b8` | `e975369b4ae5a6351ce683b614d9498ddc53fcde91edafce40d9288131b11f7d` | 43 |

The dependency imports Std. Each later module imports only its predecessor. The author obtained four exits of zero with no diagnostics, including 72 named reports for the new files. No external solution table, native decision shortcut, assumed scientific axiom or unfinished proof is used. Small numerical clock facts reduce in the kernel. No list of experimental scores was evaluated to prove a bound. The inherited file has 111 original reports in its [published inventory](../register-incompatibility-914/VERIFY.md). Its two additional historical review queries remain separate.

P indicates `propext`, C indicates `Classical.choice`, Q indicates `Quot.sound`. A dash means no axioms. Each name in the last column is relative to the indicated namespace.

| Module | Namespace | Dependencies | Declarations |
|---|---|---|---|
| Flight | `Flight` | P | `motion` |
| Flight | `Flight` | Q | `look_eq` |
| Flight | `Flight.Layer` | – | `inj`, `aux_inj`, `pair_inj` |
| Flight | `Flight.Rig` | PCQ | `acquisition`, `view_factor`, `no_return`, `exact_receive`, `exact_keep` |
| Flight | `Flight.Rig` | PQ | `prior`, `long` |
| Flight | `Flight.Rig` | – | `contacts`, `load_fibre`, `archive_factor`, `untreated` |
| Access | `Flight.Rig` | – | `trial_map`, `live_load`, `live_read` |
| Access | `Flight.Rig` | PCQ | `same_attempts`, `scores`, `stronger`, `spread`, `trace_covers`, `constant_covers`, `long_covers`, `band_charge`, `access_loss`, `exact_cost` |
| Borrow | `Flight.Loan` | PCQ | `block_bound`, `keyed_bound`, `deadline_bound`, `use_bound`, `separate_modes`, `attainable`, `late_ceiling`, `early_ceiling`, `common_ceiling`, `sharp`, `full`, `by_read`, `archive_only`, `class_for_cell`, `cell_for_class`, `column_inj`, `unassisted`, `early_price`, `late_price` |
| Borrow | `Flight.Loan` | PQ | `always_held`, `same_guess`, `word`, `both_loans`, `opened`, `timed`, `complete`, `distinct_attempts`, `all_pairs`, `pool_covers` |
| Borrow | `Flight.Loan` | – | `initial_inj`, `phase1_lacks`, `phase2_lacks` |
| Borrow | `Flight.Loan` | Q | `twice`, `by_action` |
| Borrow | `Flight.Loan` | P | `by_start` |
| Borrow | `Flight.Loan.Slice` | PQ | `nd_grid` |
| Borrow | `Flight.Loan.Slice` | P | `sum_grid` |
| Borrow | `Flight.Loan.Slice` | PCQ | `balance`, `parts`, `slow_at`, `port`, `passes`, `divides` |

## Correspondence to the operational claims

* [Flight](Flight.lean) uses a bank of physical payloads indexed by guide. `Layer` constrains the full permutation to leave undocked cells alone and prevents them from influencing active outputs. `Rig` fixes the entire contact sequence. The initial support type injects into the bank. The time index on the archive rule is a visible clock. R is queried at one specified tick per rule. `acquisition`, `prior` and `contacts` check the inscriptions, lack of early new-label information at the receiver and occupied core updates. H and the bank do not take the late label as an argument. Source isolation, exposure before tick zero, unit travel, pulse firing and absence of untracked ports are modeling inputs. `exact_keep` and `exact_receive` quantify over common readouts.
* [Access](Access.lean) proves the charge at the real final archive view. `trace_covers` uses the joint recent tuple before the last auxiliary gate. `access_loss` is the pair of integer bounds on a list of distinct old-start rows and a complete distinct list of new labels. `exact_cost` requires no sparse-increment estimate. To read these as population bounds choose the whole row list, a complete mixing bank cover, a transcript cover and the period list. Here loading is closed. The explicit preimage multiplier for an open system, clamping on other causal graphs and the probability-law extension are analytical.
* [Borrow](Borrow.lean) first uses an arbitrary archive and key fixed at each mixing payload, including sacrificed rows. `block_bound` injects those still eligible into a comparison using `Register.Nine.original_bound`. `separate_modes` replaces only free gate policies. `usesShear` states the pointwise forward-law requirement. It holds definitionally for the prescribed law and carrier, whatever the other gates. `early_ceiling`, `late_ceiling`, `common_ceiling` and `sharp` apply to all old-start pairs and all new inputs. `together` includes both tests, the actual write and complete cell equality. `attainable` reuses `Register.Nine.original_witness`.
* `both_loans` exposes the two timing traces, intermediate contents, retention, return and exact port operands. `timed` scores read and write separately. `early_price` and `late_price` prove the tighter 81 ceiling from perfect H and the other perfect service, without restoration. Attainment follows by counting the single successful start in `timed`. Partition counts, the prepared six-step comparison and counterfactual controls are analytical.
* `Flight.Loan.Slice.divides` uses the actual bank as the full support type and the carrier alphabet as the full set of old labels. A full bijective change of labels is immaterial. Supply complete duplicate-free finite presentations of that alphabet, the recent and absent products, and all old-start pairs. The bank argument selects any fixed slow values. No assumption on the number of working calibrations enters. The slice proof derives saturation, the key partition and integer divisibility. The matching general digit allocation and its gate synthesis are analytical. A complete kernel proof of the general converse would still need the coset and mixed-radix permutations with their timing and common decoder. No general iff is claimed as a Lean theorem.

Kernel replay checks the mathematical statements for those definitions. It cannot establish the physical origin of the contact schedule, fresh sources, programmable gates, exact clock, repeatability or empirical probability law. F1-A3 is a comparison, with no import or dependency on its finite reductions.
