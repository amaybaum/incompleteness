# Independent review of the native preparation-transport result

**ACCEPT WITH CHANGES** at result SHA-256
`98c43c9ee0f8b46fc9aaceae1a2772cf6ddcb4be6423d162a7662ed81416af0d` under the accepted plan SHA-256
`204479e11f107fcdeed065f5c95958d95e0496237fb7635a348a146e9dd4db0a` (preregistered at commit
`7a3dfe24acb4de66fc62e2eb0c171477bb000928`) and its plan review SHA-256
`d9300295f22d4361fafb2fdadd26fe99640049dcb03d3a37731e88a363fa6440`. The NEGATIVE (hull-bound) verdict
follows from the reduction, is generated from the verified table over green controls, and replays
byte for byte. Its scope matches the class actually ruled out. Two record changes are required before
landing (findings 1 and 2); neither affects the verdict.
[Reviewed result](NATIVE-PREPARATION-TRANSPORT-NEXT-RESULT.md) ·
[Accepted plan](NATIVE-PREPARATION-TRANSPORT-NEXT-PLAN.md) ·
[Plan review](NATIVE-PREPARATION-TRANSPORT-NEXT-PLAN-REVIEW.md)

## What was reproduced

- **Replay.** Solver and checker were run from a fresh copy with `python3 -I` (Python 3.13). The
  regenerated table is byte-identical to the retained
  `checks/native_preparation_transport_table.json`. The checker exits with status 0 and prints the
  quoted verdict. All three digests match the result: table `d63659d5…b11b`, certificates
  `e3eb13cf…a579`, checker report `f648bae9…15a3`. Together with the executor's run, that is two
  identical runs. The scripts use no timestamps, randomness or unordered iteration in their
  outputs. Total CPU time was about 11 s.
- **Own implementation.** I wrote a separate script that shares no code with either script. It
  derives the scored constraints on `a = u_{−1}` by simulating all twenty scored scalars from each
  basis state `(e_m, 0)`, without the `Q_s` formula. It decides (★) by rank comparison against a
  kernel basis of those twenty forms. It reproduces: rank 12 and `dim K = 20`; the full pass sets of
  all six regions; the 36 C5 horizons; the per-load partial passes of `R_out` at `T = 44–53`; and
  the five C2 per-load strings (`01011010`, `10011111`, `11000011`, `11111001`, `00000000`) with
  `R_w` passing all eight loads.
- **Mutation tests.** The checker rejected every corruption and printed UNDECIDED with exit status
  1 each time:
  (i) one `λ` digit changed in an `R_out` certificate;
  (ii) one `y_c` entry changed in another `R_out` certificate;
  (iii) an `R_out` per-load table entry set to all-pass;
  (iv) the checker's target rows shifted from `s = 6–9` to `s = 5–8` (1956 defects);
  (v) a solver variant that replaces one scored row with a spurious constraint at site 12, which
  manufactures extra negatives (1185 defects; the solver's own C2 and C4 also go red).
  A solver variant with a wrong update sign stops at CP1 before producing any output.

## Findings

**1. Required: §A.42 item 7, owner designation not quoted.** The result says only "Execution
approved by owner decision #914 comment 7578003806, item A." The record relies on that decision, so
it must quote it with its author and time: owner `amaybaum`, 2026-12-10, "Approved", recorded at #914
comment 7578003806, item A. *Change:* replace the sentence with that quotation.

**2. Required: review status line.** "Independent result review is pending" will be stale once this
review lands. *Change:* when the review lands, replace it with a link to this review. This is the
only edit needed; no status annotation is to be added.

**3. Reduction and necessity under nonlinear preparation (check 1): sound, and correctly scoped.**
The admissible set at time 0 is exactly `{(a, u_0(d,k)) : a ∈ K}`. Linearity splits the trajectory.
CP1 shows that `(0, u_0)` meets the closed-form references. The `(a, 0)` part has twenty scored
fields, each `±` one of the twelve forms or zero, and the checker verifies this field by field
against its own propagator. Necessity uses only two loads, `e_i` and blank, at one stock value with
a common `b(k)`. Their difference lies in `M^T V_R` with image `(κ, e_i)`, `κ ∈ K`. No assumption is
made on how the configuration depends on `d`. A dual certificate `y` with `y ⊥ M^T V_R`,
`y_p ∈ span{ρ}` (equivalently `y ⊥ K ⊕ 0`) and `y_c(i) ≠ 0` therefore excludes every preparation,
nonlinear ones included, whose load-dependent part lies in `R` at one time `−T` and which then
evolves under `M` alone. The nonlinearity is confined to the preparation map; the dynamics is the
pinned linear update. This is the class the verdict and Scope name. Since `M^96 = I` exactly, (★)
depends only on `T mod 96`, so the negative covers every horizon `T ≥ 1`. This is not a finite test
promoted to a universal claim. The executor's argument is cleaner than the plan's
("achievable differences form a subspace"), and it is equivalent.

**4. Checker independence (check 2): confirmed.** The checker imports only `hashlib`, `json` and
`sys`. It rebuilds `M` and `M^{−1}`, the twelve rows from `Q_s = Σ E^{s−2ℓ}` (tied to its own
propagator by `rows_formula_matches_dynamics`), `u_0`, the closed-form table and the regions from
their definitions. It verifies `y_p = Σ λ_r ρ_r`, `y · M^T e_c = 0` on `R` with its own powers of
`M`, and `y_c(i) ≠ 0`. It computes no kernel; its only elimination is the CP1b rank. Witnesses are
checked by forward propagation, with `x_p` tested against the rows. *Non-blocking:* C3 is decided by
comparing the solver's recording-form table with its main table. The checker does not recompute the
recording form. This is consistent with C3 being an implementation control (plan §7), but the C3
row could say that the comparison is of solver-computed tables.

**5. C2 transcription (check 3): matches the accepted witness.** In
[the accepted witness](NATIVE-COMMON-LOADING-NEXT-RESULT.md#fixed-lag-and-the-sharp-site-count), the
current launch ports at distances 1, 3, 5, 7, 9 are `(p_σ, q_σ, 0, −q_σ, t_σ)`. The load-dependent
`u_{−1}` cells are therefore `±1, ±3, ±7, ±9`. The previous slice `Aa − c` has load-dependent entries
only at the lag cells `−8, −6, −2, 6` and at `±10`; at odd sites it is the stock supply, which `b(k)`
carries. Both scripts encode exactly this set at `T = 1`, with slice 0 = `u_{−2}`. "Removal of
`u_{−2}|_J`" removes all eight donor cells of slice 0.

**6. Closed-form tables (check 4): match COMMON-F3.** Both scripts enter, for the contacts `±5` at
cuts 0, 2, 3, 4, the pairs `(0, k_±)`, `(r, 0)`, `(0, s)`, `(s, 0)`, with
`r_j = d_{j−1} + d_{j+1}` and `s(j) = d_{j−3} + d_{j−1} + d_{j+1} + d_{j+3}`. At site 0, cuts 8 and
10, they enter `(0, s_− + s_+)`. These are the values of
[the reference table](COMMON-F3-INTERFACE-NEXT-RESULT.md#witness-and-controls), including the
stock contributions, which vanish after cut 0 because `L_j = C_j = x_{j,0} = 0`. The entries are
written from the formula, not from the propagator, so CP1 is not tautological (plan-review B3).

**7. Executor readings (check 5): disclosed, and the verdict does not depend on them.**
- "Twelve rows" as the twelve distinct forms: verified to cover all twenty scored scalars. `K` is
  the joint kernel either way.
- All eight loads must pass: this is (★) as preregistered.
- C4 per load under `i → −i`, plus mirrored C2 regions: a strengthening. The six regions are
  self-mirror, so region-level C4 would be vacuous.
- Step 5 on every full pass (227 cases, all twenty scored scalars and `u_0`): a strengthening.

None of these bears on the `R_out` verdict, which rests on the 720 certificates alone.

**8. §A.44 and claim/evidence boundary (check 6): satisfied.** The verdict string is assembled by
the checker from verified entries, after its defect list and all six controls are checked. Otherwise
it prints UNDECIDED or VOID. The solver prints no verdict. The C5 countercontrol is non-vacuous, with
36 remote passes, and the ablation localizes the negative: rows at those 36 horizons, exact `u_0` at
the other 60. The Scope states the negative only for single-time loaders confined outside `H` on this
ring, layout, stock family, update and record set. It excludes multi-time injection, registers off
the ring and observer-level extensions acting inside the hull, and keeps "Physical measurement
sourcing remains NOT PASSED". *Non-blocking:* "the horizon-uniform argument for `R_out` is open"
could be misread as a gap in horizon coverage. Coverage of all `T ≥ 1` is exact by periodicity
(finding 3); what is open is a structural explanation of the certificate family. Saying so in one
clause would avoid the misreading. The three structural facts (`M^48 = E^16`, symplecticity, the
light-cone certificate horizons) are checked by the checker. The symplectic restatement is correct,
with `y · u = ω(z, u)` for `z = (y_c, −y_p)`.

**9. Hygiene (check 8).** The result, scripts and table contain no local paths or model
identifiers. Capitals are limited to the preregistered verdict labels and the established "NOT
PASSED" status. The text has no revision-history voice. The §A.42 item 1 recipe names the command,
the expected `cmp` outcome, the exit status, the verdict text and three digests of deterministic
outputs. The certificate file is not retained; its digest is an expected output of the recipe, not a
claim about a retained artifact. *Non-blocking:* "at the commit on `main` that adds this record" can
be replaced by the landing commit's id if the coordinator prefers an explicit id. Running the recipe
with `python3 -I` is optional hardening.

**Physical measurement sourcing remains NOT PASSED.**
