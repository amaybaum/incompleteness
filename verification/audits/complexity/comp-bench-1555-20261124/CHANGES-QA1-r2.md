# Changes from ADDENDUM-QA1.md (r1) to ADDENDUM-QA1-r2.md (r2)

**Review.** Independent review ACCEPT WITH CHANGES (ChatGPT, relayed by the owner, 2026-11-24), scoped
to the addendum and the source passages it checked. Owner instruction: apply R1–R4; accept the
planning conclusion that #1555 has no established blocking dependency on the A1 retirement, and
retain a non-blocking cross-reference.

**Files.** r1 `ADDENDUM-QA1.md` (sha256 `b584593a95baee51e0a08bef45afbec39ae04df8b88991ae77f839d8ffbeaf56`)
is unchanged. The full diff is `QA1-r1-to-r2.diff` (`diff -u`, six hunks). Line numbers below are
r1 → r2. No classification in the §3 tables changed. The planning conclusion (§0 item 6, §5) is
unchanged, as the owner instructed.

## Map of changes

| # | Requirement | r1 lines | r2 lines | Change |
|---|---|---|---|---|
| 0 | Header (owner instruction) | 5–6 | 5–8 | Records the review standing ("independent review ACCEPT WITH CHANGES (ChatGPT, relayed by the owner, 2026-11-24); this revision applies R1–R4") and r1's hash |
| 1 | R1 | 40–41 (§0 item 1) | 42–46 | "needs a different mechanism" becomes "needs a mechanism other than the removal of A1". Adds that a Layer-0 change is not implied; that a mechanism not yet found in the existing dynamics remains possible, in particular for adaptive protocols at `q = 2` (X8, open); and that "infinite carriers cannot supply native mixing" is not proved |
| 2 | R4 | 45–47 (§0 item 2) | 50–54 | "A1 retirement makes it admissible" becomes "removes the finite-total-budget obstruction to it", and adds that this does not establish that such a stream exists physically or can be obtained from existing premises |
| 3 | R2 (and R1) | 53–55 (§0 item 3) | 60–65 | Drops "finite carriers already admit [approximate gates] to any accuracy". Finite-test representation with supplied data is distinguished from native execution of approximate gates and its efficiency. The gradedness exclusion of `rot` is scoped to X6/X7, with the adaptive `q = 2` case open |
| 4 | R3 | 60–61 (§0 item 4) | 70–74 | The Proposition C confinement is restricted to protocols meeting Theorem W's hypotheses: native or NNB linear steps, the R-W identification, ancilla laws with quantum-state R-W images, P1 and P3, and the `−v` sign. No claim is made outside them |
| 5 | R1 | 66 (§0 item 5) | 79–80 | Adds "the existence of either is not established" |
| 6 | R4 | 135 (P1(d) row) | 149 | Adds that retiring A1 removes only the finite-total-budget obstruction, without establishing physical existence or derivability from existing premises |
| 7 | R2 | 145 (R-DIM row) | 159 | "gives arbitrary finite accuracy on finite carriers" becomes "arbitrarily accurate finite-test representations ... with supplied quantum data; it does not show that native dynamics executes approximate gates" |
| 8 | R3 | 146 (R-WIND row) | 160 | Names Theorem W's hypotheses in the stabilizer-confinement statement |
| 9 | R1 | 165–166 (§4) | 180–183 | "so a different mechanism is needed" becomes "a mechanism other than the removal of A1 is needed. That does not make a Layer-0 change necessary." Lists the open cases: X8; non-bipartite graphs (R-WIND); native mixing on infinite carriers, whose impossibility is not proved |
| 10 | R2 | 172–173 (§4 candidate 1) | 189–192 | As row 3, for the benchmark sentence |
| 11 | R4 | 174–176 (§4 candidate 2) | 193–198 | As row 6 |
| 12 | R2 | 213–215 (AW-QA1-3) | 234–237 | As row 7 |
| 13 | R4 | 216–218 (AW-QA1-4) | 238–241 | Adds that retiring A1 removes only the finite-total-budget obstruction; the stream's existence is not established |

The reviewer's points to preserve hold in r2:
- "Infinite carriers cannot supply native mixing: not proved" (r2:45–46, :182–183; X3 row unchanged);
- "Adaptive qubit case: remains open" (r2:44–45, :64–65, :180–181; X8 row unchanged).

## Same overstatements in FEASIBILITY-R1.md (listed for the Round 1 report's own review; not edited)

`FEASIBILITY-R1.md` (sha256 `3f597efa2a701e66c6d391aef101654c8f13d7edb7d389a282369c0de4e62f1a`) carries
R3-type overstatements. Line numbers are FEASIBILITY-R1.md's.

| Item | Line(s) | Text | Relevant requirement | Suggested narrowing (for that review) |
|---|---|---|---|---|
| F-1 | 57–59 (§0 item 3) | "its whole reachable class lies inside a local noncontextual model ... so any benchmark of it is decided on paper" | R3 | Condition on Theorem W's hypotheses: R-W frame, P1–P3 with P2 ancilla laws as quantum states, native or NNB steps, odd prime `q`, `−v` sign. Say "within those hypotheses" |
| F-2 | 100 (E6) | "its outcome is not settled on paper by an exact classical model of the same fragment" | R3 | The criterion itself is acceptable. Its application in §4 needs the hypotheses stated |
| F-3 | 204–206 (§4) | "compares an algorithm with itself; its correctness side is already settled by Theorem W ... No experiment on it can decide MATCH versus ADVANTAGE" | R3 | Already marked [W] at 215. Add Theorem W's hypotheses, and narrow "no experiment" to "no experiment within those hypotheses" |
| F-4 | 260 (§5) | "a reachable family stays in a classically efficient fragment" | R3 | Restrict to N and N+NNB at odd prime `q` under Theorem W's hypotheses |
| F-5 | 274 (§6) | "a monomial stabilizer fragment whose exact classical model settles any benchmark on paper" | R3 | As F-1 |
| F-6 | 283–285 (§6 item 2) | "such a revision alone leaves the odd-`q` family inside the epistricted model, so the benchmark outcome would be MATCH with no advantage, settled on paper" | R3 | Add "for protocols meeting Theorem W's hypotheses" |
| F-7 | 283 (§6 item 2), with §5 "Scope of the negative" | Lists a Layer-0 revision as one route to a mixer | R1 (check only) | Item 1 of the same list (a derivation within the native rule, e.g. X8) comes first, and §5 states the scope of the negative, so no Layer-0 necessity is implied. Optional: add "or a mechanism not yet found within the existing dynamics" |
| F-8 | 366 (§9) | "the uninformativeness of a benchmark on it" | R3 | Marked [W]; add the hypotheses as in F-3 |

No R2-type or R4-type statement was found in `FEASIBILITY-R1.md`. It does not claim that finite
carriers execute approximate gates; its M6 row says the opposite. It does not discuss the
incoming-stream route.
