# Lean record: no return, observer selection, common limiting speed

Four files for Lean 4.33.0, core only. They are not part of the `OIBridge` library, are not counted
in its inventory and are not compiled by the release gate. The workflow
`.github/workflows/lean-bounds-record.yml` compiles them on pull requests that change this record.

| File | Manuscript | What is proved |
|---|---|---|
| `lean/NoReturn.lean` | SM §4.1.2 | the whole theorem on no return into a convex region, on the infinite lattice; the same for the next content after changes made inside the region by a fixed function of its record |
| `lean/L2_Main46.lean` | Main §4.6 | the estimate and the bound on the correlation time under (EM), for finite carriers; a system in which a mixing time read off the spectral gap does not bound the correlation time |
| `lean/L3A_HypercubicTensors.lean` | SM §3.1 | the form of coefficient arrays of rank at most four invariant under hypercubic rotations; leading-order shells of a scalar and a gauge field |
| `lean/L3B_SpinorSpeed.lean` | SM §3.1 | the covariant kinetic and mass terms of a four-component spinor and its leading-order shell |

## Status

- *No return*: kernel-verified. The theorem covers no other rule, initial law or region, no reader
  of a part of the content, and no intervention that acts outside the region or depends on data
  other than its record.
- *Observer selection*: kernel-verified for finite carriers. For infinite carriers the Lean proof
  assumes the standard properties of averages collected in the structure `Sys`. That a physical
  region satisfies (EM) is a hypothesis.
- *Common limiting speed*: partially formalized, the symmetry step only. H-weight, the enumeration
  of operators, every perturbative order and the size of the remainders are not formalized. The
  conclusion at every order is conditional on the renormalization and effective-expansion
  properties in part (d) of H-weight; the published results named in SM §3.1 do not include scalars.
  SM §4.4 states what is verified.

A kernel check establishes the formal statements. It does not establish that the definitions
describe the intended physics.

## Reproduction

`lean -j1 lean/<file>` for each file, with Lean 4.33.0 and no library. `expected.json` lists the
SHA-256 of each file, the exit status and the axioms of each printed theorem. `check_axioms.py`
compiles the files and compares them with it. No file contains
`sorry`, and every theorem uses at most `propext`, `Classical.choice` and `Quot.sound`. Each file
was written by one AI author and replayed unchanged by a second AI reviewer of the same model
family, who compared the statements with the manuscript. This is not outside confirmation.

The comments in the two `L3` files cite the theorem as SM §4; it stands in SM §3.1. The name
`printed_theorem_fails` and the comments of `L2_Main46.lean` refer to an earlier statement of the
theorem of Main §4.6, whose mixing time was read off the spectral gap.
