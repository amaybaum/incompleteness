# Independent result review: O-ACC / O-REC unit (#914), results at `cdc695d6`

**Standing.**
- **Role.** This is the independent non-author result review that plan §9 and §A.46 item 8 require. I reviewed the plan and AM1 earlier, but I did not write the plan, the results or the scripts.
- **Objects.** All are on `research/accrec-914-20261201` at `cdc695d6beca2faee616882b11175b42446bf336`:
  - `QM-ACCREC-RESULT.md`, `accrec_partb.py` and `accrec_partb_output.json` (the execution at `37f20899`);
  - `QM-ACCREC-AM1-RESULT.md`, `accrec_partb_am1.py` and `accrec_partb_am1_output.json`.
- **Landing drafts.** The draft `README.md` and the narrowed landing copy of `QM-ACCREC-AM1-RESULT.md`, as reviewed before landing.
- **Limits.** Read-only, with no GitHub writes. I ran only the two committed verdict scripts, in a temporary directory, to confirm replay. Everything else was checked by hand or by reading.
- **What this review is.** It is a model's review. It is evidence of review, not independent mathematical verification (§A.46 item 8).

**Verdict: ACCEPT WITH NITS.**
- Part A's three statements are proved as stated, in one direction, within their scopes.
- The VOID and its chirality obstruction are correct.
- NEGATIVE-SCOPED is the frozen rule's output over green controls.
- Both outputs reproduce byte for byte.
- The landing README is accurate apart from the status updates this review triggers.
- The narrowing of the landing copy is minimal and leaves every value unchanged.

## 1. Replay (item 3)

Both scripts were run with `python3 -I` in a temporary directory, from the committed bytes:

| Script | SHA-256 (matches record) | Output SHA-256 | Recorded | Runtime |
|---|---|---|---|---|
| `accrec_partb.py` | `87c9569f…8ab` | `e9b00645a0514fad1eb729f79a979dbba7d24d58f6214f92b0370ec7d8eeae46` | `e9b00645…` ✓ | 2.9 s |
| `accrec_partb_am1.py` | `abf1b000…9bf` | `2212c7d928123ab172499848c2209b7675ccc5b1031f136743938f44b90b5c39` | `2212c7d9…` ✓ | 2.4 s |

Both committed output files also hash to the recorded values. I checked every number the two result records quote against the replayed outputs, and all match:
- **First execution.** K1's first failure is 4 sites at t₀; the defect leaves the line at t₀+9 and leaves the ternary sector at t₀+8; max |y| = 9; 20 853 sites at the horizon. K2 and the toys pass. The readiness first deviations (site, tick, neighbour sum) match.
- **AM1 replay.** K1 passes, with 3 sites at the horizon and max |y| = 1. The readiness table matches. At δ = 2, k = 1 and 2:
  - contact at 25 and from 27 to 72;
  - t_f = 25, t_c = 72, t_w = 73;
  - R true, R1 true, R2 false, Departure false, DS true, R4 = 0;
  - DESTRUCTIVE true, line residue true, CARRIER-RETAINED.
- **Headline.** It is printed by the script's first-match rule. The verdict text is verbatim.

## 2. `QM-ACCREC-RESULT.md` (item 1)

- **S-AFF: correct, one direction.** φ^t(z) = M^t z + β_t, so both differences equal M^t(p₁ − p₀). The W-slice is a group homomorphism, so a nonzero with-block W-difference at a tick forces the same free-run difference, and DS fails at that tick. Bijectivity is not used. The scope (E1*, linear on the infinite product) is correct, and the classification ELABORATING is apt.
- **S-COPY: correct as a hypothesis check.**
  - φ(x,y) = (y, R(y) − x).
  - The stated ψ inverts it. I checked φ∘ψ by substitution.
  - The fibres x ↦ R(y) − x preserve Haar on the compact group.
  - R is continuous, since each coordinate depends on six others.
  - The conclusion is O-P2G D1–D2's, restricted to priors equivalent to product Haar, and it carries O-P2G's model-review-only status. The scope sentence correctly excludes Part B's atomic pin.
- **S-THR: correct.** G(−1) = G(0) = G(1) = 0 and G(±2) = ±1, so G(s) = 0 iff |s| ≤ 1. Two runs that agree at a site diverge only through G(s⁰) ≠ G(s¹). A site that sees at most one nonzero neighbour, with |y| ≤ 1, induces |s| ≤ 1. It is one-directional through UNIV-1 Lemma 2.1, and disclosed as fixed in advance.
- **The chirality obstruction (§4) is correct.** I checked each step by hand on UNIV-1's background (P, C):
  - One tick followed by a shift of +1 returns (P, C), and a shift of 2 negates it, so the reachable set is {(P, C), (−P, −C)}.
  - Reflection about an even m gives (−P, C); about an odd m it gives (P, −C).
  - The claim is scoped correctly: it is about the mirror image of UNIV-1's configuration, not a no-go for a +e₁ signal in UNIV-1's chirality, which is option (c) and stays open.
  - The 4-site defect of the window-only reading is confirmed by K1's output.
- **The Part B VOID** follows the frozen rule. The b = 1 with-block runs were correctly not executed. The original §5 left the scope of the VOID for Part A as an owner question; c.7309633700 later answered it (RN-3).

## 3. `QM-ACCREC-AM1-RESULT.md` (item 2)

- **The headline is generated, over green controls.** NEGATIVE-SCOPED is rule 4. All scored placements are CARRIER-RETAINED, so rule 4 applies, and the text is verbatim.
- **Readiness** matches AM1's disclosed prediction exactly (δ = 2, k ∈ {1, 2}).
- **The clause table (§3.2)** matches the output.
- **The §5 findings.** F1, F2, F4 and F5 are accurate readings of the script. F3's structural statement about the frozen block is true, but its scenario cannot arise from this probe (RN-2).
- **The AM1 nits** were applied as §6 of `QM-ACCREC-AM1.md` at `8cd56490` states. I checked AN1–AN4 in the diff. The README's "not re-reviewed" can now read "confirmed by the result review".

## 4. The landing README (item 4)

- **Verification-status table.** It is accurate as of before this review. Once this review is recorded, these rows change from **No** to "Yes: `QM-ACCREC-RESULT-REVIEW.md` (model review; independent mathematical verification beyond model review outstanding, §A.46 item 8)", and the first remediation row closes:
  - S-AFF, S-THR;
  - the S-COPY paper part (its O-P2G dependence stays open);
  - the VOID and the chirality obstruction;
  - NEGATIVE-SCOPED and readiness;
  - the DESTRUCTIVE-flag finding and F1–F5.

  This is RN-1.
- **Remediation plan.** It is complete and correctly scoped. The O-P2G dependence, the mechanism diagnostic (D1/D2 approved, D3 deferred), H-RDY's necessity and sourcing, and H-RDY-AP as an untested candidate each name their gap, their evidence and what would resolve them. O-ACC and O-REC are unmoved.
- **§A.42 item 8 trace.** It is correct.
  - **COMP-2 `0cb7eab1` and STRING-2 `0f882924` are only provenance.** I checked every occurrence at `cdc695d6`:
    - `QM-ACCREC-RESULT.md` cites them only in its off-main table. S-AFF is proved by algebra alone, and S-THR from UNIV-1 Lemma 2.1, which is on `main`.
    - The plan cites COMP-2 only as provenance (S-AFF, S-THR, N4).
    - `QM-ACCREC-AM1.md` and `QM-ACCREC-AM1-RESULT.md` do not cite them.
    - The audit's §2 rows describe their findings and are labelled [off]; its §3 row reads "Provenance only; re-proved where used". No result of the unit rests on that content.
  - **Merge commit.** The requirement for a merge-commit landing is correct and necessary. The frozen-before-execution chronology (`6149ddd1` → `37f20899` → `dcd980c2`/`8cd56490` → `cdc695d6`) uses commit ancestry, so a squash or rebase would leave it unsupported on `main`.
  - **Owner quotations.** They are given with author and time. I checked c.7309633700 and c.7310538625 against GitHub earlier; the rest are consistent with the records.

## 5. The narrowed landing copy (item 5)

`diff` against `cdc695d6:…/QM-ACCREC-AM1-RESULT.md` shows exactly four changed lines, each a single-line replacement:
- §3.2, the flag row;
- §4, the second bullet;
- §5 F3 (line 118);
- §5, the assessment (line 130).

No other byte differs. Every flag value is unchanged (DESTRUCTIVE remains bold at both placements), and so is every clause value and label, the readiness table, the headline and the verdict text.

The narrowing is minimal and correct. It replaces "leaves its period-4 orbit" with "differs from its reference orbit at some tick … does not separate a destroyed block from a rewritten one". It removes the inference from DESTRUCTIVE in §4 and in the assessment, and keeps "R2 fails, independently of F1".

## 6. Findings (all nits)

- **RN-1.** Update the README's verification-status table and its first remediation row to cite this review, labelled as model review (§4 above).
- **RN-2.** F3, in both the original and the narrowed copy, can be settled on paper rather than left "open".
  - By UNIV-2 §4 A1 (component independence), the AM1 probe lies wholly in the even class (parity(i) + τ even).
  - At each frozen block site the reference values lie in one class, so negating the reference at the site whose values are odd-class is impossible for this probe.
  - The narrowed "whether this case is the one observed is open" is a permissible minimal narrowing. The approved D2 (S-PAR) will state the stronger fact, so no change is needed for landing. The diagnostic review's DN4 records this.
- **RN-3.** `QM-ACCREC-RESULT.md` §5 reads the Part A brackets as "conditional on [the owner's] decision" about the scope of the VOID. c.7309633700 decided it ("Limit the VOID verdict to Part B, provided Part A is mathematically independent"), and AM1 §1 shows the independence. The execution record is kept unchanged by owner instruction, so the README should state in one line that this condition is discharged. It already says Part A stands, and that suffices if it cites c.7309633700 next to it.
- **RN-4.** In the README's off-main table, the COMP-2/STRING-2 row could add that the audit's §2 rows are summaries of off-main records, labelled [off], that no result uses. It is correct as is.
