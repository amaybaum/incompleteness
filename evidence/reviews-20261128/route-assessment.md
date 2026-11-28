# A1 retirement: direct route against the r6 verification tool (independent paper-only assessment)

Commissioned by owner decision #1577 comment 7243115070 (amaybaum, 2026-11-28T17:34:00Z). Read-only. I ran nothing
and changed nothing. Goal link (§A.47): A1 retirement (#1169, #1477). This decides which verification route reaches
retirement with enough scientific assurance at the lowest remaining cost. It decides no scientific question.

Objects read (full ids in §6):

- `P` = `4c79be64`: the frozen plan, `research/a1exit-deletion-20261121`, directory `a1exit-deletion-20261121/`.
- `D` = `9104bc5e`: the r6 draft head, `tools/a1-ledger-coverage-r6`.
- `A12` = `7715e9e2` and `A13` = `9433c2d2`: amendments 12 and 13.
- `PREP` = `f45a29c3`: the preparation package.
- `REG` = `a9d827a7`: the #1468 regression audit.
- `main` = `feca0cd4`.

"r6" means `D:verification/audits/foundations/a1exit-design-r6-20261125/DESIGN-r6.md`. "PREREG" means
`P:…/a1exit-deletion-20261121/PREREG.md`.

***

## 0. The three questions

**(1) Scientific assurance. Can the direct route show that retirement preserves every valid scientific result?
Yes, conditionally, and to the same standard as the tool route.**

- r6 states that the tool decides no scientific question. A PASS "establishes coverage and provenance only; it is
  necessary for coverage and never sufficient for correctness". Whether a replacement keeps its finite-only,
  conditional or open qualification "stay[s] with the classification records' reviewers, the plan's preservation and
  mirror-parity checks, the plan's independent non-author review of the exact head, and the owner's decisions"
  (R6.PUR.2; also R6.PUR.3, R6.PUR.6, R6.STAT.6).
- Those mechanisms exist without the tool:
  - the A1-EXIT ledger rows (`main:verification/audits/foundations/a1exit-ledger-20261120/`);
  - the preservation and scope checks: PREREG §9 step 6; `edits_check.py --simulate`; and `preserve_check.py`'s
    SCOPE_PRESENT/SCOPE_ABSENT lists (PREREG §31.7 item 6);
  - the §5 scientific reviews;
  - the #1468 prediction audit. Its verdict, "No physical prediction or empirical comparison is weakened,
    strengthened or altered", holds at H = `53c6601a` and for 291 edits at `main` (`REG:…/a1exit-regression-20261127/REPORT.md`).
- The condition: three things that both routes need are completed at the final H:
  - the §9 re-cut, with a review of every changed splice;
  - the #1468 re-check at final H (`REG:…/final-h/RUNBOOK.md`), with its independent review;
  - the independent scientific delta review.
- What remains open is shared by both routes. Unanchored paraphrases and lines that no pattern matches are left to
  review in r6 itself (R6.PUR.7, R6.PUR.8).

**(2) Verification assurance. Can independent audits show completeness, exactness and preservation without the new
tool? Exactness and preservation: yes. Completeness: partly now, and yes after the bounded steps in §2.**

- **Exactness and preservation.** `P:…/preserve_check.py` already covers these. It is independent of the
  transformation, and it checks that the candidate equals H plus exactly the ledger's splices, with every other file
  unchanged apart from regenerated artifacts that are compared with their rebuild.
  - Its structural checks: Python changes only in strings and comments, Lean only in comments, JSON only in string
    values.
  - `--base REV` is refused unless every ledgered file is byte-identical to the ledger base.
  - Its self-test is mutation-tested in both directions (PREREG §25.2 table).
- **Completeness: what passes now.**
  - Site-map cross-check (`edits_check.py --static`).
  - Residual pointer scan (`--simulate`).
  - Repository scan (`--repo-scan --final`).
- **Completeness: what is short.**
  - Item 2 of §11 cannot pass as frozen. `ledger_check.py check` compares against a frozen `LEDGER.md` and
    `sitemap.json` pinned at `e837e3db` (#1169 comment 7092885251).
  - The provenance of the merges on E..H after `53c6601a` has only been drafted (`PREP:…/DRAFT-MERGES-HP.md`).
  - Both gaps close with existing checkers and short audit steps (§2).

**(3) Proportionality. Does finishing the tool add enough assurance to justify its cost and the continued suspension
of research? No.**

- What only the tool adds is mechanical, but its scientific yield is marginal:
  - an E..H history walk with adjudication records;
  - deny-rule classes over paraphrases;
  - record and rule lint;
  - exact-command binding of every check.
- Most of its 445 requirements protect the tool and its governance (§1, groups G13–G17), not the retirement.
- Its remaining path includes a known defect whose remedy needs a design change, which the owner has now barred:
  - OBL-29 (#1598) is a named blocker on "the A1 retirement execution". Its discharge is "its remedy, implemented and
    independently verified … the interim procedural guards do not discharge it" (r6 §32 table).
  - #1598's authorization is "planning only".
  - The owner's instruction of 2026-11-28 is "Do not … initiate another design cycle".
- Other open items on the tool route:
  - 24 FAIL and 194 NOT RUN rows;
  - the SW1 and SW2 sweeps, mandatory before DP-2 (`A13:AMENDMENT-13.md`, owner text);
  - amendment 13's review and integration;
  - a superseding DR-3 rule record;
  - the F-1 correction, without which "items 3, 4 and 8–14 cannot pass at the final H" (`PREP:…/PREP.md` §3);
  - about 9 owner-gate acts and 14 open owner decisions (§3).
- The direct route needs about 5 gate acts and 4–6 CI runs.

**(4) Lean as the mathematical-verification part of the direct route. Partly. It is sufficient for the kernel layer
and silent on everything not formalized.**

What Lean can establish. All paths below are on `main`.

- **The retirement changes no kernel statement.**
  - P's Lean edits are docstring-only (PREREG §11 item 10).
  - `preserve_check`'s structural check enforces this: a Lean file may change only inside comments (PREREG §25.2;
    mutant MT-lean-code).
  - The kernel and Mathlib builds at X run in CI under item 10. I ran no build.
- **No retired premise is hidden in an axiom.**
  - `tools/lean_axiom_check.py`, a release-gate step, fails on `sorryAx`, on any axiom outside the permitted three,
    and on a missing `#print axioms` report.
  - Limit: finiteness never enters as an axiom. It enters as a hypothesis: typeclass binders `[Finite …]` or
    `[Fintype …]`, `Fin n` carriers, or the predicate `A1 : Prop := Finite 𝒮.Conf`
    (`verification/lean-mathlib/OIBridge/SubstratumInterfaceAudit.lean:84`). So `#print axioms` cannot show whether a
    theorem depends on A1. Only inspecting its signature can.
- **The kernel does not use A1 as a premise.** A source grep at `main` finds no theorem that takes `….A1` as a
  hypothesis. Every use either proves that a witness satisfies A1 or refutes A1:
  - satisfies A1: `a1_of_finite` (SubstratumInterfaceAudit:109), `hexSubstratum_A1` (HexLatticeGas:312), `pk3a_A1`
    (A6Instantiation:274);
  - refutes A1: CX3-b (A6Instantiation:498), and `WaveSubstratumUnbounded.waveZ_not_A1`.
  - Deleting the posit therefore invalidates no kernel theorem.
  - This is a lexical finding. A confirmation at elaboration level needs a Lean build, which CI runs.
- **Signature comparison applies to a small set.**
  - 176 of the 245 `OIBridge` modules carry `Finite`/`Fintype` binders. Those are finite-carrier results and
    legitimately keep them (ledger F rows).
  - The check that matters covers the kernel ids that the ledger's J rows (20 rows, independently justified) cite as
    holding without finiteness. Examples from `a1exit-ledger-20261120/LEDGER.md`:
    - `Staggered.factorization` on ℤ³;
    - `ChiralCenterRecovery.scalar_center_chiral_iff` over an arbitrary type;
    - `SubstratumInterfaceAudit.A4` on an arbitrary additive site group;
    - `CausalReadback.c4r_implies_pIndivisible`, where the finite object is the visible alphabet, not the substratum;
    - `verification/lean/OI_Structural_Core.lean` for infinite S.
  - Each such id must have no finiteness hypothesis on the substratum carrier. Its signature is read from source and
    from the census registry `verification/lean-manuscript-census.json`. This is bounded step D11.
- **The A1-09 census cannot certify this alone.**
  - Its own status is "PARTIAL SOURCE AUDIT / UNCLASSIFIED COVERAGE — NOT A1-C01 COMPLETION", and 232 `OIBridge`
    files are marked X, unclassified (`a1-09-dependency-census/CENSUS.md` §2.1).
  - The A1-EXIT ledger is the disposition source. Lean confirms only the rows that cite a kernel id.

What Lean cannot establish. These need independent manuscript review (D7) and, for predictions, #1468:

- **J rows whose independence rests on paper proofs.** R6 T6, T7 and T9 are marked "INF, [W] reviewed"; this covers
  the hidden-prior mixture family, the C2 theorem and the physical-memory theorem on measurable carriers, and
  Theorem 24(iii) narrowed to bijective factors.
- **The calibration chain.** H-count (X-70: GR:58, GR:88, ch07:42) and X-72 (ħ = c³ε²/(4Gσ), the 1/4, the count's
  equality with A/4ℓ_p², ρ_s = ρ_crit, the a₀ chain). These are printed conditional on a finite total system.
- **The Bekenstein–Hawking-type bound.** The E3 bound |C_V × C_B| ≤ e^{S∂} with S∂ = A/4, and its reading as the
  premise of A1 (X-74, Sub:268; deleted by D232). Also H-BD and the boundary-only lemma (X-73).
- **Theorem scope changes.** Theorem 23's hypotheses (D022, D120, D121) and Theorem 13's added condition.
- **Open rows**, which must stay open: the 9 O rows, among them X-71 (the coupled shell law) and the measure-selection
  posit R1.
- **Physical interpretation.** For example observer selection (X-63) and the classical-dimension reading (X-48), whose
  two clauses shift once A1 is gone (`REG:…/REPORT.md` §4).
- **All predictions and empirical comparisons.**

**(5) How A1-dependent results are classified, and whether any edit makes a conditional result read as
unconditional.**

The owner's four outcomes:

| Finding about the result | Outcome |
|---|---|
| Independence from A1 demonstrated | A1-independent result |
| No dependence found | Independence not established |
| Dependence established | Conditional result, with its remaining premises stated accurately |
| A necessary premise removed with no replacement | Open research problem |

Recovering any result without A1 is not a retirement prerequisite. The A1-EXIT ledger
(`main:…/a1exit-ledger-20261120/LEDGER.md`) maps onto these outcomes as follows:

- **J rows (20):** A1-independent, but only where the row cites a proof, either a kernel id or a reviewed paper
  theorem such as R6 T6, T7 or T9.
- **F rows (24):** conditional results whose finite scope is kept as an explicit hypothesis.
- **O rows (9):** open.
- **Independence not established** is the class that O-13 states and that D402 writes into SM:1394. O-13's basis is
  explicit: "'No use of A1 found in the cited derivation' is not a finding that any prediction is independent of A1"
  (#1169 c.7132479512, item 3).

| Result | Existing derivation | Outcome | How the plan's edits treat it |
|---|---|---|---|
| **ħ = c³ε²/(4Gσ)**, the action-scale calibration (ledger X-70, X-72) | GR:58 derives β_E as a counting derivative "Under A1, restrict the finite total system to a conserved energy shell". H-count is "that the total system is finite (A1) and …". GR:88 reads "The exact de Sitter calibration requires H-count, including A1 and the conserved energy shell, … H-slope …, H-frame, … H-Hawking …, local boost structure and the symmetric detailed-balance rate ratio. … Selection of the physical slope remains an additional condition" (`main` lines 58 and 88). An A1-free decoupled form exists only in records (X-70: P7B, owner Q4 "no new companion claims"). The coupled shell law is open (X-71) | **Dependence established, so a conditional result.** The finiteness is a premise the derivation actually uses. It survives as the named condition H-count ("the total system is finite"), so the premise is renamed, not removed. The coupled case stays open (X-71), and nothing in the corpus claims it | **Correct.** D040, D041 and D042 (GR) and D164 and D165 (ch07 and FULL) replace "A1" by "finite total system" and keep every other condition; no condition is dropped. **D403** (O-13, still applicable at `main`) corrects a pre-existing understatement at SM:1394, which reads "conditional on H-slope" only, by adding "H-count, which includes finiteness of the total system and a conserved energy shell", and the other GR conditions. The reconstruction-theorem statements that fix ħ (Sub:104, Sub:123, ch02:88, ch02:118 and FULL) are scoped "for a finite substratum" by D016–D022, D116 and D120–D121 |
| **The Bekenstein–Hawking 1/4** | 1/4 = 2π/8π is exact algebra *given* ε = 2√σ l_P. That ε comes from the same calibration, so it inherits H-count (GR §8.5(b) and (U1): "holds under H-count"). Statements of it at `main`: SM:166, appA:117 and appB:169 say "conditional on H-slope and the further conditions of [GR §8.5(b)]"; ch07:10 says "on its stated counting branch"; FULL:1961 says "fixed, given ε = 2√σ l_p" | **Dependence established, so a conditional result**, with the same premises as ħ | **Correct.** D403 states the dependence at SM:1394. SM:166, appA:117 and appB:169 are not edited by the plan; they carry H-count by reference to §8.5(b), which names it. That is not a regression, but D7's reviewer should confirm each reference resolves to H-count |
| **E3 bound** \|C_V × C_B\| ≤ e^{S∂}, S∂ = A/4 (X-74, X-01) | Input E3 under H-BD bounds the observationally relevant sector. Sub:92 itself says the bound "does not establish finiteness of every underlying sector" | **A1-independent as stated** (an input on the accessible sector, not on all of S). Only its reading "as the premise of A1" depended on A1, and that reading goes | **Correct.** D232 deletes the A1 entry; the bound survives at Sub:268 (i), which REG §3.1 confirms. D206, D207, D216 and D217 say finiteness is "the stated scope of specific results" and "make no claim about the whole of S" |
| **SM structural predictions** (SM:1394, part 1) | Their derivation is not traced to an A1-free proof | **Independence not established** | **D402 states this** ("it is not established whether the entries require finiteness of the substratum"). **Risk:** #1589 rewrote this site at `main` to "they hold for every bijection satisfying the assumptions of the local spatial and gauge construction (§2.3)". That wording reads as finiteness-independent. `DRAFT-STALE-EDITS.md` offers (a) re-cut D402 onto the new old bytes with its adopted new text, or (b) withdraw it and keep #1589's wording. **Only (a) avoids presenting independence as established** (owner decision O-6) |

**Check that no edit makes a conditional result read as unconditional.**

- I read every frozen-plan edit whose old or new text names ħ, the 1/4, H-count, Bekenstein, calibration, horizon or
  shell, or that lies on rows X-70 to X-74. I also read the reconstruction-theorem and "finite under A1" edits
  (D013–D038, D112–D122), and the eleven O-13 edits D402–D412 (r5 records, branch
  `records/a1-retirement-preservation-20261124` at `27370bb3`, `copies/coord2-a1-amend/diffs-r5/new-edit-records-D402-D412.json`).
- **I found no edit that drops a condition from a conditional result.**
- The edits that delete "finite under A1" from descriptions of the object (D015, D030, D031, D033–D035, D038, D112)
  make descriptions of the object cardinality-neutral. No result they touch consumes that finiteness. Where a result
  does consume it, the condition is kept in its own words (D013, D014, D036, D037).
- The one live hazard is the D402 disposition above. It is a stale-edit choice, not an edit in the list.
- **Limit:** this was a targeted read, not a review of all 401 + 11 edits. The site-by-site check is D7.

***

## 1. Safeguard purposes, mapped to direct-route mechanisms

Class key:

- **SCI**: essential to scientific soundness.
- **VER**: essential to verification.
- **TOOL**: specific to the automated tool or its governance.

Requirement counts are from `D:…/REQUIREMENTS.json` (445 in all), by section.

| # | Purpose (failure prevented) | r6 requirements | Class | Direct-route mechanism, at a commit | Adequacy and reason |
|---|---|---|---|---|---|
| G1 | **Unauthorized edits**: a change outside the ledger | R6.PUR.1 (clause 3), R6.TREE.1–19, R6.RDIR.1–14, R6.PLAN.15, R6.PUR.12 | SCI, VER | `P:preserve_check.py --commit X --plan F`, criteria 1–5. Mutants MT-extra-in-ledgered-file, MT-extra-in-untouched-file, MT-guard-code, MT-lean-code, MT-added-file, MT-deleted-file, MT-record-edited (PREREG §25.2). Run in CI by `main:.github/workflows/a1exit-trial-verify.yml` (blob `bca44ac0`) | **Adequate** with D6. OBL-8 gaps 1, 2, 5 and 7 (R6.PLAN.17) are operational and are covered there. The PUR.12 entry-type defect (symbolic links, submodules) needs a one-line mode check, also D6 |
| G2 | **Missed or mis-applied splices** | R6.PIPE (op C), R6.PLAN.3 (item 1), R6.ANCH.* (byte anchors) | SCI, VER | `edits_check.py --commit X`: every `new` present, every `old` absent. `preserve_check.py --verify-ledger`: spans and hashes re-derived. Self-test MT-missing-D224/D121/D302/D262 and MT-altered-D229. Agreement of two implementations, `guards_check.py --predict` against `preserve_check --tree` (PREREG §25.2) | **Adequate**. Exact, byte-level, mutation-tested |
| G3 | **Missed A1-dependent sites**: coverage completeness at X | R6.PUR.1 (clause 2), R6.PLAN.4 (item 2), R6.ANCH, R6.CTX.1–12, R6.HIT.1–6, R6.PROF.1–12, R6.ITEM2.1–4 | SCI, VER | Ledger rows and site map (`main:…/a1exit-ledger-20261120/`). `edits_check.py --static` site-map cross-check. `--simulate` residual `ptr` scan and criterion-5 checks on changed lines. The replacement checks of #1169 comment 7092885251, accepted by independent review at T1′: (a) every extended criterion-5 hit is classified; (b) every pattern-matching line not at H lies in a splice; (c) `preserve_check` exactness | **Partial**. As frozen, item 2 fails on a stale render check, not on coverage. (b) is implied by (c). What is missing is a preregistered statement of (a), plus a site-map rebuild at the final H (PREREG §9 step 4). Covered by D2 |
| G4 | **Provenance of corpus changes between the ledger pin E and H** | R6.HP.1–14, R6.A1CFG.4, R6.CFG.6 | SCI | PREREG §9 re-cut. `PREP:…/DRAFT-MERGES-HP.md`, whose control reproduces r6's 113 sites on E..`53c6601a`, and its 7-merge table. Prior regression baseline (`REG:…/a1exit-regression-20261121/`) | **Partial**. Measured but unreviewed, and the `ledger-ext` patterns are "PENDING". Covered by D3 |
| G5 | **Base drift between H and the landing** | R6.TREE.4–14, R6.RECON.1–36 (reconciliation records) | SCI, VER | `preserve_check.py --base M`, refused unless every ledgered file is byte-identical at M and H. The DP-1 merge freeze (#1169 comment 7214186738). PREREG §25.2: "if `main` has moved, `--base <current main>` passes or the ledger is re-cut" | **Adequate**, and fail-closed. Drift halts and forces a re-cut. It is never reconciled in place, so the RECON machinery is not needed. F-7 (AGENTS.md drift after DP-1, `PREP.md` §3) shows the risk is real. Under this mechanism it means a re-cut, not a silent pass |
| G6 | **Lost invalidating findings**: a finding that a planned edit is invalid is deleted or overlooked | R6.RECON.26, R6.RECON.2(d,e), R6.RECON.35, OBL-29 | SCI | In the direct route a finding is a review comment on the guiding PR or #1477, which is append-only host state rather than a deletable tree file. Plus §A.46 item 6 and §A.50 item 3 | **Partial**, and the tool is no better: OBL-29 is open on the tool itself (#1598). Covered by D9 |
| G7 | **A1-dependent claims surviving, or silently strengthened** | R6.PUR.2 (non-goal), R6.PUR.8–9, R6.CLASS.* (FAIL/REVIEW list) | SCI | Ledger J/F/O dispositions and the §5 reviews (PREREG §5). `edits_check --simulate` finite-scope findings, and the posit ledger reading "Thirteen items". `preserve_check` SCOPE_PRESENT/ABSENT. Item 6 infinity scan. Independent scientific delta review | **Adequate**: the same mechanism in both routes. r6 hands this purpose to these reviews (R6.PUR.2) |
| G8 | **Changed predictions** | none in r6 (#1468 is separate) | SCI | `REG:…/REPORT.md` and `final-h/recheck.sh`, with exit codes 0–3 (§A.44) | **Adequate** once the final-H re-check runs and the report is reviewed. Shared by both routes |
| G9 | **Register, infinity and terminology of added text** (items 5, 6, 7, 11) | R6.PLAN.7, R6.PLAN.8, R6.PLAN.12, R6.PLAN.18, R6.DENY.1–6, R6.RULE.1–13, R6.SPLIT.1–3 | SCI (items 6, 7), VER | `edits_check.py --static` on every `new`: register 0, infinity 0, capitals 0, identifier rule 0. `--repo-scan --final` (PREREG §11 item 11). The item-7 literal grep | **Adequate** for items 5, 6 and 11. Item 7 needs the decision rule P-5 (`PREP.md` §2.3; F-6: the count lines fell from 14 to 5), which both routes need. The deny and `resid` classes only flag paraphrases for review (R6.PUR.8), which the delta review does anyway |
| G10 | **Mirror parity** (item 8) | R6.PLAN.9 | VER | `edits_check.py --static` mirror parity for `old` and `new` | **Adequate** with the one check at X in D5 |
| G11 | **Regenerated artifacts** (items 3, 4, 9, 13: TeX/PDF, coverage fingerprints, census registry, SC-42) | R6.PLAN.5, R6.PLAN.6, R6.PLAN.10, R6.PLAN.14, R6.DELEG.1–18 | VER | `preserve_check` criterion 2, with rebuild comparison and `--pdf-compare` failing closed (PREREG §31.12.1). The trial workflow's build step. `tools/coverage_check.py`. The SC-42 procedure of PREREG §11 item 13 | **Adequate**. OBL-8 gap 3 (no PDF check in `--commit` mode) is met by `--tree --pdf-compare` in the workflow. Gap 7 (silent skip of a missing STALE id) is covered by D6 |
| G12 | **Lean and guard integrity** (items 10, 12) | R6.PLAN.11, R6.PLAN.13 | VER | `preserve_check` comment-only Lean check. `guards_check.py --mutants`. `verify.yml` at the exact head | **Adequate** |
| G13 | **Unreviewed rule or record changes** | R6.REC.1–25, R6.RULE.*, R6.CLASS.*, the custody parts of R6.CFG | VER for the plan's inputs; TOOL otherwise | `preserve_check.py --verify-pins` (record files against PREREG's pin table) and `--plan F`, which reads its inputs from F's objects and requires its own bytes to equal F's copy | **Adequate** for what the direct route consumes (edits, ledger, checkers). Rule-record lint, widening reviews, custody and session identity (A13) are TOOL and have no counterpart because there is nothing for them to protect |
| G14 | **Landing composition** | R6.TREE.11–14, R6.PLAN.15, RT-L, RT-L2, OBL-13, OBL-14 | VER | PREREG §25.2 "Landing": `preserve_check --commit <exec> --plan F` and `--base M`, and the landing diff against its first parent equal to the execution's own diff | **Adequate** with the explicit two-diff comparison in D10 |
| G15 | **Reproducibility and provenance**: which plan, checker and commit ran | R6.STAT.3, R6.REC.18–19, R6.EVID.1–8, R6.REPRO.1–4, R6.OUT.1–28 | VER for the claim; TOOL for the schema | Trial workflow. Its step "Inputs are full commit ids". `preserve_check --verify-run`, which binds `result.json` to the host run's `head_sha` and to W on `main` (PREREG §31.12.7–8). §A.42 item 1 recipe and expected result | **Adequate** for checks run in the workflow. Checks run outside it (`edits_check`, `--repo-scan`, `coverage_check`, the item-7 grep) get recorded commands, exit codes and output sha256 (D5) |
| G16 | **Tool self-integrity** | R6.CORE, CFG, ADAPT, A1CFG (not .4), SYN, VALID, GATE, CTRL, NOTE, STAT, PLACE, OBL-16 to OBL-28; SW1/SW2 | TOOL | The direct route's own checkers already carry it: `edits_check --self-test` (93 countercontrols), `preserve_check --self-test` (both directions), independence from the transformation, and agreement of two implementations | **Not required**. Its counterpart is already in place |
| G17 | **Approval and authorization** | R6.PUR.11, R6.STAT.4, R6.STAT.8 | governance | Procedural in both routes: owner records quoted with author and time (§A.42 item 7) | **Adequate**: unchanged |

Of the 445 requirements:

- **G16 and G17**, together with OUT, REC, RULE, DENY, DELEG and PLACE, account for about 260 requirements (STAT 10,
  NOTE 13, OUT 28, SPLIT 3, PROF 12, RULE 13, REC 25, DENY 6, DELEG 18, GATE 17, CTRL 30, PLACE 12, CORE 8, CFG 8,
  ADAPT 6, A1CFG 7, SYN 3, VALID 4, REPRO 4, EVID 8, OBL 29). These protect the tool's own correctness and generality.
- **The sections tied to a retirement purpose** are PUR, PIPE, ANCH, HP, CTX, HIT, CLASS, PLAN, TREE, RDIR, ITEM2 and
  RECON, about 185 requirements. Each maps to G1–G12 and G14 above.

***

## 2. Essential safeguards without an adequate direct equivalent, and the smallest cover

Each cover uses an existing checker or a bounded audit step. None is a new tool.

| Gap | Smallest cover | Step |
|---|---|---|
| G3: item 2 as frozen cannot pass | Restate item 2 in the amendment:<br>(i) `ledger_check.py build` at the final H, then the `edits_check.py --static` site-map cross-check against the rebuilt map: every `ptr` site has an edit and every edit maps to a site or to §6.2–6.6;<br>(ii) every extended criterion-5 hit at X that no edit covers is listed and classified by a non-author reviewer as finite-scoped, interrogative, open or scoped by reference, the method of #1169 c.7092885251 (a);<br>(iii) `preserve_check` exactness, which subsumes (b) | D2 |
| G4: E..H provenance | Finish `DRAFT-MERGES-HP.md` at the final H: the merge table, Phase-0 and `ledger-ext` hits on changed lines, and per merge "adds no unheld A1 hit", or the site joins the re-cut. Reuse its control, which reproduces r6's 113 sites. One non-author review | D3 |
| G6: lost findings | At the landing check, the reviewer lists every finding posted on the guiding PR, #1477 and #1169 since F, each with its disposition. Run `git log --diff-filter=DR --name-status F..M -- verification/ papers/ book/` and require that nothing removed carried a finding. Closes the scenario of #1598 without any tool | D9 |
| G1 / OBL-8 operational gaps | Without changing the checker:<br>gap 1: pass full 40-hex ids only;<br>gap 2: run the checker via `git show F:…/preserve_check.py` and record its sha256;<br>gap 5: read the exit status (§A.44);<br>gap 7: assert separately that the seven STALE ids exist in `verification/coverage/LEDGER.json`;<br>gap 6: run in a disposable clone;<br>gap 8: correct the docstring in the amendment (or defer it).<br>PUR.12: check that `git diff --raw H X` shows no mode other than `100644`/`100755` | D6 |

No other essential purpose lacks an equivalent.

***

## 3. Remaining effort and risk

| | Tool route (from `PREP.md` §1 and `DECISIONS-DRAFT.md` §1) | Direct route |
|---|---|---|
| Owner gate acts (§A.50) | 9: DP-2, G-A, G-B, G-C, G-D, G-E, G-F, G-G, G-H, in 3 interventions. Plus open decisions O-1 to O-14. Plus OBL-29's remedy, which needs design authority now withheld. Plus A13 adoption and the DR-3 superseding record | 5: (1) H, amending P, the 399-splice supersession for the named stale edits and dropping the tool prerequisite; (2) designating F; (3) the trial dispatches; (4) execution with the narrow SC-42 approval; (5) the landing merge. Steps 2–5 can be one conditional approval, as DP-1 asked |
| CI runs | At least 20: SW1, SW2 (hours), the DP-2 validation, the check-run at candidate F, TR5, control-suite, T0″, T1″, `verify.yml`, EI14-dispatch, about 9 plan-check arms (`PREP.md` §2.4), item14-landing and post-merge. Re-runs after any SW survivor or of the 24 FAILs | 4–6: T0″ and T1″ on the existing workflow; `verify.yml` on T1″; trial-verify and `verify.yml` at X; optionally one at L |
| Audit and record steps | 24 FAIL and 194 NOT RUN rows. F-1. hp.json. Context and hit records. Allow root with widening review. Eight or more rule records. Transition and prior descriptors. Configuration with review. Delegation review. OBL-1 parity script. B placement merge. OBL-8 closure. Plus every direct-route audit step below | D1–D10 (§4), each bounded and each on existing checkers |
| Main residual risks | The design keeps changing: 13 amendments in four days, with defects found in the tool itself (C-29, DR-3, F-1, PUR.12). OBL-29 is unremedied. SW1/SW2 may produce survivors that start new cycles. Research stays suspended. Scientific residuals are the same as the direct route's (R6.PUR.2, R6.PUR.7, R6.PUR.8) | Lexical coverage of unanchored paraphrases rests on review (the same as the tool). Manual landing steps could be done wrongly (mitigated: each reads an exit status). H drifts during the process (fail-closed: re-cut). The 10 + 7 stale edits need owner dispositions (shared). The 399-splice clause needs supersession (shared) |

### How the tool's design and failure modes should shape the direct audit

- **OBL-29 (#1598).** Keep findings in append-only host comments and check for deletions at the landing (D9).
- **C-29.** Harness mode admitted records without review or lint (r6 line 324; `cli.py` comments "OBL-28 C-29"). So
  every classification the direct audit uses must have its non-author review verified by the landing reviewer, with
  no shortcut through a "test mode".
- **DR-3 word-boundary defect** (A13 owner text). A regex check is never accepted alone. Each hit list is read by a
  reviewer, and each pattern carries one positive and one negative case. `edits_check --self-test` already does this
  for its patterns; extend the practice to the item-7 grep.
- **F-1.** Every input the amended plan consumes lives in F's record directory and is re-derived at the final H.
- **R6.PUR.12.** Add the mode check (D6).
- **R6.PLAN.17's eight gaps.** Use the covers in D6.
- **S11-2a/b/c countercontrols** (an unclassified new site, a dropped Phase-3 site, a J row marked S1 Yes). D2's
  reviewer checks each as a named case.
- **RT-L** (a landing that drops W's workflow). D10's two-diff comparison detects it.
- **`DRAFT-MERGES-HP.md` §2.** Reuse the walk control.

***

## 4. Recommendation: the direct route

| Step | Action | Owner gate |
|---|---|---|
| D0 | The owner records that the tool is not a prerequisite of A1 retirement. This supersedes, for this purpose only, the clause of #1169 c.7093128173 "amend `PREREG.md` to specify the new tool". All tool work is preserved | **G1** |
| D1 | Choose final H (merge freeze on `papers/`, `book/` and ledgered paths, H to L). Authorize amending P. Supersede the 399-splice clause for the 10 stale P edits, and give the O-13 dispositions of D402 and D404–D409 (`DRAFT-STALE-EDITS.md`; O-6). D402 must take option (a), re-cut with its adopted text, so that SM:1394 does not present finiteness-independence as established (§0 question 5) | **G1**, the same intervention |
| D2 | PREREG §9 at H: `edits_check.py --commit H --simulate`; re-cut and review the changed splices; `ledger_check.py build`; `--pins`; `--repo-scan --simulate --final`; `--static`; `preserve_check.py --build-ledger`, then `--verify-ledger` and `--self-test`. The restated item 2 (§2) | none; non-author review |
| D3 | E..H provenance audit (§2) | none; non-author review |
| D4 | Write amendment §32 of PREREG (contents below). Independent focused delta review of the candidate F | none; review |
| D5 | Designate F. Trials T0″ and T1″ (PREREG §31.8 with H replaced) on `a1exit-trial-verify.yml`, plus `verify.yml`. Record the commands, exit codes and output sha256 of the checks run outside the workflow | **G2**: F, then trials |
| D6 | The operational covers of §2 | none |
| D7 | #1468 re-check at the final H (`recheck.sh`, exit 0 or a reviewed READ). Independent scientific delta review of the exact X, covering the non-formalized items of §0 question 4 | none; reviews |
| D11 | Lean component: the item-10 kernel and Mathlib builds and `lean_axiom_check` at X, in CI. A reviewer reads the signature of every kernel id that a J row cites as finiteness-independent, and confirms that no theorem takes the `A1` predicate as a hypothesis | none; inside the D5 and D8 CI runs |
| D8 | Execution: X is a single-parent child of H equal to T1″'s tree plus `execution/`. §11 items 1–14 as amended, with `preserve_check --commit X --plan F`. Narrow SC-42 regeneration | **G3** (DP-4-like conditional approval) |
| D9 | Findings and deletion check (§2) | none |
| D10 | Re-resolve M. `preserve_check --commit X --plan F --base M`. Merge L. Check that `git diff M L` equals `git diff H X`. Merge the plan PR first or with L. Post-merge verification of TeX/PDF and FULL.pdf | **G3**, conditional; merge under §A.50 item 1 |

### What P's amendment must say (only what is necessary)

1. **New base H.** The §9 reconciliation record. Each changed splice explained. The stale-edit dispositions, citing
   the owner record.
2. **§11 item 2 restated**: (i) to (iii) of §2.
3. **§11 item 4.** "four entries" becomes the seven STALE ids (OBL-9). This applies on either route.
4. **§11 item 12.** "execution head's parent" becomes "the ledger base H".
5. **§11 item 7.** The decision rule P-5: keep the item as frozen if it passes at X; otherwise a separately reviewed
   restatement (`PREP.md` F-6, O-10).
6. **Landing (§25.2).** The two-diff equality and the D9 findings check. `--base M` fails closed, and a re-cut means a
   new F.
7. **The D6 operational rules.**
8. **Record pins, verification status (§A.46 item 4) and off-`main` references (§A.42 item 8).** No tool command, tool
   configuration or tool record is referenced.

Everything else in P (the 401 edits apart from the re-cuts, the checkers, the trial design, §25.2's safeguards) stays
as frozen.

***

## 5. Limits of this assessment

- Paper only. I ran no checker and no CI. The figures are quoted from the cited records, which are mostly WIP and
  unreviewed (`PREP`, `REG`, `DRAFT-*`).
- I read r6 by section and requirement id. I did not read all 7,500 lines or all 620 expectation rows. The mapping in
  §1 groups requirements by section, and a requirement filed under an unexpected section could belong to a different
  purpose.
- The exception checks of #1169 c.7092885251 were accepted at T1′ = `14ac71b4` on H = `53c6601a`. At a new H they
  must be redone; they are not carried over.

## 6. Full ids

| Short id | Full id |
|---|---|
| `P` | `4c79be642ca631573f06b444903be75ec4f5e2b6` |
| `D` | `9104bc5e910a0a5b98154f4e1b5cc3abe4d17b6c` |
| `A12` | `7715e9e2` (branch `tools/a1-v7-design-text-20261128`) |
| `A13` | `9433c2d2` (branch `tools/a1-v7-amendment13-20261128`) |
| `PREP` | `f45a29c3` (branch `research/a1exit-amendment-prep-20261128`) |
| `REG` | `a9d827a7` (branch `audit/a1exit-regression-20261127`) |
| `main` | `feca0cd4368d8845ea9570f77844df19098b81d8` |
| Trial workflow blob | `bca44ac06691363d10c70e8db2a3d352830488f2` |
