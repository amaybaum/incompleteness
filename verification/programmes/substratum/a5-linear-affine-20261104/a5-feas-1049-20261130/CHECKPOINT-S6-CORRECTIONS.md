# A5-FEAS (#1049): corrections from the S6 result review

**Standing: a forward correction record. Model-written by the execution's writer, applying the independent S6 result review.** The review's verdict is REVISE (text only), INCONCLUSIVE stands, and there is no BLOCK. The review is `A5-S6-REVIEW.md`, sha256 `48ca9c153a2711b6f940eb07dc992ff0ec241d856d39b6485821a8138186f28e`.
- The committed checkpoints (S1 `68810862` to S5 `e028755c`) stay unchanged.
- Each correction below names the text it supersedes and gives the replacement, exactly as the review words it.
- Nothing is adopted. No retirement, weakening of the posit ledger, new premise or manuscript change is authorized.
- The owner's directions given in the coordinating session are now quoted on #1049 at comment 7295474027 (`amaybaum`, recorded 2026-11-30T23:44:34Z). This record cites them there (§A.42 item 7).

**What the review confirmed.**
- Every re-run reproduces byte for byte.
- Every label stands except K4.
- All 20 RC absence certificates are genuine proofs for their stated class. The reviewer rebuilt four of the five cells independently, with positive controls.
- No label depends on the evaluations above the alphabet bound.

## 1. Corrections to labels and the verdict rationale

**C1. K4 becomes UNDETERMINED** (review item 2b).
- *Supersedes, in CHECKPOINT-S2 §2:* "| K4 strong-CP bound on θ̄ | ALL (substratum step) | **NEEDS-NL5-ONLY** | same | same | φ⁻¹ = TφT holds for every rule in the (xiii) form ([K] SM Theorem 17, stencil abstract; SM:1227). The step to θ ∈ {0, π} (SM:667) is made in the T-invariant emergent gauge theory, an observer-level construction. It inherits that sector's conditions (H-link, H-cust, B4, B5) [P] |"
- *New:* "| K4 strong-CP bound on θ̄ | ALL (substratum step) | **UNDETERMINED** | UNDETERMINED | UNDETERMINED | φ⁻¹ = TφT holds for every rule in the (xiii) form ([K] SM Theorem 17, stencil abstract; SM:1227), and θ ∈ {0, π} follows for a T-invariant emergent Lagrangian (SM Theorem 18). The construction does not fix θ̄ (SM Theorem 21): the bound needs H-top and H-det, which are open, and the emergent QCD sector it presupposes inherits H-link, H-cust, B4 and B5. No substratum class enters the T step; no proof of the bound exists in any class, or from observer-level hypotheses that do not restate it [P] |"
- *Supersedes, in CHECKPOINT-S2 §4:* "**Q-A is PARTIAL.** K6, K7 and audit rows"
- *New:* "**Q-A is PARTIAL.** K4, K6, K7 and audit rows"
- **Overstatement recorded.** The frozen plan's §2 ("K1 to K4 hold") and S1's K4 known-answer row ("holds; does not discriminate") overstate SM §5. The plan is frozen and is not edited. S1's row is corrected forward (C16, item 7).

**C2. K6's rationale is completed** (review item 2d; the label stays UNDETERMINED).
- *Supersedes, in CHECKPOINT-S2 §2:* "the corpus reaches interacting emergent fields (Yang–Mills self-interaction, fermion-loop couplings, SM §6) only through the gauge chain, whose B4 and B5 are OPEN. No class has a proof either way"
- *New:* "the corpus reaches interacting emergent fields (Yang–Mills self-interaction, fermion-loop couplings, SM §6) only through the gauge chain, whose B4 and B5 are OPEN, and SM §6.1 takes the gauge field to be the state-dependent substratum coupling M(n, ê_j), which is not shown to deliver K6. The gravitational component rests on the open curvature step (SM:144) or on GR:162's single-cone condition. A proof from observer-level hypotheses would have to posit the interacting emergent sector, which restates K6. The plan records no known answer even for the linear rule (§2). No class has a proof either way"

**C3. R-INV-P and R-INV-E wording** (review item 2i).
- *Supersedes, in the CHECKPOINT-S2 header:* "So no R-INV result can be stated under R-INV-P, and R-INV results are R-INV-E unless noted."
- *New:* "Results that use no group structure (K1 to K3) and refutations that hold under every relabelling (K5's, by UNIV-1 Proposition 1.4) hold under any group structure, and so under R-INV-P whenever one is justified. Results proved only within `AFF_*` (the SUFF entries of R5, R7 and R20) are R-INV-E only."
- *Supersedes, in CHECKPOINT-S5 §2.1:* "So no R-INV result holds under R-INV-P, and every R-INV result is R-INV-E."
- *New:* "Results that use no group structure (K1 to K3) and K5's refutation, which holds under every relabelling, hold under any group structure; the SUFF-`AFF_*` results of R5, R7 and R20 are R-INV-E only."

**C4. The off-`main` classification** (review item 2k).
- *Supersedes, in CHECKPOINT-S2 §5:* "- **Off `main` (provenance).** The selection result's D3 witness for S4 and X-NL's C-XNL result are on the plan's branch, at the frozen commit and at `68810862`."
- *New:* "- **Off `main` (support, landing with this record).** R28's refutation uses the selection result's D3 witness for S4, and R5's uses X-NL's C-XNL result. Both are on the plan's branch, at the frozen commit and at `68810862`, and land with this directory (§A.42 item 8)."

**C5. C-PHYS's layer** (review item 1c).
- *Supersedes, in CHECKPOINT-S1 §2:* "[EC] window branch; [P] instability branch"
- *New:* "[EA] arithmetic of A5-PHYS §5.1's inequalities at q = 16 (window branch); [P] instability branch"
- *Supersedes, in CHECKPOINT-S2 §2.1:* "S1 C-PHYS reproduces the window branch [EC]"
- *New:* "S1 C-PHYS reproduces the window branch [EA]"
- No label changes.

## 2. Corrections to S4 (Q-C)

**C6. RC non-vacuity** (review item 1e). Add to CHECKPOINT-S4-C2 §1, after the RC bullet: "The S6 review exercised the other direction: rules with known non-trivial conserved densities (F ≡ 0; F = v at +ê₁ minus v at −ê₁, at the 2×1×1 window) return rank deficits, so the certificate is not ABSENT by construction."

**C7. The RF voiding ground, reworded** (review item 4h).
- *Supersedes, in CHECKPOINT-S4-C2 §2.3:* "**The test is void, under the controls rule** (\"a computational verdict is invalid if a required control … is vacuous\")."
- *New:* "**The test is void: it does not measure persistence, and the owner's qualification bars crediting access as record formation.**"
- *Supersedes:* "- Clause (b) is vacuous by construction. The history TV is non-decreasing in t, since the history up to t₂ contains the history up to t₁. Any access at some t₁ ≤ T − 2 therefore satisfies (b), so (b) does not test persistence."
- *New:* "- Clause (b) does not test persistence. The history TV is non-decreasing in t, since the history up to t₂ contains the history up to t₁. Where the matched control's TV is 0 at every t, as here, any access at some t₁ ≤ T − 2 satisfies (b)."

**C8. Gate scope** (review item 4j). Add to CHECKPOINT-S4-C2 §3, after item 4 of the pressure test: "5. **Different alphabet sizes.** EL is R_q's label at q = 2^16; SL, Π and access are computed at q = 4, where B-H's (L3) admits no leading-order description. The co-occurrence holds for R_q as the q = 2ⁿ family, not on one instance."

**C9. C3 step 2's SL sentence** (review item 4k).
- *Supersedes, in CHECKPOINT-S4-C3 §1:* "- SL, as tested, concerns small deviations about the same background."
- *New:* "- SL was tested at q = 4, where the ball values include deviations up to q/2 and the deviation identity of RZ does not hold throughout; whether SL persists in the RZ regime is not shown."

**C10. C1's odd-t observation** (review item 4c).
- *Supersedes, in CHECKPOINT-S4-C1 §2:* "Its source is not identified here."
- *New:* "Part of its source is the parity structure of the (xiii) form: site-plus-time parity is conserved, so at even t the origin's readout depends only on initial data the family fixes, apart from the origin's own value."

## 3. Corrections to S3 and the alphabet-bound disclosure

**C11. Alphabet-bound disclosure** (review item 3d).
- *Supersedes, in CHECKPOINT-S3 §5:* "  - Stage S1 (committed at `68810862`) also evaluated single-site maps above q = 16: C-W1 for n up to 16, and C-XNL and the separability witness at n = 16."
- *New:* "  - Stage S1 (committed at `68810862`) also evaluated single-site maps above q = 16: C-W1 for n = 5 to 16, the separability witness at n = 5 and 16, and C-XNL at n = 16. S1's §5 statement that all its runs are within the bound is inaccurate in this respect."
- Followed by the new bullet: "  - x1, repeated because §13 requires it, searches X-NL's local map exhaustively at n = 5 (q = 32), about 10⁶ single-site evaluations."
- *Supersedes:* "  - Each of these is a handful of single-site evaluations, not an enumeration."
- *New:* "  - Each is a set of single-site evaluations, not an enumeration of lattice states."
- **Correction of S1's statement.** CHECKPOINT-S1 §5 ("Alphabets q ≤ 16 … All are within the bound") is inaccurate. C-W1 ran for n = 5 to 16, the separability witness at n = 5 and 16, and C-XNL at n = 16.
- **What the review confirmed.** No S1 to S5 label depends on these evaluations: each rests on q ≤ 16 instances and on [EA] or [P] arguments valid for every n.

**C12. x2 (a)'s rounding at k = 0** (review item 3b).
- At k = 0 the profile value is exactly 1/2. B-LW rounds ties to the even integer (0), while x2 rounds up (1), so x2's printed neighbour vector (0, 1, 1, 1, 1, 1) is not B-LW-admissible.
- With B-LW's rounding the vector is (0, 1, 0, 0, 0, 0). Its parity is still odd, so the response is still q/2 (review §4.3).
- X-NL's NOT-RECOVERED label is unchanged.

## 4. Corrections to S5

**C13. Verdict table and rationale** (review item 5a).
- *Supersedes, in CHECKPOINT-S5 §1:* "| K1 to K3 NONE; K4, K5 NEEDS-NL5-ONLY; **K6 UNDETERMINED** |"
- *New:* "| K1 to K3 NONE; K5 NEEDS-NL5-ONLY; **K4 and K6 UNDETERMINED** |"
- *Supersedes:* "- O2 fails on a single control, K6 (observed interacting-field nonlinearity). That control is UNDETERMINED because the corpus reaches interacting emergent fields only through the gauge chain, whose dependencies B4 and B5 are open."
- *New:* "- O2 fails on two controls. K6 (observed interacting-field nonlinearity) is UNDETERMINED: its gauge components are reached only through the gauge chain, whose B4 and B5 are open and whose gauge field is the state-dependent substratum coupling of SM §6.1, and its gravitational component rests on the open curvature step (SM:144) or GR:162's single-cone condition. K4 (the strong-CP bound) is UNDETERMINED: the construction does not fix θ̄ (SM Theorem 21; H-top and H-det open)."
- *In §2.2:* delete the line "  - K4, the strong-CP bound, through the emergent T-invariant gauge theory;".
- *Supersedes, in §2.3:* "| K6: interacting emergent fields | no derivation | none | UNDETERMINED (B4, B5 open) |"
- *New:* "| K4: strong-CP bound | θ ∈ {0, π} for a T-invariant emergent Lagrangian; θ̄ not fixed (SM Theorem 21) | same | UNDETERMINED (H-top, H-det open) |", followed by the new row "| K6: interacting emergent fields | no derivation | none | UNDETERMINED (gauge chain: B4, B5 open, state-dependent coupling of SM §6.1; gravity: SM:144, GR:162) |".
- §2.1: C3 above.

**C14. Findings F1, F4, F5 and F6** (review item 5b).
- **F1.**
  - *Supersedes:* "A site map transfers deeper-digit information to a coarse readout exactly when it fails to preserve digit levels. Equivalently, it is not 1-Lipschitz for the 2-adic metric."
  - *New:* "For a rule in the (xiii) form, the readout mod 2^m depends on digits at or above m for some m if and only if the site map fails to preserve the digit levels: non-preservation gives one-step dependence by definition, and preserved levels evolve autonomously (audit §4.2). Non-preservation is the failure of the 1-Lipschitz property for the 2-adic metric."
  - This gives one witness for each direction, as §A.34 requires.
- **F4.** After "Records: none established" add "(for the deep variable D, digit 1 at +ê₁, in C1's ball family; X-NL in C1's setting, not §4b's interface)".
- **F5.** After "a co-occurrence on one rule, not a mechanism." add "EL holds at q = 2^16 by paper, the other properties at q = 4, where EL fails (item 4j)."
- **F6.** After "at leading order." add "under B-H and B-LW, where constant deviations are admissible and L is translation-invariant."

**C15. Attribution of the owner's sentence** (review item 5c). The sentence "Failure to identify a successful nonlinear replacement is not evidence that fundamental linearity is necessary." is the owner's own (c.7292348801, quoted again at c.7295474027). It is attributed as a quotation in §6 below.

**C16. Deviations added to CHECKPOINT-S5 §4** (review items 4d, 4e, 5d).
1. The n = 5 evaluations, and S1's inaccurate bound statement (C11).
2. **X-NL's Q-C setting.** "C2's access, RF and SL tests ran X-NL in C1's common setting, not in the Q-C observer interface frozen in §4b. X-NL's Q-C results hold for C1's setting only. Q-C enters no §5 row." (Numbered 10 in the review's text.)
3. x2 (a)'s tie rounding at k = 0; the label is unchanged (C12).
4. EL and SL at different alphabet sizes (C8).
5. **The digest of `s4_c2.py` was not recorded before its run.** The method commit (`f2e02ff9`) disclosed the script as written and not run, but did not record its digest. "Run unchanged" therefore rests on the writer's statement. The digest recorded after the run is `7ad6160e…`.
6. C-PHYS's layer (C5).
7. **S1's K4 known-answer row overstated SM §5.** Corrected forward: "T-invariance and θ ∈ {0, π} hold for every rule in the (xiii) form; θ̄ itself is not fixed by the construction (SM Theorem 21)".
8. **The RC method approval and the owner's ABSENT clarification** were given in the coordinating session. They are now quoted with author and time on #1049, comment 7295474027 (`amaybaum`; recorded 2026-11-30T23:44:34Z), as §A.42 item 7 requires.

## 5. Effect on the verdict

The review applied §5 again with these corrections:
- **O1 fails:** no control has a NEC label.
- **O2 fails on two controls:** K4 and K6 are UNDETERMINED.
- **O3:** unreachable at freeze.

The first matching row is unchanged. Q-C enters no §5 row, so C6 to C10 change no verdict.

## 6. Final verdict, restated: INCONCLUSIVE

**Owner's interpretation for this outcome** (c.7292348801), quoted: "Inconclusive: The available evidence does not justify either conclusion."

Owner, quoted (c.7292348801; c.7295474027): "Failure to identify a successful nonlinear replacement is not evidence that fundamental linearity is necessary." Owner, quoted (c.7295474027): "These results reject particular candidates under specified conditions. They do not establish that A5 is necessary."

**Corrected four-part summary.**

1. **What genuinely requires fundamental linearity (R-MOD and R-INV).**
   - No physical result (K1 to K6) is shown to require NL1 or NL2, under either reading.
   - K5's necessity is refuted under both bridge readings and under every uniform site-wise relabelling (R_q, UNIV-1 Proposition 1.4). That refutation is conditional on A5-PHYS §5.4, which has model review only. Were §5.4 to fail, K5 would lose the refutation but gain no NEC label.
   - R9, R17 and R23 are NEC only definitionally: they are machinery, not physical results, and do not count toward O1.
   - Results that use no group structure (K1 to K3), and K5's refutation, hold under any group structure. The SUFF-`AFF_*` results of R5, R7 and R20 are R-INV-E only.
2. **What requires only observer-level linearity.**
   - K5 is NEEDS-NL5-ONLY (SM Theorem 1, Corollaries 1a and 1b), as is Theorem 5's stabilizer (B1).
   - K1 to K3 need no linearity beyond the automatic NL4.
   - This shows only that A5 is not an input of those proofs. No rule, linear or not, is shown to supply the observer-level hypotheses: the closure, Corollary 1b and SM:232.
   - It is not O2.
3. **What remains unexplained by either the linear or the non-linear candidate dynamics.**
   - K4, the strong-CP bound: θ̄ is not fixed (SM Theorem 21); H-top and H-det are open.
   - K6, interacting emergent fields: the gauge chain (B4, B5, SM §6.1's state-dependent coupling); gravity (SM:144, GR:162).
   - K7, the gauge algebra and couplings: reported only, and an obligation before any retirement.
   - The SM:232 bridge and the observer-level closure.
   - NL5 recovery by an independently motivated rule: X-NL and S1 are NOT-RECOVERED, and R_q only flagged (MS3).
   - A real conserved local density: none exists at any tested window, for the linear rule and all three non-linear members alike (20 ABSENT certificates, independently reproduced at four of five cells).
   - Persistent record formation.
4. **Did cross-level interactions provide useful access or persistent records?**
   - *Transfer:* yes, for R_q, X-NL and S1.
   - *Useful access* (access evidence only): R_q only, TV ≈ 0.14 to 0.18 against the control's 0. X-NL's transfer is scrambling-dominated (≤ 1/16). S1 is below the threshold (≈ 0.088).
   - These hold for D = digit 1 at +ê₁ in C1's ball family at q = 4, with X-NL in C1's setting.
   - *Persistent records:* not established for any member. The RF test as fixed does not measure persistence (C7).
   - *C3:* families with cross-level transfer are not projective systems, so the C2 co-occurrence does not extend to the profinite limit. R_q's family extends at most to the archimedean limit RZ, where SL is not shown (C9).
   - The C2 co-occurrence holds for R_q only as the q = 2ⁿ family (C8).

**Findings for recursive-substate research.** F1 to F10 of CHECKPOINT-S5 §3 stand as candidates, with F1, F4, F5 and F6 as corrected in C14.

## 7. Record

- No computation was run for this record.
- The inputs are the S6 review and the owner's record at #1049 comment 7295474027.
- The committed checkpoints are not edited. This record supersedes the quoted passages only.
