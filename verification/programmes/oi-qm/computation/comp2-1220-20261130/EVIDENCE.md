# COMP-2 under OI-COMP-1 (#1220): evidence review for the plan (rev 1.1)

**Standing.** The evidence review beside `PLAN.md`. Paper-only: it makes no argument and runs no
computation. It records what the plan may cite, where each source is and how strongly it supports
what the plan uses it for. A drafting-agent record; nothing in it is established on `main`
(§A.46 item 1).

**Revision.** Rev 1 answers the review of rev 0 at `7449e69e`: E3 is re-pinned to A5-PHYS plan
r3.3 and its report; E2 is shortened; E4 adds UNIV-1 Lemma 2.1's use in PLAN §11; E5's rows follow
the re-pin; F5 is updated; F7 is new. Rev 1.1 re-pins the A5-PHYS report to revision 1.1 at
`5990f8fa` (E3, E5) and records its scope for the §5.1 rejection.

- **Pin.** `main` = `dac20314b45e5470e736f2ffa21fc9207cc31bb3`. Every `file:line` is read at the pin.
  The lines of `papers/SM.md` cited here (240, 294, 298) are unchanged from A5-PHYS's base
  `c5f36e50`, at which its plan and report cite sources.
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
  `research/comp-iface-1220-20261130`, guiding draft PR #1668 (open). [OFF].
- **Standing.** Reported accepted by the coordinating session; no acceptance comment or review was
  found on PR #1668 at read time (F5). COMP-2 does not rely on the acceptance.
- **Restated in PLAN §1–§3:** the three levels and tiers (its §0); components C1–C6, statuses and
  ledger (its §2.1–§2.4); IS-1 to IS-4 and ENC, PROG, RD, FF (its §2.3), where FF is feed-forward,
  not fan-out (F1); K8's substitution on M-lin (COMP-2's O1, CK1); K4c (G-OP); the RECFORM mapping
  and O-ACC-EXEC (its §3); the distinction between an established obstruction and an unresolved
  mechanism (its §8).
- **Changed, with the reason:** ENC → ENC2 and RD → RD2 (F2); TF-C, TF-Q → TGT-AND with FO2 and
  CMP2 (F1, F3, F7).

## E3. A5-PHYS (the source of the candidate dynamics)

- **Where.** `research/a5-phys-1049-20261130`, directory
  `verification/programmes/substratum/a5-linear-affine-20261104/a5-phys-1049-20261130/`; sources
  cited at `main` `c5f36e50`. [OFF]. No pull request with that head branch was found at read time.
  - Plan and evidence r3.3 at `45cea5c481ac6f1bd020baa15b5c7970efa420db` (parent `952d5ef1`, r3.2).
    r3.3 adds the definition of an admissible extension (one stated formula per class, reducing to
    the rule mod q on the declared representatives, (h3) applying; the declared extension,
    background and small parameter are not (a3)/(b3) variants) and the M-11 uncertainty rule.
  - Execution report, revision 1.1, at `5990f8fa` (parent `3185d86b`, revision 1, which answers
    the independent result review of r0 at `c36d498a`; revision 1.1 applies the delta-check nits).
    The first match is unchanged from r0. Its standing line reads "Model-written paper derivation
    awaiting independent non-author result review".
- **Standing.** #1049 comment 7282173659 (owner, 2026-11-30T14:55:26Z) approves execution under
  the accepted plan `245bdbdf` after a targeted amendment and re-review; #1049 comment 7282352470
  records the rulings r3.1 implements. r3.3's revision line cites "the acceptance of r3.2 at
  `952d5ef1`" (F5).
- **Restated in PLAN §5 from the plan:** the ladder `LIN_V ⊂ AFF_V^fix ⊂ AFF_V ⊂ AFF_* ⊂ G`;
  candidates W0, W1f, W1, W3, W4, X1; H-bridge and the declared choices; M (M-1, M-8, M-10, M-11) by
  name; rejection under (h2) and EXCLUDED under a whole-class proof; D0–D4 and robustness; its K6.
- **Taken from the report (support off `main`; a gap until accepted and on `main`, E5):**
  - §4 declared extensions: for W4, W3, X1 the state lift with background "uniform state
    c = ⌊q/2⌋ in both slices" and small parameter "ε = 1/A for deviations of amplitude A about the
    background, and inverse wavelength"; for W0, W1f, W1 the integer lift, background "any".
  - §4 disclosure: "The mid-alphabet background was chosen knowing UNIV-1's marker AW-UNIV-1: Q's
    vacuum at 0 is explosive, and its mid-alphabet background is exactly RZ." (PLAN SK2.)
  - §5.1: under H-bridge, the formalization (L0)–(L3) of a leading-order description and
    translation invariance (T), every scalar-coupled member (coupling α·I), affine offsets
    included, has at d ≥ 2 a leading-order lift that is unstable at long wavelength or not
    massless, or none at all (α ≡ 3⁻¹ mod 2^16; α ≡ q/2), and is rejected at M-8 under those
    conditions; this covers M-lin and Main's A5 model. Multi-component members
    with integer matrix couplings are open (N-a); W0, W1f, W1 are not EXCLUDED.
  - §5.4 and §7: R_q about c reproduces M-8 at leading order (wave equation, speed 1/√3) under H-R,
    in the regime where the rounding is a bounded perturbation; MS3 flag raised (provenance as a
    rounding of the linear rule), so "under D3 that member does not count".
  - §5.5, §6: W1f, W1, W4 ADMISSIBLE-WITH-COSTS pending nodes; first match D1, INCONCLUSIVE between
    outcomes 2 and 3, naming N-a (multi-component linear members at M-8), N-b (non-affine rules not
    built from the linear formula at M-8), N-c (M-10 for any surviving member), N-d (predictions
    for W3, X1); D2 fails under every resolution.
  - §2.1 support levels (mathematical / physical / empirical) per reading, printed in MS-c rows.

## E4. Sources on `main`

| Source | Label | Used for |
|---|---|---|
| Main:738, posit ledger items (v), (vii), (xiii) | [P-main] | Common carrier; Q's standing (MS-b); CK9's base labels |
| Main:298, the q = 2 update | [P-main] | M-lin in CK1 |
| SM:240 (affine criterion; S1), SM:294 (rounded rule R_q), SM:298 (modular-linear exact rule; floor on representatives) | [P-main] | CK2; Q |
| `verification/programmes/oi-qm/reconstruction/univ-1-20261119/RESULT.md`: Theorem L [W]; Proposition 1.4 [W, EC A4]; Lemma 2.1 [W, EC D1] (Q about 2^15 equals RZ for \|y\| < 2^15; one direction); the missing block; the billiard-ball countercontrol | [R-main], ACCEPT WITH NITS at `74ab936a`, delta confirmed at `ec0101ee` | O1 agreement; Q ∈ `G` \ `AFF_*`; PLAN §11's one-step result; CK3; CK9's deviation labels |
| `.../univ-1-20261119/checks/univ_checks.py` (blob `6ad7ea07`): `bbm_step`, `bbm_run`, `checks_F` (interaction gate; fan-out as presence of (A, A, ¬A) with B = 1; collision turn; crossing; memory) | [R-main] | CK3; Stage 2 reuse |
| `verification/programmes/oi-qm/reconstruction/univ-2-20261120/RESULT.md` (bounded negative for a controlled turn in Q; gadget families) | [R-main], ACCEPT-WITH-NITS at `8866cf4a` | Stage 2 families |
| `verification/lean-mathlib/OIBridge/SubstratumInterfaceAudit.lean`: `a2_every_substratum`, `waveSubstratum_A5` | [K] | Every second-order candidate is a bijection; W0 control member |
| `verification/programmes/substratum/a5-linear-affine-20261104/A5-LINEAR-AFFINE.md` (Proposition B0.2) | [R-main] | W1f's translation; CK9's range |
| `verification/audits/foundations/posit-min-20261120/AUDIT.md` (non-affinity clause) | [R-main] | X1 |

## E5. Off-`main` trace (§A.42 item 8)

| Reference | Claim it is attached to | Classification |
|---|---|---|
| COMP-IFACE-1 rev 3, `475225c8`, PR #1668 | Definitions of PLAN §1–§3 | Provenance: restated in full; no conclusion used as a premise |
| A5-PHYS plan and evidence r3.3, `45cea5c4` | Ladder, candidates, H-bridge and admissible extension (PLAN §5) | Provenance: restated |
| A5-PHYS report revision 1.1, `5990f8fa` (under review; r0 `c36d498a` and revision 1 `3185d86b` provenance) | BG2, REG's ε, rejected members, MS3, D1 and N-a to N-d, support levels (PLAN §4, §5, §7.2, §11) | Support off `main`: a gap. Closed by the accepted report landing on `main` no later than COMP-2's result; otherwise COMP-2 lands with H-PENDING-A5 and no claim resting on the report |
| RECFORM (#914; PR #1662), RECFORM-2 (PR #1673) | C1b, C4 statuses | Provenance |
| UNIV-1, UNIV-2 review comments (PR #1432, #1444) | Review standing in E4 | Provenance; records on `main` |
| Owner decisions on #1220, #914, #1049 | Authorization; A5-PHYS standing | [Iss], quoted with author and time (§A.42 item 7) |

## E6. Literature for the controls

- N. Margolus, "Physics-like models of computation", Physica D 10 (1984) 81–95 (CK3, CK8).
- E. Fredkin and T. Toffoli, "Conservative logic", Int. J. Theor. Phys. 21 (1982) 219–253 (CK3's
  FO2 and CMP2).
- Bibliographic records from memory; confirmed from the sources before Stage 2.

## E7. Findings

- **F1.** COMP-IFACE-1's FF is feed-forward processing (XOR into a frame); it states no fan-out
  condition. COMP-2 adds FO2 and CMP2.
- **F2.** At q = 2^k, k ≥ 2, the only homomorphism ℤ/2 → ℤ/q is `b ↦ b·q/2`, and a linear map
  followed by reduction mod 2 sends `q/2` to 0, so a homomorphic encoding transmits nothing under a
  mod-2 read; an unrestricted single-cell predicate computes AND from a linear sum (CK4). Soundness
  is therefore placed on the read map (RD2).
- **F3.** With one ENC2 pair for every input, exchanging `s0` and `s1` and complementing the output
  relate AND, NOR, NAND and OR only. TGT-0 and TGT-AND(a) accept every odd-weight function.
- **F4.** W4 = `G` contains W0, so no class-wide statement about computation holds for W4; a W4
  verdict is about members, and member choice is where capability can be imported (G-SEL).
- **F5.** No acceptance record was located on GitHub for COMP-IFACE-1 rev 3 (PR #1668). For A5-PHYS
  r3.2, r3.3's revision line cites "the acceptance of r3.2 at `952d5ef1`"; no GitHub record of that
  acceptance was located, and A5-PHYS has no pull request. The A5-PHYS report is under review.
  COMP-2 uses neither plan's conclusions as premises (E5).
- **F6.** The staged-aim statement has no located repository record (E1).
- **F7.** By UNIV-1 Lemma 2.1, Q about c = 2^15 with `s0 = c`, `s1 = c + 1` and inputs at `e1`, `e2`
  holds `c + (x1 ∧ x2)` at both common neighbours at tick 1, in ENC2 form. Gate-level non-affinity
  and two-cell presence are therefore geometric for Q; PLAN §2.2 requires consumption by two
  downstream gates (FO2) and ENC2-form outputs (CMP2).
