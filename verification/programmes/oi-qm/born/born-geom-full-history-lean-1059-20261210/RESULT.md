# Kernel verification of passive preparation equivalence

The pinned Lean runner accepted the reusable factorization and fixed passive schedule theorems. It also checked both rational matrix identities and rank four for all fourteen BORN-GEOM archive keys. The archived native-carrier transfer uses the explicitly stated period and word-law hypotheses. Physical measurement sourcing remains **NOT PASSED**. [General Lean source](BORNFullHistory.lean) · [Archive Lean source](BORNFullHistoryArchive.lean) · [Kernel and axiom output](LEAN-CHECK.txt)

## Reusable theorem

`factorsThroughRange_iff` proves that a record law factors through the realized signature space exactly when the signature kernel is contained in the record kernel. `ker_eq_of_mutual_factorization` and `apply_eq_iff_of_mutual_factorization` identify both kernels and the induced fibres when reconstruction and marginalization go in both directions.

`fixed_schedule_equivalence` works on a finite carrier with a fixed read and a positive period satisfying \(F^p=\mathrm{id}\). A scheduled record matrix factors through the period word by reading its indices modulo \(p\). The deterministic record matrices compose as finite-law pushforwards. The full-period consecutive schedule occurs in the quantified schedule family. Thus under the mutual factors, equality of signatures for two preparation mixtures is equivalent to equality of their laws for every finite fixed passive schedule from the same start. [Generic factorization and scheduling proofs](BORNFullHistory.lean)

## Fourteen exact archive instances

The data file retains the original word multiplicities, raw rays, scales and singleton effects in the pinned source order. The Lean code constructs \(H\) by exact rational word counts across eight original preparation columns at each key. It constructs \(M\) separately by evaluating the archived effects on the normalized raw rays. A zero row index in \(M\) denotes total mass and the other four rows are singleton marginals in the archived bit convention. Lean checks \(M=LH\) using the explicit marginalization matrix \(L\), then checks \(H=KM\) using the reconstruction matrix \(K\) from the reviewed opposite-pair calculation. Together these certificate proofs cover 560 singleton entries and 1792 full-word entries, including zero-probability words. The compiled rank witness checks a right inverse for the leading four singleton rows and the dependence of the remaining row. Mutual recovery transfers rank four to \(H\). [Raw inputs and rank witnesses](BORNFullHistoryArchiveData.lean) · [Input extractor](extract_archive_inputs.py) · [Exact archive theorem](BORNFullHistoryArchive.lean)

The exact word code cycle has its own proved period four and archived bit order. For a native carrier, `archive_fixed_schedule_equivalence` states both \(F^4=\mathrm{id}\) and identification of the archived complete word law as hypotheses. The #1871 period and pattern evidence and the #1883 and #1884 paper records retain their existing scopes. Read-dependent changes to the dynamics, actual timing and physical access require further sourcing. [Archived sources and landing order](SOURCE-CONTROL.md)

## Evidence boundary

Lean v4.33.0 at `d8b18978322de05a8f3dba51ef03cf5461676c17` checked the exact standalone sources on Mathlib `db584cd6d46c92f209a44c0f1c829460d327499d`. The audited outputs list only `propext`, `Classical.choice` and `Quot.sound`, with a subset for the kernel equality lemma. The finite certificates use kernel reduction of decidable equalities. The extraction script supplies transparent data and candidate rank witnesses whose products are checked in Lean. [Reproduction](BUILD.md) · [Exact compiler output](LEAN-CHECK.txt) · [Runner preflight](RUNNER-PREFLIGHT.md)
