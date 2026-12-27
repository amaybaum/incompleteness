# BORN-GEOM preparation equivalence over a full passive period

**Every archived single-read preparation equivalence survives the complete four-bit word comparison at all 14 keys.** Both source contrasts vanish at every key. The full word laws factor exactly through the unit and four singleton marginals, and the signature rank remains four. The period identity extends the equivalence to every finite fixed passive site-0 schedule at the common start phase on the archived carrier. Physical measurement sourcing remains **NOT PASSED**.

## Scope and inputs

The owner authorized the plan at SHA-256 `49b1d35c8626ffbc59d17be78010b04127615b8a138252abebd4fb4d22777094`. Preregistration `e67e6fdd517d1b3d01c25eeeed8b197176bd5220` records the accepted plan, independent plan review and exact material sources. The comparison uses BORN-RESTRICT's period identity and full pattern multisets and the accepted adjacent `00` factorization. It retains all 14 keys separately. [Owner decision](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7587242440) · [Writer activation](https://github.com/amaybaum/incompleteness/issues/1059#issuecomment-7587247667) · [Preregistration](https://github.com/amaybaum/incompleteness/commit/e67e6fdd517d1b3d01c25eeeed8b197176bd5220) · [Source control](SOURCE-CONTROL.md)

For each key, the eight columns are the two counting-law sources \(c=0,1\), each at the ordered delays \(t=0,1,2,3\). Every occurrence in a source multiset has the same weight, and changing delay rotates the four bits without changing that denominator. A bit of one denotes physical outcome zero. Write \(M\) for the archived signature with rows \(u,p_0,p_1,p_2,p_3\), where \(u\) is the unit and \(p_i\) is the mass with bit one at position \(i\). Write \(H\) for the full law with a row for every word from `0000` through `1111`, including unattained words of mass zero. [Archived certificate and ordering](https://github.com/amaybaum/incompleteness/blob/675c55960a62faae5a77c9ee93c9d7aefb35dc0b/verification/programmes/oi-qm/born/born-geom-1059-20261208/comp/certificates.json#L1) · [Setting and encoding](https://github.com/amaybaum/incompleteness/blob/66c9feb46493aabea27e6ee4cd30a9384965cee7/verification/programmes/oi-qm/born/born-restrict-1059-20261210/RESULT.md#L12-L25) · [Full pattern table](https://github.com/amaybaum/incompleteness/blob/66c9feb46493aabea27e6ee4cd30a9384965cee7/verification/programmes/oi-qm/born/born-restrict-1059-20261210/RESULT.md#L122-L143)

## Complete-word factorization

All supported words are the all-one word, the four single-zero words, the two alternating words and the all-zero word. On that support, the adjacent event `00` at delay zero occurs only on `0000`. Its accepted factor row supplies \(T=H_{0000}\). Explicitly, with \(\bar p=(p_0+p_1+p_2+p_3)/4\), the first ten keys in the table below have \(T=0\). The remaining four have \(T=(3u-4\bar p)/2\). This uses #1883's existing factor row. [Adjacent `00` factorization](https://github.com/amaybaum/incompleteness/blob/1bdc928ada09a43071627a9f7b07abb33edd5a31/verification/programmes/oi-qm/born/born-geom-adjacent-reads-1059-20261210/RESULT.md#L11-L44)

Let \(O_s\) be the mass with zeros at positions \(s,s+2\), for \(s=0,1\). Such an event contains the corresponding alternating word and `0000`. With \(S=O_0+O_1\) and \(D=O_0-O_1\), the reconstruction is

\[
H_{0000}=T,\qquad H_{0101}=O_0-T,\qquad H_{1010}=O_1-T,
\]
\[
H_{z^{(i)}}=u-p_i-O_{i\bmod 2},\qquad H_{1111}=4\bar p-3u+S+T,
\]

where \(z^{(i)}\) is the word whose only zero is at position \(i\). The eight other rows are zero. This follows by partitioning each zero marginal into its single-zero word, its alternating word and `0000`, then using normalization for `1111`.

The mean \(\bar p\) and the sum \(S\) are invariant under cyclic delay. On each source orbit their values are \(m_c\) and \(S_c\), respectively. A mixture with total weights \(a_0,a_1\) on the two sources satisfies \(u=a_0+a_1\) and \(\bar p=m_0a_0+m_1a_1\). As \(m_0\ne m_1\), these identities give the row

\[
S=\alpha u+\beta\bar p,\qquad
\beta=\frac{S_0-S_1}{m_0-m_1},\qquad \alpha=S_1-\beta m_1.
\]

The only remaining quantity in the reconstruction is \(D\). It changes sign on each cyclic delay, so the two seed contrasts determine it on all eight columns at a given key. The checked seed values and factor rows are as follows. All entries use the original source multiplicities. [Orbit identities](https://github.com/amaybaum/incompleteness/blob/66c9feb46493aabea27e6ee4cd30a9384965cee7/verification/programmes/oi-qm/born/born-restrict-1059-20261210/RESULT.md#L62-L74) · [Exact check output](checks/full-history-check.txt)

| Key `(rule, prep)` | Counts \((N_0,N_1)\) | Means \((m_0,m_1)\) | Sums \((S_0,S_1)\) | Seed contrasts \((D_0,D_1)\) | \((\alpha,\beta)\) for \(S\) |
| --- | --- | --- | --- | --- | --- |
| `(2,3)` | `3,2` | `5/6,3/4` | `0,0` | `0,0` | `0,0` |
| `(24,5)` | `3,2` | `5/6,3/4` | `0,0` | `0,0` | `0,0` |
| `(74,3)` | `3,2` | `5/6,3/4` | `0,0` | `0,0` | `0,0` |
| `(2,5)` | `3,2` | `5/6,3/4` | `0,0` | `0,0` | `0,0` |
| `(24,3)` | `3,2` | `5/6,3/4` | `0,0` | `0,0` | `0,0` |
| `(74,5)` | `3,2` | `5/6,3/4` | `0,0` | `0,0` | `0,0` |
| `(34,3)` | `3,4` | `5/6,5/8` | `0,1/2` | `0,0` | `2,−12/5` |
| `(56,5)` | `3,4` | `5/6,5/8` | `0,1/2` | `0,0` | `2,−12/5` |
| `(34,5)` | `3,4` | `5/6,5/8` | `0,1/2` | `0,0` | `2,−12/5` |
| `(56,3)` | `3,4` | `5/6,5/8` | `0,1/2` | `0,0` | `2,−12/5` |
| `(130,3)` | `4,2` | `5/8,3/4` | `1/2,0` | `0,0` | `3,−4` |
| `(152,5)` | `4,2` | `5/8,3/4` | `1/2,0` | `0,0` | `3,−4` |
| `(130,5)` | `4,2` | `5/8,3/4` | `1/2,0` | `0,0` | `3,−4` |
| `(152,3)` | `4,2` | `5/8,3/4` | `1/2,0` | `0,0` | `3,−4` |

At the first six keys in the table, neither alternating word contributes to either seed. At the next four keys, the alternating words occur with equal mass \(1/4\) in source 1 and zero mass in source 0. At the remaining four keys \(S/2=T\), so each alternating word again has zero mass. Thus \(O_0=O_1=S/2\) across all delays at every key. Inserting \(S/2\) and the factored \(T\) into the reconstruction gives all 16 rows of an exact rational factorization \(H=KM\) at each key. Conversely, normalization and marginalization recover \(M\) from \(H\). The kernels coincide on the space of the eight preparation weights, so equivalent normalized mixtures remain equivalent. Since the old rank is four, the full-word rank is four at all 14 keys. [Old rank evidence](https://github.com/amaybaum/incompleteness/blob/1bdc928ada09a43071627a9f7b07abb33edd5a31/verification/programmes/oi-qm/born/born-geom-adjacent-reads-1059-20261210/RESULT.md#L26-L44) · [Exact check output](checks/full-history-check.txt)

## Controls and record scope

The positive control reconstructs the law supported on all ones and the single-zero words from their zero marginals alone. For the negative control, the equal mixtures of `0111,1101` and `1111,0101` have the same full singleton and cyclic adjacent-pair signatures. Their opposite-zero event at positions \(0,2\) has respective probabilities \(0\) and \(1/2\). This exercises the finer record comparison independently of the archived verdict. The archive check confirmed the exact input identities, supported words, normalizations, singleton alignment, delay action, reused factor row and both opposite rows. It compared the reconstructed probabilities with all 16 complete-word rows on all eight columns of each key. The single exact replay used **0.013635 process CPU seconds**. Run `python3 checks/check_full_history.py certificates.json BORN-RESTRICT-RESULT.md` with the two pinned inputs. Use `-` as the second argument to read the pinned pattern report from standard input. [Checker](checks/check_full_history.py) · [Original check output](checks/full-history-check.txt)

Since \(F^4=I\) on the eventual-image carrier, a finite fixed passive sequence of site-0 times at a common start phase is a pushforward of the complete four-bit law by indexing each time modulo four. The equivalence therefore holds for all such schedules, including repeated reads. Classical processing of the ideal passive record inherits this equality. An executing adaptive policy or a read or intervention that modifies dynamics requires its own physical acquisition, timing and transition laws, including failures and retained access. The result concerns the fixed archived counting priors and carrier. The exact BORN-RESTRICT and adjacent-pair proofs and reviews remain material dependencies for integration. [Period identity](https://github.com/amaybaum/incompleteness/blob/66c9feb46493aabea27e6ee4cd30a9384965cee7/verification/programmes/oi-qm/born/born-restrict-1059-20261210/RESULT.md#L12-L25) · [Source control](SOURCE-CONTROL.md)
