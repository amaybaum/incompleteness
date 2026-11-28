# DRAFT — item 7: the frozen expectation kept, and a preregistered decision rule (proposal only)

Companion to `PREP.md` (finding F-6, decision O-10). Not adopted. Adoption is part of the plan amendment and needs the
owner's approval (AGENTS.md §A.50 items 2 and 5).

## 1. What stays

§11 item 7 keeps its frozen text and expectation: "Corpus grep for `\bA1\b`, 'total-finiteness', 'posit (ii)', 'item
(ii)', 'finiteness posit': only the ledger's false positives remain; grep of posit counts ('Fourteen', 'six
structural', 'sixth of'): zero". The O-13 adoption preserves "Item 7, exactly as frozen" (#1169 comment 7132479512).
Its tool form is the `item7` arm, `terms --commit X --profile item7-literal` (R6.PLAN.8).

## 2. Why a rule is needed

R6.PLAN.8 records that item 7 as frozen "does not pass at T1′ or at `X_rep`": seven lines carry the legitimate count of
the bijection's properties (W1). R6.PLAN.18 and OBL-5 require any restatement to be a plan amendment with its own
preregistered text, an independent review of the deny set, the `resid` profile and the W1 rules, and the owner's
authorization, adopted before any trial claims item 7.

At `main` `9be526b6` the count literals occur on 5 corpus lines, against 14 at `53c6601a`. Each of the 5 lies inside
the `old` of a P edit: D220 (glossary:13), D221 (FULL:6506), D226 (Main:736), D241 (ch02:120), D242 (FULL:750). The
lines that #1589 and #1591 rewrote no longer carry a count. Whether item 7 passes as frozen at the final X is therefore
an open measurement, not a known failure. The rule below fixes in advance how that measurement decides the route. It
fixes no expected number.

## 3. The rule (proposed preregistered text)

> **Item 7 at the base H.** Item 7 keeps its frozen statement. Its scope is `papers/*.md` and `book/*.md`. Active files
> outside that scope that use "the sixth structural assumption" for A6 are outside item 7 (OBL-4).
>
> Before the candidate F is requested, the `item7` arm is run on the X predicted from the candidate, by the tool with
> the same arguments on a local checkout of `T_land`. Its decision is read from the structured result. A dispatch of
> the pinned workflow for this run is a launch under the plan's trial and pre-freeze gates (AGENTS.md §A.50 item 2;
> G-C, DP-3) and is made only under that approval. The local run needs none.
>
> 1. **PASS.** Item 7 is checked as frozen. The `item7` arm is the plan's mandatory check for item 7. `item7-amended`
>    is not adopted and no trial claims it.
> 2. **Not PASS, with every finding a line whose count or pointer the ledger lists as a false positive, or a line
>    that a W1 rule re-derived at H (the allow root, R-6) accepts as a legitimate count of the bijection's
>    properties.** Item 7 as frozen cannot pass as written. The restatement `item7-amended` (`terms --commit X
>    --base H --ledger F:ledger.json --check item7 --final`, `checks.item7` as in R6.PLAN.18) is put to the owner with
>    its own preregistered text and the independent review OBL-5 requires. Until the owner adopts it, no trial claims
>    item 7, and F is not requested.
> 3. **Not PASS, with any other finding.** The finding is a retirement defect. It is corrected in the edit list by §9
>    step 3, and the rule is applied again. A restatement of item 7 is not a remedy for it.
>
> The run, its inputs and its result are recorded outside this directory (§31.12.17, "The regress").

## 4. Negative controls carried from r5

NC1–NC5 of r5 are kept as the rule's countercontrols. Each must make `item7` fail:

- NC1: the SM:1394 phrase;
- NC2: ch09:137's count;
- NC3: "Fourteen items, …";
- NC4: a bare "(finite under A1)" pointer;
- NC5: "sixth of".

NC1 and NC2 are re-cut at H, because their source lines were rewritten by #1589 and #1591. The tool countercontrol
S11-7 (the H-form "Fourteen items" reinstated, FAIL in the literal check and in DR-5) is the tool side (R6.PLAN.8).
