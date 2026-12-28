# Check of REPORT2, sections 2 and 3 (by B)
**Verdict.** Theorems A, B and C are right; C needs a clause. A needs less than claimed: no undoing, no R2, no ball. One row of the table is wrong. Paper check only.

## Theorem A, my own proof
Found before reading theirs. Same Bell idea, shorter way.

**A′.** *No local whole supplies the frame, R1 for every boundary state, a contact that keeps e_a and records it perfectly from r, and one visible strong link g(x⊗r).*

1. Each chance of a mismatch is linear in x, never negative, zero at a and a′; so zero everywhere.
2. By R1, K is symmetric about c and strictly convex. So the recorder's reading F (values ±1) is certain only at r₁ and r₁′.
3. After "yes" the recorder is in r₁, after "no" in r₁′. So ⟨a,q⟩ = q(r₁) for every recorder question q, whatever P is.
4. By R4 the table differs from that of P a⊗r₁ + (1−P) a′⊗r₁′. So there are a cell question n and a direction M with M(r₁) = 0 and κ = ⟨n,M⟩ > 0.
5. Mixtures of exact questions approach every linear function of size at most 1 on K (bipolar theorem).
6. Put q± = (F ± tM)/‖F ± tM‖. F reaches 1 only at r₁, so this norm is differentiable there: ‖F ± tM‖ = 1 + o(t).
7. Settings {a,n}, {q₊,q₋} give 2 + 2tκ − o(t) > 2. ∎

**Used from the frame:** linear joint readings; a possible state after a result; no influence between parts; mixtures. **Not used:** undoing, R2, R5, R6.

## Their proof, line by line
|Line|Verdict|
|---|---|
|Steps 1 to 6 make K a ball|Right, not needed; the only use of undoing. That "Open" item can go.|
|1 + cosθ + \|γ\| sinθ|Right; fatal exactly for tan(θ/2) < \|γ\||
|"best 1 + √(1+γ²)"|Best for *these* settings. Tilting both recorder questions gives 2√(1+γ²).|
|Other lines|Right. The small tilt is where R1 for *every* boundary state enters.|
|Errors (missing)|For balls with record w and link γ, some settings give at least 2√(w²+γ²). So A holds while w²+γ² > 1.|

**A second reading of the same linked pair is never needed.** Each run has one contact and one question per cell; the four averages come from different runs.

## Can R4 go?
- *Replaced:* yes. An undoable perfect record with a quiet start gives R4 (my B3, using R1 and R2). Undoing serves there only as "one-to-one".
- *Weakened:* it may read: two starts with the same chance of a differ visibly afterwards (equivalent, my B2).
- *Dropped:* not by this proof: a pair that looks separate always has a local model (compare world T).

## Theorem B
Right. The 0.207 is an error of a *correlation*; in a chance of agreement it is 0.104. In general it is (√(1+γ²) − 1)/2, which vanishes with γ.

## Theorem C
Right. **Add:** for a linked cell the helper must be independent of the *partner* too.
The 14 corners in section 2 are right; Krivine's result I only recall.

## Table of exits
- **"No local states" isn't a separate exit.** In their own definition λ may be a state of the undivided whole. If each answer depends on λ and its own setting only, the bound 2 holds. Local parts only give a *reason* for "no signals". Merge this row with "Signals".
- **"Choices tied to λ"**: rightly open. The closing premise nearly restates independence.
- **"Chance isn't ignorance: closed"**: a reading of OI. ACCOUNT.md and CENTRAL.md don't say it. Keep "as read here".
- **Missing row:** a condition holds only roughly (record, sharpness, link). Bell experiments, not OI, close it.
- Then the list is complete: single answers from λ; independent settings; no signals; all runs counted; exact conditions.

## Between `Balance.tilt` and Theorem A
`tilt` proves the last step, given the four correlations. Missing in Lean:
1. steps 1 to 4 (agreement, states after a result, zero cross terms, γ ≠ 0);
2. the tilted questions: "K is a ball" (brings undoing back) or, better, steps 5 to 7 with general q±;
3. a definition of "local whole" for a pair, and its link to `mean`;
4. infinite hidden spaces: `Λ` is finite (finite tables reduce to that, unproved here);
5. the joined statement.

`tilt` allows another Λ for each angle, which makes it stronger. I didn't rerun it.
