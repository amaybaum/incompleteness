# Verification of the shared junction calculation

**Goal link (§A.47).** For #914 F1 and #1973 M1/M4, check whether delivery on alternate trials forces a useful measurement restriction and which port assumption supports it. The [scientific result](RESULT.md#L7) distinguishes the mathematical claims from interpretations of the apparatus.

## Reproduce the checks

Take [Transfer](Transfer.lean#L1), the three original modules [Flight](../physical-access-914/Flight.lean#L1), [Access](../physical-access-914/Access.lean#L1), [Borrow](../physical-access-914/Borrow.lean#L1), and their dependency [RegisterIncompatibility](../register-incompatibility-914/RegisterIncompatibility.lean#L1) at the same scientific revision. Use a clean directory containing only these five sources and the original standard library on the toolchain path. Use the [Lean 4.33.0 release](https://github.com/leanprover/lean4/releases/tag/v4.33.0), Linux x86-64 release asset SHA-256 `4b3fb03c29a1e0a253fb1d11f9bae3725f19a0dc6fc09b3ea16d2c9df3349e2c`. Start without precompiled project objects or extra packages. With the release binary on the path, run in order.

```sh
LEAN_PATH=. lean -DwarningAsError=true -j1 -M3000 -o RegisterIncompatibility.olean RegisterIncompatibility.lean
LEAN_PATH=. lean -DwarningAsError=true -j1 -M3000 -o Flight.olean Flight.lean
LEAN_PATH=. lean -DwarningAsError=true -j1 -M3000 -o Access.olean Access.lean
LEAN_PATH=. lean -DwarningAsError=true -j1 -M3000 -o Borrow.olean Borrow.lean
LEAN_PATH=. lean -DwarningAsError=true -j1 -M3000 -o Transfer.olean Transfer.lean
```

Each final source returned exit zero with the author toolchain. The table gives SHA-256 for source bytes and for each complete output with standard error joined to standard output. Binary object paths do not enter these hashes. Compare the axiom reports and source correspondence as well as exits. Independent replay and assessment must address the immutable scientific head. The author checks below make no claim of independent verification.

| Module | Source | Author output | Reports |
|---|---|---|---:|
| RegisterIncompatibility | `26476cc14809cdf819ba63c2c019b6e3736509b6b03d770f2a0d7e79af81f947` | `6b01bda5e660fbeb4339834adda707c04005c29f9e620873fd22ebf42aaa49cb` | 111 |
| Flight | `b8ab42a6722d10548be3ef810ef2144ec8b797825e747937514f547ac5ff5486` | `e380bb7e0fcc218fa321b299eefb34f6a6a6d83df255d0870a12b803cdc3dd67` | 16 |
| Access | `f16d29e8ccaf4cb019177054fbfb0cc2dc61ecfe50404359708625fc962738a7` | `7e7b6d46e6f4cf039d27e9e351c8469aa1f673b6d8ea6fff4f8c22391617457e` | 13 |
| Borrow | `e1b63e2f75f332be417b3b861e90b83e3502ccd8e13ee33e17b43691ad1011b8` | `e975369b4ae5a6351ce683b614d9498ddc53fcde91edafce40d9288131b11f7d` | 43 |
| Transfer | `a8c6f9b5fbb4619ffb5cd0e3c9bb94ebb756cfae2c95d5b5da759d02b8c01e3b` | `5ac6e7b834a0b0b66ca31fbb9cd3b1a85506926a77e52f4b861b182582e1a5a3` | 62 |

**Axiom reports.** See the [inherited inventory](../physical-access-914/VERIFY.md#L1). In Transfer, `Junction.Device2.follows`, `intact`, `unspent_lane`, `same_load`, `no_dock`, `rows` and `equality_on_support` in that namespace and `Junction.at_five`, `at_six`, `holds`, `restores`, `collision` and `no_gate` in Junction use `propext` and `Quot.sound`. All remaining new reports, including the principal declarations below, add `Classical.choice`. No new axiom, unfinished proof, external table, native decision shortcut or experimental verdict enters the proof. Classical choice for a comparison function confers no physical gate on the controller. Small fixed facts reduce in the kernel. Symbolic counts use the original lists and their coverage proofs.

## What to check at the scientific revision

All names below are in `Junction` or `Junction.Device2`.

| Declaration | Meaning and correspondence to check |
|---|---|
| [recipient, saturation, same_response, factor](Transfer.lean#L26) | A common decoder over all views and a finite factorization through the committed word on fully served rows. Verify the common decoder, full report support, equal alphabet sizes, code dependence on the committed word alone and absence of additional inputs. |
| [Device2 and stage](Transfer.lean#L90) | The base supplies the ordinary gates and the clocked visitor. Match the physical specialization to the ternary plane law, identity old code, full unknown visitor, offset, shear and early guide. The formal domain allows a base satisfying `phase` and `shear`. In particular `shear` constrains the regular word. The extended word is defined directly by the same two-coordinate shear on the actual shifts. |
| [late_gate, follows](Transfer.lean#L178) | Job and fresh-label information cannot enter early choices. Check every possible displaced layer, the separate mixing layer and the use of only H and the tick for early firing. `Frame.k` and `Frame.u` summarize the isolated path and are unavailable to the controller. The physical carrier first reaches R by turnover. |
| [shadow, transfer_exact](Transfer.lean#L270) | One comparison rig and one corrected archive reader across all good rows. Check the altered R at 6, all earlier views, the subsequent masks, receipt, load after motion and restored value. Only matched histories can import the original `common_ceiling`. |
| [capacity](Transfer.lean#L327), [pair_bound](Transfer.lean#L379), [same_shift](Transfer.lean#L480) | The cap uses `Rig.live_load` from Access on matched rows. Reindex by each bijective carrier response. The inherited shear separation bounds agreement on rows with different first shifts. The action uses one load function with an empty dock. |
| [grouped_errors](Transfer.lean#L655), [ceiling_by_rows](Transfer.lean#L734) | Good marks, triple grouping at equality, charged spent rows, and the integer upper envelope. `accounting` counts all nine fresh-label completions per missed cargo. The simpler `charge` inequality is implied. |
| [delivery_endpoint](Transfer.lean#L814), [selectGate](Transfer.lean#L867), [collision](Transfer.lean#L967), [construction](Transfer.lean#L1036) | The sharp reference uses `Loan.sharp`. The other family programs one fixed subset of old labels and one common conditional gate. Check the controls even where the two jobs share an input. |
| [optimum and other_endpoint](Transfer.lean#L1111) | For every nonnegative reduced miss budget, all admissible programs respect the stated maximum and one program attains it. `endpoints` also bounds the equal-weight mean. |
| [move_head](Transfer.lean#L1101) | A pointwise witness reads R at the same settled cut. This is the alternative socket. The fixed-H score remains unchanged as a definition. |

**Boundaries of the certificate.** The source and recipient paths, the isolation of the signal through the tick-5 operation, and the settled read after the tick-6 update are model inputs. The Lean code implements their resulting access rules. The physical timing trace, cost comparison, interpretation of actual use, alternate symbol or lag controls and limitations on reuse need the accompanying [analytical checks](RESULT.md#L103). The code proves functional success with the changed read head. Equal physical reach, energy, fabrication and permission to move that head do not follow from type equality. Independent review must check those distinctions. Report any discrepancy against #914 before relying on the affected claim.
