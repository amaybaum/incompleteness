# Native readiness by exact self-imaging in the linear update: result

**Standing.** Execution of [PLAN.md](PLAN.md), accepted at `7110fc8d3ebd6bd66d5c7c7db59b82ccdf27af8f` (SHA-256 `b1623a65b50562e8c98bd80bbd859a092df52c7206468b75b78e92d3ba1491c6`, equal to the file at this round's head; acceptance in [PLAN-REVIEWS.md](PLAN-REVIEWS.md)). Execution authorization: owner `amaybaum`, 2026-12-03 (received before 03:33 UTC), #914 comment 7366688339: "Execute #1735, stopping at q = 2." and "Retain independent result reviews while minimizing verification and procedural complexity. No new premises, manuscript changes, scope expansions or merges are authorized." The result is paper-only: it adopts no premise and changes no manuscript, Lean module or registry. Physical measurement sourcing is **NOT PASSED** and is not tested here.

**Goal link (§A.47).** As in the plan: OI–QM reconstruction (#914); native ready-state preparation (#1147, O-RDY); native preparation source (#866). The round decides whether one prepared structure under an existing update form generates, synchronizes and replenishes matched ready inputs without a per-attempt supply, or whether that route is closed for the stated class.

**Outcome: POSITIVE, scoped.** Classed *relocation* under #1147 Q8. First unsupported link: **L6**, the physical source of the seed and the quiet region (UNSOURCED).

***

## 1. Literature comparison (procedure step 1)

Replication of every finite pattern under the first-order mod-2 neighbour-sum rule after \(2^k\) ticks, at displacement \(2^k\), is documented for first-order linear automata (Fredkin's construction; Amoroso and Cooper, 1971; Winograd's generalization to other neighbourhoods and dimensions; Martin, Odlyzko and Wolfram, 1984). Second-order (Fredkin) automata are reversible and two-state second-order rules are time-reversal symmetric (attributed in secondary summaries to Toffoli and Margolus, *Physica D* 45 (1990)). A limited search (two web queries; secondary summaries; primary sources not read) found no statement of replication for the second-order mod-2 rule. Whether it is already known is unresolved. The second-order statement used here is derived through (D1), not imported.

## 2. Paper derivations

Notation of the plan: \(S=\sum_jT_j\), \(M=\begin{pmatrix}S&1\\1&0\end{pmatrix}\), \(n=2^k\), \(P\) the slice exchange.

**(D1)** \(M^{n}z=\sum_jT_j^{n}z+M^{-n}z\) and \(M^{-1}=PMP\), as written in plan §3.2 (Cayley–Hamilton with \(\det M=1\); \(\operatorname{tr}(A^2)=\operatorname{tr}(A)^2\) in characteristic 2; Frobenius). Checked by C1.

**Entries of \(M^m\).** \(M^m=\begin{pmatrix}a_m&a_{m-1}\\a_{m-1}&a_{m-2}\end{pmatrix}\) with \(a_{-1}=0\), \(a_0=1\), \(a_m=Sa_{m-1}+a_{m-2}\). Each \(a_m\) has leading term \(S^m\) and only terms of degree \(\equiv m \pmod 2\). Squaring the symmetric matrix \(M^{m+1}\) gives \(a_{2m+1}=a_m\operatorname{tr}(M^{m+1})\); with \(\operatorname{tr}(M^{2^{k-1}})=S^{2^{k-1}}\) and induction, \(a_{n-1}=S^{n-1}\), and \(a_n=S^n+a_{n-2}=\sum_jT_j^n+a_{n-2}\). \(M^{-m}z\) has \(u\)-part \(a_{m-2}u_0+a_{m-1}v_0\) and \(v\)-part \(a_{m-1}u_0+a_mv_0\).

**Proposition (all \(k\ge1\)), shown for copy \(+x\); the other five follow by the lattice symmetries.** Write \(u_0(x,\cdot)\) for the face \(\{x\}\times\{0,1\}^2\) of \(B\).

1. \(K_{\rm site}(+x)=\{v_0(1,\cdot)=0,\ v_0(0,y,z)=u_0(1,y,z)\}\), dimension 8.
2. \(K_{\rm cone}(+x,t)=K_{\rm site}(+x)\) for \(0\le t\le n-2\). Hence every seed in \(K_{\rm site}(+x)\) meets P.
3. \(K_{\rm full}(+x)=K_{\rm site}(+x)\cap\{u_0(0,y,z)=\sum u_0(1,y',z')\}\), the sum over the two in-face neighbours \((y',z')\) of \((y,z)\) in \(\{0,1\}^2\); dimension 4.

*Proof.* At tick \(n+t\) the state is \(\sum_iT_i^nM^tz+M^{-(n-t)}z\). The term \(T_{+x}^nM^tz\) equals on \(C_{+x}^{(t)}\) the translate of the isolated seed on \(B^{(t)}\) at tick \(t\). For \(i\ne +x\), \(T_i^nM^tz\) lies within distance \(t\) of \(C_i\), and \(\operatorname{dist}(C_i,C_{+x})\ge 2n-2\), so it misses \(C_{+x}^{(t)}\) for \(t\le n-2\). The remaining deviation is \(M^{-m}z\) with \(m=n-t\ge2\). Its \(u\)-part reaches distance \(m-1\) of \(B\) and its \(v\)-part distance \(m\); since \(\operatorname{dist}(B,C_{+x}^{(t)})=m-1\) and the distance sum \(\operatorname{dist}(p,B)+\operatorname{dist}(p,C_{+x})\) equals \(n-1\) plus twice the transverse excess, and a point beyond \(C_{+x}\) along the copy axis has \(\operatorname{dist}(p,B)>m\), the only points of \(C_{+x}^{(t)}\) reached are the faces \(x=m\) and \(x=m+1\) with \((y,z)\in\{0,1\}^2\). Only top-degree monomials reach them: \(u(m,y,z)=v_0(1,y,z)\); \(v(m+1,y,z)=v_0(1,y,z)\); \(v(m,y,z)=u_0(1,y,z)+v_0(0,y,z)+m\sum_{\perp}v_0(1,y',z')\) (coefficient of \(T_x^{m-1}T_\perp\) in \(S^m\) is \(m\)). Setting these to zero gives the same conditions for every \(m\ge2\), which proves 1 (\(t=0\)) and 2. For 3, at tick \(n\) the deviation on \(C_{+x}^{(1)}\) is \(M^{-n}z\). Using \(a_{n-1}=S^{n-1}\) and \(a_n=\sum_jT_j^n+a_{n-2}\), the lateral collar and the face \(x=n+2\) are not reached. The face \(x=n-1\) gives \(u=u_0(1)+v_0(0)+\sum_\perp v_0(1)\), which is zero on \(K_{\rm site}\), and \(v=u_0(0,y,z)+\sum_\perp u_0(1,y',z')+v_0(1,y,z)\). \(\square\)

This is a paper derivation [W]. It was accepted by an independent non-author review (PLAN-REVIEWS.md). The computational layer is the exact check for \(k\le6\) below, which agrees with every statement of the proposition (constraint rows identical for \(k=1,\dots,6\)).

## 3. Controls

All arithmetic is GF(2) on bit-packed `uint16` words (bit \(i\) of a site word is the response to basis seed \(i\)), or integers modulo \(2^{16}\) for C3; the script asserts the integer dtypes. The 16 basis seeds form a \(P\)-closed set, so the responses to \(Pz\) are bit permutations of the same run.

| Id | Check performed | Status |
| --- | --- | --- |
| C1 | (D1) by direct iteration vs copies plus \(PM^{n}Pz\), 16 basis seeds, \(k=1,2,3\), every site | green |
| C2 | \(M^nz=M^{-n}z\) elementwise on \((\mathbb Z/2^{k+1})^3\), \(k=1,2\), every basis seed | green |
| C3 | Q at \(c=2^{15}\), single site amplitude 1: amplitude \(0,-1,0,1\) at ticks 1–4, no deviation off the site in either slice through tick 128, no copy at any \(k\le6\) | green |
| C4 | zero seed: no criterion passes | green |
| C5 | backward iteration from tick \(2^{k+1}\) recovers the seed on the whole box, \(k=1,\dots,6\) | green |
| C6 | first-order parity rule through the same scorer: dim 8 at G-site and G-full for every copy; all-seed G-cone window exactly \(2^k-2\), \(k=1,\dots,6\) | green |
| C7 | outer two layers zero at every tick (both rules, every \(k\)); boxes of side \(L\) and \(L+2\) give identical canonical subspaces, \(k=1,2\) | green |

A two-sided cross-check, outside the plan's control set, recomputes membership for seeds `0x116` (a member) and `0x1` (a non-member) by unpacked single-seed simulation for \(k=1,\dots,4\). It agrees with the bit-packed scorer.

C4 holds by construction: the criteria are scored on nonzero seeds only, so the zero seed cannot pass. C3 uses its own copy detector, not the scorer. The scorer's negative side rests on the cross-check above (the non-member `0x1` is rejected by both the scorer and the unpacked simulation), on the rejection of half the seed space at G-site (dimension 8 of 16), and on \(K=\{0\}\) at \(t=2^k\).

## 4. Subspaces (linear second-order update; seed space of dimension 16)

Identical for \(k=1,\dots,6\) and for each of the six copies:

| Quantity | Value |
| --- | --- |
| \(\dim K_{\rm site}(j)\) | 8 |
| \(\dim K_{\rm full}(j)\) | 4 |
| \(\dim K_{\rm cone}(j,t)\) | 8 for \(t\le 2^k-2\); 4 at \(t=2^k-1\); 0 at \(t=2^k=\tau_{\max}\), where the evaluation stops |
| pair intersections, perpendicular copies | 4 (G-site, G-cone(\(\tau_P\))), 2 (G-full) |
| pair intersections, opposite copies | 0 at every level |
| most copies meeting a level for one seed | 3, one per axis |

Every seed in \(K_{\rm site}(j)\) has G-cone window at least \(\tau_P=2^k-2\). For \(k\le6\), no nonzero seed reaches \(t=2^k\); the dimensions beyond \(\tau_P\) (4 at \(t=2^k-1\), 0 at \(t=2^k\)) were computed in an all-zero box larger than the ledger's \(Z_k\). Bit convention: bit \(i<8\) is \(u_0\) at site \(i\), bit \(8+i\) is \(v_0\) at site \(i\), site \(i=x+2y+4z\) in \(B\).

## 5. Criteria

| Criterion | G-site | G-cone(\(\tau_P\)) | G-full |
| --- | --- | --- | --- |
| G, every \(k\le6\) | pass | pass | pass |
| S, every \(k\le6\) | pass | pass | pass |
| R (same seed at two or more \(k\)) | pass | pass | pass |
| P (\(\tau_P=2^k-2\)), every \(2\le k\le6\) | pass | pass | pass |
| nonzero seeds meeting G, S, R, P on the same copies at every \(k\le6\) | 132 | 132 | 20 |
| Rd (i) | — | pass | pass |
| Rd (ii): inputs are the seed, \(Z_k\) and the update only | — | pass (ledger §6) | pass (ledger §6) |

The 20 G-full seeds are `0x116`, `0x229`, `0x33f`, `0x449`, `0x55f`, `0x886`, `0xaaf`, `0xccf`, `0x1061`, `0x1177`, `0x2092`, `0x22bb`, `0x30f3`, `0x4094`, `0x44dd`, `0x50f5`, `0x8068`, `0x88ee`, `0xa0fa`, `0xc0fc`. For example, seed `0x116` (\(u_0=1\) at \((1,0,0),(0,1,0),(0,0,1)\), \(v_0=1\) at the origin) yields G-full copies at \(+x,+y,+z\) at every tick \(2^k\), \(k=1,\dots,6\), each persisting in its forward cone through \(t=2^k-2\). R is met by the first alternative; the second was not evaluated. By §2 the same subspaces hold for every \(k\ge1\) [W], on \(\mathbb Z^3\) or on a torus larger than the causal reach.

## 6. Resource ledger

| Input | Status |
| --- | --- |
| Update: Main §3.2 displayed instance, ledger item (xiii), \(q=2\) | existing update form; linearity is an explicit local hypothesis |
| Seed \(z\) on \(B=\{0,1\}^3\) at tick 0 | supplied, UNSOURCED |
| Quiet region \(Z_k\) (zero complete state outside \(B\)) | supplied, UNSOURCED; atypical under the Lemma 3 counting measure |
| Backward-orbit term \(M^{-2^k}z\) | carries the seed's distinctions; no erasure (C5) |

\(Z_k\) is the union over the scored copies of \(C_j^{(2^k+2\tau_P)}\) and \(C_j^{(2^k+1)}\), less \(B\); its maximum distance from \(B\) is within the plan's bound \(2^{k+1}+2\tau_{\max}+2\) for each \(k\).

| \(k\) | radii | \(\lvert Z_k\rvert\), six copies | per copy | \(\lvert Z_k\rvert\), copies \(+x,+y,+z\) of `0x116` | per copy produced |
| --- | --- | --- | --- | --- | --- |
| 1 | 2, 3 | 440 | 220/3 | 310 | 310/3 |
| 2 | 8, 5 | 3 632 | 1 816/3 | 2 600 | 2 600/3 |
| 3 | 20, 9 | 35 952 | 5 992 | 26 656 | 26 656/3 |
| 4 | 44, 17 | 317 680 | 158 840/3 | 238 928 | 238 928/3 |
| 5 | 92, 33 | 2 666 992 | 1 333 496/3 | 2 018 992 | 2 018 992/3 |
| 6 | 188, 65 | 21 849 072 | 3 641 512 | 16 592 240 | 16 592 240/3 |

The blank sites consumed per copy grow roughly as \(2^{3k}\), against a seed of 8 sites.

## 7. Outcome and chain

**POSITIVE, scoped.** Under a linear update in the displayed instance at \(q=2\), the 20 (resp. 132) nonzero seeds lying in the G-full (resp. G-cone(\(\tau_P\))) subspaces of at least two copy directions meet G, S, R, P (\(\tau_P=2^k-2\)) and Rd at that level. This holds for \(k=1,\dots,6\) by exact computation over green controls. For every \(k\ge1\) it follows from the paper derivation of §2 [W], on \(\mathbb Z^3\) or on a torus whose side exceeds the causal reach (about \(4\cdot2^k+2\) along the copy axis); \(\lvert Z_k\rvert\) is tabulated for \(k\le6\), and for larger \(k\) Rd rests on \(Z_k\)'s definition and radii. The supplied inputs are the seed and the quiet region \(Z_k\), whose size is given in §6. Under #1147 Q8 the per-attempt supply is reduced to one supplied seed and a supplied quiet region: *relocation*, not a native source.

| Link | Status |
| --- | --- |
| L0 identity (D1) | paper derivation; C1 green |
| L1 generation | supported at all three levels |
| L2 synchronization | supported (up to three copies, one per axis, same tick) |
| L3 replenishment | supported (same seed at every dyadic tick) |
| L4 persistence through \(\tau_P\) | supported |
| L5 readiness ledger | supported (§6) |
| **L6** physical source of seed and quiet region | **first unsupported link: UNSOURCED** |
| L7 clock access to the copy tick, admitted local reads | not evaluated |
| L8 setting control | bounded by OA-1 under a linear update |

Scope: the displayed update at \(q=2\), the \(2\times2\times2\) seed class, the three levels, and the tested windows. The characteristic-2 mechanism has no independent physical motivation, and C3 shows that the copies do not occur in Q. Under a linear update a copy does not interact with its environment, so its use in a conditional write, read or setting needs a hypothesis beyond linearity (OA-1). Each copy persists through \(t=2^k-2\) for every \(k\), and, for \(k\le6\), is not intact at \(t=2^k\), when the next generation of copies forms. Other \(q\), Q and circulating structures (#1461) are outside this round.

## 8. Regeneration (§A.42 item 1)

From the repository root at the commit that adds this note:

```
python3 verification/programmes/oi-qm/reconstruction/native-readiness-producer-914-20261202/checks/self_imaging.py
```

| Item | SHA-256 |
| --- | --- |
| `checks/self_imaging.py` | `e5178b376f5b5e9c0101fa9f8c78934667e6d9ae1963e1c75af3b19e91c112f7` |
| stdout (`checks/self_imaging.out`) | `e44ec4c70f8af1e3acb6ada8248842d0746c6f626afcf9183c48414e6b081a86` |

The stdout is deterministic; timings go to stderr. Run on Python 3.13 with NumPy 2.5.3: about 37 s, peak resident memory about 430 MB.
