# A1 retirement: scientific delta review (G1 item 5)

Independent non-author review, read-only. No push, commit, PR, comment, CI run or GitHub write. Git object reads and
`gh api` reads only.

Authority: owner decision G1 (`amaybaum`, #1477 comment 7243278198, 2026-11-28T17:46:36Z), item 5: "the scientific
delta review". Definition: route assessment, branch `tools/a1-evidence-reviews-20261128` at
`8eeee24dba3e7c6bf14f7064a1f14a6868835b1d`, `evidence/reviews-20261128/route-assessment.md`, step D7 ("Independent
scientific delta review of the exact X, covering the non-formalized items of §0 question 4") with §0 question 5 (the
owner's four-outcome classification and the result table). Also `evidence/reviews-20261128/h-check-feca0cd4.md` (c) item 3:
"O-1588-2 (SM:1394 premise set) should be read by the scientific delta review alongside D403."

Goal link (§A.47): A1 retirement (#1169, #1477). This review decides whether the edited corpus states each A1-touched
result at the status the owner's rule gives; it decides no other scientific question.

## Objects

| Object | Id |
|---|---|
| H (ledger base, `main`) | `feca0cd4368d8845ea9570f77844df19098b81d8` |
| Old ledger base | `53c6601a10419b6b333cc992474272501ab542af` |
| Frozen plan P, `edits.json` (401 records) | `4c79be642ca631573f06b444903be75ec4f5e2b6` |
| O-13 records D402–D412 | `records/a1-retirement-preservation-20261124` (tip `cab267d6c`), `…/copies/coord2-a1-amend/diffs-r5/new-edit-records-D402-D412.json`; old/new sha256 of all eleven equal the values adopted in #1169 comment 7132479512 |
| G1 item 4 dispositions | `research/a1exit-amendment-prep-20261128` at `4e4b0f6a29e725f5c3aecc40b762b30484b17162`, `…/g1/stale-edit-records.json`, `S32-PROPOSED.md`, `RECONCILIATION-H.md` |
| O-1588-2 | #1588 comment 7186508605 (`amaybaum`, 2026-11-26T08:22:05Z) |

"X" below is the simulated execution text: H with the 402-record re-cut list applied (P's 401 records, minus the ten
G1 withdrawals D184, D185, D255, D256, D404–D409, with the re-cuts D366, D369, D375, D376, D385, D386, D402 taken from
`stale-edit-records.json`, plus D403 and D410–D412). Every `old` occurs exactly once at H, no spans overlap, 400
splices in 44 files plus the two retained records D032, D039. This agrees with `RECONCILIATION-H.md` §2. The simulation
is a scratch reconstruction, not X itself; no X has been designated.

Line numbers are at H unless marked "X".

## Verdict: FAIL

The edit set itself is sound. I read every manuscript and docstring `new` text, all 400 splices. None of them drops a
condition from a conditional result. None turns "no use of A1 found" into independence. One new text, D251/D252, has
a scoping defect (finding 3). The three known positions hold at the sites the edits touch:

- ħ and the Bekenstein–Hawking 1/4 are conditional, through H-count, which keeps finiteness of the total system
  (D040–D042, D164/D165, D403).
- The E3 bound is A1-independent as stated (Sub:268 (i), with D029 and D232).
- D402 takes option (a) and keeps the O-13 bytes (`new_sha256` `ac5a1b85…`).

The verdict is FAIL because the question asked is whether the edited text at H states each such result at the status
the rule gives, and for two results it does not:

- **Structural predictions.** D402 classifies them "independence not established". SM §8 Layer 0 and Layer 1
  (SM:1400, :1402, :1406) and Juno:243 say they "Hold for every bijection". The retirement leaves the cardinality of
  S explicitly open (D259, D261, D114: "S may be finite or infinite"), and the gauge group now admits decoupled
  factors of any cardinality (D363, D366, D369). Read against that, "every bijection" states finiteness-independence.
  That is the "no dependence found → independent" overclaim. The same lines also carry premise sets for the Layer 0
  entries that contradict the premise sets D410–D412 now give at SM:1394, which is O-1588-2's SM:1400 half (finding 1).
- **ħ and the 1/4.** At Sub:22, ch02:190 (FULL:820) and glossary:17 and :73 (FULL:6510, :6566) they are stated
  conditional on H-slope alone. D403 corrected exactly this understatement at SM:1394, but these sites were not
  corrected. With A1 deleted they show no finiteness dependence at all (finding 2).

Neither defect was introduced by an edit's bytes. Both were present at `53c6601a` and at H. But each is a site where
the retirement's own classification (D402) or correction (D403) is not propagated (§A.25 step 1 and its abuse-guard),
and at X each reads as a stronger claim than the evidence supports. Fixing either needs new edits, and so an owner
decision: G1 and O-13 authorize no edit-set change. If the owner instead rules these sites out of the retirement's
scope as pre-existing, the verdict would become PASS-WITH-NOTES. That ruling is the owner's to make, not this
review's.

## Findings

### Finding 1: "Hold for every bijection" contradicts D402 (concrete scientific defect; new edit, owner decision)

D402 (SM:1394, X), the adopted text:

> "they rest on the local spatial/gauge construction of §2.3 and on cubic-group representation theory, each entry
> under the further conditions of the theorems cited for it; it is not established whether the entries require
> finiteness of the substratum; …"

Unedited at H and at X, in the same section, for the same entries:

- `papers/SM.md:1400` (Layer 0: the gauge group, three generations, anomaly-cancelling hypercharges, the Higgs doublet,
  1/α₀ = 23.25): "Properties of the equivalence class $[(S, \varphi)]/\mathcal{G}_{\text{sub}}$ that follow from the
  bijection's bounded-degree coupling structure together with cubic-group representation theory (§4.5–§4.7); … Hold
  for every bijection."
- `papers/SM.md:1402` (Layer 1: λ² = 1/(2π²) "Brillouin geometry", A = √(2/3), θ₀ = 2/9, …): "Follow from cubic-group
  representation theory + uniqueness constraints. Hold for every bijection."
- `papers/SM.md:1406` (Layer 2(a)): "A finite family of cubic-invariant operators produces coefficient relations that
  hold for every bijection."
- `papers/Juno.md:243` (Layer 1): "Properties of the *form* of the perturbative expansion that follow from cubic-group
  representation theory and uniqueness constraints. Hold for every bijection."

Why this fails the rule:

- At X the configuration space carries no cardinality restriction. D259 (Main), D261 (Substratum) and D114 (ch02) add
  "No restriction is imposed on its cardinality; $S$ may be finite or infinite."
- With A1 deleted, "every bijection" includes bijections of infinite S. Under the owner's rule the Layer 0 entries have
  "no dependence found", so their status is "independence not established". O-13 item 3 says so in its own words: "'No use of A1 found
  in the cited derivation' is not a finding that any prediction is independent of A1". D402 writes this into SM:1394.
  SM:1400 states the opposite for the same five entries, four lines later.
- The open dependencies D402 names (the measure conditions of Lemma 1c and Proposition 4b, the d = 3 continuum
  conditions, the Brillouin-zone integral of §6.1 and its finite counterpart) bear equally on Layer 0. The Brillouin
  integral also bears on Layer 1's "Brillouin geometry" entry.
- The equivalence class now contains infinite members: decoupled factors of any cardinality (D363, D366, D369;
  Sub:268 (iii)). Exact transfer to those members (Sub:268 (iii)) does not reach a bijection that is not such an
  enlargement of a finite one. So "every bijection" is not supported by the transfer corollary either.

O-1588-2 alongside D402–D412:

- O-1588-2 asks whether SM:1394 *and* SM:1400 state the complete premise set of each entry (gauge content,
  generations, Higgs, hypercharges, 1/α₀), consistently with Theorems 10 and 15 and SM:14, :1320, :1582.
- D410–D412 supply the SM:1394 half, and their text agrees with Theorem 10 (SM:456–460) and Theorem 15 (SM:589) at H.
- SM:1400 is untouched. It still gives "three generations (chirality conditional on H-χ' …)" with no H-spin' and no
  light-spectrum selection, and "anomaly-cancelling hypercharges" with no family-pattern condition. It also lacks
  D412's amplitude-scale-gauge, background-independence, charged-action and Proposition 14a premises for the gauge
  group.
- At X the two adjacent statements of the same predictions therefore carry different premise sets. Before the edits
  they agreed, both understated. D410–D412 thus create a §A.25 inconsistency that they did not propagate.
- A narrow note on hypercharges. O-1588-2 cites "a specified charged matter action" for them (SM:460, :577). Theorem 15
  as stated at SM:589 does not use one; SM:577's "Choosing the charged action remains part of the physical
  construction" concerns the U(1) structure. D411 matches Theorem 15. I find no defect in D411.

Classification: concrete scientific defect at X (overclaim, "no dependence found" presented as independence), and
incomplete propagation of D402 and D410–D412. It is not created by any edit's bytes. Any correction is a new edit at
SM:1400, :1402, :1406 and Juno:243 (and their `.tex`/PDF), so it needs an owner decision. Not a correction within the
edit set's authority.

### Finding 2: ħ and the 1/4 stated without H-count at four sites and their mirrors (concrete defect; new edit, owner decision)

D403 (SM:1394, X) states the calibration as conditional on "H-count, which includes finiteness of the total system and
a conserved energy shell, and on H-slope on identified transitions, H-frame, …". That is the GR:88 premise set
(dependence established, so conditional, with finiteness kept inside H-count). The following unedited sites state the
same results on H-slope only:

| Site (H) | Mirror (H) | Text |
|---|---|---|
| `papers/Substratum.md:22` | none | "relates the action scale to the discreteness scale through the calibration $\hbar = c^3 \epsilon^2 / (4G\sigma)$ … and recovers the Bekenstein-Hawking entropy with the $1/4$ coefficient as a consistency relation of that calibration, both conditional on H-slope [GR §3.2]" |
| `book/ch02-substratum.md:190` | FULL:820 | "The emergent action scale $\hbar = c^3 \epsilon^2 / (4G\sigma)$, with $\epsilon = 2\sqrt{\sigma}\,\ell_P$, follows from thermal self-consistency at the boundary layer under the infrared detailed-balance condition H-slope." The same paragraph then makes the 1/4, which is derived from that ε, "conditional on H-count and the horizon conditions of Chapter 7", so it is inconsistent with itself |
| `book/glossary.md:17` | FULL:6510 | "In the framework it is the ratio $2\pi/8\pi$ fixed by the horizon calibration of Chapter 7 (conditional on H-slope)" |
| `book/glossary.md:73` | FULL:6566 | "It relates Planck's constant to the discreteness scale, conditional on H-slope, and fixes only $\epsilon/\sqrt{\sigma} = 2\,l_p$" |

- Before the retirement, A1 was itself only "one sufficient condition", and these sites already omitted it. That is
  the same understatement O-13 classified at SM:1394 as an unstated A1 dependence (O13-INVENTORY-r5, category A1).
- At X no A1 exists anywhere. These sites then state results whose derivation uses finiteness of the total system
  (GR:58, H-count) with no finiteness or H-count condition. A dropped premise makes a conditional result read as less
  conditional than it is.
- The rule requires "Conditional result, with its remaining premises stated accurately". These sites do not meet it.

Sites I checked that do resolve to H-count:

- by a reference to [GR §8.5(b)], whose (b) opens "If, in addition, H-count holds …" (GR:627): SM:166, appA:117,
  appB:169, Sub:375, Sub:529, Structure:184 and ch09:88/:92. This confirms the route assessment's request that
  "D7's reviewer should confirm each reference resolves to H-count";
- by an explicit H-count: ch00:97, ch01:89, ch07:12, :32, :42, :57, :106, :288, ch09:14, :48, :61, SM:1586, and GR:12,
  :24, :28, :58, :88, :615.

ch07:10 ("on its stated counting branch"), ch07:96 ("fixed, given ε") and ch06:349 ("under the conditions of §7.3")
lie in or point into the chapter that states H-count explicitly. I do not count them.

Classification: concrete scientific defect (premise understated), pre-existing at `53c6601a` and H (no diff on these
lines in `53c6601a..H`) and not created by an edit. It is incomplete §A.25 propagation of D403. The ledger's X-72 row
("Inherits H-count (X-70)") lists none of these four sites. A correction is a new edit, so it needs an owner decision.

### Finding 3: D251/D252 present the substratum as finite (defect in a new text; owner decision, since D251's bytes are frozen)

`book/ch18-beyond.md:40` (D251), mirror FULL:4773 (D252). Row X-26, disposition O.

- Old: "the finite reversible substratum dynamics, which is recurrent under A1 (§18.7);"
- New (X): "the finite reversible substratum dynamics, which is recurrent (§18.7);"

Removing "under A1" leaves a definite description, "the finite reversible substratum dynamics". It asserts finiteness
of *the* substratum without condition. That contradicts D114, D259 and D261 ("$S$ may be finite or infinite") and the
ledger's own plan for X-26 ("Q3 restates as finite-only ('for a finite substratum')"). The scientific content of the
sentence is a non-derivation claim: "Neither asymptotic convergence to zero nor a universal decay rate follows". It
holds as stated only for a finite substratum, which recurs; for an infinite one, recurrence is not available. §18.7
itself is correctly scoped ("A finite substratum has structural consequences …"). A finite-only scoping such as "the
reversible dynamics of a finite substratum, which is recurrent (§18.7)" would meet the row's plan.

Classification: minor concrete defect in the edit set's new bytes. Correcting it changes D251/D252's `new`, which
G1 and the 399-splice protection do not authorize. It needs an owner decision.

### Finding 4: the scope of ch19:212 after the D184/D185 withdrawal (note; new edit if corrected)

Withdrawing D184/D185 is correct. The clause at H reads exactly as D184's `new`: "deterministic bijectivity, causal
partition, classical probability — constrain the class". But the sentence #1591 added after it reads at H and at X:

> "The reconstruction's model-class assumptions (bounded coupling, center independence, linearity and background
> independence, with the nearest-neighbor restriction and the cubic lattice; Chapter 2) and the construction inputs
> of Chapters 5–7 narrow it further" (`book/ch19-open-problems.md:212`, FULL:5284).

At X the reconstruction theorem is stated for a finite substratum: D016–D028, D116–D126, and ch02:122 "the class of
finite substrata satisfying A2–A6". So this list omits the theorem's finite scope. The sentence narrows a class rather
than stating a theorem's conclusion, so I classify it as a note, not an overclaim of a result. It was not created by an
edit, and correcting it would be a new edit.

### Finding 5: O-1588-3 and D403's "the same class" (note; no defect)

After D402 the first sentence of SM:1394 no longer defines a class "satisfying the assumptions of the local spatial and
gauge construction". So "hold for the same class" in D403's sentence now refers back to the equivalence class
$[(S,\varphi)]/\mathcal{G}_{\text{sub}}$. The implied dependence of the calibration on the gauge construction, which
O-1588-3 flagged, is weaker at X than at H, and D403 adds GR's own conditions. I find no defect. O-1588-3's question,
how SM should state the calibration's scope, remains open as recorded.

## The results whose status the edits touch: rule applied

| Result | Owner-rule outcome | Status at X (edited sites) | Agreement |
|---|---|---|---|
| ħ = c³ε²/(4Gσ) | Dependence established, so conditional (H-count keeps finiteness of the total system) | GR:58 (D040, D041), GR:88 (D042), ch07:42 (D164/D165), SM:1394 (D403) | **Yes** at edited sites; **no** at the four unedited sites of finding 2 |
| Bekenstein–Hawking 1/4 | Conditional, the same premises (ε from the same calibration) | SM:1394 (D403); GR:12, :24, :88, §8.5(b) | **Yes** at edited sites; **no** at Sub:22 and glossary:17 (finding 2) |
| E3 bound \|C_V×C_B\| ≤ e^{S∂} | A1-independent as stated (an input on the accessible sector) | Sub:268 (i) kept; "interpretive premise of A1" deleted (D029); the Sub:92 A1 entry deleted (D232); appC:106–116 (D202–D216) make no claim about the whole of S | **Yes** |
| SM structural predictions (Layer 0 entries) | No dependence found, so independence not established | SM:1394 (D402, option (a), O-13 bytes) | **Yes** at SM:1394; **no** at SM:1400/:1402/:1406 and Juno:243 (finding 1) |
| Theorem 23 (reconstruction) | Dependence established (Stage 1 exact return, Stage 3 H-count), so conditional: finite scope | D016–D028, D116–D126, D134–D156, D239/D241 state "for a finite substratum"; D026 states what is open for unspecified cardinality | **Yes** (finding 4 is a note) |
| Recurrence-scale P-indivisibility (X-20) | Exact-return form: conditional (finite). (NR) form: A1-independent with a proved corollary on a measurable carrier | D004, D045, D108, D110, D229, D245, D254: finite-representative scope, with (NR) "assumed … not adopted" and its observability qualification | **Yes** |
| Counting measure and Lemma 3 (X-10) | Conditional (finite carrier) | D260, D309, D312, D349, D389–D391 | **Yes** |
| Theorem 24(i)/(iii), the gauge generators (X-53) | (i) finite C_H: conditional; (iii) any cardinality, normalized, bijective: A1-independent (R6 T9, reviewed record on `main`) | D361–D369, D370–D388; the re-cuts D375/D376/D385/D386 keep #1607's any-cardinality correction | **Yes** |
| Bijectivity (X-30) | Finite: structural; unspecified cardinality: posit (REV) | D250, D374 | **Yes** |
| Main posit ledger | Item (ii) removed; count "Thirteen items"; no stale "fourteen" or "(ii)" reference in the corpus (grep at X) | D224–D228, D253 | **Yes** |

## The delta 53c6601a..H as it bears on the edits

The 19 merges of §32.2 / `RECONCILIATION-H.md` §1. These are the ones that touch splices or their lines:

- **#1589 (SM:1394).** It rewrote D402's old text to "they hold for every bijection satisfying the assumptions of the
  local spatial and gauge construction (§2.3)". At H that wording reads as finiteness-independent. D402's re-cut under
  option (a) replaces it with the O-13 text. Verified: `old_H` occurs once, and `new` is byte-identical to O-13's
  `ac5a1b85…`. D403 and D410–D412 apply unchanged and read correctly in #1589's line. That line still contains the
  SM:1400 inconsistency of finding 1, which #1589 did not touch.
- **#1591 (ch09, ch19, FULL).** The withdrawals D184/D185 (met by H's text), D255/D256 and D404–D409 (counts removed,
  obsolete) preserve the edits' scientific meaning. At H:
  - ch09:104 states finiteness as "a sufficient condition used only by the results that name it";
  - ch09:106 (D172, X) reads "used by the results stated for a finite representative and is not asserted of nature";
  - ch09:36, :137 and ch19:198 no longer carry the count.

  D170–D173 apply in the changed lines. ch19:212: finding 4.
- **#1607 (Theorem 24(iii) scope, generator names).** Re-cuts D366 and D369 keep their `new` bytes. D375, D376, D385
  and D386 drop "finite" before the decoupled enlargement, which is required: keeping it would revert #1607's
  any-cardinality statement, which agrees with the edited Sub:262 (D362–D364). Each re-cut keeps the edit's scientific
  meaning: finite C_H for uniform relabelling, any normalized cardinality for the decoupled factor. D056 applies in
  its changed Structure:206 line.
- **#1560/#1580/#1582 (net equal to #1560), #1606.** These introduce no A1 or finiteness statement that the edit set
  fails to cover. Added lines matching `A1|finite|cardinal|every bijection` on `53c6601a..H` (papers/book, without
  FULL): the ch09:36/:104/:106 lines that D170–D173 edit; SM:1394 (D402–D412); the ch19:198 "finite periodic quotient"
  case of A4; Main's dependency-scope paragraph, which concerns the finite-horizon law; Structure:206, which D056
  edits. The other matches are non-A1.

## Checks performed

- Reconstructed X from `edits.json` at P, `stale-edit-records.json` and the O-13 records: 402 records, 400 splices,
  every `old` unique at H, no overlap, and the O-13 sha256 values match.
- Read every `old`→`new` in `papers/` and `book/` (240 ptr, 57 consistency and 5 handoff records), the 43 Lean
  docstring and 38 repo-active records, and the full text at X of SM:1394–1406, GR:58, :88, §8.5, Sub:22, :52–56,
  :82–100, :201, :268, :375, :529, ch02:190, ch09:14, :36, :84–92, :104–106, :184–194, ch18:40 and §18.7, ch19:212,
  glossary:15/73, appA:117, appB:169 and the ħ and 1/4 sites listed in finding 2.
- FULL mirror parity of the edits: every FULL `old`/`new` pair equals a chapter pair (D101 mirrors readers-guide D100).
- Grep of the whole corpus at X for "every bijection", "any substratum", "without finiteness", "independent of A1",
  "finiteness-independent", the residual `A1` token (only the SU(3)³ anomaly label and the A₁ irrep remain), and the
  "fourteen"/"(ii)" ledger counts.
- Read: G1; O-13 (#1169 comment 7132479512); #1588 and its comments 7186075741, 7186175287, 7186508605 (O-1588-1..3);
  O13-INVENTORY-r5; and ledger rows X-10, X-20, X-26, X-30, X-41, X-45, X-46, X-53, X-54 and X-70–X-74 at H.

## Limits

- This is a paper review. I ran no checker, build or CI. X is a simulation from the cited records, not a designated
  commit, and the review must be re-confirmed against the exact X once it exists. Step D7 names that X.
- Lean (D11) is out of scope: I did not read kernel signatures for the J rows' kernel ids.
- The nineteen guard-pin records were read only as tool strings. They carry no manuscript claim.
- The findings name only the sites I found by the searches above. The grep families are filters, and a paraphrase they
  do not match could carry the same defect.
