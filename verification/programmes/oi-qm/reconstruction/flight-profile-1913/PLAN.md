# F5 · Can a finite structure advance one site in three ticks on blank rounded Q?

**Private proposal for #1913 · 14 December 2026.** Planning only. Execution would require independent plan review and a separate owner decision on the exact plan, freeze, temporary exceptions and resources. Finding a mechanism is the objective. No candidate is required at entry.

**Goal link (§A.47).** For particle reconstruction under the OI-superset objective, can local interaction alone sustain a finite translating pattern while restoring blank space behind it? Decide existence or exclusion in one class. A carrier could later be tested for transporting a record. [#914’s priority][pair] remains an independently justified common preparation and physically usable operations.

## Why this class

[#1920][cap] confines a field permanently limited to four occupied spatial sites across the two slots. [#1923][gain] requires regeneration in both time directions and gives a local clearance test at height two. The open step is simultaneous compatibility of the front, interior, transverse boundary and wake. [SIG1][wire] motivates the speed. Its three-tick step reverses sign on a supplied wire. Here the **entire field** must translate exactly after three ticks on blank space. This does not include every structure at that speed. Count every initial entry in the pattern. Allow no external source, wire, wall, periodic boundary, later edit or discarded debris.

Use the [centered rounded-Q update][rule] on $\mathbb Z^3$ with six face neighbours. Write $i=(x,r)$ with $r\in\mathbb Z^2$, $Y_t=(y_{t-1},y_t)$ and $\rho$ for reduction modulo $65536$ into $[-32768,32767]$. Blank is zero.

$$
y_{t+1}(i)=\rho\left(G\left(\sum_{j\sim i} y_t(j)\right)-y_{t-1}(i)\right),
\qquad G(s)=\lfloor(s+1)/3\rfloor .
$$

Seek a nonblank finite pair with $Y_{t+3}=\tau_{e_1}Y_t$ where $(\tau_{e_1}y)(x,r)=y(x-1,r)$. Require all magnitudes at most four, the full transverse projection inside one fixed $4\times4$ square, and all slice times with nonzero $y_t$ on each axial plane within nine consecutive ticks for that plane. Holes, mixed signs and arbitrary occupancies inside the bounds are allowed. This permits a two-by-two interior with a surrounding layer and three axial positions per single slice, beyond the K2 benchmark. These are computational limits with no claim of physical necessity.

## Exact finite test

1. **Justify completeness before solving.** Extend a repeat in both time directions using invertibility and translation symmetry. After a transverse translation and setting the first occupied slice on plane $x=0$ to time zero, prove equivalence with a profile $y_t(x,r)=a_{t-3x,r}$. Take $a_{n,r}\in[-4,4]\cap\mathbb Z$ on $0\le n\le8$, $r\in\{0,1,2,3\}^2$, zero elsewhere, with some $a_{0,r}\ne0$. Check both directions, including finiteness of each cut and the shift of the older slot. No parity, sign or reflection quotient.
2. **Derive and audit the proposed rows.** For every $-3\le n\le11$ and $r\in\{-1,0,1,2,3,4\}^2$ require
   $$
   \left|a_{n-3,r}+a_{n+3,r}+\sum_{\|v\|_1=1,\ v\in\mathbb Z^2}a_{n,r+v}-3(a_{n-1,r}+a_{n+1,r})\right|\le1 .
   $$
   Prove equivalence to signed integer rounding, verify the reduction range and show every more distant equation is identically blank. Include updates **at** empty sites and across the period boundary. Check the [gain and clearance conditions][gain] against any witness. Do not prune from gain counts.
3. **Exhaust only this system.** Split into 32 roots by the first nonzero entry of $a_0$ in lexicographic order and its sign. Earlier entries vanish. Prefer a short exact contradiction from the rows when available. Otherwise use a small deterministic integer program over the 144 entries. For each row discard an endpoint of a variable interval only if fixing it puts the entire possible row sum outside $[-1,1]$. Use signed min/max contributions of the remaining intervals. Iterate to stability. Split the narrowest nonsingleton interval at its integer midpoint, breaking ties by $(n,r)$, lower child first. Check all rows at a singleton leaf. Stop at the first verified witness or complete exclusion. No floating-point judgment, solver-status inference, loose boundary or additional class.
4. **Make exclusion checkable.** Emit a reproducible tree of root assignments, endpoint deletions with row references, disjoint covering splits and impossible leaves. For each contradiction show a violated row throughout the remaining box or an exhausted domain. A separately implemented verifier must rebuild the domains and equations from Q, check every deletion and split, reject missing roots, branches or trailing data and validate every leaf. It may bound feasibility directly by intersecting the rounded neighbour-sum range with the possible sums of the two outer slots. An exact analytical argument covering the class may replace the tree after independent line-by-line verification.

## Controls and removal tests

| Risk | Required checkpoint |
|---|---|
| Sign, memory or exterior omitted | Reuse [#1923 §6][controls]. Check a lone $+2$ with blank memory reaches six neighbours, repeat with opposite sign, and check six inputs of $-32768$ with blank memory give blank after reduction. Preserve the short window with joint gain as a transient control. |
| Mistaking return or relative motion for translation | Recover K2’s six-tick unshifted return and reject the three-tick unit shift on the full pair, including the older slot even when the newer slot is blank. Use SIG1 as a documented background and sign control only. Reject the all-blank profile. |
| Unsound pruning or incomplete evidence | Use a synthetic row $-1\le v-3u\le1$ with $u=1$. Require a witness for $0\le v\le4$ and exclusion for $0\le v\le1$. Require the checker to reject a deliberately omitted child or false deletion before trusting a generated exclusion. |
| Dependence on initial stock | On success erase each nonzero entry of the initial pair separately before evolution. Compare the resulting full pair at tick three with the translations of both the original and modified seeds. Include new debris and lost arrivals. A lost repeat shows sensitivity of this preparation only. |
| Dependence on the duration bound | On exclusion try the **same proof** with only rows $-3\le n\le5$. These rows can see at most index 8. Justify projection of any longer profile onto these entries before inferring exclusion at any finite duration for the same speed, shift, amplitude and transverse size. Require full independent coverage again. Failed replay leaves this strengthening open. No second search. |

## Decisions and evidence

* **Construction.** Require the exact profile, seed, all phases, gain and wake locations, and a direct independent sparse evolution under the original modular update for three ticks. At each step cover both prior supports and every face neighbour of the current support. Compare both complete slots with the translated seed and recover the seed by reversal. Explain why translation covariance extends the repeat indefinitely. Among update centres at ticks 0, 1 and 2 take the first forward and first reverse gain in lexicographic time and site order. Omit each nonzero input separately in the corresponding local equation. Distinguish local dependence from the whole-seed removal outcomes.
* **Scoped impossibility.** Require the verified reduction and a complete contradiction for all roots or a covering paper proof. Report the precise bounds used. A failed removal cannot show that the removed constraint is necessary.
* **Inconclusive.** Stop on a failed control, mismatch, missing coverage, unfinished review, resource ceiling, unapproved premise or authority conflict. Keep the smallest open case and any verified partial exclusions. A timeout, lack of a witness or incomplete enumeration supports no class exclusion. An optional strengthening stands separately.

Classify mathematical implications and missing physical conditions under §A.47. Even success leaves native formation from independent stock, persistence through interactions, species identity, robustness, selection, readout, Bell correlations and history orthogonality unresolved. No energy or mass identification. Any proposed physical assumption requires separate §A.29 assessment and adoption. A later Lean target would be the general reduction from a finite translating pair to local profile equations and its converse. An exact finite test first can identify the decisive rows and separate discovery from proof infrastructure. No Lean work here.

## Budget, review and authority

* **80 minutes from authorized start.** By minute 8 check the approved bytes, independent review, main, applicable checks, existing results, resource headroom, writers and recorded authorization. Stop on duplication or missing authority. By minute 25 check the mapping, support envelope and controls. End author work by minute 50. Reserve 30 minutes for one independent non-author result review, fresh verifier and clean replay. Stop early when decided. No extension.
* **Small local computation only.** One serial standard-library process at a time, one core, 512 MiB peak, 32 MiB scratch. At most 8,192 tree nodes including roots and 100,000 recorded endpoint deletions across the discovery pass. Limit all computation including setup, controls, failures, diagnostics and replay to 60 aggregate elapsed seconds, at most 30 for the author and 30 for the independent check. Apply stricter §A.40 limits. If the work becomes heavy stop with partial evidence. No CI enumeration, installation, infrastructure or dispatch.
* **Deliverable.** One short result with the exact scope, support and row derivation, invariant checks above, controls, removal outcomes, deterministic sources and regeneration commands, expected outputs, resource counts and signed review against exact files. The verifier imports no author search logic. Review must check both directions of the mapping, blank exterior, shift orientation, controls, certificate coverage or full witness replay and limits. No unreviewed claim advances. Follow §§A.40–42 and [WP-2][wp]. If separately authorized, recheck readiness and landing rules, preregister on one guiding draft from current main under research/flight-profile-1913 and verification/programmes/oi-qm/reconstruction/flight-profile-1913/. Coordinating Codex alone handles approved GitHub operations with §A.49 read-back and ordinary automatic checks.
* **Temporary exceptions requested, inactive.** Under #1913 authorize only this constructive existence test before a mechanism is known, temporarily lifting the [construction deferral][deferral] and [later stop][stop] for this purpose. Permit the single bounded analytical and exact computational procedure, checks and independent review despite the [earlier restriction on construction and search][gate]. Leave the concluded #1923 plan unchanged. Both permissions expire on completion, termination or budget exhaustion. No other rule, size, speed, wire, formation or collision investigation.
* **Standing limits.** No authority here for execution, sharing, publication, repository writes, manuscript work, preservation or merge. Return for separate scientific acceptance and preservation. #914, #1723, F4, Node 3, Stage 1, Q2R and all unrelated stops retain their existing status. Physical measurement sourcing remains **NOT PASSED**. P-C remains unresolved. Claude remains suspended. All #873 restrictions stand.

[cap]: https://github.com/amaybaum/incompleteness/blob/dc23da1e1cc60331c635f98effdfec77c8f9fdd0/verification/programmes/oi-qm/reconstruction/k2-closure-1913-20261213/RESULT.md#L91-L101
[gain]: https://github.com/amaybaum/incompleteness/blob/dc23da1e1cc60331c635f98effdfec77c8f9fdd0/verification/programmes/oi-qm/reconstruction/propagation-gain-1913-20261213/RESULT.md#L59-L113
[rule]: https://github.com/amaybaum/incompleteness/blob/dc23da1e1cc60331c635f98effdfec77c8f9fdd0/verification/programmes/oi-qm/reconstruction/propagation-gain-1913-20261213/RESULT.md#L13-L27
[controls]: https://github.com/amaybaum/incompleteness/blob/dc23da1e1cc60331c635f98effdfec77c8f9fdd0/verification/programmes/oi-qm/reconstruction/propagation-gain-1913-20261213/RESULT.md#L125-L147
[wire]: https://github.com/amaybaum/incompleteness/blob/dc23da1e1cc60331c635f98effdfec77c8f9fdd0/verification/programmes/oi-qm/reconstruction/particle-velocity-1913-20261212/RESULT.md#L31-L44
[pair]: https://github.com/amaybaum/incompleteness/blob/dc23da1e1cc60331c635f98effdfec77c8f9fdd0/verification/programmes/oi-qm/reconstruction/history-origin-914/F1.md#L5-L9
[gate]: https://github.com/amaybaum/incompleteness/blob/dc23da1e1cc60331c635f98effdfec77c8f9fdd0/verification/programmes/oi-qm/reconstruction/propagation-gain-1913-20261213/PLAN.md#L47-L53
[deferral]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7669374679
[stop]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7674219958
[wp]: https://github.com/amaybaum/incompleteness/issues/1169#issuecomment-7199704501
