# #1556 OI-STRING T_max unit: response to the delta check of rev1 (rev2)

The delta check of rev1 at `63008b6d` returned REVISE on two required points and seven nits. This file maps each item to its edit in rev2. The rev1 RESPONSE.md maps the rev0 review; this file does not repeat it. No argument has been added, and no computation has been run.

| # | Item | Edit in rev2 |
|---|---|---|
| R1 | Part B had no outcome when A-C2 is CONFIRMED-NARROWER | Part B adds T-NARROWER(scope): the upper bound is re-derived only on a narrower scope, and the label states that scope and its bound, with T_lo = 2r + 2. T-OPEN is now exactly "A-C2 INCONCLUSIVE". T-EXACT, T-BRACKET and T-KNOWN now require A-C2 CONFIRMED. A mapping table sends each A-C2 outcome to exactly one Part B group: VOID → VOID, REFUTED → REFUTES-RECORD, INCONCLUSIVE → T-OPEN, CONFIRMED-NARROWER → T-NARROWER, CONFIRMED → T-EXACT, T-BRACKET or T-KNOWN. "Every label is reachable" stays true; T-NARROWER is reachable. The productivity test assigns T-NARROWER the §A.31 class of A-C2's label, and the scope rule lists it |
| R2 | The V condition in N2 × Π-V was wrong | The condition is now V ⊇ D + (T_up(r) + 1)·oct. By N1, δ_V(t) then equals x_Δ(t) at t = T_up(r) + 1. The expected outcome and the scope sentence of "What Part C may state" use the same condition |
| N-a | Revision narration in Part B | "so rev0's T-RECORD is removed" is dropped. Only the reachability fact remains |
| N-b | The source of the class (F) restriction | The Π-V bullet now says that δ_V is defined for any data. The class (F) restriction comes from the containment V ⊇ D + t·oct, which needs D bounded |
| N-c | The time in N2 × Π-M | The time is fixed at t = T_up(r) + 1. The Π-M bullet says the readout at t reads native values at t only, so its reading radius affects where the exit link lies, not the time |
| N-d | Torus windows differed by class | D8 uses the a_1 condition (2r + 1) + 2t ≤ L_T for tube statements in every class. The justification is that D1 treats the transverse coordinates as part of the coefficient ring and so applies on the torus directly. E15's every-coordinate condition is kept only for transfers by periodization (A-tor, and statements proved only on Z^d) |
| N-e | Partial coverage of 𝓛 | T-EXACT and T-BRACKET are stated on a named set 𝓜 ⊆ 𝓛. A new "Partial coverage" rule requires the scope fields on T-EXACT, T-BRACKET or T-KNOWN when 𝓜 is a proper subset, and labels the remaining members separately. QB4's independence reading needs 𝓜 to be the whole class |
| N-f | D2 does not give T*_u | The A-b row now says that the N ≠ 0 step gives eventual growth but not the explicit transient, and that the H fallback of Steps 4–6 is what checks (b)'s constant, whatever D2 yields |
| N-g | The #1641 rows differed | EVIDENCE X10 and the PLAN trace row now both read "#1641 (OI-AOP-1) \| Branch separation and concurrency (PLAN Status) \| Provenance" |

The EVIDENCE.md changes are the revision label, the stage line and the X10 row; nothing else changes in it.
