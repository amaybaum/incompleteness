# Preservation of the BTFR-z test

**Accountable issue.** [#873][issue] (G3). **Source pull request.** [#1429][pr] (draft, head
`98a264fefdd94d23788bdeb02740235d60976fb8`, branch `research/btfr-z-20261119`).

**Landing basis.** AGENTS.md §A.46 item 8. Preserve the preregistered test, its two amendments, its
scripts and its generated result with their review record. The result is nonredundant and sits on
the correctness axis (§A.23): a preregistered confrontation of the conditional extension
$a_0(z)=cH(z)/6$ of `papers/GR.md` §7.3 with published baryonic Tully–Fisher data at
$z\approx0.9$–$2.3$. Its outcome is unfavourable to that extension under the preregistered rule.
The files below are copied byte for byte from the reviewed head, at the paths they have there. The
four input data files under `data/` are not in this package, by owner decision, until their
redistribution licences are confirmed (below). The owner directed preparation of this preservation in a consolidated package (#914
c.7434025368).

**Goal link (§A.47).** As stated in RESULT: "decides whether a₀(z) = cH(z)/6 survives the published
z ≈ 0.9–2.3 BTFR data; does not decide G3, a₀ at z = 0, or the radial law."

## Result and evidence layer

RESULT, verdict summary: "In strong tension with, and excluded under the preregistered error budget
by, the KMOS³D T2 statistic (4.25σ asymptotic / 3.29σ forward-modelled); the forward-model exclusion
is marginal to the gas-mass allowance, and the evidence rests on one sample with inferred masses
throughout. This falls short of a robust exclusion."

- The preregistered rule labels OI on T2 "excluded". The measured trend between $z\approx0.9$ and
  $z\approx2.3$ (T2 = +0.185 ± 0.117 dex) has the opposite sign to the prediction.
- The planning statistic of G3-SCOPE U2 (anchored offset, slope 4), which PREREG did not adopt,
  gives OI consistent in both bins and constant-$a_0$ MOND excluded at $z\approx0.9$; amendment 2
  discloses the departure, and RESULT reports both with equal prominence. T2 ≡ T1(z~2.3) − T1(z~0.9)
  identically.
- Sensitivity (amendment 2, not part of any verdict): the forward-model exclusion clears 3σ by
  0.034 dex in T2; under 0.15–0.20 dex gas allowances it scores 2.56–2.92σ. Full-budget power is 27%
  (asymptotic) and 1% (forward model); the mocks do not model selection.
- Amendment 1, post hoc, restricts the test to the de Sitter temperature on the Hubble horizon; the
  other readings are descriptive only and are adjustable variants under §A.29 if adopted later.

Evidence layer: deterministic numerical computation on published, inferred quantities (§A.24), with
the controls RESULT lists all green, and model-written text. Non-author model review, by a context the coordinating session spawned,
only; the result is unreplicated. No premise is adopted, and no manuscript is changed.

## Exact contents and review history

| File | Commit | Git blob | SHA-256 | Bytes |
| --- | --- | --- | --- | --- |
| PREREG.md | `7b51814046c351b0060eb9413dc4d985f08b91b1` | `28d9fee24b8940782cc13c420db23cd1f113a0e4` | `3888a24cd7b2927eb3412ff569f3e2d62eaefce2cda06848fe092da29c9231a6` | 21991 |
| scripts/oi_model.py | `7b51814046c351b0060eb9413dc4d985f08b91b1` | `71c42808479b529397a386801b9d99d2072e51e5` | `c120661e3216953075df5f677502e7a5ac2d24d5bb972ed38e1542d50a044f74` | 9398 |
| amendments/AMENDMENT-1-20261119-temperature-reading.md | `9b1d609fd43e22a6e824995763375a2c1d7310f6` | `5d5e3e9c70f9c66b872aecc0795da785e40dda41` | `98cd15794f0376c206164fb3fbe4edfdcf91888e8877f9ac0e71bf6c632f5c85` | 3686 |
| scripts/readings_posthoc.py | `9b1d609fd43e22a6e824995763375a2c1d7310f6` | `95467447fec654afffcfb825dd291a6d63c47b80` | `e7a5545d8b335ed5fae68bfb5896090fdff4520b0347d4abb47f78aaf3d47bca` | 3633 |
| amendments/AMENDMENT-2-20261119-review-disclosures.md | `98a264fefdd94d23788bdeb02740235d60976fb8` | `63ab592b1194f99c297a898d55389912ef2b62e8` | `a0cebb8c5b4f756261c04e3f19f4818f2548a1ab6c4bb2928302727fddbe42ec` | 5925 |
| scripts/btfr_z.py | `98a264fefdd94d23788bdeb02740235d60976fb8` | `741a7c8a6f2f7b253eb0b5f33b192cd03bc5fe03` | `08fbdecae60bc717f23f3e586936d5244802086a125aad9e783310367e4f9b7d` | 44750 |
| results.json | `98a264fefdd94d23788bdeb02740235d60976fb8` | `b2159d7eeeba8b8845ca92c3e486db2d6f5373e9` | `d0c4eaa508c6ec16071f77a282eccb2c1b03084735954fc4ac6ae25c6fc4f6d2` | 12874 |
| RESULT.md | `98a264fefdd94d23788bdeb02740235d60976fb8` | `f161cd7c65e4cac182f44bc674377ea133057fc1` | `6deac507ca323c65af09d91ff71901e4311454c89f04053e7ba536549c640349` | 16832 |

Not in this package (all committed at `7b518140`; SHA-256 values as PREREG §3 records them):

| File | Git blob | SHA-256 | Bytes | Source |
| --- | --- | --- | --- | --- |
| data/Rotmod_LTG.zip | `4b76ede46e8c7501fa4b0209597a6b57dba80022` | `0a80cc90714828cc28b7dd57923576714d209f2490328c087c4a4ad607faf588` | 110737 | SPARC mass models (175 rotation-curve files) |
| data/SPARC_Lelli2016c.mrt | `8cdfb503c58bf5f4fc6321e976f7caec6e353bf3` | `5aa0501f6b0d881fa579030e315e7b5b6ef561a5bd3a07472f9929c7e5728243` | 28259 | SPARC Table 1 |
| data/lelli2016_btfr_fig2.tsv | `3f9ba305916f76327ce370befaebf31a34f4e23c` | `d6f4e0f02be2f2ff2d0c157a4aa7542eb8d0afaf90c9522104310292b8093c1c` | 19487 | VizieR J/ApJ/816/L14/figure2 |
| data/ubler2017_table3.tsv | `499aeedb0c7c38e83f413cf831063fcd85ac85e3` | `551a1843395c21690adab64bd713121169b3ddb566cf3d259e08954daa7da2ae` | 8332 | VizieR J/ApJ/842/121/table3 |

- Non-author review, REVISE at `9b1d609f`, [#1429 c.7025329707][rev1]
  (2026-11-19T23:38:55Z). It reproduced `results.json` byte for byte, confirmed the data hashes and
  the freeze order, and required three text changes (F1 statistic switch, F2 gas-allowance margins,
  F3 full-budget power) and a rewording of the ΛCDM row; no number or rule changed.
- Non-author re-review, ACCEPT WITH NITS at `98a264fe`, [#1429 c.7025938650][rev2]
  (2026-11-20T00:11:08Z). All findings addressed; two clean runs reproduced `results.json` and
  RESULT.md at the SHA-256 values above; PREREG, data and `oi_model.py` unchanged since `7b518140`.
  Of its four nonblocking nits, the pull-request description was brought into line; RESULT's
  "0.0e+00 dex" formatting, a clause on which truth the Gaussian power assumes, and amendment 2's
  title date (2026-11-19, committed 2026-11-20T00:04Z) remain as reviewed.
- Both reviews state that the reviewer ran as a separate agent context spawned by the coordinating
  session. Independence from that session is not established; the limitation is recorded below.

## Verification status and remediation

| Claim or obligation | Current evidence | Accountable issue | Evidence that would close the gap |
| --- | --- | --- | --- |
| Preregistered T2 verdict, U2 outcome, sensitivity and power | Deterministic computation reproduced by the reviewer; model review only; one sample (KMOS³D); inferred masses. | [#873][issue] | Replication on an independent high-z sample; the reproduction re-run from `main` (needs the data, below). |
| Preregistration order (PREREG pushed before any statistic was computed) | Historical evidence off `main`, under a recorded owner exception: commit order `7b518140` → `9b1d609f` → `98a264fe`, checked by the reviewer; computation before the push cannot be excluded by Git. | [#873][issue] | Landing the source commits on `main` once the data licences are confirmed. |
| Reproduction from `main` | The scripts, recorded hashes and expected outputs are on `main`; the four input files are not. The recipe needs them fetched from the sources below; the script refuses to run unless they match the recorded hashes (file hash for the two SPARC files, hash of the non-`#` lines for the two VizieR tables). | [#873][issue] | Confirmed redistribution licences and the data landed, or a successful re-fetch. |
| Reviewer independence | Both reviews were made by a separate agent context spawned by the coordinating session; the reviewer wrote no part of the record. Independence from the coordinating session is not established, and no human or external review exists, so the analysis is not presented as independently verified ([#914 c.7434567212][own3]). | [#873][issue] | A review independent of the coordinating session. |
| Manuscript consequences (`papers/GR.md` §7.3 "not yet statistically quantified" at the reviewed pin; status-surface findings RESULT lists) | Not acted on; no manuscript is changed. | [#873][issue] | Separate correction decisions (§A.25, §A.27). |

## The input data

The owner chose to keep the four data files out of this package until their redistribution licences
are confirmed, and approved an exception for the preregistration-order evidence ([#914
c.7434352829][own2], 2026-12-05T07:44:02Z; licence check under [#914 c.7434273917][own1]). No SPARC or
VizieR data file is on `main`. The exact analysed bytes are identified by the blob ids and SHA-256
values in the table above, at the reviewed head `98a264fe` (branch `research/btfr-z-20261119`,
retained); a retained branch is provenance, not retention on `main` (§A.42 items 2 and 8).

| File | Source address (PREREG §3, fetched 2026-11-19) | Attribution | Redistribution terms found |
| --- | --- | --- | --- |
| data/SPARC_Lelli2016c.mrt | `https://astroweb.case.edu/SPARC/SPARC_Lelli2016c.mrt` | Lelli, McGaugh & Schombert 2016, AJ 152, 157 (the SPARC site asks for this citation) | None stated on the SPARC site. |
| data/Rotmod_LTG.zip | `https://astroweb.case.edu/SPARC/Rotmod_LTG.zip` | As above | None stated on the SPARC site. |
| data/lelli2016_btfr_fig2.tsv | VizieR J/ApJ/816/L14/figure2 via `vizier.cfa.harvard.edu` (full request URL in PREREG §3); doi:10.26093/cds/vizier.18169014 | Lelli, McGaugh & Schombert 2016, ApJL 816, L14; "CDS/VizieR" and the DOI, the citation CDS asks for | The file names the general VizieR licence page as its licence URI. The CDS terms of use distribute public datasets under an open licence (Etalab Open Licence, ODbL or CC-BY) and show any dataset-specific licence on the dataset page; that page could not be read during a CDS service incident. |
| data/ubler2017_table3.tsv | VizieR J/ApJ/842/121/table3 via `vizier.cfa.harvard.edu` (full request URL in PREREG §3); doi:10.26093/cds/vizier.18420121 | Übler et al. 2017, ApJ 842, 121; "CDS/VizieR" and the DOI | As for the previous row. |

**Evidence verifiable from `main`.** The preregistration text, both amendments, the scripts, the
recorded input hashes, `results.json` and RESULT, each byte-identical to the reviewed head; the
recipe and its expected outputs; and the published sources, identified by address, DOI and SHA-256.
A reproduction from `main` needs the four input files fetched from those sources; a source that
changes its files leaves the recorded result unreproducible from `main` until files that pass the
script's recorded hash check (PREREG §3) are recovered.

**Historical evidence off `main`.** The claim that the preregistration was pushed before any statistic
was computed rests on the order of commits `7b518140`, `9b1d609f` and `98a264fe`, which are not
reachable from `main`. It lands under the owner's exception for that claim alone (§A.42 item 8). The
scientific findings of the record are unchanged by this limitation.

## Dependency trace (§A.42 item 8)

| Reference | Claim it accompanies | Landing classification |
| --- | --- | --- |
| PREREG at `7b518140`; analysis at `9b1d609f`; amendment 2 at `98a264fe` | Preregistration order: "pushed before any statistic was computed from the data" | Support off `main`, landed under the owner's exception for this claim alone ([#914 c.7434352829][own2]); copying the files does not make the commits reachable. |
| PREREG §3 sources (VizieR J/ApJ/816/L14/figure2, J/ApJ/842/121/table3; SPARC `SPARC_Lelli2016c.mrt`, `Rotmod_LTG.zip`) | All computed values | External published support, identified by address, DOI and SHA-256 (table above). |
| `papers/GR.md` at `b023b92d` (§7.3, lines 56, 510–516, 547) | The prediction tested and its status | Support on `main` at the pinned commit, an ancestor of `main`. |
| G3-HOM draft on PR #1430 at `46056261` (`gravity/drafts/g3-hom-20261119/RESULT.md`) | Amendment 1 trigger and the post hoc readings | Support on `main`: `46056261` is an ancestor of `main`. |
| G3-SCOPE U2, #873 c.7022640763 | The planning statistic and PREREG's departure from it | Support carried by this merge: amendment 2 quotes the U2 rule, and the U2 outcome is computed from that stated definition. The comment itself is provenance. |
| #1169 c.7023834853 (authority); #1429 c.7025329707 and c.7025938650 (reviews) | Authority; review record | Provenance. |
| `book/ch09-universality.md`, `book/ch07-gravity.md` and the FULL mirror, at their RESULT line numbers | Routed status findings | Provenance; no result of the record uses them. |

Apart from the preregistration-order claim, landed under the owner's exception, no claim rests on
support off `main`.

## Owner decisions

Authority for the work: owner `amaybaum`, 2026-11-19T22:21:00Z, #1169 c.7023834853 (quoted in
PREREG); investigation only. Preparation of this preservation: owner `amaybaum`, recorded at #914
c.7434025368 (2026-12-05T07:17:33Z); quoted in part:

> I also approve preparation of the previously proposed backlog-resolution batch:
>
> - Scientific preservation: #1410, #1380, #1392, #1274, #1316 and #1429.

Input data and exception: owner `amaybaum`, recorded at [#914 c.7434352829][own2]
(2026-12-05T07:44:02Z); quoted in part:

> Keep all four experimental data files out of the preservation package until their redistribution licences can be confirmed.
>
> Approve a narrowly scoped preservation exception for #1429's historical preregistration-order evidence remaining off main.

Review limitation: owner `amaybaum`, recorded at [#914 c.7434567212][own3]
(2026-12-05T08:01:37Z), adopting: "If independence
cannot be established, preserve the analysis with that limitation explicitly recorded rather than
presenting it as independently verified."

Open for the owner: any manuscript correction the result bears on.

Landing this record adopts no premise. The merge needs a separate recorded owner decision, recorded
on the guiding pull request when given (§A.46 item 8).

[issue]: https://github.com/amaybaum/incompleteness/issues/873
[pr]: https://github.com/amaybaum/incompleteness/pull/1429
[rev1]: https://github.com/amaybaum/incompleteness/pull/1429#issuecomment-7025329707
[rev2]: https://github.com/amaybaum/incompleteness/pull/1429#issuecomment-7025938650
[own1]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7434273917
[own2]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7434352829
[own3]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7434567212
