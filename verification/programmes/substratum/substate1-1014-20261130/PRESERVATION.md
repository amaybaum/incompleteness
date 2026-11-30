# Preservation of the SUBSTATE-1 result

**Accountable issue.** [#1014][issue]. **Guiding pull request.** [#1684][pr].

**Landing basis.** AGENTS.md §A.46 item 8. Preserve the scoped result with its plan, checkpoints, amendment, probes and history. This unit decides, for a continuum per-site carrier, whether the finite observational capacity and the finite boundary entropy that Main and GR consume can hold under a named hypothesis that is neither A1 nor E3, with microscopic cardinality unbounded. [Result][result] · [Plan][plan]

**Goal link (§A.47).** #1014, under #1007 and #914: keep a reproducible statement of which candidate hypotheses survive, what bounds boundary capacity, and on which conditions any G-BD use of a finite boundary capacity rests.

## Result and evidence layer

The labels, quoted from RESULT §1 (final labels from CK-4 §5):

- "H-DEC: PARTIAL, through an upward item whose proof uses only (D5)'s normalized product prior, neither H-DEC's product dynamics nor invariance. No result of this unit needs H-DEC, and nothing is put forward for adoption (§A.29)."
- "H-HAAR-SHELL: REJECTED." "H-ACC: REJECTED (criterion near-automatic for all-time consumers)." "H-DEC + H-HAAR-SHELL: REJECTED." "COEXIST: unreachable within the bounded plan."

The results with their scope are RESULT §2: NG-R (every L ≥ 3, the class 𝓔, two-cell readouts), NG-p (p = 2, L = 3, 4, 5, the listed readouts and splits), Q-HC "no with countermodel" within 𝓔 on the decoupled branch, COR-132, HS-1 to HS-4, K3 (trivial; not an area law) and leakage. For G-BD, RESULT §3: "SUBSTATE-1 supplies no unconditional boundary-capacity result." Finite boundary entropy is conditional, not established. AW-E (CK-4 §6) holds only in the scope stated there; outside it, it is not tested. COEXIST's unreachability is a limit of the bounded plan, not a general physical impossibility. CK-4 §6: "Verdict: productive (a gem)."

Deviations kept on record: amendment A1 (one CK-2 detector-control reading; CK-1's witness schemas corrected from one-sided to two-sided sequences, CK-1 unchanged), approved "provided neither changes the substantive scientific criteria"; the result review confirmed that this held. H-ACC's criterion fires near-automatically on all-time consumers (CK-4 §3, BORDERLINE); the verdict is not changed retrospectively.

Evidence layers: model-written; paper proofs (NG-R, Lemma AV, COR-132), checked by hand in the result review; exact computation with the Python standard library; replays of the `continuous-substates/` probes on `main`; independent non-author model review. No Lean. Landing adopts no premise: A1 is not restored, and E3 and E3-ADM stay closed under decision N.

**Recipe (§A.42 item 1).** In a fresh directory holding the two probes at their accepted commits, standard library only (Python 3.13):

| Command | Exit | Output SHA-256 |
| --- | --- | --- |
| `python3 -I ck2_probe.py > out.json` | 0 | `684ddcd722e5885adecc203da6274865860b88c03fc28fd0b5d1bc8bae1c0956` |
| `python3 -I ck3_probe.py > out.json` | 0 | `d6bd4ab742b729566f5c54d3cd75a4507857e16694fb01e695989d8e5f227d50` |

The coordinator reproduced both outputs (CK-2 §2; CK-4 §0), and both were reproduced again, exit 0 with these digests, in landing preparation.

## Exact contents and review history

| File | Accepted commit | SHA-256 |
| --- | --- | --- |
| EVIDENCE.md | `3c1cc1befb1e8845b88e48a8a787251f646724c5` | `8e9d2db796154526e880537cc5b5a57ac628c9290e4a0c333dce51ee31f3e4f3` |
| [PLAN.md][plan] | `3c1cc1befb1e8845b88e48a8a787251f646724c5` | `4d52f906e723de5902382e00f982757b91ef59131a7911d0395a1e2baa8f0d24` |
| CK-1.md | `f293f3252decdc7ce34562149a6272c35a62d270` | `42bc8cbc42cae4f2af8df1ec6ff73341bbb71d4e1c40f40af827fef2063dd01a` |
| CK-2.md | `3c31f9a0fe1cbaa7dda35e28776ed7f0dcb51c0a` | `75eef64de1bb7ccd10230ab033d51f65e3bb07b6df22f4a3f3ae5cb61c3d86a6` |
| ck2_probe.py | `3c31f9a0fe1cbaa7dda35e28776ed7f0dcb51c0a` | `875fc4768884d383688cf20b2730b6f3561557f58c230f4f1ad230d1035e9105` |
| [amendments/A1-CK1-CORRECTIONS.md][a1] | `78f5a5f7ab811184a18e1b880d308042cc49ecf2` | `72e15ed31cfabc6b1c342d02b470f86f3af8cfad69554ef5d67a7e7ddcf3f04d` |
| ck3_probe.py | `c48071e074837b3b8fd0932558699b7329fd30d4` | `da7cf1b02f6a97cf9b3d95d1207871c810b1c917a28046336124891a0a4e57a7` |
| CK-3.md | `e2fbc164faf241989d47dad3eb6b42a0e2486755` | `e4ae81816c84a6479983cf9d104b6dd4de3ff53e2c2b87d7033eb0c8c3862886` |
| [CK-4.md][ck4] | `e2fbc164faf241989d47dad3eb6b42a0e2486755` | `0e5e1bbb9c2382c587627cbe72fbace94bdc50690620bed6dbfe625f8863eb6e` |
| [RESULT.md][result] | `e2fbc164faf241989d47dad3eb6b42a0e2486755` | `9209121e01e7c8064249de1cbe48cff5e07677f78b142976194907d88e21def0` |

- Plan: rev1 at `35d6e4ad` (independent review REVISE), rev2 at `be2ef8e2` (ACCEPT-WITH-NITS), rev2.1 at `3c1cc1be` applying the eight nits.
- CK-1 at `f293f325`; CK-2 with `ck2_probe.py` at `3c31f9a0`; amendment A1 at `9aaf632d`, confirmed with nits, applied at `78f5a5f7`; CK-3 with `ck3_probe.py` at `c48071e0`; CK-4 and RESULT at `074cb7db`.
- The independent result review of `074cb7db` returned ACCEPT-WITH-NITS, with the mathematics checked by hand; nits N1–N8 are wording only and are applied at `e2fbc164`, which changes no label, score or verdict.
- Digest discrepancy, documented and non-blocking (owner, #1014 c.7287618500): the writer reported a CK-4.md SHA-256 that differs from the committed file's. The committed CK-4.md is the text the writer returned, and N2, N4 and N5 were checked at their stated locations. The SHA-256 above is that of the committed file.

The review verdicts are recorded in the unit's files (PLAN §0; CK-3, CK-4 and RESULT §0) and in the owner's acceptance. A normal merge commit makes every checkpoint and their order of commits reachable from `main`.

## Verification status and remediation

RESULT §4 is the §A.46 item 4 table for NG-R, NG-p with Lemma AV, COR-132, HS-1 and the open classes, and is not repeated here. In addition:

| Claim or obligation | Current evidence | Accountable issue | Evidence that would close the gap |
| --- | --- | --- | --- |
| Every result above, for established-claim use | Model-written; paper proofs with independent model review; exact computation reproduced. Independent mathematical verification beyond model review is outstanding for established-claim use. | [#1014][issue] | A retained independent non-model proof check, or a reviewed kernel formalization of the exact statements. |
| Finite boundary entropy; conditions (a) and (b) of RESULT §3 for G-BD | Conditional; not established. | [#1014][issue] | Separately authorized work on a finite-partition readout and an energy class outside 𝓔. |
| CK-4's residue: readouts and partitions beyond those tested, interacting maps, NG-p for other p and L | Open. | [#1014][issue] | A separately authorized unit. |
| AW-E for the exact mod-q rule | Recorded only. | [#873][i873] | ENERGY-INV, planning only (#873 c.7287260174). |
| A non-vacuous rejection criterion for a future accessibility unit | Owner answer recorded; no successor started. | [#1014][issue] | A separately authorized unit. |

The open obligations keep their own gates, and investigating them needs separate authorization.

## Dependency trace (§A.42 item 8)

The drafting snapshot is `dac20314b45e5470e736f2ffa21fc9207cc31bb3`; the branch head merges `main` at `c862eb5ab9eee181c66e95562766f3c452482cfd`.

| Reference | Claim it accompanies | Landing classification |
| --- | --- | --- |
| P7B; `continuous-substates/` records and probes; the kernel modules; GR, SM, Main and Substratum lines (EVIDENCE §2) | Inputs, controls, the slope route on finite alphabets | Support on `main`; `continuous-substates/` paper proofs bear only as EVIDENCE §3 states. |
| CAP-PHYS `21d74d62`, FACT-PHYS `a919890e`, MIX-PHYS `13929ede`, G3 `31c181ff` | Context | Provenance; every fact used is read from `main` (EVIDENCE §3). |
| #1009 heads `85c20ea4`, `77482a8c`, `a02e197d` | Earlier SUBSTATE-1 work | Provenance. |
| Plan, checkpoints, amendment, probes and result at their own commits | Proofs, computations, labels, scope | Support carried by this normal merge. |
| [Issue #1014][issue]; owner records on #1014, #914 and #873 | Planning, authorization, A1, acceptance | Provenance of authority. |
| [Draft PR #1684][pr] | Review history | Provenance of model review. The files are retained in Git. |

No claim rests on support off `main` once this merge lands.

## Owner decisions

Owner `amaybaum`, in the coordinating session on 2026-11-30, recorded at #1014 at 18:17:04 UTC. Acceptance, quoted verbatim. [Acceptance][accept]

> Accept the independently reviewed result at `e2fbc164`, including all eight wording corrections.

> H-DEC — Partially supported; H-HAAR-SHELL — Rejected within the investigated scope; H-ACC — Rejected under the preregistered criterion, with its weakness documented; Finite boundary entropy — Conditional, not established unconditionally.

> Preserve the precise scope of AW-E and the no-gap theorem. Accept the digest discrepancy as a documented, non-blocking issue, provided the committed content matches the reviewed report plus the eight authorized corrections. No new premise is adopted. Release lane 5.

Preparation authorization, owner `amaybaum`, coordinating session, 2026-11-30, recorded on the guiding pull request; quoted verbatim in part. [Preparation][prep]

> Approved. Start preparing the four accepted research PRs in the proposed dependency order.

> * Preserve checkpoint ancestry through merge commits. No squash or rebase.
> * Preserve scientific verdicts, qualifications, procedural deviations and verification classifications.

> Landing these records does not adopt their provisional physical hypotheses into OI.
> Preparation is authorized; merging is not yet authorized.

The merge decision is recorded on the guiding pull request when given (§A.46 item 8).

[issue]: https://github.com/amaybaum/incompleteness/issues/1014
[i873]: https://github.com/amaybaum/incompleteness/issues/873
[pr]: https://github.com/amaybaum/incompleteness/pull/1684
[accept]: https://github.com/amaybaum/incompleteness/issues/1014#issuecomment-7287618500
[prep]: https://github.com/amaybaum/incompleteness/pull/1684#issuecomment-7287941848
[plan]: https://github.com/amaybaum/incompleteness/blob/3c1cc1befb1e8845b88e48a8a787251f646724c5/verification/programmes/substratum/substate1-1014-20261130/PLAN.md#L1
[a1]: https://github.com/amaybaum/incompleteness/blob/78f5a5f7ab811184a18e1b880d308042cc49ecf2/verification/programmes/substratum/substate1-1014-20261130/amendments/A1-CK1-CORRECTIONS.md#L1
[ck4]: https://github.com/amaybaum/incompleteness/blob/e2fbc164faf241989d47dad3eb6b42a0e2486755/verification/programmes/substratum/substate1-1014-20261130/CK-4.md#L1
[result]: https://github.com/amaybaum/incompleteness/blob/e2fbc164faf241989d47dad3eb6b42a0e2486755/verification/programmes/substratum/substate1-1014-20261130/RESULT.md#L1
