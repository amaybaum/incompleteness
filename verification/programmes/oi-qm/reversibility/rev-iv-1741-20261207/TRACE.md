# REV-IV trace (#1741): corpus-wide trace of posit (iii), plan section 7

**Standing.** Part of the REV-IV research record (`PLAN.md`, `RESULT.md`). Work in progress, not reviewed. The assignments below are the writer's; the result reviewer re-checks every tenth N assignment (T5) and the W0 assignments outside the five fixed members (plan §5).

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
| Mi | 556 |
| S | 163 |
| N-mention | 352 |
| N-obj | 270 |
| N-lit | 92 |
| N-ham | 10 |
| W0 | 13 |
| total | 1,456 |

The 163 S paragraphs define 23 new rows (plan §6.4, Group IV): MX1, MX2, MX5, MX5b (Main), SB-arrow, SB-branch, SB-24.4, SB-24.5 (Substratum), SM-1a, SM-d3, SM-rec, SM-prep, SM-ready (SM, with two `verification/lean/` paragraphs for SM-1a), GR-R17, GR-BD, GR-scr, GR-GSL, GR-A, GR-R25 (GR), MT-rung6 (Methodology), IN-bh (Introduction), CO-gate (Computation), BK-rec (book). Their classes are in `comp/rows.tsv` and `RESULT.md` §4.

## 3. W0

| Paragraph | W0 member |
|-|-|
| `papers/Main.md#334@L750` | 1, ledger item (iii) |
| `papers/Main.md#331@L744` | 2, opening of §4.5 Falsifiability |
| `papers/Substratum.md#45@L94` | 4, Substratum (A2) |
| `book/ch02-substratum.md#8@L18`, `#40@L82` and their FULL mirrors `#303@L654`, `#335@L718` | 4, book (A2) |
| `papers/Methodology.md#64@L140`, `#68@L148` | 5, Methodology §4.4 |
| `papers/Structure.md#63@L136`, `#120@L260`, `#127@L274`, `#128@L276` | 4, by the writer's reading (each restates (A2) as the bijectivity of the update) |

The four Structure paragraphs are not among the five fixed members; under plan §5 they enter W0 only if the reviewer confirms that each restates one of the five. Until then they are listed here as W0 candidates. The motivating Remark after Lemma 3 (W0 member 3) has no paragraph of its own in the trace: its hit paragraph also states the support it offers for (iii) and is assigned to M15, as plan §5 item 3 provides.

## 4. Completeness criteria

`comp/rev4_decide.py` checks them from the files above:

- **T1** holds: the 1,456 hit paragraphs in 45 files are assigned, one assignment each, and the per-file counts equal the `FILE` lines.
- **T2** holds: the 195 identifiers of the REV-III census whose line is `TYPED … cited=true` or `CITED-USES` map to rows (`comp/census_map.tsv`).
- **T3** holds: the 54 rows of REV-DEP §2 map to REV-IV rows or are marked as superseded by a kernel row (`comp/revdep_map.tsv`). Fifteen REV-DEP rows with no other REV-IV row are entered as rows `DEP-*`, unclassified until the premise review.
- **T4** holds: every effective assignment is N, W0, or `Mi`/`S` of a row present in `comp/rows.tsv`.
- **T5** is pending: the reviewer re-checks the 72 sampled N assignments that `comp/rev4_decide.out` lists.

## 5. Parallel sources

Every FULL hit paragraph has a chapter hit paragraph with the same normalized text, so no FULL paragraph differs in claim from its chapter mirror. No finding under plan §7.4.
