# Review of the SQ4 scope correction

**Object.** Commit `eb1d04b78c808341a469f79ef14e4f5fd0cdd63e`; files `AUDIT.md`, `SCOPE-NOTE.md` and `PRESERVATION.md` in `verification/programmes/oi-qm/reconstruction/drafts/sq4-cpm-effects-20261113/`. Compared with `main` at `c6421e3afbcca482073ad90b1cc3a814cfcc0d55`, and for the first two files with `41dd6440343a7e3a4775d5f6ad3e1bc79a5a2841`. The commit adds these three files and changes nothing else.

**Reviewer.** Independent of the writer; read-only.

**Verdict: ACCEPT WITH CHANGES.** The counterexample to OA-2 Theorem E(b) and Corollary E1 is correct in the readings named, and the corrected statements are provable. Twelve changes are required. The most important are:

- `PRESERVATION.md` claims more about OA-3 N4.3/N4.4 than `AUDIT.md` proves (finding 1).
- (H4′) and the excluded-label set need their exact meaning stated (findings 5 and 6).
- `SCOPE-NOTE.md` misses current statements in listed records, one of which uses E1 as a "shown necessary" condition (finding 7).

OA1, OA2 and OA3 below mean the r4 reports of OA-1, OA-2 and OA-3.

## What was checked and how

**1. Mathematics.** I read the hypotheses and conventions in the three r4 reports and re-derived CX-1 and its two variants by hand. I also wrote a small exact script (standard library, integer and rational arithmetic; not retained). For each finite instance and horizon it computed whether (H4) and (H4′) hold, the number of distinct record points, the rank of the single-tick effects, and whether `A ∼ B`. It checked additivity and bijectivity on all 16 configurations.

| Instance | Horizons run | Result |
|---|---|---|
| CX-1 | 0–9 | `T = 2`: literal (H4) holds, (H4′) fails, 4 distinct records (so (SP) holds), effect rank 3, `A ∼ B`. `T = 3`: rank 4, `A` and `B` separated. For `T ≥ 4` see finding 2 |
| Settings-only | 0–9 | (H4) holds at every horizon. Effect rank 3 with `A ∼ B` on 4 distinct label-free records only at `T = 2`; rank 4 from `T = 3` |
| Static labels | 0–6 | (H4) holds at every horizon; (H4′) fails and effect rank is 3 with `A ∼ B` at every `T ≥ 1`. The rule has period 2, so this covers all horizons |

Confirmed by hand:

- **No noncontextual model.** `[u = 0]` and `[v = 0]` are 0 or 1 on the four point preparations, so the four ontic supports are pairwise disjoint. `A ∼ B` with convex-linearity then equates two mixtures with disjoint supports, which is impossible.
- **Corrected E(b).** Under (H4′), with the quantifier of finding 5, the joint indicators of the label-free record are functions of the available latest read. Step 4 follows. Step 5 follows from (SP) for that record. Under ensemble-conditioned heralds, closure supplies the same indicators without (H4). Heralded effects held in non-label cells are covered.
- **(SP).** Passing from the full to the label-free record is a coordinate projection. Its pushforward is linear and maps `ℝ^U` onto `ℝ^{U′}`, with `U′` the projected support, so spanning is inherited.
- **Corrected E1.** The generalized form and its contrapositive follow from the same proof.
- **General (H4) remark.** If held, unchanged label cells determine the initial configuration, literal (H4) holds at every horizon. The files correctly say this alone does not give a gbit.
- **`Z₀`-typing witness, and SP not implying SEP.** Both are correct.

**2. Direction and strength.** No implication is displayed as an equivalence. I read the full difference from `41dd6440`. §2.1's instances and §2.2's statements are unchanged apart from status wording. The new §1 wording introduces findings 3 and 4. The disposition changed from "tentative" to "yes", which is supported for the label-free typing of `Z₀`; for retention in OA-3 see finding 1.

**3. Sources.**

- All ten blobs in `SCOPE-NOTE.md` match `c6421e3a`. Every quotation was matched automatically at its stated lines, up to line wrapping, except records 2 (:71–73) and 8, which carry no quotation in the note. Record 8's sentence was not compared separately.
- Every pin in the last table was found by blob or SHA-256 in the files named.
- The blobs `AUDIT.md` gives for the three r4 reports are right.
- I searched the verification records and manuscripts by name and by paraphrase. No tenth-plus-one *file* states the results as its own finding, but listed files contain unlisted statements (finding 7).
- Theorem S may be excluded: it has its own hypotheses, its step 2 uses no label cell (OA3:329–330), and it does not rest on E(b). Finding 6 affects the wording of the reason.
- No match for OA-1, OA-2, OA-3, C-PM or simplex embedding occurs in the eleven manuscripts searched or in the consolidated book (count only).

**4. Ledger items.** Correct. At `c3b5f37a`, Main:724 lists (ii) total finiteness and (vii) linearity. At `c6421e3a`, Main:779 lists neither, and lists (xiii) and (xiv). Calling finite `S` and (H1) hypotheses rather than listed posits is right.

**5. Off-`main` references.** I read the cited passages of P0 r3 at `2a9f10ba`. `AUDIT.md` reports them accurately and does not use them. Two classification problems remain (findings 8 and 10).

**6. Decisions.** I read #1169 comment 6894115930 and #1277 comments 6894228476 and 6894425720. The quotations, dates and review verdicts in `PRESERVATION.md` agree with them.

## Required findings

**1. N4.3/N4.4 are said to be refuted; `AUDIT.md` does not show that.** `PRESERVATION.md:5–6` says a counterexample meets the hypotheses of E(b), E1 *and N4.3/N4.4* "literally while the conclusion fails".

- N4.3 assumes the heralded composites are available. In CX-1 they are not, as `AUDIT.md:80` says, so CX-1 does not meet N4.3's hypothesis. `AUDIT.md:82` also calls this a dependency gap.
- OA-3 itself says that under held-at-use typing N4.3's effects need "an MP-0b-type retention convention" (OA3:411–413, :740–741). `AUDIT.md` does not report this. What N4.3 and N4.4 leave unstated is the label-free typing.

*Fix, `PRESERVATION.md:5–6`:* "OA-2 Theorem E(b) and Corollary E1 are stated on `main` with hypotheses that a counterexample meets literally, in the readings named below, while the conclusion fails. OA-3 N4.3 step 4 and N4.4 use joint indicators of a record that includes label cells, without stating that these must be excluded; the counterexample does not refute them."

*Fix, `AUDIT.md:75`, add at the end:* "OA-3 does state that, under this typing, N4.3's effects need an MP-0b-type retention convention (OA3:411–413, :740–741). Such retention of the non-label record gives (H4′), so what N4.3 leaves unstated is the label-free typing."

*Fix, `AUDIT.md:94`, replace the third sentence:* "Under held-at-use herald typing E(b) also needs the access hypothesis (H4′), which is not derived; N4.3 needs it too, and OA-3 states a retention convention of that type."

**2. The claim "at `T ≥ 4`, (H4) fails" is false under the literal reading.** `AUDIT.md:55`. (H4) speaks of "the held record at the latest read". CX-1 has period 4. At `T = 4` and `5` (H4) fails, but at `T = 6`, `V(6) = (b, a + b)` determines everything and (H4) holds again; the same is true at `T = 7`. No conclusion changes, because `r(3) = a` separates `A` from `B` from `T = 3` on.

*Fix:* "at `T = 3`, `r(3) = a` separates `A` from `B`, and so at every later horizon; (H4) fails at `T = 4` and `5` and, if required at every read within the horizon, at every `T ≥ 4`."

**3. §1 offers SEP itself as a condition that implies SEP.** `AUDIT.md:22`. "The admitted effects separate the differences of the reachable laws" is SEP restated. Also, a full-rank effect matrix needs no mixture closure.

*Fix, replace the last two sentences:* "What carries content is a checkable condition that implies it: that the effect-evaluation map is injective on `W`. An effect matrix on `U` of rank `|U|` suffices. If `P` is closed under mixtures and the unit effect is admitted, injectivity on `W` is equivalent to SEP; otherwise it is only shown sufficient."

(For the equivalence: a kernel element of `W` has total mass zero by the unit effect, so it is a multiple of a difference of two laws in `P`, which SEP makes zero.)

**4. LF implies SEP only for the label-free `Z₀`.** `AUDIT.md:26`. The edit dropped the qualifier "for the appropriate label-free ontic variable". Without it the statement is contradicted by the typing witness at `AUDIT.md:33`.

*Fix, replace the first sentence:* "One condition that implies SEP, when `Z₀` is the setting-translated record of exactly these reads, is **label-free joint retention (LF)**: all the measurement-stage records that make up `Z₀` are jointly held in cells that hold no preparation-stage label."

**5. (H4′) lacks its quantifier.** `AUDIT.md:64`, `SCOPE-NOTE.md:35–37`. Read separately for each preparation, "determines" is trivially true for point preparations, CX-1 included. The proof needs one function for all preparations.

*Fix in both files, after "determines every earlier available read":* ", by one function that is the same for all admitted preparations and may depend only on the measurement setting."

**6. The excluded-label set is defined by cell, but OA-3 excludes herald records by cell and tick.** `AUDIT.md:16, :63`; `SCOPE-NOTE.md:30–33, :59–60`.

- The files exclude every cell that serves as a label, herald cells included, at all ticks. OA-3 keeps later reads of a heralded cell as effects ("the herald cells are past `V` contents", OA3:429). For a one-cell observer with heralded preparations, `Z^{lf}` would be empty. Theorem S heralds on all its held sites and then reads the same sites, so it too relies on typing by tick.
- "N4.3 holds" is therefore shown for a smaller effect class than OA-3's. The proof is unchanged if labels are typed by cell and tick.
- The convention also limits CX-1, and the list of readings in which CX-1 is classical omits this.

*Fix, `AUDIT.md:16` (and correspondingly `:63` and `SCOPE-NOTE.md:30–33`), add:* "The set consists of pairs (cell, tick): setting and coin cells at every tick, and herald records at the ticks at which they are read. `Z^{lf}` is the record restricted to pairs outside it."

*Fix, `AUDIT.md:57`, add to the readings:* "Exclusion by record rather than by cell: if `r(1)` counts as a held non-label record because `V(2)` determines it, or if `ℓ` is excluded only at the preparation tick, the joint indicator is available."

*Fix, `SCOPE-NOTE.md:60`, add:* "Its label exclusion is by tick (OA3:329–330), and under held-at-use typing it assumes MP-0b-type retention (OA3:411–414)."

**7. Current statements missing from listed records.** `SCOPE-NOTE.md:80–146`.

- **Record 6, `SYNTHESIS-r3.md`** (most important): row 3d at :254, in a table labelled "shown necessary per sub-row" (:246), gives E1 as the proof of a necessary condition for any rule under (H4), (SP) and (xiv). Also :218–219 ("with (V-ii-H) Theorem E(b) holds without (H4)"), :302–306, :500–501 and :566–570.
- **Record 5, `LEDGER-r9.md`:** :919 states the result again ("under A5's affine class and named observer hypotheses the prepare–measure fragment is simplex-embeddable"). :963 cites E(b) as an obstruction within the affine class.
- **Record 10, `TUNE-1-STEP3A-r3.md`:** :759–761 states E1 as "the relevant necessary condition". Also :212, :576–578, :610–611 (N4.3), :946–947 and :1019–1020.
- **Record 3, `OA-3-REPORT-r4.md`:** restated at :80–84, :533, :564–566 and :630–631.

*Fix:* add these lines under their records. For record 6 add: "Row 3d is supported as a necessary condition only with (H4′) for (H4) and a label-free record, or under ensemble-conditioned heralds." If another writer's search finds further restatements, the list should say it is of the main statements rather than of every one.

**8. An off-`main` result is asserted as true.** `SCOPE-NOTE.md:114`: ":610 holds of N8.2(b)". The support is P0, off `main`, while `AUDIT.md:87` says the audit neither uses nor checks it. As written this is support off `main` (§A.42 item 8).

*Fix:* ":610 reports P0 (off `main`) on N8.2(b) only; that report is not checked here."

**9. The gap table is incomplete, and one sentence about the Issue is not true now.** `PRESERVATION.md:44–51`.

- Missing obligations: the scope of N4.3/N4.4 (`AUDIT.md` §3), the scope readings in `SCOPE-NOTE.md`, and whether native R-lin/(xiii) rules reach a CX-1 configuration, which `AUDIT.md:101` lists as open.
- `PRESERVATION.md:51` says "The accountable Issue lists these as open". The text of #1169 does not mention SQ4, CX-1, E(b) or #1277. Its comments record the audit and the decision, but I found no list of these four obligations.

*Fix:* add three rows. (a) "N4.3 and N4.4 at the scope of `AUDIT.md` §3 | written argument; reviews below | #1169 | a retained independent proof check, or a kernel proof." (b) "Scope readings of the ten records | quotations and blobs checked in review | #1169 | re-check if a listed record is superseded." (c) "Whether R-lin with (xiii) reaches a CX-1 configuration | open | #1169 | a proof or an explicit instance for the actual rules." Then either add the list to #1169 before landing or replace :51 with "#1169 is the accountable Issue. This table authorizes no work (§A.45 rule 3)."

**10. Off-`main` references are not all classified, and one decision has no locator.** `PRESERVATION.md:69` says `AUDIT.md` §6 "classifies each one".

- §6 omits #1277 comment 6894425720 and the reviewed commits `e14780ef`, `c350920c`, `aa23f214` and `41dd6440`.
- The approval of 27 December 2026 (`PRESERVATION.md:10–11`) is quoted without a record. I found none on #1277, nor among the #1169 comments that mention #1277.

*Fix:* add to the `AUDIT.md` §6 table: "#1277 comment 6894425720 and the reviewed commits named in `PRESERVATION.md` | record of the earlier reviews | **provenance**; no statement rests on them", and "Owner approval of 27 December 2026 | authority to prepare the record | **provenance**". Record that approval in a comment and cite its id, author and time. The merge needs its own recorded decision (§A.46 item 8).

**11. §3 still reads as an open request to a reviewer.** `AUDIT.md:75, :77–79, :82` ("the missing typed step to examine", "If a reviewer exhibits…", "the reviewer must classify them"), while :80 and :94 give the answer.

*Fix:* replace :77–78 with: "Step 4 needs these composites to be C-PM effects with label reads excluded. Under ensemble-conditioned heralds closure supplies them; under held-at-use heralds (H4′) does. Without such a condition step 4 is not proved. Step 5 still uses (SP) on the state side." In :75 replace "The **missing typed step to examine** is whether" with "The step that is not typed is whether". In :79 replace "requires the same check of" with "depends in the same way on". In :82 delete the last sentence.

**12. Wrong line reference.** `AUDIT.md:8` cites OA2:224–227 for closure. In r4 those lines open section N1; Lemma 1 (closure) is at OA2:231–234, as `AUDIT.md:55` has it. The old numbers are r3's.

*Fix:* "231–234 (closure)".

## Optional findings

**13.** `SCOPE-NOTE.md:18, :47, :60` uses OA1, OA2 and OA3 without defining them, and `AUDIT.md:33–34` uses OA1 before §6 defines it. Define all three once near the top of each file. Note there that OA-1's accepted text is r5 and that r4 is cited because OA-2 and OA-3 cite its lines.

**14.** `SCOPE-NOTE.md:20–21` calls CX-1 "classical" under C-PM′. Under C-PM′ the instance is not admitted, since `ℓ` stays in reach. Suggested: "It is classical under ensemble-conditioned heralds, MP-0b retention of the non-label record and role-typed labels, and is not admitted under C-PM′." `AUDIT.md:57` needs the same change.

**15.** `AUDIT.md:59` and `SCOPE-NOTE.md:27–28`: "role-typed labels do not restore literal (H4)" is misleading, because literal (H4) holds in the witness. Suggested: "role-typed labels do not make literal (H4) sufficient in general."

**16.** `AUDIT.md:40`: say how the hidden value `x = a` is selected, for example "`x` is a second, hidden setting cell, declared in the initial law". The settings-only variant already covers a reader who objects to this.

**17.** Two other current records mention the result in passing and could be named in `SCOPE-NOTE.md:56–60`: `native-apparatus-source-20261113/EVIDENCE.md:28` ("affine simplex conclusion needs all listed assumptions") and `drafts/bell-ladder-20261113/NOTES-r3.md:76–78` (lists E(b) among affine-class classicality results).

**18.** `PRESERVATION.md:6–7`, "No record on `main` states this", is true of the counterexample. It would help to add that `SYNTHESIS-r3.md` T5 (:606–611) already records the unstated presumption.

## Conditions for preservation (§A.46 item 8)

- The result is substantive and not already on `main`.
- The limits are stated honestly: hand derivations, nothing established, the gbit imposed by a label convention, no claim about physical observers or OI's own rules.
- With the required changes the scope, gaps and references would be complete. The recorded owner decision authorizing the merge remains outstanding.

## Limits of this review

- This is evidence of review, not a kernel proof or a retained computation. The script is not in the repository, so the first gap in `PRESERVATION.md` stays open.
- The general statements of `AUDIT.md` §2.2 and §3 were checked by hand only. The script covers the finite instances and single-tick effects at the horizons listed.
- I did not recheck Theorem E(a), Proposition B, Theorem S or the cited literature; I used them as the source reports state them.
- I did not judge which herald typing is right, whether (H4′) can be derived, or whether native rules reach a CX-1 configuration.
- The texts of the three earlier reviews are not available; I read only their summary. I did not read review 5892912758 on #1268, or P0 beyond the cited passages.
- The search used names and paraphrases over text files, so a record using quite different wording could be missed. `papers/Juno.md`, book chapter 8 and the neutrino files were not read and are outside my check that no manuscript cites these results; the consolidated book was searched by match count only.
- No CI run was inspected. Locally only the artifact-placement check was run, and it passed.
