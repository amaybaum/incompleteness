# COMP-2 under OI-COMP-1 (#1220): evidence review for the plan (rev 0)

**Standing.** The evidence review beside `PLAN.md`. Paper-only: it makes no argument and runs no
computation. It records what the plan may cite, where each source is and how strongly it supports
what the plan uses it for. A drafting-agent record; nothing in it is established on `main`
(§A.46 item 1).

- **Pin.** `main` = `dac20314b45e5470e736f2ffa21fc9207cc31bb3`. Every `file:line` is read at the pin.
  The lines of `papers/SM.md` cited here (240, 294, 298) are unchanged from A5-PHYS's base
  `c5f36e50`.
- **Read method.** Read-only: `git show`, `git grep`, and the GitHub REST API (GET), 2026-11-30.
- **Labels.** [K] kernel theorem on `main` (statement read; proof kernel-checked); [P-main]
  manuscript on `main`; [R-main] research record on `main`, at the review standing it states;
  [W], [EC] as UNIV-1 labels its results; [OFF] not on `main` (§A.42 item 8); [L] literature;
  [Iss] Issue or comment, planning only (§A.45 rule 1).

***

## E1. Authorization and scope

- **COMP-2 planning.** #1220 comment 7282548981 (2026-11-30T15:10:12Z) records the owner's
  decision of 2026-11-30T15:08:10Z (`amaybaum`, coordinating session, relayed, quoted verbatim):
  "COMP-2: Use candidate dynamics from A5-PHYS rather than independently introducing competing
  premises. Investigate their computational consequences." and "Planning is explicitly authorized
  for all five new investigations. Execution and premise adoption require separate approval." It
  names the writer: Claude.
- **Full decision.** #914 comment 7282543616 (2026-11-30T15:10:01Z), same owner decision, quoted
  verbatim, with the table row for COMP-2 as above and: "Every proposed physical posit must satisfy
  the amended §A.29 requirements, including independent physical motivation, preservation of
  established results, independent predictions and rejection criteria." Accountable Issue for
  COMP-2: #1220. Planning is outside the five-lane execution cap.
- **Proportionality.** #914 comment 7280723092 (`amaybaum`, 2026-11-30T14:01:42Z): "Do not
  increase administrative or verification complexity merely because more investigations are
  running."
- **Staged aim (design guidance only).** Background (not an owner record): an earlier assessment text
  pasted into the coordinating session, which the owner did not confirm, proposed: identify a minimal physically motivated extension supporting at least one
  complete non-affine computational protocol (for example AND) before universal or quantum
  computation, without assuming universal gates, free preparation or arbitrary nonlinear readout.
  No repository record of it was located (finding F6). The plan uses it to choose the target
  (PLAN §2.3) and the relocation guard (PLAN §2.4); neither rests on it, since both follow from
  the recorded authorization and §A.29.
- **Governing rule.** AGENTS.md §A.29 at the pin, including the introduce-then-challenge bullet and
  its physical-first support levels (commits `6e52c68e`, `4fcd21c2`, `f63e2bdf`, 2026-11-30). The
  plan's §1 and §8 apply it.
- **#1220 planning status (Issue body and c.7276770518, read 2026-11-30).** Labels
  `tier: provisional`, `tier: exploratory`; planning ready; execution not authorized. No tier is
  cited as a ranking.

## E2. COMP-IFACE-1 (the interface COMP-2 matches or relaxes)

- **Where.** Plan rev 3 at `475225c8f5bdc7e8b3bd0a0965a5e36b8383f88c` on
  `research/comp-iface-1220-20261130`, guiding draft PR #1668 (open). [OFF]: not an ancestor of
  the pin.
- **Standing.** Reported accepted by the coordinating session. No acceptance comment or review was
  found on PR #1668 at read time (finding F5). COMP-2 does not rely on its acceptance: every
  definition it uses is restated in PLAN §1–§3.
- **What COMP-2 restates from it.**
  - The three levels (mathematical possibility, physical selection, operational realization) and
    the tiers T-adm, T-avail, T-exec, with "the free dynamics at every tick is T-exec by
    definition" (its §0, K8).
  - Components C1–C6, the closed status list and the weakest-part rule (its §2.1, §2.2); the
    ledger rows (its §2.4).
  - IS-1 to IS-4; the classes ENC, PROG, RD, FF, PRE (its §2.3). Its FF is feed-forward
    processing, not fan-out (finding F1).
  - K8's substitution: on M-lin every read bit is `ℓ(x) ⊕ b`, affine in `x`, so AND is not read in
    RD; cited there as agreeing with UNIV-1 Theorem L [W] (COMP-2's O1, CK1).
  - K4a, K4c (COMP-2's O2 and G-OP); RECFORM's C1b and C4 mapping and O-ACC-EXEC (its §3).
  - Its rev 3 distinction between an established obstruction ("closed on the anchor") and an
    unresolved physical mechanism (COMP-2 PLAN §7.1).
- **What COMP-2 changes, with the reason.**
  - ENC → ENC2: at q = 2^k with k ≥ 2, the only homomorphism ℤ/2 → ℤ/q is `b ↦ b·q/2`, and a
    linear map with coefficients in ℤ/q followed by reduction mod 2 sends `q/2` to 0 for q ≥ 4, so
    the homomorphic encoding transmits nothing under RD2. Any fixed symbol pair is admitted
    instead, and soundness is carried by RD2 (finding F2).
  - RD → RD2: the per-cell bit is fixed as reduction mod 2. A free choice of a single-cell
    predicate at q ≥ 4 computes AND from a linear sum (CK4; finding F2).
  - TF-C, TF-Q → TGT-AND, with fan-out FO2 and composition CMP2 added (findings F1, F3).

## E3. A5-PHYS (the source of the candidate dynamics)

- **Where.** Plan r3.2 at `952d5ef1dc650680be90b8f54db57fe71e95f9c7` on
  `research/a5-phys-1049-20261130`, directory
  `verification/programmes/substratum/a5-linear-affine-20261104/a5-phys-1049-20261130/`, base
  `c5f36e50`. [OFF]. No pull request with that head branch was found at read time.
- **Standing.** #1049 comment 7282173659 records the owner's approval (2026-11-30T14:55:26Z) of
  execution under the accepted plan `245bdbdf`, after a targeted amendment and independent
  re-review. Revisions r3, r3.1 and r3.2 implement that amendment and the rulings of #1049
  comment 7282352470 (2026-11-30T15:02:41Z). An acceptance record for r3.2 was not located
  (finding F5). No A5-PHYS result exists at read time.
- **What COMP-2 restates from it (PLAN §5).** The ladder `LIN_V ⊂ AFF_V^fix ⊂ AFF_V ⊂ AFF_* ⊂ G`
  with `LIN_*`, `LIN_*^site`; the candidates W0, W1f, W1, W3, W4, X1 with their classes and kinds;
  H-bridge, with each candidate's declared real-valued extension, background and small parameter;
  the must-preserve set M (M-1, M-8, M-10, M-11) by name only; rejection of members under (h2) and
  EXCLUDED under a whole-class proof; outcomes D0–D4 and the robustness clause; its K6
  (relabelling) as the source of COMP-2's CK9; its §9 disclosure that D1 is the expected first
  match and that Q's explosive vacuum is a member that may be rejected at M-8.
- **What COMP-2 needs from A5-PHYS's execution (support; a gap until on `main`).** Its accepted
  outcome and first match; its declared backgrounds and small parameters (BG2, REG); any member or
  subclass its derivations of M are carried on (MS-c); its rejected members and EXCLUDED
  candidates.

## E4. Sources on `main`

| Source | Label | Used for |
|---|---|---|
| Main:738, posit ledger items (v) (rounded rule as numerical motivation), (vii) (A5), (xiii) (second-order form) | [P-main] | The candidates' common carrier; Q's standing (MS-b) |
| Main:298, the q = 2 update `u'_x = Σ_{z∼x} u_z + v_x`, `v'_x = u_x` | [P-main] | M-lin in CK1 |
| SM:240 (affine criterion; S1 as A5-PHYS reads it), SM:294 (invariants of the exact linear rule), SM:298 (modular-linear exact rule; the floor in the rounded rule is a different operation) | [P-main] | S1 in CK2; Q's standing |
| `verification/programmes/oi-qm/reconstruction/univ-1-20261119/RESULT.md`: Definition U; Theorem L [W] (linear members, q a prime power, not Turing-universal); Proposition 1.4 [W, EC A4] (Q not affine under any relabelling); Lemma 2.1 (Q on background 2^15 equals the integer rule RZ); the missing block ("a mechanism that moves a line signal off its line"); the billiard-ball countercontrol (§7) | [R-main], ACCEPT WITH NITS at `74ab936a`, delta confirmed at `ec0101ee` | O1 agreement; Q ∈ `G` \ `AFF_*`; COMP-Q; CK3 |
| `.../univ-1-20261119/checks/univ_checks.py` (blob `6ad7ea07`): `bbm_step`, `bbm_run`, `checks_F` (wire, collision turn, crossing, interaction gate, fan-out with B = 1, memory, all verified) | [R-main] | CK3 gate and fan-out; Stage 2 reuse |
| `verification/programmes/oi-qm/reconstruction/univ-2-20261120/RESULT.md`: bounded negative for a controlled turn in Q over its preregistered gadget families; no obstruction proved | [R-main], ACCEPT-WITH-NITS at `8866cf4a` | COMP-Q; the gadget families Stage 2 may reuse |
| `verification/lean-mathlib/OIBridge/StructuralClosure.lean`: `substratumGen_not_control` | [K] | O2, CK10 |
| `verification/lean-mathlib/OIBridge/SubstratumInterfaceAudit.lean`: `a2_every_substratum`, `waveSubstratum_A5`, `obs_dynamics_avail` | [K] | Every second-order candidate is a bijection; W0's positive member (A5-PHYS K5); T-avail of φ |
| `verification/programmes/substratum/a5-linear-affine-20261104/A5-LINEAR-AFFINE.md` (B0.2: an affine rule with a fixed point is translation-conjugate to its linear part) | [R-main], at its stated standing | W1f ⊂ `AFF_V` and its translation scope |
| `verification/audits/foundations/posit-min-20261120/AUDIT.md` (non-affinity clause read by X1) | [R-main] | X1's definition |

## E5. Off-`main` trace (§A.42 item 8)

| Reference | Claim it is attached to | Classification |
|---|---|---|
| COMP-IFACE-1 rev 3, `475225c8`, PR #1668 | Definitions of PLAN §1–§3 | Provenance: the plan restates every definition it uses and its controls do not take COMP-IFACE-1's conclusions as premises |
| A5-PHYS r3.2, `952d5ef1` | Candidate classes and ladder (PLAN §5) | Provenance: restated in full |
| A5-PHYS accepted outcome, declared choices, rejected members, MS-c | Headline (PLAN §7.2), BG2, REG, MS-c | Support off `main`: a gap. Closed by A5-PHYS's accepted record landing on `main` no later than COMP-2's result; otherwise COMP-2 lands with H-PENDING-A5 and no claim resting on A5-PHYS (PLAN §12) |
| RECFORM (#914; PR #1662) and RECFORM-2 (PR #1673) | C1b, C4 statuses | Provenance: carried as PENDING-RF or "no source"; no COMP-2 verdict uses their content |
| UNIV-1 and UNIV-2 review comments on PR #1432 and #1444 | Review standing of E4 rows | Provenance; the records themselves are on `main` |
| Owner decisions on #1220, #914, #1049 | Authorization and A5-PHYS standing | [Iss], quoted with author and time (§A.42 item 7) |

## E6. Literature for the controls

- N. Margolus, "Physics-like models of computation", Physica D 10 (1984) 81–95: the billiard-ball
  block CA (CK3, CK8).
- E. Fredkin and T. Toffoli, "Conservative logic", Int. J. Theor. Phys. 21 (1982) 219–253:
  composition of interaction gates with fan-out and routing (CK3's CMP2).
- Bibliographic records only, from memory; to be confirmed from the sources before Stage 2. If
  CMP2 for CK3 cannot be constructed exactly within the bound, PLAN §6 states the consequence.

## E7. Findings

- **F1.** COMP-IFACE-1's FF is feed-forward processing (XOR into a frame). It contains no fan-out
  condition; its universal task families imply fan-out and composition without stating them.
  COMP-2 adds FO2 and CMP2 as explicit requirements.
- **F2.** COMP-IFACE-1's ENC and RD are stated for the q = 2 anchor. At q = 2^k, k ≥ 2, the
  homomorphic encoding is degenerate under a mod-2 read, and an unrestricted single-cell predicate
  computes AND from a linear sum (`x1 + x2`, second bit; CK4). Soundness of the interface must
  therefore be stated as a property of the read map, which ENC2 and RD2 do.
- **F3.** For a rule outside `AFF_V` in the read labels, gate-level non-affinity (TGT-0) may follow
  from one step of the rule; for Q the floor in the update acts as a threshold. This is unchecked
  and disclosed as expected (PLAN §11). It is why TGT-0 is a diagnostic and TGT-AND requires FO2
  and CMP2.
- **F4.** W4 = `G` contains W0, so no class-wide statement about computation holds for W4 in either
  direction; a W4 verdict is about members. Choosing the member is where a capability can be
  imported (G-SEL), which is why member sources are fixed in advance (PLAN §5).
- **F5.** No acceptance record was located for COMP-IFACE-1 rev 3 on PR #1668, or for A5-PHYS
  r3.2. Both are reported accepted by the coordinating session. The plan uses neither's
  conclusions as premises (E5).
- **F6.** The staged-aim statement relayed for this plan has no located repository record (E1).
