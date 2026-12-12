# Lean formalization plan (#873, ENERGY-INV core): independent plan review

Reviewed: PLAN.md SHA-256 `59ad8082a0ddd73d6f863816e8473542e4dec91da27eef3c38218678b23a0229`, INVENTORY.md SHA-256 `56062a632980fcf3385eea0a78e23a3783b3243d2a8577b158cef7a4f6256c97`, against `main` at `9cf230447e69eb3ff2b2637cb36ca88ea20ddf32`. Independent non-author model review.

**Verdict: ACCEPT WITH NITS.** No blocking findings.

**1. Status is accurate.**
- Statements and hypotheses match. CHECKPOINT-S4-PART1 §§2, 5 and 6 and CHECKPOINT-S2 §3.5 give D2 for prime q, α a unit and d ≥ 2. D4 covers any q with α a unit mod q. Proposition D1 uses L ≥ 2r+6, and VERDICT-S5 §5 S2 is the single-torus strengthening.
- Review standing matches. S6 found the strengthening sound ("The negative result holds", "D2 is sound"). The diff check was "ACCEPT once that one fix is made", and PRESERVATION.md confirms the record is preserved under §A.46 item 8.
- Nothing is already in the kernel. Across all 333 `.lean` files on `main`, `AddMonoidAlgebra`, `MvPolynomial`, `LaurentPolynomial`, `Fhat` and `dualT` do not occur. `AddChar` appears only in GQLCentered, which is measure-theoretic on the infinite lattice.
- The kernel definitions match the plan. `leap` is at SecondOrderCircuit.lean:67 and is `fun i => ((x i).2, F (curOf x) i - (x i).1)`. `waveF` is `α * ∑ p, c (i + dir d L p)`, and `dir` and `dir_flip` exist (SubstratumInterfaceAudit.lean:142–161). Together this is the rule x′ = αΣ_{j∼i} x_j − p_i mod q. The B-2 inverse equals `leapEquiv`'s inverse.

**2. The mathematics is correct as written.** Every step checked by hand:
- Module 1: the A-3 bound induction and coefficient step; the A-4 adjugate argument; the A-5 count of three distinct support points (this needs d ≥ 2 and n ≥ 1); and the A-6 transfer to F_p. That transfer is valid because θ(ā·c) = a·θ(c), since (q/p)·p ≡ 0.
- Module 2: B-1 (needs only `dir_flip`, for any L), B-3, B-5 (the kick argument), B-7 and B-8. B-8 needs only L > 2r+2, which matches optional statement O-4. B-9's pigeonhole step is also sound.
- Controls: C-1 to C-6 recomputed and all correct. C-3 gives F̂²(3,0) = (3,0) mod 6, and C-4 gives totals 8 against 6.
- No unflagged generality: the unit (not merely nonzero) hypothesis is needed for composite q, as C-3 shows, and every statement beyond the paper is flagged (O-1, O-4).

**3. The ranking is defensible.** The candidate is general over d ≥ 2, any q, unit α and any range, for the corpus's exact rule, and it reuses that rule's kernel definition. Theorem R is tied to the rounded rule at d = 3, and A3-T is elementary. Neither G-QL nor any other module is duplicated. Module 2 adds real kernel value: it checks the S2 strengthening, which the record graded ELABORATING by inspection, and it may sharpen the bound on L.

**4. The kernel/premise split is clean (§4).** The rule identification, criteria E-a to E-g and any physical identification all stay as premises.

**5. Proportionality is acceptable.** Module 2 is already staged behind Module 1, and the owner may approve Module 1 alone.

**6. Overlap claims hold.** #1868 and #1770 are gravity paper records with no Lean. #1793 and #1891 have Lean under `oi-qm/reconstruction/` on unrelated content. #1912 is an Issue (OI-CA-1). The census tool reads only `OIBridge/*.lean`, and GQLCentered is not in the registry, so "programme-local, no census change" is consistent with §A.35.

**7. Register is clean.** PLAN.md and INVENTORY.md contain no local paths, e-mails, model or provider names, invisible characters or carriage returns.

**Nits (minimal corrections)**
1. "Every hypothesis is listed", but A-7 elides its hypotheses (`no_finite_orbit_zmod …`). Spell them out: q, `NeZero q`, `hd`, α, `hα`, y and κ.
2. The Module 1 cap of "at most 900 lines" is below the inventory's own upper estimate of 950. Raise the cap to about 1,000 or reconcile the estimate.
3. §5 says "No existing theorem is re-proved", but Module 2 re-proves leap bijectivity (B-2, already `leapEquiv` on `main`) and `dir_flip` locally. Reword to say local copies of `leap`, `waveF`, `dir`, `dir_flip` and bijectivity are restated, and that the bridge identifies them.
4. The SM line references are stale at the declared source 9cf23044. There, SM:292 is a heading, the rule is at SM:332, and the phrase "conserves E below only modulo q" no longer appears. Either qualify these as "at ENERGY-INV's base c862eb5a" or re-pin them, including in §7 and §13.
5. The Goal link says T2 NONE-IN-CLASS would "rest on kernel-checked mathematics". Narrow this to "the translation-invariant part of T2, in its single-torus constant-total form". D1′ and Lemma C (the coboundary form of "nontrivial") stay on paper, as §4 already says.
6. Under §A.47 item 5 (strongest theorem, weakest hypotheses), state O-1 (any domain K, α ≠ 0) as the primary A-5 theorem, with the `ZMod p` form as a corollary.
7. Factor B-9 through an abstract no-eigenpattern hypothesis and plug in A-6 as the instance. That makes the reduction reusable, and C-4 then shows exactly that hypothesis failing.
8. Add a composite-q control with a nonzero non-unit α at the level of B-9: q = 4, α = 2, density (−1)^{u₀} + (−1)^{v₀}, which comes from κ = (2,0) and has a conserved, nonconstant total. C-5 uses α = 0 only.
9. Define δ₀ in C-4.
10. B-8's proof picks a support point of κ′, so handle the κ′ = 0 case.
11. The owner asked to reuse G-QL modules, so state why GQLCentered is not reused (it is a measure-theoretic module, and Module 2 is finite-torus). Consider Mathlib's finite Fourier results (`AddChar` orthogonality and `complexBasis`) for B-6.
12. The separate pre-proof statement review largely repeats this review of the signatures (§A.41). Require it only if the committed definitions header departs from these signatures.
13. Add two owner questions to §12: (a) Module 1's value cites A3-Q, which is an input to G-QL, while the owner wrote "Defer additional formalization" (#873 comment 7645498938); the stop condition asks this only for Module 2. (b) A-3 and A-5 contain the "unit/monomial-count step" that C-ENV's PRESERVATION.md lists as optional Lean remediation under #1169 and #914; no file conflicts, but the overlap should be confirmed.

**Checked:** both files' hashes; the ENERGY-INV records named above, plus CHECKPOINT-S3 §1 (Lemma P) and REVIEWS.md; the A3-Q text; the G-QL records and the owner's acceptance comment; the C-ENV REPORT and PRESERVATION; the kernel definitions; a search of all Lean files; the census tool; the five open PRs; Main's posit ledger; the SM lines.

**Not checked:** no Lean was run, so the Mathlib names, the `UniqueSums` instance for `Fin d → ℤ` and build costs are unverified. Theorem R's proof and review were not read in depth; the record's scripts were not run; the files of the other 89 open PRs were not inspected.
