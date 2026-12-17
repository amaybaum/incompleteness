# H5, revision 4: proposed next investigation

2026-12-17. A proposal only. Nothing here has been run and nothing is authorized by it. It
accompanies `ASSESSMENT-r4.md` and replaces §6 of `ASSESSMENT-r3.md`. The 19,683-rule
enumeration and the geometry survey stay suspended.

Two questions, as the owner's recommendation frames them. They can proceed independently.

***

## M. Mathematical: does the bound for all preparations force an affine rule?

**Scope.** Modular-sum family, prime alphabet, cycles of at least five sites, full-site
regional criterion.

**State.** True at 3 and 5 symbols (on paper). At primes ≥ 7 the two-tick test passes iff
H(Θ_{d,P}) is the same for all (d, P). Inversion maps fail at every prime.

### M1. Fresh non-author check (first)

Give a reviewer who wrote none of it: the five-symbol classification (both proofs), the
averaging identity, the nonempty-region form of N2, and §3.2–3.4 and §5.4 of
`ASSESSMENT-r4.md`. Paper only.

### M2. The rigidity conjecture (analytic)

> For a prime p ≥ 5, no non-affine permutation of ℤ/p has H(Θ_{d,P}) constant.

Two lemmas would prove it; either alone is useful.

- **M2a.** Every non-affine permutation has some Θ that is not a bijection. Equivalent form:
  for some e ≠ 0 there are two g-differences at step e whose sum is a g⁻¹-difference at
  step e.
- **M2b.** Every non-affine permutation has some Θ that is a bijection. This may be false. If
  it is, the common fibre type must be compared directly.

Tools: the array M and its row, column and diagonal sums; the integer form of entropy
equality; the symmetry g ↦ λ⁻¹g(λv + h) + C; sumset bounds on difference sets.

### M3. Seven symbols, if M2 stalls (needs separate approval; a computation)

The 4,998 non-affine permutations of ℤ/7 fall into 17 classes under c·f(v + h) + C†
(17 × 294 = 4,998), a few dozen under the symmetry that preserves the test. One class
(inversion) is done. For each remaining class: find two pairs (d, P) with different fibre
types among the 28 available, and stop.

- Size: at most 4,704 permutations × 28 maps on 7 points. Seconds on one core.
- Decision rule, fixed now: a class **fails** when two Θ of different fibre type are
  exhibited; **passes** when all 28 have one type. Output is the list of passing classes,
  with their tables.
- Controls: every affine permutation must pass; the inversion class must fail with the two
  maps of `ASSESSMENT-r4.md` §3.4; the cube at five symbols must reproduce the N2 table.
- A passing class is not a counterexample to anything. It is a candidate that must then
  face other preparations and later ticks.

By hand this is feasible for one class at a time, as the inversion case shows.

### M4. If a non-affine permutation passes the two-tick test

Then the test is too weak, and the next preparation to try is the three-tick analogue with
the outer sites' roles extended one step. Not designed here.

***

## P. Physical: can an embedded observer see exact complementarity under a nonlinear rule?

**State.** With fixed reciprocal coupling, what an observer acquires is regional information
in apparatus sites of an enlarged graph. The one enlargement checked removes the N1 excess.
The symmetric preparation on the four-site ring gives exact equality for every g.

### P1. Is the complementary regime closed? (analytic)

Take the four-site ring and the set 𝒮 of half-known preparations for which the bound holds
with equality at all ticks for a given nonlinear g. It contains the symmetric preparation
and excludes c = (1, 0, 0, 0).

1. Characterize 𝒮 for the modular-sum family. Conjecture: equal seeds, c₀ + c₂ = c₁ + c₃,
   together with the preparations obtained by exchanging the roles of current and previous
   values.
2. Is 𝒮 preserved by what the system does to itself: evolution, a native read by an attached
   reader, conditioning on a reader's record?

If 𝒮 is closed, an observer confined to it never sees a violation, and the regime is a
candidate for a quantum-like subdomain of a nonlinear rule. If not, the regime is an accident
of preparation. Either answer is a result.

### P2. Enlarged graphs (analytic, small cases)

For the two readers of `ASSESSMENT-r4.md` §5.4, on the graphs K_{2,3} and the ring with one
pendant site: does any half-known preparation and tick give an excess held in the reader
sites alone? One preparation and one tick are done. The sum-and-difference splitting still
applies to K_{2,3}, so this is a chain calculation of the same kind as argument 1.

### P3. The switched-coupling protocol (design only)

Write the four-reader protocol of `ASSESSMENT-r4.md` §5.5 as a precise sequence: sites,
ticks, which coupling is switched when, and the predicted frequencies (1 and 3/5). State
separately what supplies the switch. No run.

### P4. What would count as a departure from quantum mechanics

Before any claim: a task whose quantum bound holds for every assignment of observables at the
given alphabet and number of parties, with independently chosen settings, no supplied
correlations, and matched resolution. N1 does not meet this, since a quantum model with
commuting observables reproduces it. This item is a definition to be agreed, not a
computation.

***

## Order and ceilings

| Step | Kind | Ceiling |
|---|---|---|
| M1 | Paper review | One reviewer, one pass |
| M2, P1, P2 | Paper derivation | None beyond the session |
| P3, P4 | Paper design | None beyond the session |
| M3 | Computation, only if approved | 60 CPU-seconds, one core, no new dependencies |

Not proposed: any enumeration of the wider rule family, any geometry survey, any change to
the conjectures, any premise.
