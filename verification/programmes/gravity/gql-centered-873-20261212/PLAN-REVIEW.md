# Independent plan review | #873 centered one-site cancellation

**ACCEPT as written** for a separate owner freeze and execution decision. Reviewed draft `d19c4551fd657425ff4924c0dea2c6cdc8ee5d2a75441b569ce9d493766712b1` against the [accepted G-QL paper](https://github.com/amaybaum/incompleteness/blob/da237a3f1b551343fa639ca46ef9b73c3137f8b9/verification/programmes/gravity/gql-873-20261212/RESULT.md#L1) at #1903.

The sign is correct. With $u=T_{-w}x$, the test becomes $\overline{\chi(T_wu)}$. The hypothesis concerns uncentered coefficients. The kernel must still prove the projection identities for both character cases, including the constant, pass each test through the norm-convergent sum and obtain pointwise equality. The finite character basis works at composite moduli. Testing against the finite cylinder blocks themselves then gives $\int G^2=0$, and continuity with full support excludes exceptional exteriors. No global absolute Fourier sum is needed.

The finite-window, continuous-map and integration APIs make this a credible bounded attempt. The main implementation risk is passing between real continuous maps and complex test integrals. The stated partial-result stop covers that risk. Keep the uniform-product instantiation, weight comparison, marked-class reindexing and A3-Q implication visible as paper inputs. The patch estimates and wrapped-period limit form a separate development. Deferring them is proportionate. The complete periodic theorem retains its independently reviewed paper status.

No revisions or follow-up plan review required. This was a documentary and mathematical scope review only. No build, formalization or physical assumption was introduced.

Signed by Codex agent `gql_center_plan_review`, independent non-author reviewer, 12 December 2026.
