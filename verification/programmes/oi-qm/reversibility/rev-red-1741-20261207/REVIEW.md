## REV-RED result review (#1741), head 3a989f730c435a50a3a3f0800d817ba75c1d0119: ACCEPT WITH FIXES

All the fixes are minor wording changes to RESULT.md. No kernel statement, control or verdict needs to change. I made no GitHub writes or pushes. The container restart lost nothing: my scratch directory and replay outputs were intact, and I re-checked them after the restart. About 1.4 GB of disk is free.

### Replay
- **Lean, my own replay:** I ran the recipe on plain lean v4.33.0, using OIBridge oleans from leanenv. The OIBridge tree is unchanged between `4a2c1d9b` and the head.
  - All six files exit 0 with no warnings or errors.
  - The InterventionNecessity, InterventionRealization and ReducedAgreement outputs match the committed `.out` files byte for byte.
  - `ReducedAgreement.lean` has 817 lines, contains no `sorry`, `admit`, `native_decide`, `axiom` or `set_option`, and has 60 `#print axioms` lines. The 51 / 3 / 3 / 1 / 2 split in RESULT §1 is correct, and every line stays within `propext`, `Classical.choice`, `Quot.sound`.
  - All SHA-256 values in RESULT §1 match.
- **Enumeration:** `python3 -I red_enum.py` exits 0 (6 min 3 s), its output matches `comp/red_enum.out` byte for byte, and the last line reads "controls green". The 𝔈_reset lines do equal the 𝔈_perm lines.
- **PLAN.md** equals #1741 comment 7474056604 from its `# L4 unit plan` heading onward, without the footer; the only difference is a trailing newline. The two authorization comments say what the Standing paragraph quotes, with the same authors and times.

### Checks (2)–(6)
- **(2) Theorem statements.**
  - L1 `matches_of_transient` holds for any τ, as claimed.
  - `fr_reduced_agreement` proves everything L2 claims: Red, Rec, E2, full support, ¬G, ¬W2s, TM in all three families, TreeSep at depth 8 in 𝔈_perm and 𝔈_reset, and one restriction matching at every K in all three families. `not_red_matches_imp_bijective` and its ∀K∃φ variant are sound.
  - L3 `statCond_all_of_oneStep` (any τ) and `statCond_all_not_sufficient` are as claimed.
  - L4 has a separate witness for each direction (§A.34), and `bijective_iff_treeStat` names them.
  - `treeSep_of_red` carries the identity-letter hypothesis `he`. This is disclosed in §3, §6.1, §8.3 and §9. No verdict uses the plan's stronger version: `fr`'s TreeSep comes from `treeSep_of_words` by `decide`, and L4s is enumeration. Both intervened alphabets contain the identity letter 0 (`permτ 0 = id`, `resetτ 0 = id`), so the extra hypothesis costs nothing in 𝔈_perm and 𝔈_reset. The record should say so (fix 2).
- **(3) Verdicts and controls.** The verdicts follow the plan's templates over green controls. On the Q-forced bullet, the writer's reading is right. Read literally, "Otherwise Undecided" contradicts the preregistered L1 ∧ L2 template, which fires and answers Q negatively within its scope. The plan's §6 labels L2 "impossibility of the implication", so the Q-forced bullet is the template for the positive branch only. The conflict is disclosed in §9. The controls are not vacuous: each named model has a predicate that can fail, the hidden merge, `fr` and the six-state map are failing cases, R1 replays REV-OBS's tally, and CS checks the C helper against Python on a sample.
- **(4) The paper step.** The verdict's "(one step paper)" is the template wording and is accurate. However, §3's "Layer: kernel-checked for every row" sits next to it, and the record does not say which parts of the menu sentence are kernel-checked and which are paper. Fix 1 adds that.
- **(5) NEW and the §A.42 trace.**
  - NEW is justified: the result answers REV-OBS §8 item 7 with a kernel countermodel and a general mechanism, and it refutes an extrapolation of the |H| ≤ 3 tally. But Main §1.2's Remark already restricts to the eventual image and asks for a correspondence, so the record should say whose assumption is exposed (fix 3).
  - The §A.42 item 8 table is correct. `cc82efdc`, `98fe7c7e` and `6944afc7` are all off `main` (I checked ancestry against origin/main `2f8544bb`) and are correctly listed as support off `main`, landing only with or after this record.
- **(6) Voice.** `chk.py` returns OK. One sentence in §7 (d) is garbled (fix 4).

### Fixes, ranked (exact old → new in RESULT.md)

1. **§5, after the L1 ∧ L2 bullet (layer of the menu sentence).** Old:
   `stronger menu condition.\n- **L2's matching kernel-closed.**`
   New:
   `stronger menu condition. Layers of the second sentence: the step from agreement at every horizon to equal \`Γ_t\` is paper (REV-OBS §5.3); NR of the bijection and NR ⇒ FI∞ ∧ W4 are kernel (REV-OBS, REV-MIN); "no stronger" is \`fr\`'s ¬W2s and ¬G (\`fr_facts\`, kernel) with REV-MIN's menu order.\n- **L2's matching kernel-closed.**`

2. **§6 item 1 (the identity letter is harmless in the intervened families).** Old:
   `the statement without it is not decided here.`
   New:
   `the statement without it is not decided here. Letter \`0\` acts as the identity in both \`𝔈_perm\` and \`𝔈_reset\`, so the added hypothesis holds in both intervened families; no verdict uses \`treeSep_of_red\` (\`fr\`'s tree-separation is \`treeSep_of_words\`).`

3. **§7, first paragraph (L1's scope and whose assumption is exposed).**
   - Old: `is indistinguishable at every horizon in every family from its restriction. Hidden assumption exposed: that reducedness`
   - New: `is indistinguishable at every horizon from its restriction in every family in which it satisfies TM (passive TM implies TM for every alphabet). Hidden assumption exposed, suggested by REV-OBS's 642-member datum at |H| ≤ 3: that reducedness`

4. **§7 (d) (garbled sentence).** Old:
   `and the same visible maps, the scope ledger (iii) cites.`
   New:
   `and the same visible maps, the scope that ledger item (iii) cites.`

5. **§7 assumption-watch marker (label the paper bound).** Old:
   `Red bounds \`|H|\` by \`|H_E|^{|V|}\` under TM, not by \`|H_E|\`.`
   New:
   `Red bounds \`|H|\` by \`|H_E|^{|V|}\` under TM, not by \`|H_E|\` (§6 item 5, paper).`

6. **Standing, support off `main` (the import list is not exhaustive).** It omits, for example, `six_e2_red_rec`, `uniformReal_full`, `law_eq_cnt_div` and `sum_cnt_eq_card`. Old:
   `\`InterventionRealization.lean\` (\`run\`,`
   New:
   `\`InterventionRealization.lean\` (among them \`run\`,`

Once this review is recorded, the Standing sentence "has not been performed" and open item §8.7 need updating.

Replay outputs are in [local path redacted]: `lean.log`, the `logs/` and `comp/` folders, and the detached worktree `wt` at the head.