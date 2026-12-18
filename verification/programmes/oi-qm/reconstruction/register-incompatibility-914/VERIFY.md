# Standalone verification of the two register duties

**Goal link (§A.47).** #914, F1-G. Check the conditions on contacts separately from their mathematical implications. The most specific check concerns the original occupied histories on a nine-symbol alphabet.

## Replay at the revision containing this file

Use the unmodified [Lean 4.33.0 release](https://github.com/leanprover/lean4/releases/tag/v4.33.0). The Linux x86-64 asset `lean-4.33.0-linux.tar.zst` has SHA-256 `4b3fb03c29a1e0a253fb1d11f9bae3725f19a0dc6fc09b3ea16d2c9df3349e2c`. In a clean directory with just the accompanying module, use its binary directly, no inherited Lean path, no build products and no project build. The only import is Std.

```sh
lean -DwarningAsError=true -j1 -M3000 RegisterIncompatibility.lean
```

Require exit 0 with no warnings or errors and the complete 111 individual reports listed below. The file's SHA-256 is `26476cc14809cdf819ba63c2c019b6e3736509b6b03d770f2a0d7e79af81f947`. The source contains all definitions, proofs and print commands. There is no enumeration input, generated table, native decision oracle, external mathematical assumption file, admitted proof or new axiom. The ordinary workflow cannot replace this replay.

**Author check.** Exit 0. The 111 reports matched the declarations in the source. Each name below is relative to the indicated namespace. P means `propext`, C means `Classical.choice` and Q means `Quot.sound`. A dash denotes no axioms. The letters list all dependencies reported for each theorem. Totals are 21 without axioms, 10 P, 1 Q, 8 PQ and 71 PCQ.

| Namespace | Theorem | Axioms |
|---|---|---|
| `Register` | `fits_of_read` | – |
| `Register` | `read_of_fits` | PCQ |
| `Register` | `read_of_one` | PCQ |
| `Register` | `room_necessary` | PCQ |
| `Register` | `room_sufficient` | PCQ |
| `Register` | `equal_saturated` | – |
| `Register.Law` | `left` | – |
| `Register.Law` | `undo` | – |
| `Register.Law` | `redo` | – |
| `Register.Law` | `shift` | – |
| `Register.Law` | `cancel` | – |
| `Register.Law` | `neutral` | – |
| `Register.Law` | `combine` | – |
| `Register.Law` | `reverse` | – |
| `Register.Law` | `diff` | – |
| `Register.Law` | `period_of_match` | – |
| `Register.Law` | `match_of_period` | – |
| `Register.Law` | `centres` | PCQ |
| `Register.Contact` | `moves` | PCQ |
| `Register.Contact` | `restore` | PCQ |
| `Register.Contact` | `addressed` | PCQ |
| `Register.Contact` | `inscription` | PCQ |
| `Register.Contact` | `commitment` | PCQ |
| `Register.Contact` | `prior` | PCQ |
| `Register.Contact` | `exchange` | PCQ |
| `Register.Contact` | `terminal` | PCQ |
| `Register.Contact` | `retain_needs` | PCQ |
| `Register.Contact` | `retain_from` | PCQ |
| `Register.Contact` | `receive_needs` | PCQ |
| `Register.Contact` | `receive_from` | PCQ |
| `Register.Contact` | `possible_H` | PCQ |
| `Register.Contact` | `possible_U` | PCQ |
| `Register.Contact` | `onto` | – |
| `Register.Contact` | `same_class` | PCQ |
| `Register.Contact` | `pack_needs` | PCQ |
| `Register.Contact` | `aligned` | PCQ |
| `Register.Contact` | `pack_from` | PCQ |
| `Register.Contact` | `first_reads` | PCQ |
| `Register.Contact` | `conflict` | PCQ |
| `Register.Contact` | `lag_bypass` | PCQ |
| `Register.Count` | `const` | P |
| `Register.Count` | `plus` | PQ |
| `Register.Count` | `scale` | P |
| `Register.Count` | `scaleR` | P |
| `Register.Count` | `reorder` | PQ |
| `Register.Count` | `mono` | P |
| `Register.Count` | `ceiling` | P |
| `Register.Count` | `yes` | PCQ |
| `Register.Count` | `no` | PCQ |
| `Register.Count` | `bit_le` | PCQ |
| `Register.Count` | `atMost` | PCQ |
| `Register.Count` | `best` | PCQ |
| `Register.Count` | `join` | PCQ |
| `Register.Count` | `cauchy` | PCQ |
| `Register.Count` | `pairs` | PQ |
| `Register.Trial` | `agree` | – |
| `Register.Trial` | `joint_zero` | PCQ |
| `Register.Trial` | `two_rows` | PCQ |
| `Register.Trial` | `marginal` | PCQ |
| `Register.Trial` | `overlap` | PCQ |
| `Register.Trial` | `block` | PCQ |
| `Register.Trial` | `divide` | P |
| `Register.Trial` | `blocks` | PCQ |
| `Register.Trial` | `joint` | PCQ |
| `Register.Count` | `charged` | PCQ |
| `Register.Count` | `size_filter` | PCQ |
| `Register.Count` | `transfer` | PCQ |
| `Register.Count` | `reindex` | PCQ |
| `Register.Count` | `grid_size` | P |
| `Register.Count` | `mem_grid` | PQ |
| `Register.Law` | `diff_of_shape` | – |
| `Register.Law` | `shape_of_diff` | Q |
| `Register.Law` | `roundtrip` | – |
| `Register.Law` | `forward` | – |
| `Register.Law` | `spread` | PCQ |
| `Register.Contact` | `same_attempts` | PCQ |
| `Register.Contact` | `real_receipt` | PCQ |
| `Register.Contact` | `live_read` | PCQ |
| `Register.Contact` | `archive_bound` | PCQ |
| `Register.Contact` | `separated_of_contact` | PCQ |
| `Register.Contact` | `performance` | PCQ |
| `Register.Trial` | `refined` | PCQ |
| `Register.Trial` | `nine` | PCQ |
| `Register.Shear` | `up_down` | P |
| `Register.Shear` | `down_up` | P |
| `Register.Shear` | `square` | – |
| `Register.Shear` | `vertical` | – |
| `Register.Shear` | `increment` | – |
| `Register.Shear` | `only_vertical` | PCQ |
| `Register.Shear` | `sparse` | PCQ |
| `Register.Shear` | `other_rows` | PCQ |
| `Register.Shear` | `sharp_upper` | PCQ |
| `Register.Shear` | `control_keeps` | PCQ |
| `Register.Shear` | `control_hits` | PCQ |
| `Register.Shear` | `sharp_lower` | PCQ |
| `Register.Nine` | `nonzero` | PQ |
| `Register.Nine` | `shifts` | PQ |
| `Register.Nine` | `covers` | PQ |
| `Register.Nine` | `distinct` | PQ |
| `Register.Nine` | `size` | P |
| `Register.Nine` | `at_most` | PCQ |
| `Register.Nine` | `attained` | PCQ |
| `Register.Contact` | `same_scores` | PCQ |
| `Register.Nine` | `separate` | PCQ |
| `Register.Nine` | `original_bound` | PCQ |
| `Register.Nine` | `original_witness` | PCQ |
| `Register.Change` | `rare` | PCQ |
| `Register.Change` | `same_inputs` | PCQ |
| `Register.Change` | `away_read` | PCQ |
| `Register.Change` | `affine` | PCQ |
| `Register.Change` | `rarely_wrong` | PCQ |

## What each check means

* For general views check both the direction from exact reads to consistent answers and extension on support. Inspect `Room` and `Loader` separately. Varying a successful response within one residual can be reduced to a representative for necessity. Achieving the converse needs common physical loading.
* Check the state of every cell in `Contact.run`. In particular inspect the source additions, exposed prefixes in `prior`, the transfer value in `exchange`, and the displaced value in `terminal`. Inspect `pack_needs` and `pack_from` on the opposite directions. Packing is encoded by injection into the product, with no tag port granted to H.
* `Trial.joint`, `joint_zero` and `marginal` refer to inverse-indexed attempts. `Law.spread` uses the carrier's actual difference multiplicity. `Contact.archive_bound` charges a distinct position even if a different new label witnesses each old label's retention. `Contact.performance` combines both integer bounds. Use `same_attempts` and `real_receipt` to relate the new-label count and the physical readouts to this table. In particular `same_scores` transfers joint successes back to the original input law.
* `Shear.square` is symbolic and uses algebraic hypotheses on multiplication. `Nine.shifts` verifies the ternary specialization directly by arithmetic on residues. `Nine.separate` concerns exact duties. `Nine.original_bound` covers all paid programs and local readouts. `Nine.original_witness` attains 54 and retains throughout. Inspect `letters`, `covers`, `distinct` and `size` for the input lists.
* `Change.affine`, `Change.away_read`, `Change.rarely_wrong` and `Contact.lag_bypass` check the changed control or law. The two-point case requires an untouched pair for each shift and no two-torsion.

The physical allocation of wires, phase and blanks, access to lagged states, source independence and relation to an observable ongoing history are modeling obligations. Finite counts expressed as proportions, weighted and noisy extensions, interpretation and controls outside these declarations require an analytical check. Nothing here certifies the physical supply of an apparatus, a quantum instrument or a claim in a manuscript.
