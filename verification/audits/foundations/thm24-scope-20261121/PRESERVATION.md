# Preservation of the THM24-SCOPE and THM24-DEF records

**Accountable issue.** [#1485][issue]. **Guiding pull requests.** [#1486][pr1486] (THM24-SCOPE) and
[#1495][pr1495] (THM24-DEF, stacked on #1486).

**Landing basis.** AGENTS.md §A.46 item 8. Preserve the two research records with their review
record. THM24-SCOPE asks whether the restriction of Substratum Theorem 24(iii) to bijective factor
dynamics is necessary, whether text on `main` overstates Theorem 24, and two deferred nits (N3,
N4). THM24-DEF tests a candidate definition of $\mathcal G_{\rm sub}$ (`DEFINITION-PROPOSAL.md`)
against the corpus. The owner directed preparation of this reconciliation, reusing the existing
inventory and independent reviews and preferring a consolidated preservation package
([#914 c.7434025368][auth], 2026-12-05).

**Goal link (§A.47).** As stated in #1485's planning-status block: "A1-EXIT (#1477): decides whether
membership in Theorem 24(iii) must be restricted to bijective dynamics and whether text on `main`
overstates Theorem 24; findings feed #1477's final scientific review or a later amendment".

## Result and evidence layer

Line numbers in both records are those of `main` at `df6da1c6`. #1477 has since landed; the
manuscript text the records quote has moved, and its current form is the object of the separate
correction pull request.

THM24-SCOPE (`NOTE.md`, `thm24_checks.py`, `thm24_checks.json`):
- **Q1.** The restriction of (iii) to bijective dynamics is necessary for membership. The channel
  identity holds for every map $w$ (C2c, 6048 cases), but a non-bijective factor map gives a pair
  outside A2, so preserving the channels does not establish membership (N2). No equivalence class is
  enlarged by admitting the wider class.
- **Q2.** Findings F1–F6 (NOTE §8). F1–F3: hidden relabelling stated without the uniform hidden
  prior, which it needs ($\omega_H=\operatorname{diag}(2/3,1/3)$ changes channels and populations,
  K3). F4: $\mathcal G_{\rm sub}$ defined by "all observables" where Theorem 24 is proved for the
  specified fixed-interface data. F5: notation. F6: editorial, left to a separate sweep.
- **Q3.** N3: the identity holds iff $\operatorname{Tr}\sigma_A=1$ (exact algebra, K1); the text
  states the normalization, so the residue is cosmetic. Membership through "permutation unitary" is
  fixed only up to a unitary on the factor (C3). N4: where a uniform prior is named, finiteness is
  carried and the addition is cosmetic; where no prior is named (F1–F3), the missing hypothesis is
  the prior itself.
- Assumption-watch markers AW1 (basis-relative membership) and AW2 (the prior as a hidden
  hypothesis of relabelling).

THM24-DEF (`DEFINITION-CONSISTENCY.md`; the proposal it tests is `DEFINITION-PROPOSAL.md`):
- **R1, R2.** Lean, cited: pair C (`ST3_pairC`, `pairC_family`) is equivalent under the native
  single-time interface; no single $P_\sigma\otimes W$ relates the enlarged pair (`ST4_pairC`).
- **R3 (Proposition A).** No finite chain of hidden unitary conjugation, visible relabelling,
  finite decoupled enlargement and its inverse joins pair C. Under the native single-time interface,
  families (i) and finite (iii) do not form a complete classification. Family (ii), infinite and
  classical factors, and other moves are not covered.
- **R4, R5.** Single-time and passive multi-time data do not yield the separating word $w_0$; three-time
  coherent interventions, outside the native interface, separate pair C.
- **R6, R7.** Agreement with `PassiveQuotient`; site verdicts T/H/F for every corpus use of
  $\mathcal G_{\rm sub}$.

Evidence layers: exhaustive finite computation for C1–C3, C3b and K1–K4 (replay: `python3 -I -B
thm24_checks.py --out <path>` reproduces `thm24_checks.json` byte for byte, about 10 s); Lean
results cited at the strength their modules prove, not re-run; Proposition A, R4 and R5 are
paper-level with independent non-author model review only; R6 and R7 are prose readings reviewed
with nits. No kernel statement of Proposition A exists. `DEFINITION-PROPOSAL.md` is a proposal, not a
corpus definition, and nothing here adopts it.

## Exact contents and review history

Directory `verification/audits/foundations/thm24-scope-20261121/` at `067d551d` (#1495's reviewed
head), which contains #1486's reviewed head `8b478284`. This package's merge commit, the parent of the
commit adding this note, has `067d551d` as its second parent, so both heads and their history are reachable from `main` once it
lands. `NOTE.md` is #1495's version: #1486's final `NOTE.md` with one line changed by #1495
(`3af80881`, the Lean paragraph of NOTE §7), a change inside the scope of review c.7064909915.

| File | Last changed | Git blob | SHA-256 |
| --- | --- | --- | --- |
| NOTE.md | `3af80881` | `323fc622` | `3ce5e4ca1ff40b6f29849f25f414b274fc74ccaf332156bcd2eb1dd39490ac4f` |
| DEFINITION-PROPOSAL.md | `5b98f76a` | `305b6a72` | `29267354857c0525f8871d0f6054b86c12606ab242d8aa0613c912a32d019bb4` |
| DEFINITION-CONSISTENCY.md | `067d551d` | `0898be5a` | `7cc5019956f7d5bf54689723779f76c10fccc11c59f2df95ec13c74c71320ef6` |
| thm24_checks.py | `26b811be` | `62d37856` | `a6a751ac2bc4e6b28c404492848a3a48d84e01fa601d5c2f94841c97640fe11b` |
| thm24_checks.json | `26b811be` | `af89fd6e` | `21e09f1ec32178899ebe02178e864e9359bdf71c2790792a3bcb9b2e5d84472b` |

The script and output digests are those NOTE §14 records.

Independent non-author model reviews:
- #1486 at `0dd84647`: REVISE (six items), [c.7064081266][r1].
- #1486 `79017141` → `26b811be`: CONFIRMED WITH NITS, [c.7064186457][r2]; nits applied at `19019459`.
- #1486 `DEFINITION-PROPOSAL.md` and NOTE §§14–16 at `736eadb8`: CONFIRMED WITH NITS, [c.7064406561][r3]; nits applied at `5b98f76a`.
- #1486 at `c6421e2a`: CONFIRMED WITH NITS, [c.7064567185][r4]; the nit is applied at `8b478284`.
- #1495 at `3af80881`: REVISE, Proposition A holding, [c.7064909915][r5].
- #1495 `3af80881` → `7cbfab17`: CONFIRMED WITH NITS, [c.7065005300][r6].
- #1495 `7cbfab17` → `067d551d`: CONFIRMED, [c.7065023178][r7].

## Verification status and remediation

| Claim or obligation | Current evidence | Accountable issue | Evidence that would close the gap |
| --- | --- | --- | --- |
| C1–C3, C3b, K1–K4 | Exhaustive finite computation, replay-identical from this directory. | [#1485][issue] | None for the scoped claims. |
| Proposition A (R3), R4, R5 | Paper-level, independent model review only. | [#1485][issue] | A retained independent non-model proof check, or a kernel statement (DEFINITION-CONSISTENCY §6 target 6). |
| Proposition A for family (ii), infinite and classical factors | Open. | [#1485][issue] | Separately authorized work. |
| R6, R7 site verdicts | Prose reading, reviewed with nits. | [#1485][issue] | Independent review of each verdict before any correction relies on it. |
| R7 F-class sites (Methodology, Structure:347 and :375, ch09:258) | Recorded; no correction drafted. Line numbers at `df6da1c6`. | [#1485][issue] | An owner routing decision and a separately reviewed correction. |
| F1, F3, F4 and the P3b, P4b mirrors | Drafted in the separate correction pull request against current `main`. | [#1485][issue] | Its review and merge; not part of this record. |
| F2 (P2) | Corrected on `main` by #1494 (`98e55009`). | [#1485][issue] | None. |
| N3 wording (P5), F5 (P6), F6 | Recorded proposals; not drafted. | [#1485][issue] | An owner routing decision. |
| `DEFINITION-PROPOSAL.md` | Proposal, not adopted. | [#1485][issue] | An owner decision on any definition (§A.50 item 6 where it changes a premise). |
| NOTE §§15–16 routing and landing order | Stated before #1477 landed; superseded as routing. | [#1485][issue] | None; records are not edited (§A.42 item 6). |

## Dependency trace (§A.42 item 8)

| Reference | Claim it accompanies | Landing classification |
| --- | --- | --- |
| Commits `e0b1ccf9`, `0dd84647`, `1facf6b4`, `79017141`, `26b811be`, `19019459`, `736eadb8`, `c6421e2a`, `8b478284`, `3af80881`, `99f50967`, `7cbfab17`, `067d551d` | Preregistration order (NOTE §6, §14), review pins | Support carried by this merge: all are ancestors of `067d551d`. |
| `main` at `df6da1c6`; `edits.json` and `preserve_check.py` at `55544cc3` | Quoted text, ledger statuses | Support on `main`. |
| Lean modules `SemigroupTransfer`, `WordTraceSufficiency`, `OperationalSourcing`, `PassiveQuotient`, `QuantumRepresentation`, `DiagonalTheory`, `DilationChoice` | R1, R2, R6, Lean paragraphs | Support on `main`; every cited identifier resolves there. |
| Records `a1exit-r6-20261120/RESULT.md`, `a1exit-regression-20261121/snapshot.json`, `sc42-integration-result.json`, `SC45-generator-soundness/README.md`, `interface-audit.md`, `lemma-24-1-semigroup-transfer/preregistration.md` | K4 countermodel analogue, sweeps, SC-42 hold, ST4 framing | Support on `main`. |
| Draft heads `74627b77` (#1492, branch `research/thm24-fix-prior-20261121`), `902c1c83` (#1493, branch `research/thm24-fix-interface-20261121`) | NOTE §16: checks passed at each draft head | Support off `main` for that descriptive sentence only. No result, control or verdict of either record uses it, and the refreshed correction supersedes both heads. Lands by owner decision (§A.42 item 8). |
| `98e55009` (#1494, branch `research/thm24-fix-prior-p2-20261121`) | NOTE §16 | On `main`. |
| #1492's and #1493's trees | NOTE §15: splice counts (62–63 on #1492's tree, 25 on #1493's) | Provenance: no result uses them. |
| #1493 | DEFINITION-CONSISTENCY:138 and :140: mentions of #1493's corrections | Provenance: no result uses them. |
| Review and owner comments on #1169, #1486, #1495 | Verdicts, authority | Provenance; every result is checkable from `main` without them. |

## Owner decisions

Authorization of the research, owner `amaybaum`, [#1169 c.7063843557][a1] (2026-11-21T14:07:51Z),
item 1; quoted in part:

> **Theorem 24(iii) scope.** A proof-level scope analysis of the five class-D (unclear) finiteness cases, plus the two deferred #1477 nits (N3, normalization in D364; N4, finite $\mathcal C_H$ in the book summaries of Theorem 24(i)).

Interface decision, owner `amaybaum`, [#1169 c.7064942473][a2] (2026-11-21T15:31:24Z); quoted in part:

> The corpus's existing single-time observation interface is retained and is not redefined to avoid the counterexample.

Landing this record adopts no premise and no definition. The merge needs a separate recorded owner
decision (§A.46 item 8).

[issue]: https://github.com/amaybaum/incompleteness/issues/1485
[pr1486]: https://github.com/amaybaum/incompleteness/pull/1486
[pr1495]: https://github.com/amaybaum/incompleteness/pull/1495
[auth]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7434025368
[a1]: https://github.com/amaybaum/incompleteness/issues/1169#issuecomment-7063843557
[a2]: https://github.com/amaybaum/incompleteness/issues/1169#issuecomment-7064942473
[r1]: https://github.com/amaybaum/incompleteness/pull/1486#issuecomment-7064081266
[r2]: https://github.com/amaybaum/incompleteness/pull/1486#issuecomment-7064186457
[r3]: https://github.com/amaybaum/incompleteness/pull/1486#issuecomment-7064406561
[r4]: https://github.com/amaybaum/incompleteness/pull/1486#issuecomment-7064567185
[r5]: https://github.com/amaybaum/incompleteness/pull/1495#issuecomment-7064909915
[r6]: https://github.com/amaybaum/incompleteness/pull/1495#issuecomment-7065005300
[r7]: https://github.com/amaybaum/incompleteness/pull/1495#issuecomment-7065023178
