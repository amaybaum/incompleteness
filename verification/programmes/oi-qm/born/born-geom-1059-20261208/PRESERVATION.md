# Preservation of BORN-GEOM

The owner accepted the independently reviewed result for preservation under #1059. This note adds the scope and evidence needed to use the result. The plan, plan review, result and exact evidence are the Git blobs from reviewed head `69c317758d63662898d5fb4f3568821d7d8f7f72`. The branch retains that head and its original source history. Integration requires a separate decision. [Owner decision](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7514336547) · [Independent result review](https://github.com/amaybaum/incompleteness/pull/1812#issuecomment-7513993691)

## Scope and rationale

All 14 confirmed BORN-NAT keys are covered by six distinct mathematical inputs. For each input, the complex state rays and native time step have a common two-dimensional amplitude representation. The state geometry forces the remaining complex representation space to have dimension two. A stored nonzero effect vanishes on two distinct rays whose amplitudes span that space, excluding a PSD extension. The real case is excluded at the geometry step. The conclusion applies to the specified simultaneous state, dynamics and effect representation for these inputs. Physical Born-law selection, quantum-compatible readout sourcing and the behavior of other sectors remain open. The source records retain their original R4 posit departures and historical LP and exponent readings. [Reviewed result](https://github.com/amaybaum/incompleteness/blob/69c317758d63662898d5fb4f3568821d7d8f7f72/verification/programmes/oi-qm/born/born-geom-1059-20261208/RESULT.md#L1)

## Evidence and remaining obligations

| Component | Evidence and custody | Remaining obligation |
| --- | --- | --- |
| Cohort and certificates | Exact archived input keys and rational certificates. The fixed six-input check reuses `comp/frag.py` and the BORN-NAT amendment data preserved on release 3.2.1. The independent reviewer checked the inputs and exact certificates. | Generalization beyond the approved cohort requires further evidence. |
| Dimension and complex lift | Independently reviewed paper proofs of the rank-one dimension reduction and determinant-form lift, with the rebit and complex orientation controls. | Kernel rendering of these new paper steps is available as a separate verification question. |
| Effect obstruction | The reviewed paper argument applies the preserved Lean PSD span lemma to exact zero and positive incidences. | A physical theory of which effects can be realized and which probability law is selected remains open under #1059 and #914. |

The mathematical support used for the result is on release 3.2.1 at `eea54753cd02da463b69a78965bfefadc9203c7d`. Plan acceptance and result review are retained with #1812 and in its source history. [BORN-NAT data](https://github.com/amaybaum/incompleteness/blob/eea54753cd02da463b69a78965bfefadc9203c7d/verification/programmes/oi-qm/born/born-nat-1059-20261207/RESULT-AMEND4.md#L93) · [Kernel PSD support](https://github.com/amaybaum/incompleteness/blob/eea54753cd02da463b69a78965bfefadc9203c7d/verification/programmes/oi-qm/born/born-nat-1059-20261207/lean/BornNat.lean#L392)
