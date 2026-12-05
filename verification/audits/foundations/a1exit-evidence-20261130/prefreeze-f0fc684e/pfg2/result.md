# Pre-freeze gate re-run, workstream 2: release verification on P_c2 f0fc684e

Authority: owner decision B1–B3 (#1477 comment 7261486569). All work ran locally in a new disposable clone, <workspace>/pfg-2b/clone, with alternates to the shared store and to pfg-1b/b1, and a copy of the shallow file.
- Nothing was pushed or dispatched, no ref was created and nothing was deleted.
- The f1d87823 results in pfg-2 are unchanged.

## Ids
- **P_c2:** f0fc684e19319f1ed8a725c84d2d7cc415f97fbd, tree 6e47f2ec25f90781991e79d094b13337402af188. Against f1d87823 it changes only PREREG.md and adds item2ii-lexical-false-positives.json.
- **Pinned files:** edits.json, ledger.json, the three checkers, item2i_check.py, stale-edit-records.json and t0_jobs have the same blobs as at f1d87823. Their sha256 values equal §32.10.
- **Workflow:** the new W 41aeeec3's a1exit-trial-verify.yml (blob d57fbb07) builds, TeX-checks, page-counts and uploads Juno. The old W 413b0bb8 is its ancestor.
- **T0″ (workstream 1):** fdff4cdb55ca799c3f143a96ff6e587424d1843c, tree d3055df6dcbf3993f607cd8ea8bad80226523188, single parent H feca0cd4.
- **My own predict tree:** `guards_check.py --predict` at P_c2 exits 0, with SC-42 PASS (predict.json 86db86c4…, output 9de1f03b…). Written with git add -A into a copied index, it gives tree d3055df6, the same as T0″.
- **Provisional T1″:** 970c54d414727fc55fdd01db716ebaf76b61592f, tree a451c05c5bb44bf4572ba52c87e0d60269b01b3d, single parent H, fixed dates 2026-11-29T12:00:00Z, unsigned. It is a commit object only: no ref, never pushed.
  - Its diff against T0″ is exactly the nine PDFs: Complexity, Computation, GR, Main, Methodology, SM, Structure, Substratum and FULL.
  - Those PDFs come from accepted T0′ run 45077568347, artifact 14776950388. The zip's sha256 bff55e04… equals the host digest, and each PDF matches the retained MANIFEST (coord2-t0p2-run).
  - **papers/Juno.pdf stays H's PDF** (blob f8b9838d5693227d2570962249f37cebaad69d6e), because no CI-built Juno.pdf exists.

## Item 7 (§32.5): reused, not re-run
The papers/ and book/ subtrees of the P_c2 predicted tree are byte-identical to those of the f1d87823 T0″ tree 5a76a5a9:
- papers/ = d5ff1e9280cef2f3a67267f164118ff93a8926a9 in both;
- book/ = 7e3c5fa77cdc39820f125ee2f7d7c7d42d40c1aa in both.

Item 7's greps read only papers/*.md and book/*.md, so the f1d87823 results apply unchanged (pfg-2/result.md):
- **rule 1, PASS**: 4 ledger false positives (the "(A1)" anomaly conditions at appB:235 and :246 and FULL:5916 and :5927); the count grep has 0 hits; the pattern controls are 8/8;
- **NC1–NC5**: all five give a hit (pfg-2/a1/nc/nc-result.json 570e5c8d…).

## Release gate (tools/release_gate.py, 24 steps)
The same wrapper as before (pfg-2/scripts/gate_runner.py 745ec161…) runs each tree's own release_gate.py unchanged and records each step's exit status. Gate exit is 1 on both trees (steps.json: T0″ ad5236d4…, T1″ 4a7a51a5…).

T0″ head fdff4cdb55ca799c3f143a96ff6e587424d1843c gate exit 1 ; T1″ head 970c54d414727fc55fdd01db716ebaf76b61592f gate exit 1 

| step | T0″ exit | T0″ output sha256 | T1″ exit | T1″ output sha256 | same output as f1d87823 T0″ run | result |
|---|---|---|---|---|---|---|
| `toolchain` | 0 | `33911111692d48238d58aa57d99eb355af86621610c976b11aa5e23a7daa2106` | 0 | `33911111692d48238d58aa57d99eb355af86621610c976b11aa5e23a7daa2106` | yes | pass |
| `staleness` | 0 | `0ca135dadaee7ceb875017d0941ca9b73a16155bbf265763df8161fe904c2dfc` | 0 | `0ca135dadaee7ceb875017d0941ca9b73a16155bbf265763df8161fe904c2dfc` | yes | pass |
| `baseline-label` | 0 | `9dbb246b548f236f6b823d50f88ee8a16056f9d03f97d3d92ed7270833cd275c` | 0 | `9dbb246b548f236f6b823d50f88ee8a16056f9d03f97d3d92ed7270833cd275c` | yes | pass |
| `voice` | 0 | `cb956a487dd3715ac251a54381c66cf3a53bca6987020f1ad493ea9657d567d4` | 0 | `cb956a487dd3715ac251a54381c66cf3a53bca6987020f1ad493ea9657d567d4` | yes | pass |
| `voice-scope` | 0 | `11f7ff9a3eaae2e2e2a63d595fe5126c305286ebc8e045706290b6d0117e6b65` | 0 | `11f7ff9a3eaae2e2e2a63d595fe5126c305286ebc8e045706290b6d0117e6b65` | yes | pass |
| `ci-gate-presence` | 0 | `878e3675b55574a4ca91a41a8022e70e7e7a6a314000454c068b816bc57f8343` | 0 | `878e3675b55574a4ca91a41a8022e70e7e7a6a314000454c068b816bc57f8343` | yes | pass |
| `artifact-placement` | 0 | `a5ce1a8e84d98d606947f7d1dcf909943fb916973af864d0e6238d42a6180c35` | 0 | `a5ce1a8e84d98d606947f7d1dcf909943fb916973af864d0e6238d42a6180c35` | yes | pass |
| `manifest-drift` | 0 | `1182980ed7cbb9d2b5dd81990d19907a7a6b45138b9b0666e8f496e34eacb892` | 0 | `1182980ed7cbb9d2b5dd81990d19907a7a6b45138b9b0666e8f496e34eacb892` | yes | pass |
| `claims` | 0 | `e6d8e49d990071cb027bcec9545bcdc64315cf3e54e015f22fa6bc7299d7eef5` | 0 | `e6d8e49d990071cb027bcec9545bcdc64315cf3e54e015f22fa6bc7299d7eef5` | yes | pass |
| `claims-controls` | 0 | `b9dc0c9e05286eebc5961041fff76acec65b56c1c1ab6de46f6f23b2a2dd9f6c` | 0 | `b9dc0c9e05286eebc5961041fff76acec65b56c1c1ab6de46f6f23b2a2dd9f6c` | yes | pass |
| `claims-r4-report` | 0 | `e3841c9a809553f3e866480b4d15002df58212419e2f930d3fc709b635a082dc` | 0 | `949fad84e472e4f2ed166ea865bd5549a362ef2e93681d0ee5cf94ea075dbc63` | no | pass |
| `duplicate` | 0 | `011f2a8e4a5eed965e4a90a28ced932780afe9b0c9ad31a07b1ac08414367be1` | 0 | `011f2a8e4a5eed965e4a90a28ced932780afe9b0c9ad31a07b1ac08414367be1` | yes | pass |
| `mirror` | 0 | `65058c3272efa7aab8e861bad199069f063174bfc81a38992667ba5ba5b5c9dc` | 0 | `65058c3272efa7aab8e861bad199069f063174bfc81a38992667ba5ba5b5c9dc` | yes | pass |
| `citation` | 0 | `ed8cc8f674af09a2827319cad7b9ed02b0cacbb37cc1c56fd1f6d199aaaec37a` | 0 | `ed8cc8f674af09a2827319cad7b9ed02b0cacbb37cc1c56fd1f6d199aaaec37a` | yes | pass |
| `architecture` | 0 | `e3f0042a31a248df428af581f3ec6a6c1594303fe06f4aa121ecf80336504db2` | 0 | `e3f0042a31a248df428af581f3ec6a6c1594303fe06f4aa121ecf80336504db2` | yes | pass |
| `dependency-label` | 0 | `08e7b4aa16582fda01a655cae0639b9501d21f8074dadb26ea780e563c9435e8` | 0 | `08e7b4aa16582fda01a655cae0639b9501d21f8074dadb26ea780e563c9435e8` | yes | pass |
| `coverage` | 0 | `64059dd19e1755ffe3471e7f03d9b0544c2b3848f76ffa5368739b6e30bb7a33` | 0 | `64059dd19e1755ffe3471e7f03d9b0544c2b3848f76ffa5368739b6e30bb7a33` | yes | pass |
| `lean-axioms` | 1 | `2018cb7f74da16e89b8d591e9378d1babec3cc874d44950c5d919fb7c3aa6be4` | 1 | `2018cb7f74da16e89b8d591e9378d1babec3cc874d44950c5d919fb7c3aa6be4` | yes | undecided: no lake |
| `lean-manuscript` | 0 | `f60336c723146aa167f25d0e2218b095bf6fae8774d8397e5e0d6901d1d4aa96` | 0 | `f60336c723146aa167f25d0e2218b095bf6fae8774d8397e5e0d6901d1d4aa96` | yes | pass |
| `legacy-records` | 1 | `e94f9b40c4080595ab30657ebbf8b359ef42e057241302262dacaec2f3d7290d` | 1 | `e94f9b40c4080595ab30657ebbf8b359ef42e057241302262dacaec2f3d7290d` | yes | undecided: shallow |
| `v3-self-test` | 0 | `bd0d43c6377acabce56e0b1c9b700a9e9e1e8057db63b6beb7e5cab68d5cbb85` | 0 | `bd0d43c6377acabce56e0b1c9b700a9e9e1e8057db63b6beb7e5cab68d5cbb85` | yes | pass |
| `v3-corpus` | 1 | `c474d848545d10acf2b24cf5bcc9ed3865fa6d4910f5031a6f5d6128c3f11e40` | 1 | `c474d848545d10acf2b24cf5bcc9ed3865fa6d4910f5031a6f5d6128c3f11e40` | yes | undecided: 3 s8-landed vectors UNDECIDABLE (shallow) |
| `v3-receipts` | 1 | `906152840cffed47b1c780886657b544d340423ec61ae038a64778494ed6acc4` | 1 | `906152840cffed47b1c780886657b544d340423ec61ae038a64778494ed6acc4` | yes | undecided: shallow |
| `citation-roles` | 1 | `e640a1e3f58021dcfef397ab922b70ec1dd63727dd935814b725824aa4101ead` | 1 | `e640a1e3f58021dcfef397ab922b70ec1dd63727dd935814b725824aa4101ead` | yes | undecided: shallow |

claims-r4-report's output differs from run to run only in the report path it prints; with the path normalized, all three runs are identical.

## Undecided locally (not passed)
- **lean-axioms**: no lake (`--require-lake`).
- **legacy-records, v3-receipts, citation-roles**: each reports UNDECIDABLE because the repository is shallow.
- **v3-corpus**: the only vectors not as expected are s8-landed-2c6a4373-56b25397, s8-landed-d3212b0e-50938dff and s8-landed-f9a99fdf-14b9d991, each UNDECIDABLE for the shallow repository; the other 137 are as expected.
- **Not run (no lake)**: the Lean kernel check, the Mathlib bridge build and the PRESERVE-INDUCT-1 axiom reports.
- Every one of these is left to the item 9 CI diagnostic.

## Duplicate check
tools/duplicate_check.py exits 0 on each target, with output "duplicate_check: OK" (011f2a8e…):
- the T0″ record directory;
- the whole T0″ tree;
- the whole T1″ tree.

## Juno
P_c2's pdf_compare on T0″ against the build of run 45077568347 gives output (f3cca5e4…) and JSON (c081e253…) byte-identical to the f1d87823 probe:
- 10 ledgered PDFs;
- 9 text mismatches;
- Structure, 94 pages committed and 95 built;
- Juno's two expected fail-closed findings, "not rebuilt by the CI build" and "missing in the candidate or in the CI build", which remain until a run of the new workflow builds Juno.

Nothing else changed.

## Failures
None beyond the undecided steps above and the expected Juno findings.
