## Independent review: A1-EXIT final regression audit (#1468), head `b05c918c`

**Verdict: ACCEPT WITH NITS.**

I re-ran every command in the recipe, and each summary, token list, edit list and count matches the report exactly. The spot checks of §3.1 hold up. I found no physical prediction or empirical comparison that changes without a cited justification. The nits below ask for one more row in §3.1, the reasoning behind one sentence, a listing in §7 and a sturdier key in delta.py. None calls for a new mechanism.

I made no GitHub or repository writes. I fetched `audit/a1exit-regression-20261127` and `pull/1477/head` (`4c79be64`). The tools ran from copies under a local work directory, pointed at the clone's git directory. `git archive` gives empty output for `verification/audits/`, which is marked `export-ignore` in `.gitattributes`, so I extracted those files with `git show`.

### What I re-ran
- **Blobs.** `edits.json` = `ec384fdf…`; `edits_check.py` = `1153e039…`.
- **Baseline check.** `baseline.py check`: PASS, sha256 `2db7832d…88c8`.
- **Layer S** (`baseline.py --compare 53c6601a`). Summary identical to §2: 19/15/93/90/0/0/4/12/25/25/2984/12.
- **Layer R at H** (`delta.py --rev 53c6601a`).
  - 301 edits, all 301 applied.
  - Tokens lost: exactly `Substratum.md {'4':1}`, `glossary.md {'10^122':1}`, `FULL.md {'10^122':1}`, 3 in total.
  - Ten `edit` lines: D022, D026, D068, D120, D121, D232, D235, D236, D363, D364. These are the nine number-changing edits plus D068, which is the only table hit (class "other").
  - `edits touching a prediction or status table row: 0`.
- **Integrated** (`baseline.py --compare-tree` on the edited tree). Summary identical to §2: 34/30/244/1043/0/0/16/52/55/53/2777/16.
  - Of 709 C-TAB rows, exactly 3 change: M:742, Str:320 and Str:1224.
  - Exactly 16 entries are removed, and Sub:92 is the only C-PROSE one.
- **Layer R at `main`** (`delta.py --rev d7794dc9 --prev-edits <same edits.json>`).
  - 291 applied; 10 not applicable: D184, D185, D255, D256, D366, D369, D375, D376, D385, D386.
  - The rest of the output is identical to H, and the added, removed and changed lists are empty.
- **Per-file token comparisons** (my own script, using the extractor's `parse_numbers`).
  - Pin → H (Layer S) loses 0 tokens.
  - Pin → integrated tree loses exactly the same 3.
  - H → `main` (non-A1 drift) loses 0.
- **Ranges.**
  - The merges in `1c7eedc4..53c6601a` outside the A1-exit list (#1471, #1476, #1481, #1484, #1533, #1537) touch no `papers/*.md` or `book/*.md`.
  - `53c6601a..d7794dc9`: 21 commits and 16 `.md` files, as §1 states.

### Findings

1. **§2 and §7 numbers: confirmed.** The three lost tokens, "0 edits touching a prediction or status table row" and the ten not-applicable edits all reproduce. None of the ten appears among the number-changing or table-touching edits at H, so the §7 statement about them holds.

2. **§3.1 justifications: confirmed on every row I checked.**
   - **M:742.** The word diff is exactly the stated carrier-class change, with the added hypothesis "given P-indivisible populations". The status stays "Proved". It is a theorem's scope, cited to R6 and S2-B.
   - **Str:1224.** Adds "on a finite representative".
   - **Str:320 (D068).** `| A1 (finiteness) |` → `| Finiteness |`; the reason field cites X-46.
   - **D232.** The bound survives at Sub:268 (i) in the edited tree: "$\le e^{S_\partial}$, with $S_\partial=A/4$". H-BD survives at Sub:268 (ii).
   - **D235/D236.** $10^{122}$ survives at ch07 C3 ($N_H$) and in the FULL mirror. It was a motivation for A1, not a prediction.
   - **D022/D120/D121/D026.** Theorem 23's scope; the reasons cite X-45, X-42 and §31 with the owner record.
   - **D363/D364.** Theorem 24(iii) narrowed to bijective factors, with the channel identity kept as an extension.
   - **D040–D042, D164, D165.** "(A1)" becomes the same condition written out ("finite total system"). This is correctly classified as renaming a carried condition.

3. **Nit: §3.1 does not list the "value changed" entries individually.** There are 12 in Layer S and 16 integrated. Most are the lattice notation the row mentions (ℤ³, $2\mathbb Z^3$, $\mathbb Z^3/P$ at FULL:1406, :4753, :4957, :5268 and mirrors, SM:222, SM:539), but two are not:
   - **SM:543** adds a hypothesis to Theorem 13: nonzero diagonal entries for a site-diagonal hidden block, or bounded invertibility of the hidden block on $\ell^2$ (S2-A amendment 4).
   - **Sub:266** extends the proof of Theorem 24(iii) to classical factors (S2-B/R6).

   Both are theorem conditions or proofs, not predictions, and every SM §7.6 row is unchanged. "Except the lattice notation above" undercounts them, though. Please add one row naming SM:543 and Sub:266 with their justifications.

4. **The classification rule is applied as written. No prediction change hides in the "label changed" entries.**
   - I diffed all 67 integrated C-PROSE entries that are "label changed" or "value changed + label changed". Every change is one of:
     - a scope word ("for a finite substratum", "of a finite $\mathcal C_H$", "on a finite representative");
     - an A1 identifier replaced by the condition it named (A1–A6 → finiteness/A2–A6);
     - the printed (NR)/(IP)/(IL) qualifications;
     - lattice-topology wording (ℤ³ in place of "topologically trivial ℝ³"), which carries no empirical comparison;
     - the X-63 restatements at M:764 and Sub:407.
   - None changes a number, unit, uncertainty or comparison with data.
   - Separately, I ran the extractor's label vocabulary over each of the 301 edits' old and new text; 99 edits change status terms.
     - I read the riskiest: D004, D012, D152, D200, D224, D229 and D230.
     - D230 drops "an empirically motivated reconstruction" from the physical reading of the characterization theorem. That is an interpretive identification with a finite substratum, removed under X-00. It is not an empirical comparison.

5. **X-48 reading: accurate.**
   - **The Proposition (M:568)** is a statement about a single realization with N < ∞ configurations.
   - **"Without A1".** The report says the obstruction does not apply to an infinite carrier and that whether the exact continuum theory is realized is open, neither excluded nor established. That is neither stronger nor weaker than the sites support.
   - **The quoted scope phrases** at M:362, :572, :592, :610, :784, Sub:533 and Intro:135–137 match the text at `main`.
   - **Nit, the observation.** Ledger row X-48 names M:358 (= M:362) and M:780 (= M:784) among the sites that "must state that scope". So "the ledger's X-48 correction is therefore met by the existing text" should give the reason for each of the two clauses.
     - M:362, "forces any literal continuum-QM endpoint beyond one fixed finite carrier into a compatible closure/limit", is the closer case. The obstruction establishes only "beyond one fixed finite carrier". "Closure/limit" is accurate only if a realization on an infinite carrier counts as the closure of its finite regions.
   - **I agree it stays an observation rather than a finding**, for four reasons:
     - the clause is unchanged since the pin (it was M:358 there), so neither layer introduced it;
     - it carries no prediction or comparison;
     - it is already scoped "beyond one fixed finite carrier";
     - it does not clearly fit PLAN finding 3.
   - M:784's last clause describes the finite-resolution description, and its "does not require an ontically infinite carrier" is cardinality-neutral.
   - Please also list the two clauses in §7 ("Recorded for the owner"), so the owner sees them before the A1 posit is deleted. At present they appear only in §4.

6. **X-47 table: dependence readings correct.** I checked SM:645, :756, :765, :801, :1138, :1140 and :1267 at `main`.
   - The $m_b/m_\tau$ match is quoted at L = 32; the ~0.7σ figure is an L → ∞ extrapolation; finite-volume systematics are stated as not exhaustively quantified.
   - SM:1140's "converges" rests on three finite-L values.
   - SM:801 generalizes a phase statement from L = 2–8.
   - SM:1138's L → ∞ statement concerns a free-field sum.
   - The report correctly records SM:1140 and SM:801 as pre-existing wording, not A1-exit regressions.

7. **§8 is sufficient and genuinely a delta.**
   - It reads only added or changed edits, requires the not-applicable list to be empty, holds the token loss at exactly 3 unless an edit explains a difference, keeps the table-row count at 0, and reads directly any changed file that carries no edit.
   - Running `--prev-edits` against the identical file printed empty lists, which confirms the mechanism.
   - Skipping `--compare-tree` unless a table row or token changes is proportionate, since tables and tokens are what decide the verdict.
   - **Nit.** The change key in `delta.py` is `(file, old, new, old_step2, new_step2)`, which matches what `edits_check.variant` reads at `4c79be64`. If the final plan carries a re-cut of the ten not-applicable edits in a new field that `variant` reads, the key will not see the change. Either compare the whole edit record minus `reason`, or state in §8 that the key must cover every field the final `variant` reads.

8. **Tracing (§9): correct.**
   - `edits.json` and `edits_check.py` are not on `main`. They are properly classed as support off `main` (a gap) that closes when #1477's record lands, with this record landing with it or after it.
   - `f10195d4` is not an ancestor of `main` (branch `design/a1-minimum-path-20261127`). It is correctly classed as provenance, since necessity rests on the quoted requirement 6 and DP-1.
   - `1c7eedc4`, `53c6601a` and `d7794dc9` are ancestors of `main`.
   - `baseline.py` and the ledger are on `main`.

9. **Outside this audit's scope; no action needed.** At H, D255 changes "six structural properties" to "five" in ch09:104, while ch19:198 and its FULL mirror still say "six". The extractor cannot see word-numbers. At `main` the point is moot: D255 does not apply there (it is among the ten), and #1588 has already rewritten both sites. It is a §A.30 count matter for #1477's re-cut, not a prediction.

The verdict holds for H and for the 291 edits that apply at `main`, subject to §8 at the final H.
