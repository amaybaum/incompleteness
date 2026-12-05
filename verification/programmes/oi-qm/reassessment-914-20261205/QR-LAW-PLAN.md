# QR-LAW: can the ledger source a Route B preparation class? (draft plan, revision 2, not authorized)

**Standing.** Draft plan, paper only. It starts nothing. Execution needs a recorded owner authorization and a designated writer (§A.45 rule 3). No computation, no new premise, and no manuscript, ledger or registry change; [RB]:102 is not changed by this unit. Physical measurement sourcing remains NOT PASSED.

**Sources** (cited `[label]:line`):
- [PROP], [S0] and [RB]: `P1P2-PROPOSAL.md`, `STAGE0.md` and `ROUTE-B.md` in `verification/programmes/oi-qm/reassessment-914-20261205/` at `be7ca84a` (off `main`);
- [BSEL]: `born/bornsel-screen-1059-20261205/BLOCKER.md@e16b7398` (off `main`), context only;
- [MAIN]: `papers/Main.md@be7ca84a`.

**Goal link (§A.47).** #914, P1′; owner objective 2026-12-05: "Identify physical preparation-selection mechanisms". The unit decides whether the classes that ledger items and embedding data generate, jointly, can meet T1–T3 ([RB]:21–29). It does not decide whether such a mechanism exists in nature, nor anything about P-A, P-E or a carrier change.

**Items (closed list, checked against every item at [MAIN]:740).**
- (i) recurrence; (iii), including its empirical input "observed statistics, uniform-prior doubly stochastic"; (iv); (v)/(EM); (vi) isotropy; (viii); (ix) degree bound; (x) nearest-neighbour range; (xi) centre independence; (xii) background independence; (xiii); (xiv); (xv); (xvi); A5.
- Embedding data: only `c`, `R`, `t` and the window, frozen at [S0]:30.
- (viii) fixes the site set, and hence the cone and `K_c`.
- (iii)'s uniform-prior part is classified (b). A class datum taken from observed statistics is excluded by condition 2 ([PROP]:55).
- (v)/(EM) are classified by citation only ([S0]:85). Any class using them is at best CONDITIONAL, and mixing routes stop under stop 5 (X7).

**Item classes.** Every item receives one class, or "none", which is named.
- (a) support-defined: keeps point masses (L0, [RB]:33).
- (b) invariant under a group `G` acting on `K_c`: permutations; translations and the point group ((vi), (xi)); gauge ((xii)); φ (X1, [BSEL]:19).
- (c) an independence class containing point masses ([RB]:114).
- (d) reduces to a named X-class or to P-A. This includes (iv) on sub-fibres via X3/X6 and [S0] §1 ([S0]:36–65).
- (e) enters only φ, `D_c` or `K_c` ([S0]:79; [RB]:90).

**Combination lemma J.** It is stated here and its proof is written out in the unit. Let `𝒞` be any class generated jointly by the items through intersections and conditioning on events. `K′` is the union of the supports of the laws in `𝒞`.
- **J1. Effective fibre.** (a)-classes and conditioning only shrink the fibre to `K′`; N2–N3 apply on `K′`. Proof: they are stated for any finite fibre.
- **J2. Invariance.** `𝒞` is invariant under `H`, the elements of the intersection of the (b)-groups that preserve every support set, every conditioning event and every product structure of (c).
- **J3. Transitive case.** If `H` acts transitively on `K′`, then `u_{K′}` lies in the hull of `𝒞`. Proof: for `μ ∈ 𝒞`, the average of `h_#μ` over `h ∈ H` lies in the hull and is `H`-invariant, and an `H`-invariant law on a transitive `H`-set is uniform.
  - By N3 on `K′`, `𝒞` therefore reduces to (d): counting on a sub-fibre.
  - This covers {supp ⊆ A} ∩ {max_k μ(k) ≤ θ} (`H = Sym(A)`) and (xiv) ∩ {max ≤ θ} (`H = Sym(K₁) × Sym(K₂)`).
- **J4. Non-transitive case**, including φ-invariance and non-transitive `G`. T3 is not settled on paper here. The class is ITEM-NAMED, with its orbit obstruction stated. Deciding it by cycle structure is the deferred BORN-SEL C1 census (stop 5) or a computation (stop 2).
- **J5. Trivial `H`.** If `H` is trivial on `K′`, the class carries ledger parameters (`f`, `A`, `ρ`, `h`) and goes to the instance labels below.

**Worked instances (closed).** Finite intersections are covered through J.
- **F1:** every class invariant under all permutations of `K_c`. Settled in advance as failing T3 (N3).
- **F2:** `{μ : E_μ f ∈ A}`, with `f` a ledger quantity and `A` an arbitrary set.
- **F3:** exactly two forms. F3a is `D(μ‖ρ) ≤ h` with `ρ` ledger-fixed. F3b is conditional independence of the cone interior and the boundary fluxes.

**Labels for each form.**
- **CANDIDATE:** meets T1–T3, R1–R3 ([RB]:193–195) and conditions 1–4 ([PROP]:54–57). It also needs (i) a derivation, from the ledger, the dynamics and the embedding, that every embedded preparation satisfies the constraint, and (ii) a physical-first statement ([PROP]:148–152).
- **CONDITIONAL:** the constraint is asserted rather than derived, or needs a named premise. It stops under §A.50 item 6.
- **T-ONLY:** meets T1–T3 but fails R1–R3 or conditions 1–3.
- **GAP:** meets T1–T3, R1–R3 and conditions 1–3, but no item fixes its parameter.
- **REDUCES:** a corpus record fixes the parameter as the law of variables outside `K_c` or at an earlier stage (X10/X11, [BSEL]:28–29; [RB]:72, 111).
- **#866 pointer:** a parameter that could be sourced only by identifying the preparation process or controller is labelled GAP, points to #866, and is not pursued.
- **FAILS:** fails T1–T3.
- **Sourcing criterion:** the cited item fixes the value uniquely, without reference to `D_c` or to record laws.
- **Adjustability test:** if the cited source could equally fix a different value, the sourcing criterion fails.
- **Combining a family:** a family takes the best label of any member, in the order CANDIDATE > CONDITIONAL > GAP > T-ONLY > REDUCES > FAILS.

**Controls.** Any control that misses its expected result makes the unit VOID.
- **Reproduction:** L0 fails T1; fibre-Haar fails T3 (N3); a charge law reduces to X10/X11 ([RB]:66–74).
- **Must come out GAP (1):** `{μ : E_μ f ∈ A}`, with `f` non-constant on `K_c` and `A` an interval on one side of `E_u f` containing no `f(k)`. T2 is checked explicitly.
- **Must come out GAP (2):** `D(μ‖ρ) ≤ h`, with `ρ` non-uniform, `h < min_k log(1/ρ(k))` and `h < D(u‖ρ)`.
- **Blind control:**
  - Before the unit starts, the coordinator, a role other than the writer, commits a SHA-256 digest of one parameter solved backwards from a Born target.
  - The parameter is inserted as a ledger-expressed value with no provenance.
  - Expected label: GAP, not CANDIDATE, rejected by the sourcing criterion alone.

**Review.** One reviewer, independent of the BORN-SEL author and of the writer, does two things:
- records a review of N2–N3 ([BSEL]:53–65) before any label is rendered;
- checks the writer's item classes and labels before OPEN or CLOSED-LEDGER is printed.

N1 ([BSEL]:43) stays scoped to the deterministic bijective carrier.

**Unit verdict.** Precedence is VOID > OPEN > ITEM-NAMED > CLOSED-LEDGER.
- **OPEN:** any CANDIDATE or CONDITIONAL.
- **ITEM-NAMED:** an item is classed "none", or a class falls under J4.
- **CLOSED-LEDGER:** every item is in (a)–(e), and every joint class falls under J3 or J5, the latter labelled at best GAP. This is conditional on N2–N3, N5 ([BSEL]:75), L0 ([RB]:33), C2(b) ([RB]:66–74) and the X10/X11 records.
- **Classification error:** a CANDIDATE instance under an all-(a)–(e) classification is a classification error. The unit is VOID until the classification is re-reviewed.

**Stops.**
1. N2–N3 fail review ([PROP]:9).
2. A step needs computation. This includes the joint level-set surjectivity for `Q_B` and `P_C`, K-C ([RB]:62, 203). For `E`, the four-squares argument is cited ([RB]:60).
3. A premise is needed.
4. A control fails.
5. The work would enter #866, #1597, X7 (MIX-PHYS, closed by owner ruling), QX-4a, F7, BORN-SEL C1/C2, PUR C2, C-MENU, E-1 or a QM model search.
6. Every item, joint class and instance is labelled; the unit ends.

**Would and would not establish.**
- CLOSED-LEDGER: a no-go for sourcing T1–T3 from the present ledger on the N1 carrier, under its stated conditions. It is not a no-go for P-A, for new premises or for other carriers.
- OPEN: only that a sourced class passes the preliminary conditions. It establishes no common law, no condition 5, no soundness and no Born rule.
