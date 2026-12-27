# A5-FEAS (#1049): stage S4, C2 method correction for RC (real conserved quantity)

**Standing: a correction of one method statement in CHECKPOINT-S4-C1 (committed at `ed572d5e`), made before any RC quantity was computed. Model-written.** No frozen success criterion is changed. Only the statement of how RC presence is decided is corrected, and every other C1 fixing stands as committed. Nothing is adopted.

- **Authority.** The owner approved the local-certificate method for RC, "provided it fits the frozen resource limits and preserves the original scientific criterion", and directed that the correction be committed and disclosed before C2 runs (relayed by the coordinator). Owner, quoted: "Maintain scientific neutrality: neither fundamental linearity nor fundamental nonlinearity should receive preferential treatment."
- **State of C2 at this commit.** No C2 quantity of any kind has been computed: no RC, TV, C4, SL or EL quantity.
  - A script for the non-RC tests, `s4_c2.py`, has been written but not run.
  - No RC script has been written.
  - The only C2-stage file on disk is that unrun script. It is not part of this commit's evidence.

## 1. The statement corrected

**Old (CHECKPOINT-S4-C1 §3, item 5, RC row).** "*Presence*: a non-trivial density that survives the equations is reported as a candidate only. No exact presence certificate fits the resource bound (the L = 5 torus has (q²)^125 states), so such a cell is UNDETERMINED, and RC is present only if no cell is ABSENT and at least one is certified present."

**Why it is corrected.** A presence certificate for a local conserved density does not need the global state space. It suffices to exhibit a finite-range current J with the local continuity identity

ρ(after)_i − ρ(before)_i + Σ_k (J_k(i) − J_k(i − ê_k)) = 0

for every configuration of the finite window on which the identity depends. The current telescopes on every torus, so Σ_i ρ is then exactly conserved. ENERGY-INV's E2 verified its currents this way. The old statement's premise, that presence needs the global state space, was wrong.

## 2. Does the local certificate fit the frozen resources? Decided before any RC computation.

**Ansatz, fixed now.** The current is J_k(i) = j_k(v_i, v_{i+ê_k}) for k = 1, 2, 3: a translation-invariant function of the current values at the two ends of the link, with one function per direction.

**Window of the identity.** For a 1 × 1 × 1 density ρ(u_i, v_i), the identity
- ρ(v_i, F_i(v) − u_i) − ρ(u_i, v_i) + Σ_k [j_k(v_i, v_{i+ê_k}) − j_k(v_{i−ê_k}, v_i)] = 0

depends on 8 values: u_i, v_i and the six neighbour values v_{i±ê_k}. Exhaustive verification therefore needs q⁸ configurations.

| Cell (P-S1, frozen) | Configurations for the identity | Within the bound of 2^24 per exhaustive run? | Decision |
|-|-|-|-|
| n = 2, window 1×1×1 | 4⁸ = 65 536 | yes | presence decidable by the local certificate |
| n = 3, window 1×1×1 | 8⁸ = 16 777 216 = 2^24 | yes, at the bound | presence decidable by the local certificate |
| n = 4, window 1×1×1 | 16⁸ = 2^32 | no | presence not certifiable; the old rule stands for this cell |
| n = 2, window 2×1×1 | ρ on two sites: at least 14 values (u and v at both sites, and the ten further neighbour values); 4^14 = 2^28 | no | presence not certifiable; the old rule stands |
| n = 3, window 2×1×1 | at least 8^14 = 2^42 | no | presence not certifiable; the old rule stands |

**Decision.** RC presence is decidable by a local current certificate at the two cells n ∈ {2, 3}, window 1 × 1 × 1. At the other three cells the local certificate does not fit the frozen bound, and the old statement stands: a surviving density is a candidate only.

**Scope of the certificate.** The ansatz is sufficient, not necessary. Failing to find a (ρ, j) of this form does not show that no conserved density exists. Absence is decided only by the rank certificate.

## 3. Corrected RC method (all other C1 fixings unchanged)

For each rule (the matched control, the linear rule α = 3⁻¹ mod 2ⁿ, and the members R_q, X-NL and S1, each treated identically), and at each frozen cell:

1. **Absence (rank certificate; unchanged from C1).**
   - Unknowns: the density on the window's states, q² for 1 × 1 × 1 and q⁴ for 2 × 1 × 1.
   - Equations: Σ_i [ρ(window after) − ρ(window before)] = 0, each from a state of the L = 5 torus drawn with fixed seed 1049. There are at least as many equations as unknowns, plus 256.
   - Rank is computed mod p = 2³¹ − 1. The rank over ℚ is at least the rank mod p.
   - The cell is **ABSENT** if the rank equals the number of unknowns minus the trivial dimension: 1 for 1 × 1 × 1 (constants); q² for 2 × 1 × 1 (constants plus telescoping differences h(a) − h(b)).
   - Scope: no non-trivial density on that window is conserved on the L = 5 torus, hence none is conserved on every torus.
   - The 30-minute cap of C1 applies.
2. **Presence (local certificate; at n ∈ {2, 3}, window 1 × 1 × 1, only).**
   - Run only if the cell is not ABSENT.
   - Solve for a non-constant ρ and currents j_k of the ansatz. The solving method is free.
   - Verify the identity exactly, in integer arithmetic after clearing denominators, on all q⁸ configurations.
   - The cell is **PRESENT** only if that verification passes.
   - A non-constant ρ makes Σ_i ρ non-constant on phase space, as P-S1's corrected statement requires.
3. **Otherwise** the cell is **UNRESOLVED**. This is C1's UNDETERMINED, renamed here to match the owner's table without changing its meaning.

**RC's possible findings (owner's table).**

| Finding | Interpretation |
|-|-|
| A valid non-trivial conservation identity is established (a PRESENT cell) | a positive result within its mathematical scope: the rule, n, window and ansatz of that cell |
| Non-existence is proved within a specified class (an ABSENT cell) | a negative result for that class: densities on that window, for that rule and n, conserved on the L = 5 torus |
| No conservation identity is found (an UNRESOLVED cell) | unresolved; not evidence of impossibility |

**Aggregation (unchanged from C1).** RC is present for a rule only if no cell is ABSENT and at least one cell is PRESENT. RC is absent if every cell is ABSENT. Otherwise RC is UNDETERMINED.

## 4. Neutrality

- The same cells, equations, seed, prime, ansatz and verification are applied to the linear control and to every member.
- The known answer for the control is ABSENT at every cell (ENERGY-INV T2: NONE-IN-CLASS for d = 3, α a unit, composite q by D4). It is run first as RC's control.
- The ansatz is not tailored to any rule. A PRESENT finding is reported with its scope, and an UNRESOLVED finding is not reported as impossibility.
- Per the frozen plan, RC enters only Q-C. It credits nothing toward O3, and P-S1 remains not credited.

## 5. Files

This commit adds only this file. `s4_c2.py` (written, not run) is not part of it.
