# Physical probability selection: result of the repeated-capture enumeration

**Preparation dependence and exponent supplied by H-DOSE and the fixture; the unit tests
dose-to-frequency transduction and selection only. Physical measurement sourcing NOT PASSED.**

**Standing.** Execution of the accepted [plan](PLAN.md) (SHA-256
`35ff7688f95c5ff96e1e53c28b752e4a52f072406c09191f206e86597fe5cbe1`, accepted in
[PLAN-REVIEWS.md](PLAN-REVIEWS.md)). Owner authorization (`amaybaum`, 2026-12-03, #914 comment
7366688339): "Execute #1736, including Arm B." and "Retain independent result reviews while minimizing
verification and procedural complexity. No new premises, manuscript changes, scope expansions or merges
are authorized." Accountable Issue #1059. This note adopts no premise and changes no manuscript or
posit-ledger entry. H-RENEW (with its supplied low-entropy stock), H-DOSE and the supplied #1729
fixture are conditional inputs of every statement below; Arm B also carries H-BACK. H-BACK, H-RENEW
and H-DOSE are named hypotheses, not adopted. One independent result review is required (plan §6.5)
and is not yet recorded.

## Outcome

| Arm | Label (plan §4, first match) | Controls | First unsupported link |
| --- | --- | --- | --- |
| A (carry-over) | NOT-SELECTED; N5 sublabel SUPPLIED-NOT-PROPORTIONAL | all green | physical chain L0; tested chain L4: (b) false at S1–S5 and S7 |
| B (carry-over + H-BACK) | VOID | C-PRES failed; all others green | physical chain L0; tested chain not evaluated |

N4 (continuum) did not run: no arm reached finite label 4 or 5. Fine-grained convergence on
\((h,A,K)\) is not claimed for either arm.

## Recipe (§A.42 item 1)

- Commit: `e9cf6dc70f9bc731dc13fa6835053fea9774b2d5` (script final; this note adds no code).
- Command, from this directory: `python3 probsel.py`
- Script [`probsel.py`](probsel.py) SHA-256 `b2eb356a8cc41507e0dcb43213ff3596a8588de96752a8927a56a7ff9f9fa8e9`.
- Expected stdout SHA-256 `51934f7ea73da97f25c226a279c3e54fcd9fef3cb9bcca7bad1e2dce5b5b5c96`; the stdout is
  committed as [`probsel-output.txt`](probsel-output.txt) (30 094 bytes). Runtime about 6 s, Python 3, standard
  library only, integer and `fractions.Fraction` arithmetic. Two runs were byte-identical.
- `--through ck0|ck1|ck2|ck3` stops after that checkpoint. The checkpoints were committed in plan order:
  CK-0 `5504cc2bb`, CK-1 `f60ac9713`, CK-2 `ddf383033`, CK-3 and CK-4 `e9cf6dc70`. The CK-1 controls were
  committed before any (b), (c1), (d2) or (e2) cell was computed; the final output agrees with each
  checkpoint's committed output on that checkpoint's lines.

## CK-0: targets, settings, rule and determinacy

- The §3.3 targets are computed from \(P_0=(1+\cos\phi)/2\) (aperture row \((1/4,1/4,1/2)\)) before any call
  of the mechanism; the code asserts the order (C-TGT). The settings, doses and targets match the plan's
  table row by row; \(e_i/8=P_i\) at every setting.
- The #1732 predicate \(\operatorname{rep}_{32}(x_i-e_i)<8\le\operatorname{rep}_{32}(x_i)\) is a total function
  of \((\operatorname{rep}(x),e)\); its 36 wrapped-predecessor cases with \(e\le8\) are all false.
- The quoted gate text fixes every contact: occupation XOR 1 exchanges, XOR 0 leaves both endpoints empty. A
  second contact at the port that holds the token has \(u_i=1\), \(F_i+L_i=1\) and XOR 1, so it exchanges back
  (a reopened edge); under H-BACK the reverse exchange adds 8 (plan §3.2). No case is undetermined, so no
  cell stops INCONCLUSIVE at CK-0.
- Exhaustively, Arm A never pulses a port twice in one slot (the four additions advance a counter by
  \(4e_i\le32\), so the arc crosses 8 at most once). In Arm B the subtraction of 8 returns the counter
  below threshold, and a later tick of the same slot can cross again. This happens for 896, 936, 904,
  1222, 936 and 1536 of the 2048 states at S1–S6, and for none at S7.

## CK-1: controls

| Control | Arm A | Arm B |
| --- | --- | --- |
| C-REP | green: #1732's four slot-1 rows, the alternating tied train and #1731's energy-blind projection re-derived | green (shared mechanism) |
| C-PERM | green: every substep a bijection on \((x_0,x_1,q,\text{token},p_0,p_1)\); \(h\mapsto(M_sh,\text{archive entry})\) injective at all eight maps; one stock unit and one archive entry per slot; \(M_s\) bijective, \(\lvert\Omega_s\rvert=2048\) | green: same checks; \(M_s\) not injective at any map, \(\lvert\Omega_s\rvert\) = 768, 384, 674, 684, 384, 1536, 512 (S1–S7), 704 (alternating) |
| C-PRES | — | **failed**: slot-1 outcome differs from Arm A for 896, 936, 904, 1222, 936, 1536 states at S1–S6 (0 at S7) |
| C-INV | green: \(x_0+x_1\bmod32\) (S1–S6, alternating), \(x_0-x_1\bmod32\) (S7), \(x_0\bmod4\), \(x_1\bmod4\) | green: \(x_0+x_1\bmod8\), \(x_0\bmod4\), \(x_1\bmod4\) at every map |
| C-FINE | green: TV between the counting law and the law on \(\{x_0=x_1=0\}\) stays \(1023/1024\) on \((h,A)\) for 12 slots; nothing moves into the archive | green: TV on \((h,A)\) constant; \(h\)-marginal TV falls by \(3/1024\), \(13/2048\), \(1/512\), \(1/512\), \(13/2048\), \(1/1024\), \(0\) (S1–S7) by slot 12, the same amount carried by the archive |
| C-DET | green: no port-1 capture at S6 | green |
| C-ARM | green: crossing frequency \(e_i/8\) on every limit cycle at S1–S7 | green (reported): frequencies on every cycle differ from \(e_i/8\) and exceed 1 where an edge reopens (e.g. \((2,0)\) at S6) |
| CC-SUP | green: a tailored and a setting-independent law on \(h\) reproduce the S1–S7 targets with \(\eta=1\) (exact phase-1 simplex over the 27 outcome signatures); the generator labels both SUPPLIED-PROPORTIONAL and credits neither to (a) | green: tailored law with \(\eta=1\), setting-independent law with \(\eta=2/5\); both SUPPLIED-PROPORTIONAL |
| CC-NOISE | green: an i.i.d. refresh of \(q\) is routed to the supplied branch | green |
| C-SEQ | green: the alternating mixture fails (e2) (TV \(0,1/2,3/4\) at \(n=1,2,3\)) and its winner-projection distance is \(1-2^{1-N}\) for \(N=2,\dots,8\); the independent S1 product passes | green |
| C-TGT | green | green |

Amplitude-proportional comparison values (reported only): \(\sqrt3/(\sqrt3+1)\approx0.634\) at S2 and
\(\sqrt7/(\sqrt7+1)\approx0.726\) at S4.

**Arm B is VOID.** Plan §5.2 asserts C-PRES "since the back-action acts after capture". Under H-BACK the
capture lowers the capturing counter by 8, a later exposure tick of the same slot can raise it through the
threshold again, and the #1732 gate then returns the token to the source. Witness at S6,
\(h=(0,0,0)\): tick 1 captures at port 0 (\(x_0:8\to0\)), tick 2 crosses again and reverses (\(x_0:8\to16\)),
and the slot ends with no capture, where Arm A captures at port 0. At S2 the same reversal hands the
token to port 1 in tick 4. No Arm B cell (a)–(e) is evaluated, and N4 and N5 do not run for Arm B.

## CK-2: Arm A cells

Every cell quantifies over all \(h\in\mathbb Z_{32}^2\times\mathbb Z_2\); no law on \(h\) is used. \(M_s\) adds
\(4e_i\) to each counter and flips \(q\), so it is a bijection, \(\Omega_s=H\) and there are no transients.
Frequencies are \((P(0),P(1),P(\varnothing))\) per incident.

| Setting | Limit-cycle laws (number of \(h\) reaching each) | (b) | (e2) max TV, \(n=1,2,3\) | \(J\) per cycle / common |
| --- | --- | --- | --- | --- |
| S1 | \((0,\tfrac12,\tfrac12)\):512; \((\tfrac12,0,\tfrac12)\):512; \((\tfrac12,\tfrac12,0)\):1024 | false | \(0,\tfrac12,\tfrac34\) | 1 / 2 |
| S2 | \((\tfrac12,\tfrac14,\tfrac14)\):768; \((\tfrac34,0,\tfrac14)\):768; \((\tfrac34,\tfrac14,0)\):512 | false | \(0,\tfrac12,\tfrac{13}{16}\) | 3 / 4 |
| S3 | ten laws; \((\tfrac58,\tfrac38,0)\) reached from 256 | false | \(0,\tfrac{35}{64},\tfrac{101}{128}\) | 7 / 8 |
| S4 | \((\tfrac34,\tfrac18,\tfrac18)\):896; \((\tfrac78,0,\tfrac18)\):896; \((\tfrac78,\tfrac18,0)\):256 | false | \(0,\tfrac{15}{64},\tfrac{53}{128}\) | 7 / 8 |
| S5 | mirror of S2 | false | \(0,\tfrac12,\tfrac{13}{16}\) | 3 / 4 |
| S6 | \((1,0,0)\):2048 | true | \(0,0,0\) | 0 / 0 |
| S7 | \((0,\tfrac14,\tfrac34\)):256; \((\tfrac14,0,\tfrac34)\):256; \((\tfrac14,\tfrac14,\tfrac12)\):1536 | false | \(0,\tfrac12,\tfrac{13}{16}\) | 3 / 4 |

- **(a)** holds at every setting (finite carrier, all \(h\)).
- **(b)** is decided false at S1–S5 and S7. The listed invariant (\(x_0+x_1\bmod32\); \(x_0-x_1\bmod32\) at S7)
  does not account for it: \(f\) varies within its classes at those settings.
- **(c1)** At each setting the dose-proportional form \((P_0,P_1,0)\) with \(\eta=1\) (S7: \((\tfrac14,\tfrac14,\tfrac12)\))
  occurs on some limit cycles and not others; no common law exists to compare.
- **(d1)** (reported) With no archive the hidden \((x_0,x_1,q)\) changes the first write at every setting except
  S6. The next write is a function of the archived outcomes from depth 2 (S1), 4 (S2, S5, S7) and 8 (S3, S4).
  The outcome archive separates 6, 20, 136, 72, 20, 1 and 20 classes of initial \(h\) (S1–S7); with the pulse
  log it separates more but never all 2048.
- **(d2)** is decided false: under S1/S2 alternation the S1 slots show laws absent at constant S1, e.g.
  \((\tfrac14,\tfrac14,\tfrac12)\) and \((\tfrac12,\tfrac14,\tfrac14)\).
- **(e1)** (reported) \(W_i=R_i\) on every slot at every setting.
- **(e2)** is decided false at S1–S5, S7 and along the mixed schedule (max TV \(0,\tfrac58,\tfrac{13}{16}\)). Every
  cycle whose one-slot law has the dose-proportional form fails it, except at S6, whose only outcome is
  port 0. The complete successive record law also fails beyond the reported depth \(J\), since every
  limit-cycle record is periodic.

Hand derivation at S1, checked by the script: \(e=(4,4)\), so each counter advances 16 per slot and crosses
8 in alternate slots. If \(x_0=x_1\), both ports cross in the same tick of the same slots, and \(q\) has the
same parity at each of those slots. One port therefore always wins: \(f=(\tfrac12,0,\tfrac12)\) or
\((0,\tfrac12,\tfrac12)\), record \(0\varnothing0\varnothing\ldots\). If \(x_1=x_0+16\), the ports cross in
alternate slots and \(f=(\tfrac12,\tfrac12,0)\) with record \(0101\ldots\), which fails (e2) at \(n=2\). The
arming identity holds on every orbit. The exclusive one-token capture maps it to outcome laws set by
the relative phase of the two counters and of \(q\).

**Arm A label: NOT-SELECTED** (finite model; first match at rule 2).

## CK-4: supplied-law branch N5 (Arm A)

Under H-MIX each slot draws \(h\) afresh from the counting law, which is posit (iv) applied to the
detector register. The per-incident laws are \((\tfrac38,\tfrac38,\tfrac14)\) (S1, \(\eta=\tfrac34\)),
\((\tfrac{21}{32},\tfrac{5}{32},\tfrac{3}{16})\), \((\tfrac{65}{128},\tfrac{33}{128},\tfrac{15}{64})\),
\((\tfrac{105}{128},\tfrac{9}{128},\tfrac{7}{64})\) and \((\tfrac{5}{32},\tfrac{21}{32},\tfrac{3}{16})\) (S2–S5, not of
the dose-proportional form), \((1,0,0)\) (S6, \(\eta=1\)) and \((\tfrac{7}{32},\tfrac{7}{32},\tfrac{9}{16})\) (S7,
\(\eta=\tfrac78\)). There is no common \(\eta\), so (c1) fails. (d2) and (e2) hold by the independent fresh
draws. **Sublabel: SUPPLIED-NOT-PROPORTIONAL.** The S1 value agrees with the hand count: each port crosses with
probability \(\tfrac12\) independently, capture occurs with probability \(\tfrac34\), and it is split
symmetrically. By CC-SUP a different supplied law on \(h\), one setting-independent law, does reproduce all
seven targets exactly. That law is supplied, not selected.

## First unsupported link

- **Physical chain:** L0, native incident preparation and delivery, for both arms. L1 (H-DOSE) and L2
  (H-RENEW with its low-entropy stock) are conditional inputs, and for Arm B so is L3 (H-BACK).
- **Tested chain:** Arm A stops at L4, because (b) is false at six of seven settings. L5–L7 are not reached
  as links, although their cells are decided false where defined. Arm B is not evaluated: under H-BACK
  as specified, the construction fails its preservation control.

## Productivity (§A.31) and scope

- Arm A gives an exact statement stronger than global reversibility. The arming identity
  \(e_i/8\) holds on every orbit, yet the exclusive capture does not transduce it into one event law. The
  event law on each orbit is set by the initial counter values and priority, not by the doses alone, and
  the dose-form cycles have periodic records that fail (e2).
- Arm B exposes an assumption of the plan. H-BACK's dose subtraction permits a second threshold crossing
  at the holding port within one slot, and the #1732 gate then reverses the capture. Any construction with
  capture back-action has to state its action on a reopened edge. That would be a new ingredient, which
  this unit does not supply.
- The negatives hold only for this construction: the #1732 detector at the stated doses, with
  carry-over, H-RENEW, H-DOSE and the supplied fixture, and in Arm B with H-BACK as specified. They say
  nothing about other detector laws, continuum doses (N4 not run) or the quadratic-reservoir candidate
  of plan §2.

## Transfer (record only, plan §6.4)

- **Native preparation.** On this detector the carry-over leaves the event law dependent on the counter
  values and \(q\) at entry, and a counting-law refresh of them (N5) does not give a dose-proportional law;
  both bear on what a renewal path would have to supply.
- **#1733 and #1734.** The (e1) and C-SEQ comparisons apply unchanged. The (d2) failure means the hidden
  counters carry a memory of earlier settings, and a measurement-independence analysis has to account for
  it.
- **Finite-precision equivalence.** Not assessed, because N4 did not run.

Physical measurement sourcing remains **NOT PASSED**.
