# Preservation of the G3-OFFDS result

**Accountable issue.** [#873][issue]. **Guiding pull request.** [#1545][pr].

**Landing basis.** AGENTS.md §A.46 item 8. Preserve the plan and the paper-only result of G3-OFFDS with their review record. The unit asks whether the off-de-Sitter energy functional, the horizon temperature and the exchange law are fixed by the corpus together with standard results, and whether they select one of G3-HOM's three completions R1–R3. GRAV-PHYS on `main` cites the record at `9b84dbe9` as provenance for its H-BI merge; landing it puts that content on `main`. The owner directed preparation of this package (owner instruction quoted under "Owner decisions").

**Goal link (§A.47).** As stated in PLAN: "This unit decides, on paper, whether the corpus together with standard results fixes those three inputs and thereby selects one of G3-HOM's completions, or which input is minimal for selecting one. It does not decide which completion matches data."

## Result and evidence layer

NOTE §0, opening: "**Outcome under the decision rule: selected, conditional on A-KH.**"
- **Under A-KH** (the Kodama–Hayward completion, imported, not adopted): the off-de-Sitter functional is the Misner–Sharp mass on the apparent horizon R_A, its temperature is GR:56's T_A, and it carries no exchange law. This selects R1 on its Misner–Sharp value reading only; R2 and R3 contradict A-KH (NOTE §4). The selected completion fixes no w(z) and no Λ_eff.
- **Without A-KH**, none is selected. The minimal discriminating input is the temperature law on a non-Killing horizon, together with the surface in the T = 1/(2πR) branch only.
- The exclusions of §4 hold on any interval with ε ≢ 0 and, for the first and third pairs, ε ≢ 4; the cases ε ≡ 0 and ε ≡ 4 are listed outside them, as the exact-head check confirms.

Evidence layers: model-written. [W] derivations are paper derivations with independent non-author model review only; they are not kernel-checked. [L] items are quoted standard results (Kodama; Misner–Sharp; Hayward; Akbar–Cai; Cai–Kim). No computation, enumeration or Lean build was run. No premise is adopted. The NOTE standing line ("WIP / UNVERIFIED. Independent non-author review at `96ffff23`: REVISE") was written before the delta review and the exact-head check.

## Exact contents and review history

Directory `verification/programmes/gravity/drafts/g3-offds-20261122/`, byte for byte as at head `9b84dbe9e10d60420adb97bc12200adbc482e18a` of branch `research/g3-offds-20261122`.

| File | Commit | SHA-256 |
| --- | --- | --- |
| PLAN.md | `bd8255f4` (unchanged to `9b84dbe9`) | `10e8ae2bab48a9c4dd632de40566da41fda730a7591587e8806e5f1070433c29` |
| NOTE.md | `9b84dbe9e10d60420adb97bc12200adbc482e18a` | `1064f77a714413c0498e4e053c4e623a0d580e530011cc675df3b73822418dcc` |

- `96ffff23`: independent non-author review REVISE ([#1545 c.7076925155][r1]).
- `1131aa43` (NOTE.md only): independent delta review CONFIRMED WITH NITS ([#1545 c.7076975935][r2]).
- `9b84dbe9` (NOTE.md only, the three nits): exact-head check CONFIRMED, "Nothing is strengthened, and the outcome direction is unchanged" ([#1545 c.7076996839][r3], 2026-11-22T09:12:04Z).

## Verification status and remediation

| Claim or obligation | Current evidence | Accountable issue | Evidence that would close the gap |
| --- | --- | --- | --- |
| [W] derivations (§§1–4, the conditional selection and its excluded classes) | Paper derivations with independent model review only. | [#873][issue] | A retained independent non-model check, for established-claim use. |
| A-KH and A-CK | Imported standard completions, not adopted. | [#873][issue] | A separately authorized premise decision (§A.29); none is proposed here. |
| A native off-de-Sitter functional and surface; a native temperature law on a non-Killing horizon; a native exchange law; a native reason to prefer A-KH over the event-horizon partition of GR:40; W1-0 | Open (NOTE §6, MISSING). | [#873][issue] | Separately authorized work. |
| Findings for routing (GR:58 and GR §7.2 use different de Sitter horizon energies; G3-HOM's "w = 0 tracker" description of R2) | Recorded in NOTE; no edit made. | [#873][issue] | A separate owner decision on any correction. |

## Dependency trace (§A.42 item 8)

| Reference | Claim it accompanies | Landing classification |
| --- | --- | --- |
| Snapshot `D` = `413b0bb88f39cad901befcf4684355c7ee39480b`; `GR:n`, `Str:n` | Corpus statements read at `D` | Support on `main`: `D` is an ancestor of `main`. `papers/GR.md` and `papers/Structure.md` have changed since `D`; the GR changes leave the cited lines' numbering unchanged, and the GR:58 change removes the phrase "Under A1" only. The NOTE's line references are to `D`. |
| G3-HOM, G3-W1 and G3-CF records | R1–R3, Node 4; the excluded classes; the coupling assessment | Support on `main`; each file is unchanged between `D` and `main`. |
| Ledger `verification/audits/foundations/a1exit-deletion-20261121/ledger.json` at `fef0f158` (PLAN) | Write-path check before the plan commit | Provenance; `fef0f158` is reachable from `main`. |
| Literature in NOTE "References and their role" | [L] items | External published support, as NOTE classifies it. |
| Commits `bd8255f4` (PLAN), `96ffff23` (NOTE, first version) and `1131aa43` (NOTE, revised), off `main` | That PLAN was committed before NOTE | Provenance. The order is attested by review c.7076925155 and the branch, not checkable from `main`; the derivations and the conditional selection do not depend on it. |
| #1169 c.7076731666; the reviews c.7076925155, c.7076975935, c.7076996839 | Authorization; review verdicts | Provenance; every result is checkable from `main` and the cited literature without them. |
| GRAV-PHYS on `main` (EVIDENCE, PLAN, REVIEWS, VERDICT-S5, PRESERVATION), citing `9b84dbe9` | H-BI merge | Unchanged; their classification of `9b84dbe9` as provenance stands, and the cited content is now also on `main`. |

No claim in this record rests on support off `main`.

## Owner decisions

Authorization, owner `amaybaum`, [#1169 c.7076731666][auth] (2026-11-22), item 2, as quoted in PLAN: "The earlier prohibition on new gravitational-mechanism units (c.7044998279) is lifted explicitly for this one bounded, paper-only investigation. … No new physical premise may be adopted. No numerical experiment and no manuscript change is authorized."

Preparation of this package, owner `amaybaum` (2026-12-05), recorded at [#914 c.7434025368](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7434025368): "approve preparation of ... Gravity research assessment: #1545 and #1275. Reuse the existing inventory and independent reviews. Prefer consolidated preservation packages. Bring specific integration, correction, closure and scientific execution decisions for separate approval."

Landing this record adopts no premise; A-KH is not adopted. The merge needs a separate recorded owner decision (§A.46 item 8, §A.50 item 1).

[issue]: https://github.com/amaybaum/incompleteness/issues/873
[pr]: https://github.com/amaybaum/incompleteness/pull/1545
[r1]: https://github.com/amaybaum/incompleteness/pull/1545#issuecomment-7076925155
[r2]: https://github.com/amaybaum/incompleteness/pull/1545#issuecomment-7076975935
[r3]: https://github.com/amaybaum/incompleteness/pull/1545#issuecomment-7076996839
[auth]: https://github.com/amaybaum/incompleteness/issues/1169#issuecomment-7076731666
