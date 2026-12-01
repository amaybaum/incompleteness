# A5 retirement (#1049): independent review of the executed diff

**Standing: the single planned independent review of the executed diff, under the frozen plan and amendment AM-1. Read-only.** It authorizes nothing. The merge needs the owner's separate approval at its exact head (§A.50 item 1; AM-1).

- **Object.** `git diff 046044cd bc93ec6e` on `research/a5-retire-1049-20261201`, which comprises:
  - the frozen plan `046044cd`, sha256 `5e5afa75…` (RETIREMENT-PLAN.md);
  - the execution `31d24c1d`;
  - AM-1 at `bc93ec6e`.
  The history from the plan to the head is linear.
- **Owner records read.**
  - #1049 c.7303624016: freeze at `046044cd`, OQ-A to OQ-D, and the authorization of a minimal AGENTS.md correction.
  - c.7303660972: execution authorized.
  - c.7304168455: AM-1 for D4 and D5, with the D1 to D3 confirmation assigned to this reviewer.
- **Weighed against the owner's five criteria:**
  1. A5 removed completely, without replacement;
  2. neither linearity nor nonlinearity imposed implicitly;
  3. existing results keep their necessary hypotheses;
  4. unrelated results and posits unchanged;
  5. future research not blocked.
- **Method.** Independent checks, sharing no code with the execution:
  - every correction row of the frozen plan, matched by script: each corrected fragment present, each old fragment absent;
  - every Appendix A line mapped from D to the head and its form checked;
  - the chapter and glossary diff compared with the FULL.md diff;
  - the Lean, census and coverage-ledger diffs read in full;
  - corpus-wide re-grep;
  - the gate checks that read these files, run on an exported tree of `bc93ec6e`;
  - spot-checks of the rebuilt `.tex` and `.pdf` files.

## 1. Overall verdict

**ACCEPT after one one-word fix, which needs no further review cycle.**

All five criteria are met. The one defect is a grammar slip that AM-1 introduced while applying its own D4 correction, and fixing it falls within D4's mandate:
- Structure:328 reads "This reading is speculative and have not been worked out in detail."
- It should read "This reading is speculative and has not been worked out in detail."

Once that fix is made and the Structure `.tex`/`.pdf` are rebuilt, the head can go to the owner for merge approval when CI is green.

## 2. Per-item verdicts

| # | Item | Verdict | Note |
|-|-|-|-|
| 1 | Plan fidelity: correction rows | CONFIRM | Every quoted corrected fragment of the frozen plan is present at the head, and every old fragment longer than twelve characters is absent where the plan replaces it. The one script mismatch, verification/README:1672–1673, is a line wrap: "closed under" / "additivity, the kernel predicate `A5`, which gives". The text is identical. |
| 2 | Plan fidelity: Appendix A ranges | CONFIRM | All 73 listed lines were mapped from D to the head. Every F2 line carries "linearity of the update" (Substratum:104 four times, Methodology:345 and 367 twice each, ch04:26 three times). No F1 line carries it. No A5-spanning range survives in the manuscripts. The five K lines of verification/README (924, 934, 1003, 1007, 1029) are byte-identical, and README:923 takes the frozen plan's row. |
| 3 | No edit outside the plan or AM-1 | CONFIRM | The diff touches only files in the plan's scope, the regenerated `.tex`/`.pdf`, the LEDGER (AM-1) and EXECUTION-RECORD.md. RETIREMENT-PLAN.md is unchanged since `046044cd`. Every changed line read belongs to a plan row, an Appendix A form or an AM-1 D4/D5 row. |
| 4 | Mirrors | CONFIRM | The sorted added and removed lines of `book/ch*.md` and `book/glossary.md` (21 added, 25 removed) equal those of FULL.md exactly, with no stray FULL edit. `mirror_check` passes. |
| 5 | Kernel predicates and identifiers; Lean comments only | CONFIRM | No Lean statement, proof or identifier changed. All seven Lean hunks lie inside `/-- … -/` or `/-! … -/` comments. The census changes only notes 739, 993 and 1041, as the plan specifies. JSON line count is unchanged (1753), the file parses, and no anchor was touched. Surviving `A5` uses in README and Lean are the kernel predicate and its theorems. |
| 6 | D1, StochasticInterface address | CONFIRM | The fragment occurs once. With the break kept after "The architecture" (line 115), the text reads "The architecture states no ensemble beyond invariance; additivity (`A5`) is the theorem's hypothesis, so nothing here selects a law and nothing is added." That is the plan's transformation. |
| 7 | D2, line-break fragments | CONFIRM | BackgroundIndependence.lean:50–51 now reads "the singleton-`K` rescalings are the / amplitude-scale freedom of SM §2.7". A6Instantiation.lean:320–321 now reads "… are the / amplitude-scale freedom of SM §2.7, not the internal-index freedom …". Both match the plan's corrected text. |
| 8 | D3, HexLatticeGas "…" span | CONFIRM | The replaced span runs from the bold "a rigorous reversible fluid witness in the A1–A4, ¬A5 class" through "recorded as open.". The new text, "a reversible fluid witness with a non-additive rule, satisfying A1–A4; whether it meets the remaining conditions is open.", is the plan's. Dropping "rigorous" loses nothing, because the preceding clause already says "proved and not assumed". |
| 9 | D4, grammar | REVISE, one word | Every AM-1 D4 row is applied, chapter and FULL identically, and each keeps the scientific meaning. No residual "and A2–A4 and A6", "A2 fail" or "and linearity of the update and" remains. **Structure:328 is meaning-preserving.** After the "For A5" sentence was deleted, one reading remains (the A2 path-integral reading), so "This reading is speculative" is correct. But the verb was left plural. Old "This reading is speculative and have not been worked out in detail." → new "This reading is speculative and has not been worked out in detail." Rebuild `papers/Structure.{tex,pdf}`. **Structure:350, "these are deep ontological choices", is not a defect.** "These" refers forward to the two alternatives the colon introduces ("either … deterministic-bijection structure … or … path-integral / gauge-Yang-Mills structure"), not to the singular "divergence". Leave it. |
| 10 | D5, coverage ledger | CONFIRM | Only `STRUCTURE:P-9.5` and `SUBSTRATUM:T-23` changed, and only `line` and `fingerprint` (645 → 629; 193 → 191). Neither entry has a check: both carry `"checks": []`, `"kernel": "GAP"`, `"delta": "not formalized"`. So no existing check certified the old statement through A5, and none needs re-evaluating. The entries' coverage is "not formalized" both before and after, so there is nothing to downgrade. Against criterion 3: P-9.5 (form 1) is proved because both transformations leave every visible channel unchanged, which uses no linearity, so dropping A5 from its class keeps its hypotheses sufficient. T-23 (form 2) keeps linearity. `coverage_check` passes on the exported head (132 canonical statements). |
| 11 | Re-grep | CONFIRM | Twelve `\bA5\b` mentions survive in `papers/`, `book/` and the READMEs. Six are the U(1)³ anomaly equation (A5) in appendix-b (239, 252, 264) and its FULL mirror (5916, 5929, 5941). Six are the kernel predicate in verification/README (1003, 1007, 1673, 1689, 2290, 2465). Five ranges survive (README 924, 934, 1003, 1007, 1029), all form K and describing audited records; README:923 now dates the condition list to the audit's base. Zero remain for "ledger item (vii)", "(vii)", "linearity (A5)", "A5 (linearity)", "(A5) Linearity", "lives at the substratum", "existing before any trace-out" and "substratum dynamics is locally". The three surviving "linear bijection" hits (Main:328, appendix-b:90, FULL:5767) concern "a general linear bijection" in a model-specific remark, which is legitimate. |
| 12 | Builds | CONFIRM | On the exported head, `staleness_check` passes (13 matched, 0 unstamped): every `.tex` is the build of its `.md`. Text extracted from the PDFs shows the new wording: Main "Fourteen items"; Structure "This reading is speculative"; SM "observer-level update (§4.4) is locally"; FULL "reconstruction theorem (A2–A4, A6". No `.tex` contains a linearity label for A5, and the `a5-linearity` anchor is gone from Structure.tex. Structure §6 keeps 6.6–6.9 as the frozen plan specifies. |
| 13 | Gate checks touching the diff | CONFIRM | On the exported head: `coverage_check`, `staleness_check`, `mirror_check`, `voice_check`, `claims_check` and `duplicate_check` all pass. Lean, legacy-records and V3 steps run in CI. |
| 14 | Hygiene | CONFIRM | EXECUTION-RECORD.md and the added manuscript lines contain no CR, no invisible character and no added `---` line. The record's counts agree with this review's. |

## 3. Against the five criteria

1. **Met.** Ledger item (vii) is removed and the count reads fourteen. Every A5 label, range and "item (vii)" reference in active material is gone, and the remaining "A5" uses are the anomaly label and the kernel predicate. One related item is separate from this diff: the minimal AGENTS.md correction the owner authorized at c.7303624016 is not on this branch and needs its own change.
2. **Met.**
   - No surviving text calls the foundational bijection linear.
   - Item (v)'s system class is "mod-q automata".
   - A6 is scoped to additive link couplings (L5).
   - The gauge stabilizer is placed on the observer-level update.
   - GR keeps its "or with nonlinear evolution" clause.

   One wording note, outside the frozen rows and not a blocker: Main:740's closing summary still says "(xii) restricts no rule", which is less precise than the scoped (xii) clause earlier in the same paragraph. It imposes no linearity or nonlinearity, and any change would need its own amendment.
3. **Met.** Every form-2 site and every "cond" row states linearity where the reconstruction or the wave-equation step uses it. No proof changed.
4. **Met.** No other posit or result changed. Structure §6 numbering is preserved, and the coverage entries changed only their fingerprints.
5. **Met.** Linearity is a stated local hypothesis, and nothing presupposes either answer to the linearity question.

## 4. For the owner

After the Structure:328 fix and the Structure rebuild, the head is ready for merge approval once CI is green on the exact head. No further review cycle is needed: the fix is grammatical, within AM-1 D4, and not a substantive correctness defect.
