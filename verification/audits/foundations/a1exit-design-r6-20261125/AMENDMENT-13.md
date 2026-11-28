# r6 amendment 13: the suffix floor in the allowlist, the shifted tree of RT-SHIFT, the RECON-OPB procedure and agent-session identity strings (draft r1)

**Owner decision.** amaybaum, in the coordinating session, 2026-11-28, recorded at #1577 comment 7242918357
(2026-11-28T17:18:44Z). The owner's answer, verbatim:

> I agree with the minimal identity change. The four-role scheme is unnecessary given the existing design requirements. There is no reason to introduce additional governance or schema complexity.
>
> Approve the following scope for Amendment 13:
>
> 1. **D7:** Allow only the design-fixed suffix floor.
> 2. **RT-SHIFT:** Exempt only the shifted tree E′, preserving pinned-E protection.
> 3. **RECON-OPB:** Introduce one gate procedure that independently compares the two runs' recorded site verdicts.
> 4. **Reviewer identity:** Minimal identity change only. Permit a GitHub login or a stable agent-session identifier in the existing identity fields, with the corresponding adjustment to R6.REC.6. Retain all existing review requirements, without introducing new fields, roles or checks.
>
> Proceed with independent review of Amendment 13.
>
> Handle the DR-3 word-boundary correction separately as a rule defect, through a superseding independently reviewed rule record.
>
> Continue the outstanding authorized implementation and verification work. SW1 and SW2 remain mandatory before DP-2 readiness.
>
> No broader design revision is authorized.
>
> The only implementation detail worth checking is that the stable agent-session identifier remains distinguishable from the prohibited run identifiers. Otherwise, the proposed amendment is sufficient based on the design provisions you've quoted.

**Status.** Draft r1, for the independent review the decision requires. It changes nothing else in r6, its
amendments 1 to 12, or the staging supplements S-1 and S-2. Adoption authorizes no merge, dispatch, freeze, trial or
reserved gate, DP-2 included.

**Goal link (AGENTS.md sec. A.47).** A1 retirement (#1477, #1577). It decides whether the engine may hold the
executed-path floor that R6.CFG.4 fixes, whether deny profiles run on RT-SHIFT's shifted tree, how the gate itself
derives RECON-OPB's comparison, and whether an agent session's identifier is an identity string.

## 1. Requirement text

Each change is made in place in DESIGN-r6.md and marked "(amendment 13)".

### 1.1 D7: the executed-path floor (R6.CORE.5)

The last item of R6.CORE.5's allowlist ends with ";" instead of ".", and one item follows it:

> - the five suffixes of the executed-path floor that R6.CFG.4 fixes, `.py`, `.lean`, `.yml`, `.yaml` and `.sh`;
>   a suffix a configuration adds to `executed_suffixes` is not on the allowlist (amendment 13).

The allowlist exempts values (R6.CORE.3), so the item admits every engine string literal whose value is one of
these five suffixes, and no other value.

### 1.2 RT-SHIFT: the shifted tree (R6.PROF.4)

The sentence "Deny profiles run on every tree an operation evaluates except `E` and `H`, the retired-form trees
named in the configuration (`roles.pin` and `roles.scientific_base`); in op D they run on the named commit,
whatever it is (sec. 3)." reads:

> Deny profiles run on every tree an operation evaluates except `E` and `H`, the retired-form trees named in the
> configuration (`roles.pin` and `roles.scientific_base`), and the shifted tree `E'` of the RT-SHIFT control
> (R6.CTRL.11): `E` with one blank line prepended to `papers/Main.md` and to the FULL book file and every other byte
> equal to `E`'s; a tree that differs from `E` in any other byte is not exempt (amendment 13); in op D they run on the
> named commit, whatever it is (sec. 3).

R6.PROF.4's control list gains RT-SHIFT.

### 1.3 RECON-OPB: one gate procedure (R6.GATE.8)

The `rtl2` item of R6.GATE.8's gate-evaluated procedures ends with ";" instead of ".", and one item follows it:

> - `site-equal`: for RECON-OPB (R6.RECON.23), the site states that op C's result records for its in-process op B
>   equal, site by site, the site states that the standalone `coverage` run records; the recorded site-state digest
>   equals the canonical sha256 (R6.RECON.29) of the recorded site states; and op C's recorded op B inputs equal the
>   standalone run's inputs. The gate rejects a retained copy of op C's result that fails any of these (amendment 13).

### 1.4 Identity strings (R6.RECON.29 table, R6.REC.6)

The identity-string row of R6.RECON.29's encodings table reads:

> | identity string | `author` and `reviewer`: a GitHub login or a stable agent-session identifier, an identity string as S-2 S2.1 defines it; not a run, check, Issue or URL (R6.REC.6) (amendment 13). Two identity strings are the same identity when their keys are equal (S-2 S2.2) |

The grammar and the comparison are S-2 S2.1 and S2.2 (adopted at `0425f908`, sec. 5); this amendment adds no definition.

In R6.REC.6, "(a URL or run id rather than a person)" reads "(a URL or run id rather than a person or an agent
session)".

## 2. Rows, catalogue and control lists

| Row | Change | Before (SHA-256) | After (SHA-256) |
|---|---|---|---|
| RT-SHIFT | `requirements` reads `["R6.CTRL.11", "R6.PROF.4"]` | `c8e030b200a599464dc1c61e7acd0776a1c0b428716eccd9fb9c30935974aa9e` | `10bbd652542a633be1a894bf7b2ecb178f3cf8c2d2caf4617fe7746c93c450c3` |
| RECON-OPB | gains, after `expect`, the `procedure` below; its cases are unchanged | `97d9341cea4e4b93ad9c1658834f73ef0e6e424a757a3950af086fb8fe5c11ca` | `5b239b651088fd9268ef3133a6761cbe9958a423fe2c7eecca9aed08cd4a81d7` |

Digests are of each row's canonical JSON (R6.RECON.29). RECON-OPB's `procedure`:

> {"name": "op-b-equality", "lib": "site-equal", "evidence": ["op C's result.json, with the site states, inputs and site-state digest it records for its in-process op B", "the standalone coverage run's result.json, with the site states it records, and its argv", "per countercase, each retained inconsistent copy of op C's result"]}

Table 17.1: the RT-SHIFT entry's requirements read "R6.CTRL.11, R6.PROF.4". REQUIREMENTS.json: R6.PROF.4's
`controls` gain RT-SHIFT, as its control list in DESIGN-r6.md does (R6.GATE.12, R6.CTRL.1).

## 3. Preservation

No other requirement, expectation row, case, control or catalogue entry changes. No acceptance criterion is weakened
and no mandatory control is removed. `E` and `H` stay exempt as the configuration's `roles.pin` and
`roles.scientific_base`. The DR-3 correction is a superseding rule record with its own review and is not part of
this amendment. SW1, SW2, DP-2 and every other reserved gate remain as they stand.

## 4. References (AGENTS.md sec. A.42 item 8)

| Reference | Used for | Classification |
|---|---|---|
| #1577 comment 7242918357 | the owner decision, quoted with author and time | support: the owner's answer, quoted verbatim above with author and time (sec. A.42 item 7); the comment is provenance for the quotation |
| commit `9104bc5e910a0a5b98154f4e1b5cc3abe4d17b6c` | the design text and rows this amendment changes | support on main once this amendment lands (the parent of its first commit): the "Before" row digests and the replaced text |
| staging S-2 `AMENDMENT-S-2.md` (S2.1, S2.2, sec. 5), on the #1577 tool branch | the identity-string grammar and comparison the identity row cites | support off `main` until it lands with the tool (Amendment 8, M8-11) |
