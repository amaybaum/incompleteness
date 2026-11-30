# GRAV-PHYS (#873, #1245): addendum: SUB-CAP replaced by SUBSTATE-1's conditional conclusions

## Standing

- **GRAV-PHYS** was accepted at `17cef481ef5930a597e684f9b12191bddcf55ccb`, with headlines G-REF: OPEN-STEP and G-BD: OPEN-STEP + NO-CONSUMER. No existing file of the unit is edited. This addendum states how the open dependency SUB-CAP is read from now on.
- **SUBSTATE-1** was accepted at `e2fbc164faf241989d47dad3eb6b42a0e2486755` on `research/substate1-1014-20261130`. Its `verification/programmes/substratum/substate1-1014-20261130/RESULT.md` has git blob `b9f55a6c2efa358932abeee551fc22bcab14d820` and SHA-256 `9209121e01e7c8064249de1cbe48cff5e07677f78b142976194907d88e21def0`. Its §3 ("Boundary capacity (SUB-CAP), for the GRAV-PHYS addendum") is the input used here.
- **Authority.**
  - Owner `amaybaum`, #873 c.7287260174 (2026-11-30T18:03:09Z): "Reconcile SUBSTATE-1 with GRAV-PHYS through a limited addendum after SUBSTATE-1 is accepted." The same record: "E3 remains closed under decision N. H-GROW remains excluded, and the general #1169 restriction remains in force."
  - Owner `amaybaum`, #1014 c.7287618500 (2026-11-30T18:17:04Z): "Proceed with the previously authorized limited addendum. Replace the open boundary-capacity dependency with SUBSTATE-1's actual conditional conclusions. Do not treat finite boundary entropy as established or reopen the gravitational investigation." The same record: "Finite boundary entropy — Conditional, not established unconditionally."
- **Method.** Reading only. No derivation is extended and no node is re-analysed.

## 1. SUBSTATE-1's conclusions used (RESULT §3)

- **Microscopic cardinality (M):** not bounded in any model.
- **Observational capacity (O):** finite per observer by ledger (xv). This is consistency only; it is not derived.
- **Boundary entropy (B):** finite only at finite readout resolution. Finite boundary entropy needs a further condition, that the accessible boundary degrees of freedom are read through finite partitions, and no candidate supplies it. As relative entropy against Haar measure it is finite on W-p and infinite on W-R.
- **The slope route** (the shell-counting step behind GR:58):
  - Blocked within the scope SUBSTATE-1 tested: the free linear wave map; the energy class 𝓔; two-cell readouts; NG-p within its listed scope.
  - Available only on finite alphabets, and there only with H2 and H4 posited.
- **For G-BD:** there is no unconditional boundary-capacity result. Any use is conditional on:
  - (a) finite per-site alphabets with H2 and H4 posited; or
  - (b) a finite-partition readout condition for boundary modes, together with an energy class outside 𝓔, which is open.

## 2. Sites: the open SUB-CAP dependency and what it now reads

| File and section | Reads at `17cef481` | Reads under this addendum |
|---|---|---|
| CHECKPOINT-S4, Header, "Named conditions on every label" | SUB-CAP carried as an explicit conditional dependency | SUBSTATE-1's conclusions (§1 above): M unbounded; O finite by (xv), as consistency only; B finite only under a finite-partition readout condition that no candidate supplies; G-BD uses conditional on (a) or (b) |
| CHECKPOINT-S4, Dependency register, row SUB-CAP | "SUBSTATE-1 (#1014), conditional dependency"; enters B1 (the boundary count K) | Conditions (a) or (b) of §1. They enter B1.2 only (deep-sector temperature). They do not enter B1.1 (below) |
| CHECKPOINT-S4, B1.1, "SUB-CAP enters here" | K could change if SUBSTATE-1 changed which boundary degrees of freedom couple | B1.1 uses no boundary capacity and no boundary entropy. K is a geometric count of boundary sites with deep neighbours in the Main:298 update over F_2, and SUBSTATE-1 bounds neither the lattice nor its coupling graph: its bounds concern M and B, not K. The sentence is withdrawn as unused, not marked satisfied. B1.1 is stated for the F_2 update; SUBSTATE-1's continuum-carrier models are outside its scope and are not covered by it |
| CHECKPOINT-S4, B1.2, label conditions | UNDECIDED {pushforward (Markov) condition; deep-sector temperature, or law selection; SUB-CAP} | UNDECIDED {pushforward (Markov) condition; law selection; a deep-sector temperature, available through GR:58's counting step only under (a) finite per-site alphabets with posited H2 and H4, or (b) a finite-partition readout and an energy class outside 𝓔 (open)}. Neither (a) nor (b) is established |
| CHECKPOINT-S4, B1, "H-MEAS label" line; label table row H-MEAS | {pushforward; law selection; SUB-CAP} | {pushforward; law selection; conditions (a) or (b) for a deep-sector temperature} |
| VERDICT-S5, Header, "Named conditions on every verdict" | SUB-CAP carried as an explicit conditional dependency | As the CHECKPOINT-S4 header row above |
| VERDICT-S5, §2, G-BD step table, row SUB-CAP | "The boundary count K in the product-law threshold" | "Conditions (a) or (b) (SUBSTATE-1 RESULT §3), for a deep-sector temperature in S4 B1.2". The K entry is removed (see B1.1) |
| VERDICT-S5, §5 CK-F, row SUBSTATE-1 | "SUB-CAP is a named conditional input only" | SUBSTATE-1 RESULT at `e2fbc164`: conditional conclusions as in §1. Off `main` (§4 below) |
| PLAN.md :97, :221, :307; EVIDENCE.md :63; CHECKPOINT-S2 OQ-4 | SUB-CAP as a named open input | Frozen, not edited. They are read through this addendum |

## 3. Effect on labels

- **No label and no headline changes.** No error is recorded.
- **B1.1 (product laws above the threshold): REJECTED, unchanged.** The threshold p_min ≤ (31/K)·ln(1/(1−δ)) rests only on K ≫ 1, a geometric count that SUBSTATE-1 leaves unchanged. Removing the SUB-CAP sentence removes no support.
- **B1.2 and H-MEAS: UNDECIDED, unchanged.** The SUB-CAP condition becomes the specific set (a) or (b). Neither is established, and the pushforward (Markov) condition remains an independent open step.
- **G-BD headline: OPEN-STEP + NO-CONSUMER, unchanged.** G-REF does not carry SUB-CAP and is unchanged.
- **Note, no label change.** R3 (Q-H) concerns GR:58's energy clause and does not carry SUB-CAP. SUBSTATE-1's slope-route conclusion (§1) also bears on that counting step. This is recorded and not pursued.

## 4. What this addendum does not do

- Finite boundary entropy is not established. It remains conditional, as SUBSTATE-1 states.
- E3 stays closed under decision N, and no E3 reading is used. H-GROW stays excluded. The general #1169 restriction stands.
- The gravitational investigation is not reopened. No node is re-analysed and no derivation is extended.
- No premise is adopted (§A.50 item 6). In particular, H2, H4 and the finite-partition condition are named conditions only.

## 5. §A.42 item 8 trace

| Reference | Used for | Classification |
|---|---|---|
| SUBSTATE-1 RESULT §3 at `e2fbc164` (`research/substate1-1014-20261130`; PR #1684, not merged) | The conditional conclusions that replace SUB-CAP | **Support off `main`** until PR #1684 lands. This addendum should land no earlier than #1684, or, if it lands first, B1.2's condition should be narrowed to "SUBSTATE-1's result, pending" |
| P7B (on `main`), cited by SUBSTATE-1 for (a) | Availability of the slope route on finite alphabets with H2 and H4 | Support on `main`, through SUBSTATE-1's citation |
| #873 c.7287260174; #1014 c.7287618500 | Authority | Provenance of authority, quoted with author and time |
| GRAV-PHYS at `17cef481` | The sites listed in §2 | The unit's own records. They land with the unit |

**Re-pin.**
- `main` is at `c862eb5ab9eee181c66e95562766f3c452482cfd` (read from the API), after D.
- Between D and it, `papers/Substratum.md` changed at lines 24, 129, 195 and 367. GRAV-PHYS cites Sub:82 and Sub:407, which are unchanged.
- `papers/GR.md`, `papers/SM.md` and `papers/Main.md` are unchanged.
- No GRAV-PHYS citation moved.

**Owner records noted, not applied** (outside this addendum's scope). #873 c.7287260174 authorizes planning for ENERGY-INV (the exact-rule real invariant) and LAT-EXP. These now serve the two §A.47 item 4 gaps recorded in VERDICT-S5 §4.
