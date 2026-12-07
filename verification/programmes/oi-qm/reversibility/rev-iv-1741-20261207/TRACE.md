# REV-IV trace (#1741): corpus-wide trace of posit (iii), plan section 7

**Standing.** Part of the REV-IV research record (`PLAN.md`, `RESULT.md`). Work in progress, unverified. The assignments below are the writer's, corrected after the first T5 sample failed (`RESULT.md` §12); the result reviewer draws a fresh T5 sample, re-checks every N assignment in the files the failure sent to re-check, and confirms or rejects the W0 assignments outside the five fixed members (plan §5).

## 1. Method

- **Text base.** `3bc7a92607d793196d4be94d2a38f09d34bff0d4`. Every file is read with `git show` at that commit.
- **Scope.** Every `.md` file under `papers/` (subdirectories included), `book/*.md`, and `verification/lean/*.lean`. `OIBridge` is traced through the REV-III census output (Groups V and VI, T2), not by text.
- **Terms.** REV-III's C2 list and the additions of plan §7.1, 34 patterns, case-insensitive; the list is in `comp/trace_hits.py`.
- **Unit.** A paragraph is a maximal run of non-blank lines. Its identifier is `<path>#<paragraph index>@L<first line>`.
- **Script.** `comp/trace_hits.py` lists every hit paragraph with a digest of its text and the matched terms (`PARA` lines), counts per file (`FILE` lines), and matches each hit paragraph of `book/The-Incompleteness-of-Observation-FULL.md` to the chapter hit paragraph with the same text after whitespace normalization (`MIRROR`, `MIRROR-NONE`, `NOFULL`). It also reproduces REV-III's line count for its own terms (`REV3-LINES`).
- **Assignment.** `comp/trace_assign.tsv` gives one assignment per hit paragraph, read by the writer:
  - N, a non-use, with a reason code: `N-lit` (literature or comparison), `N-obj` (a permutation, inverse or unitary of an object other than the update), `N-mention` (a mention with no consequence), `N-ham` (a Hamiltonian or continuum comparison);
  - `Mi:<row>`, a statement of a row classified in `comp/rows.tsv`, with the same scope;
  - `W0:<k>`, a member of the circular set of plan §5;
  - `S:<row>`, a substantive companion result, entered as a new row of `comp/rows.tsv` and traced to its proof site.

  A FULL paragraph is assigned `Mi:FULL`; its effective assignment (third column) is that of its chapter mirror (fourth column).

## 2. Counts

Measured by `comp/trace_hits.py` (`comp/trace_hits.out`):

| Quantity | Value |
|-|-|
| terms | 34 |
| files with hits | 45 (papers 13 files, book 27 files, `verification/lean/` 5 of 6 files) |
| hit paragraphs | 1,456 |
| REV-III line count (its terms) | 1,250 lines in 39 files outside Main, 178 in Main; equal to the plan's counts |
| FULL hit paragraphs matched to a chapter paragraph with the same text | 396 of 396 |
| chapter hit paragraphs with no FULL paragraph | 4, all in `book/README.md`, which FULL does not mirror |

Effective assignments (`comp/trace_assign.tsv`):

| Assignment | Paragraphs |
|-|-|
| Mi | 597 |
| S | 164 |
| N-mention | 332 |
| N-obj | 261 |
| N-lit | 77 |
| N-ham | 10 |
| W0 | 15 |
| total | 1,456 |

The 164 S paragraphs define 24 new rows (plan §6.4, Group IV): MX1, MX2, MX5, MX5b, MX-sel (Main), SB-arrow, SB-branch, SB-24.4, SB-24.5 (Substratum), SM-1a, SM-d3, SM-rec, SM-prep, SM-ready (SM, with two `verification/lean/` paragraphs for SM-1a), GR-R17, GR-BD, GR-scr, GR-GSL, GR-A, GR-R25 (GR), MT-rung6 (Methodology), IN-bh (Introduction), CO-gate (Computation), BK-rec (book). Their classes are in `comp/rows.tsv` and `RESULT.md` §4.

## 3. W0

| Paragraph | W0 member |
|-|-|
| `papers/Main.md#334@L750` | 1, ledger item (iii) |
| `papers/Main.md#331@L744` | 2, opening of §4.5 Falsifiability |
| `papers/Substratum.md#45@L94` | 4, Substratum (A2) |
| `book/ch02-substratum.md#8@L18`, `#40@L82` and their FULL mirrors `#303@L654`, `#335@L718` | 4, book (A2) |
| `papers/Methodology.md#64@L140`, `#68@L148` | 5, Methodology §4.4 |
| `papers/Structure.md#63@L136`, `#127@L274`, `#128@L276` | 4, confirmed by the result reviewer |
| `papers/Introduction.md#14@L32` | 1, confirmed by the result reviewer |
| `book/ch02-substratum.md#18@L38` and its FULL mirror `#313@L674` | 4, confirmed by the result reviewer |

Reviewer decision on the W0 candidates: `papers/Structure.md#63@L136`, `#127@L274` and `#128@L276` confirmed as restatements of (A2) (member 4); `#120@L260` rejected (it states the class restriction of Substratum Theorem 23 and offers E1–E4 as empirical motivation) and assigned `Mi:M15`. `papers/Introduction.md#14@L32` and `book/ch02-substratum.md#18@L38` confirmed as restatements of members 1 and 4. Under plan §5 a passage outside the five fixed members enters W0 only on the reviewer's confirmation; `book/ch02-substratum.md#106@L216` was rejected by the reviewer (its content is the emergence of QM and GR; the bijection clause is an aside and restates no member) and is assigned N-mention with its FULL mirror. The motivating Remark after Lemma 3 (W0 member 3) has no paragraph of its own in the trace: its hit paragraph also states the support it offers for (iii) and is assigned to M15, as plan §5 item 3 provides.

## 4. Completeness criteria

`comp/rev4_decide.py` checks them from the files above:

- **T1** holds: the 1,456 hit paragraphs in 45 files are assigned, one assignment each, and the per-file counts equal the `FILE` lines.
- **T2** holds: the 195 identifiers of the REV-III census whose line is `TYPED … cited=true` or `CITED-USES` map to rows (`comp/census_map.tsv`).
- **T3** holds: the 54 rows of REV-DEP §2 map to REV-IV rows or are marked as superseded by a kernel row (`comp/revdep_map.tsv`). Fifteen REV-DEP rows with no other REV-IV row are entered as rows `DEP-*`, unclassified until the premise review.
- **T4** holds: every effective assignment is N, W0, or `Mi`/`S` of a row present in `comp/rows.tsv`.
- **T5** failed at the first sample (four of 72 N assignments misassigned; eight more found by the reviewer's file re-checks) and again at the second (one of 69; six more found by the file re-checks, `papers/GR.md` added to the re-check set). Both results are preserved in `RESULT.md` §12 and the second in `comp/review_T5.tsv`; the corrections of the plan §7 procedure have been applied. `comp/rev4_decide.py` reads `comp/review_T5.tsv`.

## 5. Parallel sources and cross-document findings

Every FULL hit paragraph has a chapter hit paragraph with the same normalized text, so no FULL paragraph differs in claim from its chapter mirror. No finding under plan §7.4.

Cross-document findings (§A.25), reported to the owner and not edited here: `papers/Introduction.md#14@L32` asserts reversibility of nature in the statement of the OI hypothesis, citing Main §1.2, while Main §1.2 at `3bc7a926` states that reversibility of nature's dynamics is not adopted as a postulate. `book/ch02-substratum.md#17@L36` attributes reversibility of the whole carrier to Lemma 3, which gives bijectivity on the eventual image only (stronger mirror of R3-L3). `papers/Structure.md#494@L1081` attributes OI's exact fixed-basis quantum representation to "a classical reversible substratum" (stronger mirror of R3-SDQ, class D). `book/ch01-observation.md#123@L275` and its FULL mirror list "bijective dynamics on the full state" among the modifications that produce the revival (stronger mirror of R3-PI, class C at W4).
