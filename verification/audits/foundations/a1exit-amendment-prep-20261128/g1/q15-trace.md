# Q15 correction: finding → record trace (DRAFT, not adopted)

Authority: owner decision Q15, #1477 comment 7258995293 (`amaybaum`, 2026-11-29T16:33:20Z): "Approved: F1 re-cut with
the following wording", N3 applied at the re-pin, N1/N2/N4 recorded and unchanged. The results of the 474-record
candidate `d2c8d803` are preserved. H = `feca0cd4368d8845ea9570f77844df19098b81d8`.

Source: the independent review of the Q14 candidate `36902b97cdca93003b6bc2a490f9264eb8e59575`,
`evidence/reviews-20261128/q14-review-36902b97.md` on `tools/a1-evidence-reviews-20261128` at
`d6788be20a114103e3d609580a0cd31b46bf64df` (sha256 `af01e9ab5f1f18bcc9ebd72dc43e4d2f0404172f334f98dd8b3c0c15b07be0b8`),
finding F1: H-count and the coupling step of [GR §6.2] support the budget-level identification only; the structured
component (GR §7.3) further needs the de Sitter temperature, the heat input and the imported factor, and GR states the
identification as proposed.

Goal link (§A.47): A1 retirement (#1169, #1477). This record decides whether Substratum:46 states the dark-sector
identification with the status and inputs GR gives it; it decides no other question.

## Where the re-cut is made

D487 is changed in place in `q14-edit-records.json`. D457 (Q11) and D443 (Q14) were re-cut in a later decision's file
because each was already in the pinned `edits.json`, and the re-pin applies such a re-cut to the pinned record. D487 is
not yet in any pinned `edits.json`; the re-pin appends it from `q14-edit-records.json`, so a separate re-cut record
would have no pinned record to apply to. Unpinned draft records have been corrected in their own file before (the
D457 re-cut reason in `q11-edit-records.json`, before the 471-record pin). The record's `revised` names both decisions,
as D457's does.

## The re-cut of D487

| Field | Before (`q14-edit-records.json` at `36902b97`) | After |
|---|---|---|
| `old` | "The dark sector is the gravitational effect of the unreadable storage." (`5d1f6085…`) | unchanged |
| `new` | "Under the same conditions, the dark sector is the gravitational effect of the unreadable storage." (`c42d149b534bcef0a04161b4ba1799078baa1e092e39b5dab362ab0bfc7db936`) | "Under the same conditions, the dark-sector budget is proposed to be the gravitational effect of the unreadable storage; the proposed account of its structured component further requires the de Sitter temperature, heat input and imported factor of [GR §7.3]." (`e5813872a2b0cfa7870d975749a82c7072575d3679c3ddbee7d91b747a15ca42`) |
| `revised` | "new at amendment §32 (Q14)" | "new at amendment §32 (Q14); re-cut at amendment §32 (Q15)" |
| `authority` | Q14 | Q14 and "owner decision Q15, #1477 comment 7258995293" |
| `finding` | G1 | G1 and "q14-review-36902b97.md F1, Q15" |
| `reason` | cites GR:470 as requiring H-count | the conditions of GR:470 in full, the heat input, the imported factor and the proposed status |

The `reason` cites ch02:22 (24 in X), the H line of the book's dark-sector sentence, which is byte-identical in X
(nit Q15-N1 of the confirmation review,
`evidence/reviews-20261128/q15-confirmation-9a8267e5.md` on `tools/a1-evidence-reviews-20261128` at
`8db3fa7e14507f8b7f45a0b0924af710a9c25b85`). The `new` is the owner's wording, byte for byte. Every other field is unchanged: `old` occurs once at H, bytes
18919–18989 of Substratum:46, and the new text occurs 0 times at H; D463 ends at 18918 and D482 starts at 18990, so
D487 still overlaps neither and abuts neither.

The sites the reason cites, read at H:
- GR:452: a gravitational budget "would require the proposed coupling between boundary entropy and the bulk metric";
- GR:454: "On that proposed identification";
- GR:470: "$T_{\rm dS}$ requires H-count …, H-slope …, H-frame …, the H-Hawking conditions, local boost structure at the
  horizon and the symmetric detailed-balance rate ratio (§8.5)"; "writing $Q=M_Bc^2$ … the same coupling map G3 names
  as open"; "the dimensional factor … is Verlinde's, not derived here";
- GR:466 is the heading of §7.3, "Dark matter from entropy displacement";
- ch07:14: "The MOND scale and crossover require the de Sitter temperature, heat input and the imported factor from
  Verlinde."

## Checks

On the 477-record list built as the re-pin will build it: every `old` unique at H and in order, no overlap;
`mirror_parity` 0 findings; `edits_check.py --commit H --simulate` exit 0, RESULT PASS; `edits_check.py --static` 0
findings in the new-text scans, identifier rule, preservation and mirror parity (the site-map cross-check keeps its 2
known findings). Totals unchanged: 477 records, 475 splices in 49 files.
