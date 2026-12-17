# Independent assessment: OI and the physical origin of quantum mechanics

Read-only analytical investigation, 2026-12-16. Corpus read at `main` `b56d24bc`.
Nothing in the repository or on GitHub was changed. The four hypotheses of the parallel
investigation were not shown to me and are not used here.

Status labels used below: **established** (kernel theorem or exact result in the corpus, or a
published theorem), **conditional** (follows given a named assumption), **conjecture**,
**unresolved**. Literature marked † is cited from memory and was not re-checked against the
sources. My own derivations and computations have had no independent review.

***

## 1. Bottom line

1. **Quantum-like structure is a regime, not a consequence of embedded observation as such.**
   In the additive fragment the regime has three defining conditions: the update is symplectic,
   every free resource is at most half-known (the corpus's H-ISO), and knowledge means
   independently held records. With all three, the observer's theory is the stabilizer fragment
   of quantum mechanics, exactly. Drop the second and the same dynamics is classical.
2. **That regime is strictly smaller than quantum mechanics.** It has uncertainty,
   complementarity and no-cloning. It has no contextuality and no Bell violation. I found no
   mechanism in the corpus, and could not construct a native one, that crosses that ceiling.
3. **The corpus does not yet contain a quantum-incompatible behaviour** in the sense the brief
   asks for. Each apparent example fails one of the brief's own distinctions (section 5, F4).
4. **The half-known resource class cannot be derived from the additive dynamics.** It is
   conserved by it, and so is its opposite. It is a boundary condition on the form of the
   low-entropy resource, of the same kind as a past hypothesis. This corrects my own starting
   hypothesis, which had it following from the canonical measure.
5. **A three-way conflict sits under the programme.** A nearest-neighbour rule on a fixed graph
   cannot, on present evidence, be local, conserve complementarity, and reach beyond the
   stabilizer fragment at once. Each leg is already in the corpus or the literature; I did not
   find them joined. Establishing or refuting it would decide which road remains.

My judgement of the most likely outcome: OI with a lattice-local rule, additive or rounded,
yields a classical or sub-quantum operational theory. A full account of quantum mechanics would
need hidden-sector links that are not bounded by the emergent light cone, plus a reason for the
local state space to be a Euclidean ball. The first is permitted at `papers/Main.md`'s level
of generality and is the existing open hypothesis H-Bell. The second has no candidate.

***

## 2. The question, restated

The brief asks whether the same dynamics can give quantum-compatible and quantum-incompatible
interactions. Two points change how that should be asked.

**"Quantum-incompatible" needs fixed structure.** Any finite table of single-system statistics
can be represented in quantum mechanics by commuting observables on a large enough space.
Incompatibility exists only relative to something held fixed: a causal or compatibility
structure (Bell and contextuality scenarios), a capacity bound with an identified conjugate
pair, or a composition rule. A classical regime is therefore quantum-compatible. It is a
commutative sub-theory, not a counterexample.

**Embedded observation alone excludes nothing.** Every operational theory, including quantum
mechanics and the theories beyond it, arises from a classical deterministic one by restricting
which preparations and which read-outs are available†. So the statement "an observer who sees
part of a deterministic bijection gets quantum mechanics" has no content until the restriction
is specified, shown to arise from the dynamics, and shown to be conserved by it.
`papers/Main.md`'s S ⟺ D ⟺ Q_fb is a representability result of this kind.

The question I therefore worked on: for which triples (dynamics, state class, access) is the
observer's theory (i) classical, (ii) a proper sub-theory of quantum mechanics, (iii) quantum
mechanics, (iv) outside quantum mechanics at fixed causal structure and capacity; and which
of the three ingredients decides it.

***

## 3. Hypotheses and the tests fixed before evaluating them

| | Hypothesis | Core claim |
|---|---|---|
| H1 | Representation only | Quantum mechanics is universal bookkeeping for embedded observers. There is no physical quantum regime to find. |
| H2 | Half-knowledge regime | Symplectic dynamics plus a half-known resource class gives quantum structure. |
| H3 | Noisy nonlinear regime | H2 with nonlinear dynamics and a small noise scale. Quantum mechanics is approximate, with deviations where the dynamics is nonlinear. |
| H4 | Equilibrium of a non-local hidden sector | Quantum correlations come from hidden links between distant visible regions. No-signalling holds at equilibrium. Quantum mechanics is the equilibrium subdomain. |
| H5 | Closure under self-measurement | Probes are systems, so read-outs are generated by states through the dynamics. That closure forces a self-dual homogeneous state space, hence quantum mechanics†. |

Tests, written before scoring:

- **Ta** Does it give complementarity of independent records from the dynamics?
- **Tb** Does it give contextuality or Bell violation between causally separated wings?
- **Tc** Does it exclude stronger-than-quantum correlations at the same causal structure?
- **Td** Does it give single quanta that interfere yet are detected in one place?
- **Te** Is its key condition conserved by the dynamics?
- **Tf** Is it free of quantum premises and of premises chosen for their quantum consequences?

| | Ta | Tb | Tc | Td | Te | Tf |
|---|---|---|---|---|---|---|
| H1 | no | no | no | no | n/a | yes, but explains nothing |
| H2 | yes, exact (kernel) | no (ceiling) | yes, trivially (Bell-local) | no | yes if symplectic | resource class is a posit |
| H3 | approximate, unresolved | no | yes, trivially | no (wave intensity fails anticoincidence†) | no (not symplectic) | noise scale is a posit |
| H4 | not by itself | yes | **no** (PR-type laws equally available) | unresolved | yes (uniform measure is invariant) | needs non-lattice links |
| H5 | n/a | would follow | would follow | would follow | n/a | yes, but no derivation exists |

Relative merits. H2 is the only hypothesis with exact native results behind it, and it is
bounded above. H4 is the only one compatible with observed Bell violation, and it selects
nothing. H5 is the only one that would explain the quantum bound, and it has no worked content.
H3 is where the rounded rule naturally sits, and the one corpus datum on it (EL-Q4's dither) is
negative after the first update. H1 is true as mathematics and empty as explanation.

No single hypothesis passes. The defensible composite is H2 for the kinematic core, H4 as a
necessary addition forced by Bell's theorem, and an unfilled slot where H5 would go.

***

## 4. What I tried to falsify in my own position

- **"Isotropy is automatic under the canonical measure."** False as stated. Under a uniform
  law on everything and an invertible linear update, all coordinates stay independent, so no
  record of anything exists (F2). Records need a non-uniform state class, and its form is the
  posit. An observer who reads one site at two successive times without disturbance also
  obtains a full pair, so the restriction must be on access, as the corpus's grade "not derived"
  already says.
- **"The corpus holds a witness of each kind of incompatibility."** False. See F4.
- **"The rounded rule destroys complementarity."** Not supported at the scale I could test. See
  F5. I had expected a clear violation.
- **"The hypothesis is mine."** Most of it is in the corpus already (#1210 COPY-1, H-ISO, the
  K-SPEK control; #1059; the bipartite representation theorem in the Bell-calibration record;
  the Kochen–Specker control in the measurement-exchange note). What I add is in section 5.

***

## 5. Findings

### F1. Three conditions define the regime; two corpus results join into a trilemma

*Established, separately:*

- `OICopy1.c1` and its companions (#1210): under the additive symplectic update and an
  isotropic constraint law, only commuting families are held in disjoint copies. The record's
  control K-NONSYMP shows the obstruction fails for a non-symplectic linear map.
- The stabilizer fragment at odd local dimension is non-contextual and Bell-local†. The corpus
  applies this as K-SPEK and awards no credit for phenomena the toy model reproduces.

*Recorded in the corpus as a preliminary derivation (#1049 audit, item W-1), and re-derived by
me at first order:* the map (c, p) ↦ (F(c) − p, c) preserves the standard form iff DF is
symmetric. For a rule of the type F_i = G(Σ_{j∼i} c_j) that means G′(s_i) = G′(s_j) across
every edge in every configuration, so G is affine. A local nonlinear drive of this type is not
symplectic.

*Conjecture (the join; not found in the corpus):* for a nearest-neighbour rule on a fixed graph,
at most two of the following hold.

1. The rule is local on the fixed graph.
2. Complementarity of independent records is conserved exactly.
3. The observer's theory reaches beyond the stabilizer fragment.

Local and conserved forces affine (W-1), and affine gives the stabilizer ceiling. The three ways
out are the three roads: give up fixed-graph locality (the existing H-Bell proposal and the
state-dependent graph of `papers/SM.md` §3.1), give up exact complementarity (H3), or accept
the ceiling. Limits: W-1 is a smooth-drive argument for the standard form and is marked
preliminary in its own record; a discrete proof is needed; "beyond the stabilizer fragment"
needs a native definition.

Consequence for the current native work: the nonlinear rounded rule lies outside the hypothesis
class of the only kernel theorem that gives complementarity, and the blank background it is
studied on is the pair-known class in which that theorem's conclusion is known to fail. This
would explain why supplied-apparatus work on that rule keeps finding only resource and routing
limits that further resources remove.

### F2. Both regimes are closed; the resource class is a boundary condition

*Conditional on additive dynamics; each is a short argument.*

- A symplectic linear map carries isotropic constraint families to isotropic ones. A pair-known
  class stays pair-known. Neither can be produced from the other by the dynamics and commuting
  reads.
- If f and g are functionals of a system, each held exactly in a region disjoint from the system
  and from the other's region, and the global law is isotropic, then ω(f, g) = 0. This is the
  content of `c1` stated for the global law. It is the phase-space form of the quantum fact
  that independently recorded observables commute.
- Under a uniform law on all coordinates, the coordinates at any later time are independent and
  uniform. Nothing is recorded anywhere. Observers therefore presuppose a low-entropy class,
  and "half-known" against "pair-known" is a statement about that class.
- Persistent records sit in conserved commuting functionals (for a free site, c − p), which
  matches the role of pointer observables.

So H-ISO has the logical status of a past hypothesis about the form of the initial resource.
The corpus is right to grade it "not derived". It should not expect a derivation from additive
dynamics, and the rest state of `papers/SM.md`, which fixes full pairs, is the classical
choice.

### F3. One local number organises the Bell-side questions

*Conditional on the published results†.* Define ζ as the largest average probability with which
both of two conjugate read-outs can be predicted. Classical or pair-known: ζ = 1. Stabilizer at
local dimension q: ζ = (1 + 1/q)/2. Quantum: ζ = (1 + 1/√q)/2. With perfect steering the CHSH
ceiling is 8ζ − 4: that is 4, 2 and 2√2 at q = 2. Separately, if each wing is locally quantum
then every no-signalling correlation between the wings is a quantum one (the theorem the corpus
already uses in its Bell-calibration record).

So the quantum bound, the condition R of #1949 and the quadratic form of the Born rule reduce to
one local question: why is the elementary state space a Euclidean ball. Work on bipartite
conditions cannot answer it, and work that supplies R cannot explain it.

### F4. No established quantum-incompatible behaviour, and none beyond the stabilizer fragment

*Established as a reading of the corpus; the classification is mine.*

| Apparent incompatibility | Why it does not qualify |
|---|---|
| Broadcasting of full pairs (COPY-1, arm A) | A classical regime. Compatible with quantum mechanics as a commutative sub-theory. An underlying difference, not an incompatibility. |
| The PR-box law B1 (#1060) | Wings are not causally separated and no-signalling depends on a herald-selected key. Not at matched causal structure. |
| Non-affine maps taking isotropic laws to operators with a negative eigenvalue (my qutrit example) | Failure of one representation. The purity sum over the four line directions equals 2, the quantum maximum, so second-order statistics do not separate it. |

In the other direction, every native positive result I found is reproduced by the
restricted-knowledge toy model, and results beyond it (R ⇒ error ≥ 2/105, the Bell calibration)
are conditional on supplied conditions. The natively established range of OI behaviours runs
from classical to stabilizer. The inclusion ∅ ≠ D_Q ⊊ D of #1973's M4 is open at both ends.

At `papers/Main.md`'s level of generality, where the hidden sector is unconstrained, classical,
sub-quantum, quantum and stronger-than-quantum no-signalling laws are all representable. That
is mathematical representability. Physical realizability of each is unresolved.

### F5. Exclusion test (own computation, small, controls green)

Quantity: I(c_i ; R1) + I(p_i ; R2) for disjoint record regions R1, R2 holding full pairs, from
a maximal isotropic start on a ring. For a conjugate pair at capacity q, quantum mechanics
bounds this by log q†. Decision rule fixed before running: additive control must not exceed
log q; a pair-known start must exceed it.

| Case | Result, in units of log q |
|---|---|
| Additive, isotropic start (control), every size run | 1.000000 exactly |
| Additive, pair-known start (counter-control) | 2.000000 |
| Linear non-symplectic map, isotropic start | 2.000000 |
| Rounded neighbour-sum rule, rings of 5 and 6 sites, q = 3, 5, 7, 11, 13 | 0.74 to 0.97, below the bound |
| Rounded neighbour-sum rule, ring of 4 sites, q = 11, 17, 23 | 1.045, 1.030, 1.041, above the bound |

Reading: the bound is not a theorem for a rounded rule, since a counterexample exists on the
4-ring. On the larger rings the rounding degrades records rather than concentrating knowledge,
and I found no violation. The 4-ring is degenerate (opposite sites share both neighbours), so I
do not treat the excess as a robust effect. **Unresolved** for the actual rule (six neighbours,
q = 2^16), which was not tested.

### F6. A shared-variable model of the singlet (construction, not a native mechanism)

*Established as a model; conjecture as physics.*

- Adding a uniformly random unit vector u to a unit vector m and normalising gives a direction
  with density (m·λ)/π on the hemisphere about m. This is exact (the sphere through the origin
  centred at m has area element 4(m·λ)dΩ). With outcome sign(λ·n) it gives probability
  (1 + m·n)/2. This is the Kochen–Specker qubit model†, obtained from an additive kick.
- One such hidden vector read at two wings in sequence, with that kick as back-action, gives
  E = −a·b, CHSH 2√2 and no dependence of one wing's marginal on the other's setting, when the
  hidden law is uniform. With a biased hidden law the second wing's marginal depends on the
  first wing's setting (−0.566 against 0.000 in the run): the model signals out of equilibrium.

What it shows a native mechanism would need: a hidden degree of freedom shared by both wings, a
continuous rotationally symmetric ontic variable, fresh hidden randomness at each read, and
equilibrium. The lattice construction forbids the first. The model does not extend past one
pair of two-level systems†.

***

## 6. Preferred explanation, and the strongest objection to it

**Preferred explanation.** The kinematic core of quantum mechanics (uncertainty,
complementarity, no-cloning, the commuting of independently recorded quantities) is what an
embedded observer sees under Hamiltonian dynamics when every available resource is half-known.
The same dynamics with fully known resources is classical. Whatever lies beyond that core is
not produced by a lattice-local rule and needs hidden links outside the emergent causal
structure, at equilibrium. On this view quantum mechanics would be a proper subdomain: the
equilibrium, half-known, symplectic part of a larger space of behaviours whose other parts are
classical (pair-known) or signalling (out of equilibrium).

**Strongest objection.** The half-knowledge regime is the restricted-knowledge toy theory, and
that theory is classical in the sense that matters: non-contextual and Bell-local. If
contextuality is the essence of quantum mechanics, this explains the inessential part and
leaves the essential part to an unspecified non-local mechanism that selects nothing. Loophole-
free Bell tests are raw observations, so on the evidence available the preferred explanation is
refuted as a complete account and survives only as a partial one.

Three further objections:

- The half-known class is a posit whose only current motivation is its quantum consequences,
  which the brief rules out as a justification.
- In the exact additive setting "half-known" means a conjugate variable unknown over the whole
  alphabet. For q = 2^16 and small-amplitude fields that is not a physical vacuum. A physical
  version needs a small noise scale, and the only corpus result on one (EL-Q4) is negative
  after the first update.
- Indivisible quanta that interfere are not addressed by any hypothesis here.

***

## 7. Proposed decisive investigation

**Establish or refute the trilemma of F1, then run the exclusion ledger on the native rule.**

Part A, formal. State and prove, or find the counterexample to: a nearest-neighbour update on a
fixed triangle-free graph that conserves the exclusion bound for every isotropic start is
affine. The corpus has the smooth version as a preliminary note (W-1), the positive direction
in the kernel (`c1`), and the non-symplectic control. A discrete statement over ℤ/q with a
kernel proof is the natural target. A counterexample would be a nonlinear local rule with exact
complementarity, which would be the most valuable object the programme could find.

Part B, computational. For the additive rule and the rounded rule at matched resolution,
measure the exclusion quantity of F5 across three state classes (blank, full-range isotropic,
low-digit dither) as system size grows. Rule fixed in advance:

- bounded for the rounded rule under some physically specified class and not under blank: a
  native uncertainty regime exists, and its ζ can be measured;
- above the bound for every class as size grows: the rounded rule has no stable quantum-like
  regime.

Either result reorganises the programme. Together with Part A it separates H2, H3 and "no
regime", and tells whether the remaining road is non-local structure (H4). It needs no Bell
scenario, no supplied apparatus and no new premise. Formal execution would need its own
approval; this is a proposal only.

***

## 8. Is the methodology maximising productivity?

**Partly.** The controls discipline, the kernel-first rule and the K-SPEK control are right, and
the last should be applied to every result described as quantum-like. Three things reduce yield.

1. **Output is outrunning classification.** Roughly sixteen investigations were accepted between
   #1956 and #1974 in three days. The planning guide's own summary of nearly every one ends
   with a variant of "the physical origin remains open" or "the common physical preparation is
   open". Each takes a supplied interface or consistency condition and maps its consequences.
   That measures what quantum-like assumptions imply, not where they come from, and it cannot
   reach M4 because nothing in it fixes the state class.
2. **The upstream choice is undecided and unowned.** The state class decides between the
   classical and half-knowledge regimes. The native lanes use different ones. The sharpest
   native statement of when complementarity exists (#1210) does not appear in the bodies of
   #1958, #1973, #1974 or #1602: none mentions isotropy, stabilizer or symplectic structure.
3. **"Incompatibility" has no fixed definition.** Without a stated causal structure and
   capacity, a classical regime or a representation failure can be mistaken for a boundary of
   quantum mechanics.

Suggested changes: fewer units, chosen because their result moves one of the roads in F1; a
stated definition of incompatibility before any M4 claim; and for each proposed unit a line
saying whether the restricted-knowledge toy model would reproduce the expected result, in which
case it is not evidence about quantum mechanics proper.

***

## 9. Limits of this assessment

- Read in full: #1973, #1974, the COPY-1 result and prior-art notes, the current-only
  stabilizer record, the EL-Q4 verdict, the measurement-exchange note. Read in part: #1958,
  #1602, the Bell-calibration and purification records, the #1049 audit. Not read: the
  comments on #1958, the current state of #914 beyond its title line, the Lean sources of
  #1967–#1974.
- Absence claims rest on code search of `main` for the terms listed in my working notes, and on
  the issue bodies. They are search results, not proofs of absence.
- The computations are small sanity checks: exact counts for F5, Monte Carlo (4 million samples)
  for F6. The rule tested in F5 is a one-dimensional analogue of the rounded rule.
- Scripts: `checks.py`, `excl.py`, `excl2.py`, `excl3.py` in the `checks` directory beside this
  file.
