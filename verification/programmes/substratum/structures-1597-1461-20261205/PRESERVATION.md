# Preservation of the shared #1597/#1461 structures record

**Accountable Issues.** #1597 (localized recurrent structures: existence and stability) and #1461 (interacting structures). **Basis.** AGENTS.md §A.46 item 8. Owner preservation preparation decision: #1782 c.7443152284 (owner `amaybaum`, 2026-12-05): "Prepare the completed #1597/#1461 research records for preservation. Coordinate the shared structure research with G3 to avoid duplication." This authorizes preparation only; merging needs a separate recorded owner decision.

**Goal link (§A.47).** #1597 needs a structure that persists before formation, launch or a clock can be studied. #1461 needs interacting structures before any transfer or gate. G3 (#873; Q2R structure and clock study, #1783 c.7443138984) reuses this record's method and catalogue. Preservation decides what of the completed paper investigation is retained on `main` as the starting point for those items. It decides no scientific status.

## Scope and retained evidence

Three files, at the reviewed branch head `d8817b2f9a3e900778d8b10e747d8b92da472302` on `research/localized-standard-launch-1597-20261205`, with the status-line corrections listed below and no other change of substance.

| File | Content | Independent review and acceptance |
|---|---|---|
| `PLAN.md` | The shared plan: definitions D1–D4, classes, catalogue 𝒦 = {K1, K2}, contact criterion C, joint-period lemma JP, controls, decision rules, exclusions X1–X5, gated computations | Three independent non-author rounds: REVISE at `a00d39f6` and `ccc40be9`, then ACCEPT WITH NITS at `238cc6a2`. The nits were applied at `097d99d7`, and the acceptance is recorded at #1782 c.7442303133. |
| `S1S2-RESULT.md` | L0 (partial literature record); S1, the same-sublattice contact table of 23 case representatives (5 INDEP, 18 DEP), with Propositions T1 and T2 giving all-$t$ fates; S2, with K1 Π1-STABLE for single entries of Σ and its distance-1 shell, and K2 Π1-FRAGILE (9 of 11 same-sublattice classes breach within 6 ticks) | REVISE at `0a4fb960`; ACCEPT WITH NITS at `78973468`; nits applied at `ade4fe2c`. Accepted at #1782 c.7442982414. |
| `S3-RESULT.md` | I1 only. Two partners are exact products. The in-phase partner at $(1,1,0)$ is BOUND, period 6, and is the plaquette K2 under oddness and a time shift. | ACCEPT WITH NITS at `86015f16`; ACCEPT at `08c4d1cc`; status line at `d8817b2f`. Accepted at #1782 c.7443071238. |

The results hold for RZ (Q at $c=2^{15}$ in the window $|y|<2^{15}$) in the ternary sector, for K1 and for K2 in its tested orientation, beside single bare straight W1 and W2 wires and at the fixed I1 placements. Each result file states its own scope and limits.

**Status-line corrections (mutable records, §A.27).**
- `PLAN.md`: "Draft plan, not authorized" becomes "Accepted after independent non-author plan review and executed under the owner's authorizations", with the comment ids.
- `S1S2-RESULT.md`: "WIP / UNVERIFIED, for independent review" becomes "Accepted after independent non-author review" (c.7442982414). The S3 note drops "recorded for the reviewer, not executed", and the §A.31 table drops "(pending review)".
- `S3-RESULT.md`: the status line names the acceptance comment (c.7443071238).
- `PLAN.md` X2 is narrowed as the trace below states.

## Dependency trace under §A.42 item 8

Every off-`main` reference in the three files was traced to the claim it is attached to. Each is classified by reading that claim.

| Reference | Where | Claim it is attached to | Classification |
|---|---|---|---|
| #1597 c.7441888385, #1461 c.7441888930, #1597 c.7442222623, #1782 c.7443018066 | PLAN header; result authorization lines | Owner decisions quoted with author and time (§A.42 item 7) | Provenance. The quotations are in the records. |
| #1782 c.7442303133, c.7442982414, c.7443071238 | Result headers; status lines | Acceptance of the plan and the results | Provenance: review records. No scientific claim uses them. |
| `097d99d7`, `0a4fb960`, `ade4fe2c`, `86015f16` (branch-only commits) | Result headers | Version of the plan executed; versions reviewed | Provenance. `PLAN.md` at `097d99d7` is the executed, accepted plan. The copy at the branch head differs from it only by the status-line correction and the X2 narrowing, which change no definition, case list, control, decision rule or verdict. So the plan the results follow lands with them. |
| `6b1d5151` (#1597 feed and launch result) | PLAN §0; X1 | X1 notes that the static-bank feeds "concern formation, not entered" | Provenance. No S1–S3 claim uses the feed result. It is landed separately if `localized-standard-launch-1597-20261205/` is preserved (recommended). |
| `fdae0d14` (#1461 head-on W1 result, PR #1780) and #1780 c.7441600757 | PLAN §0; X2 | X2 excludes same-wire head-on encounters of two E1 W1 packets. It states that they "form one orbit, decided by `fdae0d14` (off-wire leak at tick 5)". | Provenance for the exclusion, which rests on the owner's instruction to avoid the already excluded collision classes (#1597 c.7441888385). The orbit statement and the tick-5 leak are not established on `main`: the packet mapping $R_m\to R_{m+2}$ is checked only in the off-`main` review, and the leak only in `fdae0d14`. **Gap, closed by narrowing:** X2 is reworded to say that the orbit reduction is the #1780 review's, that `fdae0d14` reports the leak, and that neither is established on `main`. No S1–S3 result uses either. The `fdae0d14` text was read and does report an off-wire value $c-1$ at tick 5. |
| #1782 c.7441741990 (junction review) and the withdrawn plan `39e04b9f` | PLAN X1; S1S2 K-NEG(ii) | X1 excludes a rest cycle beside the two-rail junction for α and −α started at ticks 1, 3 and 5, and for the one-site oscillators at A and D. K-NEG(ii) uses the junction geometry. | Before preparation, K-NEG(ii) re-derived only the tick-1 failure, and the rest of X1 rested on the review comment. **Gap, closed by landing content:** the derivation below re-establishes all of X1 on paper from the geometry restated in the record. `39e04b9f` is then provenance: K-NEG(ii) restates the geometry in full, with coordinates, rail phases and signs. |
| STRING-2 `0f882924`; COMP-2 `0cb7eab1` | PLAN X4, X5 | These are scope notes: the breather lines are infinite along a line, so outside D1, and they are not used; I1–I3 neither repeat nor rely on the COMP-2 AND. | Provenance. No claim uses them. The STRING-2 report does describe "infinite axis lines or ribbons in a plane". |
| #1489, #1499, #1515 (NATIVE-UNIV; PLANAR-TURN held preregistration) | PLAN §0; I2 | Relation of I2 to held work | Provenance. I2 was not entered. |
| #873, #1783 (G3-B) | Goal links | Planning | Provenance. |
| Holds and deferrals (#1169 c.7079945577, #1049 c.7163815560, #1395, #1280, #1660, #1429, #866, #1220) | PLAN §4 | Scope exclusions | Provenance. |
| MEAS-Q MQ1–MQ5 and §3.1; UNIV-1 Lemmas 2.1, 2.2, E3, E4 and the check source; UNIV-2 A1; OI-STRING REPORT-r3 §5.2 | PLAN §0; S1, S2 and S3 throughout | Rule identity and the window; confinement and isolation; the plaquette and singleton orbits; P0; the E4 crossing (K-NEG(i)); K-LIN | Support on `main`, checked against each cited statement: MQ1–MQ2 as stated (closed sets, inner boundary layer); UNIV-2 A1 [W, EC] for the parity components; UNIV-1 Lemma 2.1 (one direction) and E4 (separation 3 superposes, separation 2 fails). K-NEG(i) re-derives the tick from the `wire_W1`, `line_W2` and `crossing` definitions on `main`. OI-STRING §5.2 is a paper proof for the exact linear rule, checked by one independent review and not kernel-verified; K-LIN cites it at that level and does not exercise it. |
| L0 literature | S1S2 L0 | No result depends on it; novelty is not claimed | Not a dependency. |

**Re-derivation of X1 (closes the junction gap).** The geometry is the one K-NEG(ii) restates:
- $A=(0,2,0)$, $B=(0,3,0)$, $C=(0,2,1)$, $D=(0,3,1)$.
- $R_1=\{(-1,k,0)\}$ carries W1 values $v(t)$, with $v(0..5)=(0,1,1,0,-1,-1)$, on active sites with $k\equiv t \pmod 2$.
- $R_2=\{(1,2,k)\}$ carries $-v(t)$ on the same parity.
- $D$ has no rail neighbour. $A$'s two rail neighbours, $(-1,2,0)$ and $(1,2,0)$, carry $v(t)$ and $-v(t)$ and cancel.
- $B$'s rail neighbour $(-1,3,0)$ and $C$'s rail neighbour $(1,2,1)$ are active at odd $t$, carrying $+v(t)$ and $-v(t)$ respectively.

For α started at odd $t_0$, the words are: $A,D=1$ at $t_0$; $B,C=1$ at $t_0+1$; 0 at $t_0+2$; $B,C=-1$ at $t_0+3$; $A,D=-1$ at $t_0+4$; 0 at $t_0+5$. Criterion C has two conditions:
- (ii): a core site with own sum $s$ and rail value $r$ needs $G(s+r)=G(s)$. $B$ and $C$ read $s=A+D$ at odd reading ticks, where their rail neighbours carry $v(t)$ and $-v(t)$.
- (ii) also applies at the rail sites next to the core; there it fails at the same reading ticks as the bridges ($t_0=1$: $(1,2,0)$ at reading tick 1; $t_0=3$: $(-1,3,0)$ at reading tick 4; $t_0=5$: $(-1,2,0)$ at reading tick 5), so it changes no first tick below.
- (i): an exterior bridging site needs $|u+w|\le1$. The bridges $(1,3,0)$ (between $B$ and $R_2$ at $k=0$) and $(0,2,2)$ (between $C$ and $R_2$ at $k=2$) read $B$ or $C$ together with $-v(t)$ at even reading ticks.

The first violation for each start tick is:
- **$t_0=1$:** at reading tick 1, $C$ has $s=2$, $r=-v(1)=-1$, so $G(1)=0\ne1$. The joint run first differs from the product at slice 2.
- **$t_0=3$:** reading tick 3 passes:
  - $B$: $r=v(3)=0$; $C$: $r=0$;
  - the bridges to the odd-$k$ rail sites read values of magnitude at most 1, because $v(3)=0$.
  
  At reading tick 4, $B=C=1$ and $R_2$ at $k=0$ and $k=2$ carries $-v(4)=+1$. Both bridges $(1,3,0)$ and $(0,2,2)$ read 2, violating (i). The joint run first differs at slice 5.
- **$t_0=5$:** at reading tick 5, $B$ has $s=2$, $r=v(5)=-1$, so $G(1)=0\ne1$. The joint run first differs at slice 6.
- **−α:** oddness maps $-α$ with the rails to α with both rails negated. The isometry $(x,y,z)\mapsto(-x,z+2,y-2)$ then carries the negated rails back to the original rails, because it maps $R_1$ index $k$ to $R_2$ index $k-2$ and $R_2$ index $k$ to $R_1$ index $k+2$, with the same parity. It also fixes $A$ and $D$, exchanges $B$ and $C$, and preserves sublattice parity. So $-α$ fails at the same ticks as α, with $B$ and $C$ exchanged.
- **One-site oscillator at $A$ (or $D$):**
  - $B$ is an exterior bridging site, between the oscillator and $R_1$ at $(-1,3,0)$.
  - The oscillator's values at odd $t$ are $\pm u$, with the sign alternating every two ticks.
  - Over the 12-tick joint period, $v$ at odd $t$ is $1,0,-1,1,0,-1$. So for either sign of $u$ there is an odd $t$ with $u(t)=v(t)=\pm1$.
  - There $B$ reads $\pm2$, which violates condition (i).

So the product fails at every listed start tick, and the exclusion of X1 stands, since any violation of C excludes the product. For $t_0=1$ and $t_0=5$ the first violation agrees with the review's first core failure (C on tick 2, B on tick 6). For $t_0=3$ the review's "B on tick 8" is a reading of isolated values. On paper the first violation is the bridge condition at reading tick 4 (slice 5), and no core value after slice 5 is derived here. Even start ticks lie on the other sublattice and are not excluded, as X1 states.

## Verification status and remediation (§A.46 item 4)

The records are at the level of paper derivation. No result is kernel-checked, and no record claim rests on computation. The independent non-author review of `S1S2-RESULT.md` ran as follows:
- **Round 1.** The reviewer confirmed the S1/S2 labels and S2 outcomes by a private exact-integer check. That check is a review aid, disclosed at #1782 c.7442982414. It is not record evidence, and no record claim rests on it.
- **Round 2 (acceptance).** The paper check covered the revised passages: T1, T2, the representatives paragraph, and the K2–W2 and K1 rows changed there.
- **Preservation review (#1782 comment 7443343639).** The reviewer checked by hand, without simulation and without the round-1 runs:
  - the K2–W1 stage labels;
  - the K2 Π1-FRAGILE label;
  - every S2 K2 per-class outcome;
  - the K2–W1 $y_0=1$ first violations.
- **Same review, next round (#1782 comment 7443389581).** The reviewer states that it has checked by hand every S1 first-violation entry (tick, site and sum): K1–W1, K1–W2, K2–W1 $y_0=1$ and $y_0=2$, and K2–W2.

Together these rounds give an independent paper check of:
- every stage label (INDEP, DEP, Π1-STABLE, Π1-FRAGILE);
- every S2 K2 per-class outcome;
- every S1 first-violation entry (tick, site and sum);
- T1 and T2, checked line by line.

`S3-RESULT.md` was checked line by line on paper over two rounds, with no simulation. The DEP fates traced beyond the first violation, other than T1 and T2, are not independently checked.

| Open item | Current evidence | Missing verification | Accountable Issue | Would resolve |
|---|---|---|---|---|
| Post-contact fates of 10 K2 DEP classes, and of K1–W2 d2d beyond $t=4$ | First violations only (paper) | A two-dimensional trace beyond the contact sites | #1597 | The gated exact-integer computation of PLAN §4, under a separate owner authorization |
| Count of R3 classes under the full 𝒢 (with time reversal); pairwise distinctness of the 12 K2–W1 values of $q$ | 23 case representatives, an upper bound | An orbit count under the full group | #1597 | A paper orbit count, or an exact enumeration if authorized. No label depends on it. |
| Π1 stability of the I1-c composite | Identified as −α at phase $t_K+5$; S2 tested α only at phase $(0,a)$ | Π1 at that phase | #1461 | A Π1 trace of α at phase $(-a,0)$ within HB2 |
| DEP fates beyond the first violation (the Fate entries other than T1 and T2) | Author's hand traces | No independent check | #1597 | Independent paper check of the traced fates, or an authorized computation; open |
| Novelty of the R3 table and of K2 fragility | L0 read abstracts and secondary sources only | A §A.19 search | #1597 | A literature search with full texts |
| K-LIN | Cited, paper proof with one review | Kernel or second review of OI-STRING §5.2 | #1556 (OI-STRING) | As stated there |

A remediation plan authorizes no work (§A.45 rule 3).

## Preservation rationale

The record is substantive and nonredundant. It holds the only same-sublattice contact table for the catalogue beside straight wires, two all-$t$ propositions (T1 and T2), the Π1 stability split between K1 and K2, and the identification of the I1 bound pair with K2. None of these is on `main`. The record also fixes a reusable method: D1–D4, criterion C, JP, the control set and the screen of composites under 𝒢. G3 and later #1597/#1461 units are to reuse this method rather than repeat it (#1782 c.7443152284). Its negative and conditional results are stated for the classes treated (§A.46 item 7).

## Remaining items

- **Not established:**
  - formation, launch, motion or readout of any structure;
  - I2 transfer and I3 label change, since no fixed placement qualified;
  - any obstruction outside 𝒦, these placements and straight bare W1 and W2 wires;
  - K2 in other orientations;
  - stability to multi-entry, non-ternary or thermal perturbations;
  - any physical reading.
  Physical measurement sourcing remains **NOT PASSED**.
- **Gated computations named, not run:**
  - the post-contact traces above;
  - K2 in other orientations;
  - frozen W2 segments;
  - W2 cases of I3;
  - K2 pairs in I1;
  - longer windows;
  - full phase enumerations;
  - random and thermal backgrounds.

This is a preservation candidate prepared against `main` at `63a7fc6320259a74d290446ee329805c30d468a2`. Landing carries the reviewed bytes, with the status-line corrections, the X2 narrowing and this file, and keeps the original commit ancestry. Exact-head ordinary CI, the current-base gate and a separate recorded owner merge decision govern landing.
