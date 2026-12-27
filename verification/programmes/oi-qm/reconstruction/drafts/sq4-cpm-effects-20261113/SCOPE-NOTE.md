# Scope of OA-2 E(b) and E1 in records on `main`: citing note for Finding CX-1

**Standing.** A citing note for ten records on `main` that state OA-2 Theorem E(b), Corollary E1
or OA-3 N4.3/N4.4. None of the ten is edited: each is pinned by blob or SHA-256 in another
record. The note states the scope at which their statements are supported. The statements below are
hand derivations [W]. `PRESERVATION.md` in this directory states the authority, the reviews and the
open gaps.

SQ4 is a proof-dependency audit. It is not a refutation of OA-2 or OA-3 at the scope stated here,
and not a physical no-go. No manuscript or book text cites E(b), E1, C-PM or OA-2, so no manuscript
is affected.

OA1, OA2 and OA3 are `oa-1-20261112/OA-1-REPORT-r4.md`, `oa-2-20261112/OA-2-REPORT-r4.md` and
`oa-3-20261112/OA-3-REPORT-r4.md`. OA-1's accepted text is r5; r4 is cited because OA-2 and OA-3 cite
its lines.

## Finding CX-1 and the supported scope

**CX-1** (`AUDIT.md` §2.1, this directory). The rule `M(x, w, ℓ, r) = (x, x + r, ℓ, w + ℓ)` over `F₂`,
with `x, w ∈ H`, `ℓ, r ∈ V`, `ℓ` the preparation's setting cell and horizon `T = 2`, meets (H1), H-AR,
(H3), (H4) as written at OA2:502, (xiv), (SP) and C-PM. Under held-at-use herald typing (OA1:127, :131)
or the single-tick effect class (OA2:107–108), its prepare–measure fragment has no
preparation-noncontextual model: the earlier record value is held at the latest read only in the label
cell `ℓ`, which C-PM excludes from effects. It is classical under ensemble-conditioned heralds, under
MP-0b retention of the non-label record and under role-typed labels, and it is not admitted under
C-PM′; `AUDIT.md` §2.1 gives one further reading. Its gbit is imposed by the cell-typed label
convention; it is not a nonclassicality witness. Literal (H4) is also met with no label routing,
through static held label cells alone (`AUDIT.md` §2.1, Bearing): when label cells that `φ` leaves
unchanged determine the initial configuration, literal (H4) holds at every horizon, since the initial
configuration determines every later read, and the witness's gbit (`AUDIT.md` §2.1) arises under
cell-typed and role-typed labels alike. Only the witness is shown to yield a gbit. Role-typed labels
therefore do not make literal (H4) sufficient in general.

**Supported scope** (`AUDIT.md` §2.2). Write `Z^{lf}` for the held records restricted to the (cell,
tick) pairs outside one fixed label set for the whole fragment: the setting and coin cells of its
admitted preparations at every tick, and their herald records at the ticks at which they are read. Put
`Z₀ := Z^{lf} − H_c^{lf} c`; `Z^{lf}`, the effect class and `ι` then do not depend on the preparation.

- **(H4′).** Within the horizon, the C-PM-available part of the held record at the latest read
  determines every earlier available read, by one function that is the same for all admitted
  preparations and may depend only on the measurement setting. MP-0b retention of the non-label
  record realizes it; retention held only in label cells does not.
- **Held-at-use or single-tick typing.** E(b) holds under (H1), H-AR, (H3), (H4′), (xiv), C-PM and
  (SP), with `Z₀` label-free.
- **Ensemble-conditioned heralds.** E(b) holds under (H1), H-AR, (H3), (xiv), C-PM and (SP), with
  `Z₀` label-free and (H4) redundant (OA-3 N4.3's route).
- **(SP)** for the label-free record follows from (SP) for the full record, by pushforward along a
  coordinate projection.
- **E1.** Its generalized form and contrapositive hold with (H4′) for (H4) and `Z₀` label-free. Literal
  (H4) without (H4′), under held-at-use or single-tick typing, is an exit within (H1) ∧ (H3).
- **Status.** (H4′) is a named hypothesis, not derived from OI's rules. Which herald typing E3 uses is
  open (OA3:124–128), so neither form is established as the theorem. The statements below are used as
  premises only at the scope stated here (§A.46 item 7).

## The ten records

Paths are relative to `verification/programmes/oi-qm/reconstruction/`, on `main` at
`c6421e3afbcca482073ad90b1cc3a814cfcc0d55`. Each statement is quoted as written; "Scope" gives the
reading at which it is supported.

The list covers the current records and their main statements, not every restatement. Earlier
revisions and review texts in the same directories (`OA-2-REPORT.md` to r3, `OA-3-REPORT.md` to r3,
`LEDGER-r1.md` to r8, the `REVIEW-*`, `DELTA-REVIEW-*`, `RESPONSE-*` and `NOTES-*` files,
`TUNE-1-STEP3A-REVIEW.md` and the `review-trail/` directories) repeat some of these statements and are
read at the same scope. So are two passing mentions:
`native-apparatus-source-20261113/EVIDENCE.md`:28 and `drafts/bell-ladder-20261113/NOTES-r3.md`:76–78.

OA-3's Theorem S for `G_SM` is not covered. It has its own conditions, and the read its proof relies on
uses no label cell. Its label exclusion is by tick (OA3:329–330), and under held-at-use typing it assumes
MP-0b-type retention (OA3:411–414).

1. **`oa-2-20261112/OA-2-REPORT-r4.md`**, blob `8f8ddf73366deb1a2caa13d8c826744d1ba87607`.
   - :534, E(b) step 4: "It is preparation-noncontextual, because singleton indicators are
     available."
   - :552–553, Verdict N2.4: "Under (H1), H-AR, (H3), (H4), (xiv) and (SP), the emergent
     prepare–measure fragment is simplex-embeddable (fails G3), at every carrier size."
   - :585–586, E1: "So for **any rule, affine or not**, and any observer: if settings translate the
     joint held record, and (H4), (SP) and (xiv) hold, then the prepare–measure fragment is
     simplex-embeddable."
   - The same conditions are restated at :79–82, :720, :764, :872, :874 and :886–888.
   - Scope: step 4 holds for the label-free `Z₀` under (H4′) or ensemble-conditioned heralds. N2.4,
     E1 and the restatements hold with (H4′) for (H4) under held-at-use or single-tick typing.
2. **`oa-2-20261112/STATUS.md`**, blob `7945ac8acaaae40fca6ec754498456153da9f280`.
   - :62–64: "Under (H1), H-AR (additive, cell-aligned observers), (H3) no supplied control, (H4)
     nested records, (SP) spanning and ledger item (xiv), the prepare–measure fragment is
     simplex-embeddable."
   - :71–73, the claim supported by the record, carries the same conditions.
   - Scope: "nested records" is read as (H4′), or the heralds as ensemble-conditioned, with `Z₀`
     label-free.
3. **`oa-3-20261112/OA-3-REPORT-r4.md`**, blob `0a36fd05ba6931705ecdbb1de9962d58a307c1cb`.
   - :468–469, N4.3 step 4: "Singleton indicators `[Z = λ + h(c)]` are available, as heralds at every
     tick followed by a final read."
   - :479, N4.4: "the effect cone is the cone generated by the joint indicators `[Z = z]`".
   - :488–489, Verdict N4: "E(b) holds with (H4) replaced by that effect class, under (H1), H-AR, (H3),
     (xiv) and (SP)."
   - Restated at :80–84, :533, :564–566 and :630–631.
   - Scope: the indicators and cone are those of `Z^{lf}`, not of `Z` with label coordinates. Under
     ensemble typing, N4.3 and N4.4 hold as stated for `Z^{lf}`. Under held-at-use typing, the
     retention the class needs is (H4′), for example MP-0b retention of the non-label record; with
     retention held only in label cells, the cones of :477–484 differ (CX-1).
4. **`oa-3-20261112/STATUS.md`**, blob `9b1f6f5aee806d3f97c38b241f5467169e7bb779`.
   - :61–63: "For the affine class under (H1), H-AR, (H3), (xiv) and (SP), Theorem E(b) holds with
     (H4) replaced by the heralded-composite effect class (V-ii-H)."
   - :76, the claim supported by the record: "Theorem E(b) holds with nested records replaced by the
     heralded-composite effect class".
   - Scope: as for record 3.
5. **`drafts/unified-ledger-20261114/LEDGER-r9.md`**, blob `7c69662ad04430a2554d07614dea0e3412b69b73`.
   - :180, row B-QM-13: "Affine-class and G_SM prepare–measure fragments are simplex-embeddable under
     named observer hypotheses", with the conditions "(H1), H-AR, (H3), (H4), (SP), (xiv)" for the
     affine class.
   - :919: "under A5's affine class and named observer hypotheses the prepare–measure fragment is
     simplex-embeddable (OA-2 Theorem E(b))". :963 cites E(b) as an obstruction within the affine
     class.
   - :614: "Theorem E(b): for the affine class, under (H1), H-AR (additive, cell-aligned observers),
     (H3) no supplied control, (H4) nested records, (SP) spanning and ledger item (xiv), the
     prepare–measure fragment is simplex-embeddable."
   - :615: "N4 there: Theorem E(b) holds with (H4) replaced by the heralded-composite effect class."
   - :616: "By contraposition (inferred): within these records' hypotheses, a prepare–measure
     fragment that is not simplex-embeddable needs a rule outside the affine class or the failure of
     one listed hypothesis".
   - Scope: :180 and :919, for the affine class, :963 and :614–615 as for records 2 and 4. :616 holds with (H4′)
     among the listed hypotheses. Under literal (H4) with held-at-use or single-tick typing, CX-1 is affine, meets every listed
     hypothesis and is not simplex-embeddable.
6. **`selection-discriminator-20261113/support/synthesis/SYNTHESIS-r3.md`**, blob
   `e68295098577f4ec28cdc52726e83395deee915f`.
   - :93: "T5, a non-simplex-embeddable (G3) prepare–measure fragment (OBL-SP; OA-2 Corollary E1);"
   - :610: "P0 says this does not refute E(b), since N8.2(b) fails (SP)."
   - :254, row 3d, in a table labelled "shown necessary per sub-row" (:246–247): "Settings that do more
     than translate the joint held record", with the condition "Any rule, under (H4), (SP) and (xiv),
     G3 on the prepare–measure fragment (Corollary E1)".
   - The results are also used at :218–219, :302–306, :500–501 and :566–570.
   - Scope: E1 as in record 1. Row 3d is supported as a necessary condition only with (H4′) for (H4) and
     a label-free record, or under ensemble-conditioned heralds; the uses listed after it are read the
     same way. :610 reports P0 (off `main`) on N8.2(b) only; that report is not checked here. CX-1 meets
     (SP) and bears on E(b) under literal (H4) with held-at-use or single-tick typing. It answers T5's
     presumption (:608–609): step 4 needs label-free `Z₀` and, under held-at-use typing, (H4′).
7. **`native-apparatus-source-20261113/support/tune-published/TUNE-1-SOURCING-r2.md`**, blob
   `35c5c116c017ed03a2eacfbeccfed457bae4649b`.
   - :295–296: "Context, not used for the verdict: if a member were specified and met OA-2 Theorem
     E(b)'s hypotheses with (SP), its prepare–measure fragment would be simplex-embeddable".
   - Scope: E(b)'s hypotheses read with (H4′) and label-free `Z₀`, or with ensemble-conditioned
     heralds. The record's verdict does not use the sentence.
8. **`native-apparatus-source-20261113/support/tune-confirmed/TUNE-1-SOURCING-r2.md`**, blob
   `20ee9b04844fa548a7845c7da655a7fd4a723196`.
   - :295–296: the same sentence as record 7.
   - Scope: as for record 7.
9. **`native-apparatus-source-20261113/ASSESSMENT.md`**, blob
   `6bc9bb7ff47748ae43ed9221c0df36537be2cb28`.
   - :100: "OA-2's affine simplex result carries (H1), additive cell-aligned observers, (H3), (H4), (SP)
     and (xiv)."
   - Scope: (H4) is read as (H4′), or the heralds as ensemble-conditioned, with `Z₀` label-free. The
     record cites the result to list its conditions, and its verdict does not rest on it.
10. **`drafts/tune-1-20261111/TUNE-1-STEP3A-r3.md`**, blob
    `7bbec04d7bee91673c3241e78a289bba28fb1ea5`.
    - :187–188: "With the spanning hypothesis (SP), the prepare–measure fragment is
      simplex-embeddable; without (SP), the model is still preparation-noncontextual."
    - :388–389: "Under OA-2 Theorem E(b)'s hypotheses the affine class has a simplex-embeddable
      prepare–measure fragment (OA2:550–556) [R-off]."
    - :987–988: "TUNE-1's D4 complete-history record is the type OA-1 names MP-0b and meets OA-2's (H4)
      [W; R-off]."
    - :759–761: "OA-2 Corollary E1 [R-off, W] (OA2:577–600) is the relevant necessary condition:
      within E3, keeping (H4), (SP) and (xiv), a G3 escape" needs settings that do not merely
      translate the joint held record, "for any rule".
    - Restated or used at :212, :576–580, :591–600, :610–611, :629–632, :699–704, :708–709, :923–926,
      :946–947, :950–951, :965–966 and :1019–1020.
    - Scope: both halves use step 4, so both need `Z₀` label-free with (H4′) or ensemble-conditioned
      heralds; CX-1 has no preparation-noncontextual model at all. MP-0b retention gives (H4′) when the
      retained history covers the non-label record and stays available under C-PM. The record does not
      check this for D4. The use of E1 at :759–761 is read as in record 1. It exhibits no member of its classes (:904), so no verdict of it changes.

## Pins that keep these records unedited

| Record | Pinned by |
|---|---|
| 1 | `native-apparatus-source-20261113/EVIDENCE.md` and `source-objects.json`; `oa-2-20261112/OBJECTS.md`; `oa-2-20261112/STATUS.md` |
| 2 | `native-apparatus-source-20261113/EVIDENCE.md` and `source-objects.json` |
| 3 | `native-apparatus-source-20261113/EVIDENCE.md` and `source-objects.json`; `oa-3-20261112/OBJECTS.md`; `oa-3-20261112/STATUS.md` |
| 4 | `native-apparatus-source-20261113/EVIDENCE.md` and `source-objects.json` |
| 5 | `drafts/unified-ledger-20261114/README.md` (SHA-256) |
| 6 | `selection-discriminator-20261113/ARTIFACTS.sha256`, `RETENTION.json`, `SOURCES.md` |
| 7, 8 | `native-apparatus-source-20261113/ARTIFACTS.sha256`, `RETENTION.json`, `EVIDENCE.md` |
| 9 | `native-apparatus-source-20261113/ARTIFACTS.sha256` |
| 10 | `drafts/tune-1-20261111/TUNE-1-STEP3A-PRESERVATION.md`; `native-apparatus-source-20261113/RETENTION.md` |
