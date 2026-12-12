# NPREP-1060: result

Unit plan: `PLAN.md` in this directory, the plan text of comment 7463775427 on #1060 (its preamble
and footer omitted; `amaybaum`, 2026-12-06T19:51:53Z). Execution authorized by owner decision on
#1060, comment 7463956788 (`amaybaum`, 2026-12-06T20:04:15Z), recorded also on #914, comment
7463956397 (`amaybaum`, 2026-12-06T20:04:14Z), quoted: "Run NPREP-1060 when a slot frees, Lean
where the herald classification gives a finite statement, one independent review of the result;
no merge." Measurement criterion: owner decision on #914, comment 7463632907 (`amaybaum`,
2026-12-06), criteria (a)–(c) as quoted in the plan. Base `main` at
`2f8544bbd283031068d58b85402967915ad7ea9e`; branch `research/nprep-1060-20261206`. No premise,
posit-ledger entry or manuscript is changed. Review status: the one independent non-author review returned REVISE, with the mathematics, computations and controls confirmed and its wording fixes applied here.

Goal link (§A.47): #1060 (BELL-SEL, BELL-QSET) and #868. The unit decides whether, in the additive
(A5) class with kick settings, a native herald can select a law that is not a mixture of coset laws
whose finer components a native record reaches.

## 1. Verdict

**CLOSED, for the additive class, kick settings and N-PREP.** Every herald realizable by the
additive update from a stated initial configuration is affine, and a herald that reads any function
of a complete record selects an equal-weight mixture of coset laws whose components are reached by
that complete record. Every native law is therefore a mixture of coset laws reached by native
records, and |S_CHSH| ≤ 2 unless some component signals in a wing's complete readout state
(T-NB); this is kernel statements composed on paper, conditional on A5, H-KICK, H-REC, (iv), the canonical uniform measure on a coset arrangement and, for heralds that are arbitrary functions of a record, refinement closure (H-NPREP). The rule of plan §6 is applied over green controls (§2): the classification of §4 meets
the CLOSED clause in both branches of H-READ; the CANDIDATE clause requires a native herald whose
finer components no native record reaches, which N-PREP's refinement closure excludes by
definition; no stalled step remains.

Missing condition, named as the rule requires: |S| > 2 without record-level signalling needs at
least one of (1) a non-additive update; (2) a physically restricted record class, in which the
complete state of the herald region is not available as a preparation while a non-affine function
of it is (failure of refinement closure); (3) measurement dependence (failure of (iv)); (4) settings that are not kicks; (5) an initial law that is not uniform on a coset (a non-coset arrangement, such as C3's law arranged directly on the wings, or a non-canonical measure). Not
established: absence of a mechanism outside the class (non-additive updates, general local
bijection settings, measurement-dependent completions, the SM/GR state-dependent graph).

The small-group CANDIDATE search of plan §7 step 2 is not run: its precondition (non-affine heralds
native and finer records not) does not hold under N-PREP (§4).

## 2. Controls (plan §4)

`comp/controls.py`, exact integer arithmetic; output `comp/controls.out`, exit status 0, every line
PASS. `comp/steps.py` reruns the controls first and runs no step and prints no verdict input
unless they are green.

| Control | Content | Layer | Status |
|---|---|---|---|
| C1 | wings outside the graph cone on the native ring update (Z_2, 6 sites, wing distance 3, k = 1, 2): the remote kick leaves each readout unchanged state by state; 5760 herald-selected laws (arranged zero regions, single-site preparer, all 15 herald sets, all kicks), max \|S\| = 2 | exhaustive finite computation | PASS |
| C2 | PR box as a coset law inside the cone (Y_A = Z_2, Y_B = Z_2^3, M = {(x; x, 0, 0)}, d_a = (0; 0, a, 0), e_b = (0; 0, 0, b)): CHSH = 4, outcome-level no-signalling, complete-record no-signalling fails (B's complete state carries a), so T-NB's first alternative holds and T-NB does not exclude it | exact | PASS |
| C3 (countercontrol) | uniform law on the graph of a Z_4 bijection, joint kick shifts: complete-record no-signalling for every shift; the 8 affine couplings give max \|S\| = 2, all 16 non-affine bijections give 3; witness g = (0, 1, 3, 2), d_1 = e_1 = (1, 1), f_A = f_B = (1, −1, 1, 1), correlators (1, 1, 1, 0) | exhaustive finite computation; witness kernel-checked (`c3_bijective`, `c3_nonaffine`, `c3_chsh`) | PASS |
| C4 | P-3 of PREP-SHAPE re-derived: the point mass of a response table is no-signalling iff the table is local (all 256; 16 local) | exhaustive finite computation | PASS |

C3 shows that the bound needs the coset hypothesis: `coset_chsh_le_two` and `herald_chsh_le_two`
use it through the subgroup `K` (or `K ⊓ ker ρ`) over which the correlator is summed, and the
countercontrol law is not of that form.

## 3. Step 1: the coset check (plan §7 step 1)

Paper. Under A5 the update φ is additive (Main §3.3, line 380); a located record, the complete
state of region P at time t' ≤ t, is π_P ∘ φ^{t'} applied to the initial state, an additive map ρ.
Conditioning the uniform law on an initial coset c + K (the arranged configuration) on ρ = r
leaves the uniform law on a coset of K ⊓ ker ρ; pushed to the pre-setting state by the additive
φ^t it stays a coset law; since the update is invertible ((p, c) ↦ (c, F(c) − p) has inverse (c, n) ↦ (F(c) − n, c)), the record is also an additive function of the pre-setting state, the form `herald_chsh_le_two` uses (paper). A herald that is any function f of the record selects the union of the
fibres in f^{−1}(true); all nonempty fibres have the same size, so the selected law is the
equal-weight mixture of the N-PREP laws of the complete record, and each component is reached by
that complete record (refinement closure holds trivially: the refining record is the same region's
complete state). Step 1 holds; the stop condition is not met.

| Statement | Layer |
|---|---|
| the update of ledger item (xiii) with additive F is additive, so every region's complete state at any time is an additive function of the initial state (`leapHom`, `leap_iterate_add`, `regionRec`) | kernel |
| a region is prepared under a coset law iff the coset's subgroup evolves to zero on it (`region_prep_coset`, from `coset_const_iff`) | kernel (restated from the Q-CON branch, re-proved) |
| conditioning a coset law on an additive record gives the coset x₁ + (K ⊓ ker ρ) (`fibre_coset`) | kernel |
| all nonempty fibres have size \|K ⊓ ker ρ\| (`fibre_card`) | kernel |
| on the native ring update (Z_2 with 6 sites, Z_3 with 4 sites; arranged zero regions; record times t' ≤ t ≤ 2; single- and two-site preparers), all 1786 record values give coset laws of the pre-setting state, and the fibres of all 168 record maps have equal size; additivity checked on 3-site rings | exhaustive finite computation (`comp/steps.py`, S1) |

## 4. Step 2: herald classification under H-READ (plan §7 step 2)

Branch "affine". A herald read by apparatus evolving under the same update is the complete state
of the apparatus region at some time t' ≤ t (or an additive part of it), an additive function of
the initial state (`leap_iterate_add`); the law it selects is a coset law (`fibre_coset`). The
herald is not a source of non-coset laws.

Branch "arbitrary functions". A herald that is any function f of a complete region state selects
the equal-weight mixture of the complete record's coset laws (`fibre_card`), whose components are
N-PREP laws of that record. A non-coset law can be selected (C3's law is the herald-selected law
of the coset law {(y, r) : r = y} under f = 1[r ∈ graph of g]), but its finer components are
reached by a native record.

Bell statement (T-NB under N-PREP). `herald_chsh_le_two`: for any finite abelian state group,
initial coset c + K, additive record ρ, any herald f, additive wing readouts Y_A, Y_B (complete
readout-region states k steps after the setting), any ±1 (indeed [−1, 1]) outcome functions q_A,
q_B and kick settings κ_a, μ_b: if the remote kicks' effects on each wing's complete readout lie
in the image of K ⊓ ker ρ, the herald-selected correlators satisfy |S| ≤ 2. `ns_iff` identifies
that hypothesis with complete-record no-signalling of the components: the marginal counts of a
wing's complete state on a coset x₀ + K′ at two base points agree iff their difference maps into
Y(K′). The condition depends only on K ⊓ ker ρ and the kicks, not on the component, so either
every component of a herald law signals or none does. With a single coset law this is
`coset_chsh_le_two` (the plan's §3 observation, the remote kick is absorbed by a translation in the coset's subgroup), proved through
the explicit local model `weighted_local_model`. Mixtures of such laws with setting-independent
weights stay within |S| ≤ 2 (convexity; paper). These statements are elementary and not new in substance: the same mechanism gives the local models of epistricted toy theories (Spekkens 2007; Bartlett, Rudolph and Spekkens 2012; Catani and Browne 2017) and is close to the nonnegative discrete Wigner representation of odd-dimensional stabilizer theory (Gross 2006); the explicit local model makes Fine's (1982) equivalence unnecessary here.

H-READ is not used by these statements: the bound holds for arbitrary outcome functions of the
complete readout states and arbitrary heralds of a complete record. The read rule decides only
whether refinement closure is needed (affine branch: no; arbitrary branch: yes).

| Statement | Layer | Conditional on |
|---|---|---|
| `weighted_local_model`, `weighted_chsh_le_two` | kernel | — (mathematical statements) |
| `coset_chsh_le_two` | kernel | — |
| `herald_chsh_le_two` | kernel | — |
| `ns_iff` (the hypothesis is complete-record no-signalling of the components) | kernel | — |
| T-NB for the additive class: every native law satisfies T-NB | kernel statements plus paper composition (§3, §4) | A5, H-KICK, H-NPREP with refinement closure (arbitrary branch only), H-REC as the no-signalling standard, (iv) on the herald and device states, the canonical uniform measure on a coset arrangement, invertibility of the update (§3) |
| on the native ring (configurations below), 242112 herald-selected laws inside the cone: all 216396 with non-signalling components have max \|S\| = 2; 25716 have a signalling component (max \|S\| = 4, T-NB's first alternative) | exhaustive finite computation (`comp/steps.py`, S2) | the enumerated instances |
| plan §3 enumeration re-derived: coset laws on Z_n × Z_n with joint kick shifts, n = 2, 3, 4 (5, 6, 15 subgroups), max \|S\| = 2 under complete-record no-signalling | exhaustive finite computation (S0) | fixed outcome functions |

S2 configurations: rings (Z_2, 6 sites) with wing distance and steps (3, 3), (2, 2), (2, 3),
(1, 1), and (Z_3, 4 sites) with (2, 2), (1, 1); single-site preparer at every non-wing site; every
subset of the other sites fixed to zero; all herald sets for Z_2 and the single values, pairs and
full set for Z_3; all kick pairs.

Two observations recorded with their layer and not used by the verdict. (i) Plan §3 states
"4 without" no-signalling for n = 2, 3, 4; with outcome functions fixed and settings entering only
through the kicks, S0 gives 2 for n = 2 (on Z_2 every kick-shifted readout and every outcome
function is affine, so q ⊕ r cannot equal ab) and 4 for n = 3, 4. The discrepancy concerns a
countercontrol figure of the plan's reviewer observation, not the bound: the plan's 4 at n = 2 is reproduced when outcome functions may depend on the local setting (q_{A,a}, q_{B,b}), and with complete-record no-signalling the maximum stays 2 (independent review, exhaustive finite computation, n = 2, 3; the local model extends directly, not kernel-checked). (ii) Restricted-record
case on the ring: 1364 laws whose mixture is no-signalling in complete records while each
component signals; none exceeds |S| = 2 in the enumerated configurations; 572 of them have the full herald set and are plain coset laws, already bounded by `coset_chsh_le_two`, and the 792 with a proper herald set all lie on Z_2. These laws lie outside
N-PREP's refinement closure; the abstract C3 law shows the case can reach 3. Exhaustive finite
computation, enumerated instances only.

## 5. Hypotheses and support (three levels)

No premise of the framework is added or weakened; (iv) is Main's existing posit (line 426).

- **H-NPREP** (definition of native joint preparations, plan §2). Mathematical: consistent and
  productive (§3: coset laws, equal-weight mixtures, kernel-checked). Physical: motivated (L1
  readiness from located boundary data; settings as functions of the microstate, Main line 426;
  prepared-pair-source §5 conditioning as part of the physical preparation); refinement closure is
  the physically loaded clause and is the one the verdict uses in the arbitrary branch. Empirical:
  none.
- **H-KICK**. Mathematical: consistent; physical: derived for a native setting device whose state
  enters the wing additively, with (iv) on the device state; empirical: none.
- **H-REC** (complete-record no-signalling). Physical: record-level relativity; empirical: indirect
  (no observed superluminal signalling).
- **H-READ**. Mathematical: consistent; physical: required by criteria (a)–(b); empirical: none.
  Not used by the kernel statements (§4); it decides only whether refinement closure is needed.
- **A5** (linearity of the update): a named conditional assumption of Main §3.3, stated as a
  hypothesis of every result here.

## 6. Hidden assumption (§A.31)

Plan §10 named H-READ as the assumption most likely wrong. The kernel statements do not use it:
the bound holds for any outcome function of the complete readout states and any herald of a
complete record. The load-bearing clause is refinement closure together with H-REC applied to the
refinements: T-NB's alternative "a component signals" is evaluated on the complete record of the
herald region, which N-PREP admits as a preparation. Where that record is not physically available
(plan §10, the L2 observation that some directions are resolved by no native readout), a coarse
non-affine herald can select a law whose mixture does not signal while its components do, and C3
shows such a law can reach 3. Classification: ELABORATING (relocates the plan's decisive
assumption from the read rule to refinement closure; constrains the follow-on to the question
whether OI's native records restrict refinement). Assumption-watch marker: refinement closure of
native records (whether the complete state of a located record region is always available as a
preparation), for every unit that bounds correlations by complete-record no-signalling.

Also found: the no-signalling status of a herald law's components is uniform (all signal or none),
since `ns_iff`'s condition depends only on K ⊓ ker ρ and the kicks (CONFIRMING).

## 7. Open items

- Refinement closure: whether a physically restricted record class exists for OI's additive
  update, and whether it yields |S| > 2 on the native ring (S2 found none up to 2 in the
  enumerated configurations; C3 reaches 3 abstractly). The decisive follow-on of plan §10.
- Non-additive updates, general local bijection settings, measurement-dependent completions and
  the state-dependent graph: outside this unit's scope.
- Heralds recorded after the settings but outside both setting cones: not treated (N-PREP fixes
  t' ≤ t).


## 8. Reproduction

From the branch head, in `verification/programmes/oi-qm/bell/nprep-1060-20261206/comp` (Python 3,
numpy):

```
python3 -I controls.py   # output byte-identical to controls.out, exit 0
python3 -I steps.py      # output byte-identical to steps.out, exit 0 (about 6 minutes)
```

`steps.py` was run twice; the outputs were byte-identical.

From `verification/lean-mathlib` (toolchain v4.33.0, after `lake exe cache get`):

```
lake env lean ../programmes/oi-qm/bell/nprep-1060-20261206/lean/NPrep.lean
```

Expected: the thirteen `#print axioms` lines of `lean/NPrep.out` (each theorem uses only
`propext`, `Classical.choice`, `Quot.sound`, or a subset), no errors, no warnings, exit 0. The
check was run with the `lean` binary of that toolchain and `LEAN_PATH` set to the package build
directories of `verification/lean-mathlib`, which is what `lake env` sets. The file imports only
Mathlib, contains no `sorry`, `admit` or `native_decide`, and is not checked by continuous
integration.

SHA-256:

```
55cc05fa4abf478fa2ffc6549936fd93d15c684f7cba54a86634b0ecafa4f6c8  PLAN.md
2ac31d4131c5ce4eb36faabe6f98508103e6133dec7593e90dafac88ebcfda53  comp/nlib.py
19b91a6f9fbbf2ef3fe6e5efb2b4c643de305f16614d90b63439804bae93f0ea  comp/controls.py
f89ab2ef8ed7628d8be4272e94b4fecc6eaf236e4426e2393dc248f68295fb6e  comp/steps.py
a1852d5819061a2b037feef6ad598b6ab7a23277efe3bff038a78a08af65855f  comp/controls.out
90fadf8f0a92c9488f0b4b02de97952dd7225d1e602e28a113812bb204c1b525  comp/steps.out
5d709596ccc39e6e70d3059f7abe74b2a6167296b7ea39def2e0d9a1de6e554e  lean/NPrep.lean
fa1c6d907acbe87397b75be0b6556b058b2912ba327ec50a97623449cbfeba73  lean/NPrep.out
```

## 9. References off `main` (§A.42 item 8)

- PREP-SHAPE-1060 (branch `research/prep-shape-1060-20261206`, #1060 comment 7462296162): P-3 is
  used as control C4 and re-derived here (`controls.py`, C4); `chsh_le_two_add_two_pdep` is
  provenance only. Support on this branch.
- Q-CON-1794 (branch `research/qcon-1794-20261206`, `lean/QConRecord.lean`, #1794 comment
  7462971895): `coset_const_iff` and `region_prep_coset` are restated and re-proved in
  `lean/NPrep.lean`; `coset_factor_iff` is not used. Support on this branch.
- `chsh_pointwise` (COMPOSE-868) and `leap` (`OIBridge.SecondOrderCircuit`) are on `main` and are
  restated with their proofs.
- Issue comments named in `PLAN.md` and above: provenance; the plan text and the authorizations
  are quoted here.

Every file this record uses as support is on `main` at the base commit or in this directory.
