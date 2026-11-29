# Pre-freeze gate, workstream 2: release verification (P_c f1d87823)

All runs local, in the disposable clone <workspace>/pfg-2/clone (alternates to the shared store and to pfg-1/b1; copy of the shallow file). Nothing pushed, no ref created, no dispatch, nothing deleted. The checkers came from P_c's record directory, extracted to their relative path. All eight sha256 values match §32.10.

## Ids
- P_c = f1d878235c4d63e5f96eefbb1f40b473c7e100e6. H = feca0cd4368d8845ea9570f77844df19098b81d8.
- T0″ (from workstream 1) = d3973e7d7f86d77d50e66c7b99ee338b65e2cc4c, tree 5a76a5a956fa6cddfc1e3a2b71d26ff2b1320413, single parent H. My own `guards_check.py --predict` tree at P_c, written with git add -A into a copied index, also gives tree 5a76a5a9…, an independent match.
- Provisional T1″ = b5fd4572b5745d7d0fa3675fe5e2c72e52ddf0b6, tree 4fec8dfb49aadcf219d6c6388d673badd505ba21, single parent H, fixed dates 2026-11-29T12:00:00Z, unsigned. It is a commit object only: no ref, never pushed. Its diff against T0″ is exactly the nine PDFs (all 100644 → 100644 M).

## A1. §32.5 item 7
- predict: exit 0, verdict pass (predict.json sha256 935c77e6…; output 3c277a8b…). 49 files edited, 10 TeX rebuilt, 7 fingerprints, SC-42 PASS.
- Pattern controls: 8/8 behave (each pattern matches its test line and misses its non-match line; a1/controls.out c6267f50…). The first attempt had a wrongly written non-match line for "finiteness posit"; it was corrected and rerun.
- grep 1 (5 patterns): exit 0, 4 hits (a1/grep1.out 77aa0905…): book/appendix-b-derivations.md:235 and :246, and book/The-Incompleteness-of-Observation-FULL.md:5916 and :5927. All four are "(A1)" anomaly-condition lines. They are the ledger's false positives (verification/audits/foundations/a1exit-ledger-20261120/LEDGER.md:304 at H: "The anomaly conditions '(A1)' at appB:235 and :246 are false positives") and their FULL mirrors.
- grep 2 (Fourteen / six structural / sixth of): exit 1, 0 hits (e3b0c442…, empty).
- **Classification: rule 1, Pass.**
- NC1–NC5 are from DRAFT-ITEM7-RULE.md §4 (research/a1exit-amendment-prep-20261128 at c20f1fb4) and r5's item7.py (records/a1-retirement-preservation-20261124). Each is applied to a copy of the predicted papers/book .md files and grepped with `git grep --no-index -n -P`. Control: the baseline no-index output equals the indexed grep. **All five give a new hit** (a1/nc/nc-result.json 570e5c8d…; script 9a29ab9b…):
  - NC1: D402's new text replaced by "they hold for every bijection satisfying the six structural properties." The hit is SM:1394.
  - NC2, re-cut at H: ch09:137 at 53c6601a is ch09:139 at H, rewritten by #1591. "Tier 2 results are derived for the substratum's lattice realization," becomes "…follow from the six structural properties developed in Chapter 5,". The hit is ch09:139.
  - NC3: "The posit ledger. Fourteen items, of unequal weight." The hit is Main:738.
  - NC4: "**Structural predictions** (finite under A1)". The hit is SM:1394.
  - NC5: "The sixth of the structural assumptions." in glossary A6. The hit is glossary:11.

## A2. PDF provenance
- The most recent accepted T0′ run is 45077568347: T0′ 02172b20, plan 4c79be64, workflow_sha W 413b0bb8. It was accepted by the owner (#1169 c.7088175248) and confirmed by O-13 (c.7132479512). The later trials are T1′ runs. Plan text (§31.12.18 item 7) names no run id, so the run was identified from #1169.
- Artifact 14776950388: expired=false, expires 2027-02-20. The downloaded zip sha256 is bff55e046c3f6e616523f0039caf4e396b13c332bf5adba1fc7f3f6184abf472, equal to the host digest and to the retained MANIFEST (coord2-t0p2-run/MANIFEST.sha256).
- Each of the nine PDFs matches its retained manifest digest. FULL 594dc7fc…, Complexity ed9c2cb7…, Computation 41ecb6c6…, GR 33bc41e1…, Main 8f8005d9…, Methodology 362a51c8…, SM 2f5877a5…, Structure 1a6aa53d…, Substratum 525a575e….
- Their git blobs equal the PDF blobs of the earlier T1′ 14ac71b4, a consistency cross-check.

## B1/B2. tools/release_gate.py (24 steps)
The tree's own release_gate.py ran unchanged through a wrapper that records each step's exit status and output (scripts/gate_runner.py 745ec161…). Gate exit is 1 on both trees (steps.json T0″ 3c268d78…, T1″ ac3b0e71…).

| step | T0″ exit | T0″ output sha256 | T1″ exit | T1″ output sha256 | result |
|---|---|---|---|---|---|
| `toolchain` | 0 | `33911111692d48238d58aa57d99eb355af86621610c976b11aa5e23a7daa2106` | 0 | `33911111692d48238d58aa57d99eb355af86621610c976b11aa5e23a7daa2106` | pass |
| `staleness` | 0 | `0ca135dadaee7ceb875017d0941ca9b73a16155bbf265763df8161fe904c2dfc` | 0 | `0ca135dadaee7ceb875017d0941ca9b73a16155bbf265763df8161fe904c2dfc` | pass |
| `baseline-label` | 0 | `9dbb246b548f236f6b823d50f88ee8a16056f9d03f97d3d92ed7270833cd275c` | 0 | `9dbb246b548f236f6b823d50f88ee8a16056f9d03f97d3d92ed7270833cd275c` | pass |
| `voice` | 0 | `cb956a487dd3715ac251a54381c66cf3a53bca6987020f1ad493ea9657d567d4` | 0 | `cb956a487dd3715ac251a54381c66cf3a53bca6987020f1ad493ea9657d567d4` | pass |
| `voice-scope` | 0 | `11f7ff9a3eaae2e2e2a63d595fe5126c305286ebc8e045706290b6d0117e6b65` | 0 | `11f7ff9a3eaae2e2e2a63d595fe5126c305286ebc8e045706290b6d0117e6b65` | pass |
| `ci-gate-presence` | 0 | `878e3675b55574a4ca91a41a8022e70e7e7a6a314000454c068b816bc57f8343` | 0 | `878e3675b55574a4ca91a41a8022e70e7e7a6a314000454c068b816bc57f8343` | pass |
| `artifact-placement` | 0 | `a5ce1a8e84d98d606947f7d1dcf909943fb916973af864d0e6238d42a6180c35` | 0 | `a5ce1a8e84d98d606947f7d1dcf909943fb916973af864d0e6238d42a6180c35` | pass |
| `manifest-drift` | 0 | `1182980ed7cbb9d2b5dd81990d19907a7a6b45138b9b0666e8f496e34eacb892` | 0 | `1182980ed7cbb9d2b5dd81990d19907a7a6b45138b9b0666e8f496e34eacb892` | pass |
| `claims` | 0 | `e6d8e49d990071cb027bcec9545bcdc64315cf3e54e015f22fa6bc7299d7eef5` | 0 | `e6d8e49d990071cb027bcec9545bcdc64315cf3e54e015f22fa6bc7299d7eef5` | pass |
| `claims-controls` | 0 | `b9dc0c9e05286eebc5961041fff76acec65b56c1c1ab6de46f6f23b2a2dd9f6c` | 0 | `b9dc0c9e05286eebc5961041fff76acec65b56c1c1ab6de46f6f23b2a2dd9f6c` | pass |
| `claims-r4-report` | 0 | `61ee5683e584c3d0e6086d48226dce51dd06be6a1f42319e8e1e83d5504919da` | 0 | `d84d4d9cd9b800f7b44cb0e8e273c4cd2971e6ce74a3585a94c2d7c1923664d8` | pass |
| `duplicate` | 0 | `011f2a8e4a5eed965e4a90a28ced932780afe9b0c9ad31a07b1ac08414367be1` | 0 | `011f2a8e4a5eed965e4a90a28ced932780afe9b0c9ad31a07b1ac08414367be1` | pass |
| `mirror` | 0 | `65058c3272efa7aab8e861bad199069f063174bfc81a38992667ba5ba5b5c9dc` | 0 | `65058c3272efa7aab8e861bad199069f063174bfc81a38992667ba5ba5b5c9dc` | pass |
| `citation` | 0 | `ed8cc8f674af09a2827319cad7b9ed02b0cacbb37cc1c56fd1f6d199aaaec37a` | 0 | `ed8cc8f674af09a2827319cad7b9ed02b0cacbb37cc1c56fd1f6d199aaaec37a` | pass |
| `architecture` | 0 | `e3f0042a31a248df428af581f3ec6a6c1594303fe06f4aa121ecf80336504db2` | 0 | `e3f0042a31a248df428af581f3ec6a6c1594303fe06f4aa121ecf80336504db2` | pass |
| `dependency-label` | 0 | `08e7b4aa16582fda01a655cae0639b9501d21f8074dadb26ea780e563c9435e8` | 0 | `08e7b4aa16582fda01a655cae0639b9501d21f8074dadb26ea780e563c9435e8` | pass |
| `coverage` | 0 | `64059dd19e1755ffe3471e7f03d9b0544c2b3848f76ffa5368739b6e30bb7a33` | 0 | `64059dd19e1755ffe3471e7f03d9b0544c2b3848f76ffa5368739b6e30bb7a33` | pass |
| `lean-axioms` | 1 | `2018cb7f74da16e89b8d591e9378d1babec3cc874d44950c5d919fb7c3aa6be4` | 1 | `2018cb7f74da16e89b8d591e9378d1babec3cc874d44950c5d919fb7c3aa6be4` | undecided: no lake (--require-lake) |
| `lean-manuscript` | 0 | `f60336c723146aa167f25d0e2218b095bf6fae8774d8397e5e0d6901d1d4aa96` | 0 | `f60336c723146aa167f25d0e2218b095bf6fae8774d8397e5e0d6901d1d4aa96` | pass |
| `legacy-records` | 1 | `e94f9b40c4080595ab30657ebbf8b359ef42e057241302262dacaec2f3d7290d` | 1 | `e94f9b40c4080595ab30657ebbf8b359ef42e057241302262dacaec2f3d7290d` | undecided: shallow repository |
| `v3-self-test` | 0 | `bd0d43c6377acabce56e0b1c9b700a9e9e1e8057db63b6beb7e5cab68d5cbb85` | 0 | `bd0d43c6377acabce56e0b1c9b700a9e9e1e8057db63b6beb7e5cab68d5cbb85` | pass |
| `v3-corpus` | 1 | `c474d848545d10acf2b24cf5bcc9ed3865fa6d4910f5031a6f5d6128c3f11e40` | 1 | `c474d848545d10acf2b24cf5bcc9ed3865fa6d4910f5031a6f5d6128c3f11e40` | undecided: 3 s8-landed vectors UNDECIDABLE (shallow repository); 137 others as expected |
| `v3-receipts` | 1 | `906152840cffed47b1c780886657b544d340423ec61ae038a64778494ed6acc4` | 1 | `906152840cffed47b1c780886657b544d340423ec61ae038a64778494ed6acc4` | undecided: shallow repository |
| `citation-roles` | 1 | `e640a1e3f58021dcfef397ab922b70ec1dd63727dd935814b725824aa4101ead` | 1 | `e640a1e3f58021dcfef397ab922b70ec1dd63727dd935814b725824aa4101ead` | undecided: shallow repository (self-test OK) |

claims-r4-report differs between the two runs only because its output prints the report path.

## B3. Steps not decidable locally
- **lean-axioms**: no lake in this environment.
- **legacy-records, v3-receipts, citation-roles**: UNDECIDABLE, shallow repository.
- **v3-corpus**: the only non-expected vectors are s8-landed-2c6a4373-56b25397, s8-landed-d3212b0e-50938dff and s8-landed-f9a99fdf-14b9d991, each UNDECIDABLE for a shallow repository. No other vector fails.
- Kernel and Mathlib builds and the PRESERVE-INDUCT-1 axiom reports were not run (no lake).
- These are undecided, not passed; their decision is item 9's CI diagnostic.
- Every other step passed with exit 0 on both T0″ and T1″.

## Duplicate check (§31.12.18)
tools/duplicate_check.py gives exit 0 on each tree checked: the record directory of T0″, the whole T0″ tree and the whole T1″ tree. Output: "duplicate_check: OK" (011f2a8e…). There are no duplicate headings and no repeated paragraph of 200 characters or more in PREREG.

## Failures and findings
1. No mandatory local check failed apart from the undecided steps above.
2. **Potential blocker: Juno.pdf, a concrete defect of the same class as §31.8's Complexity question.**
   - At P_c the ledger includes `papers/Juno.md` (D419, D427). `preserve_check.tex_sources` therefore gives **ten** ledgered PDFs, not nine.
   - The workflow at W (blob bca44ac0, unchanged per §32.1) builds, records and uploads only nine; Juno is not among them.
   - Probe: P_c's own `pdf_compare` on T0″ against run 45077568347's build (juno/t0dd-vs-run45077568347.json c081e253…, script ac2165ec…) reports the 9 expected text mismatches and Structure's 94/95 pages. It also reports two fail-closed findings: "papers/Juno.pdf: not rebuilt by the CI build (absent from pdf-pages.tsv)" and "papers/Juno.pdf: missing in the candidate or in the CI build".
   - Expected consequence: T0″'s `--expect-trial T0` would show a deviation, and T1″'s `preserve` cannot pass, unless the workflow builds Juno or the plan disposes of it.
   - §31.12.18 item 7's "nine ledgered PDFs" is also outdated at P_c. The provisional T1″ was built with the nine PDFs that the accepted run has. Juno.pdf stays H's PDF, and no CI-built Juno.pdf exists.
   - No repair was made. This needs an owner decision before T0″ dispatch.
