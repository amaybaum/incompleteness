# Strand E, second report: small leak repaired; gradual records; disturbance
28 December 2026. On paper, no critic yet for this version. `bound.py` adds up the constant in exact fractions, roots rounded up. Size ‖·‖: perfectly distinguishable states are 2 apart.

## 1. E3, corrected
**What was wrong.** The critic is right: a half turn drops its recorder, so it is undone only up to order δ, not ε. I found a second slip: a question to *one* cell alone needs twice the constant.

**Hypotheses.**
1. The cell is an exact ball with three numbers. D is the dimension of the pair's space.
2. Contacts, and the maps that undo them, are laws: linear, states to states. On a linked pair they act as on a free one.
3. "Sharp means unlinked", with δ increasing and concave: if a cell, or a recorder beside a linked pair, shows a with chance ≥ 1−t, the whole is within δ(t) of a⊗(the rest's own state).
4. Every sharp question has a contact with two opposite perfect starts, recorded in one sharp question of the recorder, and two opposite blank starts, ending in opposite sharp states. Chances, record, blank ends and undoing are right up to ε, *also beside another cell*.
5. h is a law of the pair; another law undoes it up to ε.

> **Theorem E3.** *Let two pair states agree in all joint single-cell readings. After h, the chance that two sharp questions, one to each cell, both give "yes" differs by at most* **14 (D+1)^{5/2} √δ(4ε)**; *a question to one cell alone by at most twice that.*

**Corrected steps** (η hidden part, ρ² = (D+1)(D+2)/2, θ(e) = (1−e)^{−(D+2)}−1, δ = δ(4ε)).
- *Step 3.* Contact with start w leaves the recorder in its end state up to 2ε, so dropping and renewing it costs δ. "Contact, then undo" returns the cell up to η₀ = δ+ε; the other order up to η₁ = η₀/(1−η₀). The half turn S = "undo with w, then do with w′" is right up to 4(2δ+24ε+3η₁) ≈ 20δ on visible parts, 2δ+η₁ ≈ 3δ on hidden parts.
- *Step 4.* S is undone by "undo with w′, then do with w", a law, up to η₀+η₁ ≈ 2δ. Three half turns keep N up to θ(6δ), roughly. So visible and hidden parts are N-perpendicular up to about 28(D+1)δ.
- *Step 5.* A rotation of both cells is four half turns. N on visible parts is invariant up to about 125(D+1)δ. The record is right up to 2δ. So all three weights equal l ≥ 1 up to errors.
- *Step 6.* As before: 2N(η,η) ≤ errors. The crude bound on η is put back into the error terms that contain η.

*Constant:* 14 is the least whole number the program allows at D = 16. Each normalised term falls with growing D and with falling δ, so this case is the worst. Control: 13 fails.
*Reach:* it says something only for δ(4ε) < 3.6·10^{−9}. It proves the size, not a practical bound. A nearly round cell isn't covered.

## 2. Gradual records with errors
**Two numbers stay excluded, with a usable threshold.**
> **Theorem E4.** *The cell is an exact disc. A path of contacts leads from nothing to g; each keeps e_a and can be undone, up to ε. g records perfectly and has a quiet start, up to ε. If* **10 δ(ε) + 12 ε < 2**, *this is impossible.*

With the quantum value δ(ε) = 2√ε+ε this means **ε < 1/121 ≈ 0.8 %**.

*Proof.* Let F_t be the recorder's change when the cell is in a, F′_t when in a′. Undoing gives a map G_t with G_tF_t = 1 up to μ = δ(ε)+ε < 1. So F_t is one-to-one and its determinant never vanishes; it stays positive along the path. At the end F shrinks lengths by at most the factor 1−μ and shifts the centre by at most μ. So F is within 2μ, on states, of a true rotation R, and F′ of R′. In a plane |Rv−R′v| is the same for all unit v. The quiet start gives |Rw−R′w| ≤ 2δ(ε)+4μ, so |Fr−F′r| ≤ 2δ(ε)+8μ. A record needs |Fr−F′r| ≥ 2−4ε. ∎

*No continuity needed:* steps in which F and F′ change by less than 1−μ suffice. So the determinant can't jump unless one step is large. A test can check this on the recorder alone.

**Which steps survive?**

| Step | With errors |
|---|---|
| m = 2 excluded | yes, E4 |
| One quiet start serves all questions | yes for small ε, by finitely many repetitions; no constant |
| m ≤ 3 | a threshold exists; none known |
| Pairs: hidden stays hidden | yes, E3, if every question has a quiet start up to ε |
| Quiet starts from gradual records, m = 3 | automatic: relative rotations have an axis. If *every* question has a gradual record, E3 holds with ε replaced by δ(ε)+ε |
| Groups, any number of steps | not shown; errors add up |

## 3. Larger apparatus, incomplete closure, disturbance
I judge only results I have read. **Survive:** a proved strong link, since more apparatus can't undo a statistic, if outsiders who touched the cells are included; the exclusion of two numbers, below about 0.8 % error; the leak bound, only for tiny errors. Independent noise simply counts in ε. **Don't survive as they stand:** "alike alone, alike in company", rule 2 and local tomography for *all* readings: one new joint reading could show a hidden number. Exact questions and "smallest cell" may also change with better apparatus. **Incomplete closure** breaks undoing; leaking quantum bits show that the states may still be right, but the theorem then doesn't say so. **Correlated disturbance**, an environment holding a tag, breaks "acts on a linked pair as on a free one", and no bound here covers it. Over many contacts, leaks stay bounded only if "alike in company" holds up to κ in every group.
