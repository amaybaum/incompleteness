# Verification and scientific coverage

**Goal link (§A.47).** For #914, #1958 and #1973, verify the reduction from retained records to a sharp range of physically predicted port responses. Read [LAW](LAW.md), [RESULT](RESULT.md) and [PortLaw](PortLaw.lean) together. The physical model, role of each assumption and reachable controls matter independently of proof checking.

## Reproduction

Use the repository-pinned Lean 4.33.0 Linux distribution (archive SHA-256 `4b3fb03c29a1e0a253fb1d11f9bae3725f19a0dc6fc09b3ea16d2c9df3349e2c`, binary `e8baaa71855a616dc351028f3ad2200051b0671f423a1696a100e809302d5550`). Copy only these three sources at the scientific head into a clean directory with no prior objects. The first two were preserved with #1987 and use the same bytes on base 366041a4f02ecf0c8edeca14632aeb333fceb12b. The new module imports Support, which imports Response, which imports Std.

| Source | SHA-256 |
|---|---|
| [Response](../sequential-measurement-914/Response.lean#L1) | `0e872cabe69f71809ea5947ba32e106ea8763b8b7109f2ae304891c484aae8ab` |
| [Support](../sequential-measurement-914/Support.lean#L1) | `3a91d58e6875d38d94de72d8e8da5d82cfda52df63115159a1456d264eb8ae2f` |
| [PortLaw](PortLaw.lean) | `a9ed65cd4b9ddd4b35a38eeed39088006c7041210a4015ba37dad094e5df7211` |

```sh
LEAN_PATH=. lean -DwarningAsError=true -j1 -M3000 -o Response.olean Response.lean
LEAN_PATH=. lean -DwarningAsError=true -j1 -M3000 -o Support.olean Support.lean
LEAN_PATH=. lean -DwarningAsError=true -j1 -M3000 -o PortLaw.olean PortLaw.lean
```

Author execution succeeded for all three final inputs. The combined standard output and error SHA-256 values in order are `886c597c876a5f4ceca87b9e38a136c520d4b3cd81887cc774ae1f4c1115813f`, `3fd8989159970cc63f9fced69e18f90770919f1ef963d724559dcf66374ce45d` and `8fe3a7371ea62446839d016844657339def4eb6fea102838ff4b231559b8cdd9`. Seven author invocations used 13.074 seconds in aggregate to the nearest millisecond, including development failures and the intermediate successful version. Require independent replay of final inputs and examination of the physical interpretation. Ordinary CI alone is insufficient evidence of this replay.

## Certification ledger

The new statements use commutative rings with linear ordered ring structure where needed. The real specialization supplies real trigonometric constants and denominators. All sixteen declarations have explicit axiom reports. PortLaw.predict and PortLaw.predictScan use no axioms. The other fourteen and all printed dependencies in the two earlier files report exactly `propext`, `Classical.choice` and `Quot.sound`. No external computation or numerical verdict enters the proof.

* **coordinates, build.** The four biases are bounded by one in magnitude with zero sum. Taking half sums and differences gives the two pairs of side conditions. They construct a stock including boundary cells. Multiplying each row weight by eight gives one plus or minus the corresponding bias. Nonnegativity, the fair row sums and the four quarter columns then follow directly.
* **columns.** For each of the four offsets, the positive and negative momentum terms use the actual addition signs for cosine. Interchanging the offset coordinates and negating the kick sine gives the sine response. The four identities sum eight times the real, imaginary, momentum-signed real and momentum-signed imaginary terms. The factors of four on the right yield the factors of two in RESULT.
* **necessary, reflectLE, attainable.** Nonnegative sine weights P,Q applied to the two side conditions give four edges. At P+Q positive the real choice z=d/(P+Q) supplies the hypothesis for constructing a stock with both antisymmetric coordinates z. These give both directions for the linear region. **endFace** resolves either extreme. **separate** certifies that a feasible positive m leaves zero feasible at fixed d with a strictly different squared length. **permutation** supplies two stocks, the permutation and the strict gap under the displayed bounds and linear relation on v. In the real application k is the positive coefficient H. The choice of v and its interval are justified in RESULT.
* **cancelPos, recover, predict.** Use the two possible C signs at fixed B sign and positive input coefficient on the cross. Four times each event mass has exactly the stated cell form. The sign of the coefficient can be reversed by changing the output. Their equality across supplies recovers both the group mass and projected response. Those data also imply equality of every such cell. For the extra analyser choose the positive orientation including the known handedness. The repeat needs only mass. **recoverScan, predictScan** cover both directions for the scan coefficients with the same phase convention. **momentum** recovers the missing coordinate from the momentum-signed cosine under a strict rank condition.
* **diagonal** reuses TwoReads.repeatEvent twice. With normalized tables, even product mean one half and odd mean zero it proves four times the difference in retained agreement probabilities is one. The old TwoReads.parityBound is a different statement with a score and a projection-comparison condition. It is not used to assign the new menu a numerical uncertainty bound. The rational cell objective of #1974 does not establish a continuous response range here.

## Analytical bridge

The kernel does not certify Hamiltonian generation, apparatus fabrication, scale and angle choice, probability supplies, independence, access and timing, work or reset costs, real trigonometric evaluation, the continuous extrema and equal-visibility root, conjugate analysis reach, the general support test, interpretation as a fringe or marker, or the external quantum proof. These are explicit arguments or premises in LAW and RESULT. The kernel certificate concerns the indicated scalar reductions with both their inputs and outputs visible. No conclusion about a universal law or quantum-specific restriction is formalized.
