# #1913 · Four active sites can occupy several different spans

[Frozen plan](PLAN.md) · [Owner approval](https://github.com/amaybaum/incompleteness/issues/1913#issuecomment-7659419669)

**Goal link (§A.47).** How much native support and spatial extent do the specified scattering records require? What can an initially blank reader determine about the actual realization?

**Paper result.** The reference has four occupied sites spanning twelve sites. The outside probe reveals the occupied count. A second placement counts the bonds to the left of a prepared gap. Even the two responses together leave the actual span undetermined.

| Settings required to match the reference | Minimum active sites | Minimum span in sites | All matching spans in sites | Predictive labels over the full domain |
|---|---:|---:|---|---:|
| Outside | 4 | 6 | 6, 12, 14, 16, 18 | 4 |
| Outside and gap | 4 | 12 | 12, 14, 16, 18 | 6 |

The change of minimum comes from adding a response requirement on the same domain. The gap placement requires co-preparation. Its physical availability remains open.

## 1. Which words can travel?

Use the 4096-site 250R ring of [#1914](https://github.com/amaybaum/incompleteness/blob/04fe847b3ec168007e7a5ced3e1e11512ae6632d/verification/programmes/oi-qm/reconstruction/particle-identity-1913-20261212/RESULT.md#L1) with
$$
u_i(t+1)=u_i(t-1)\oplus\big(u_{i-1}(t)\lor u_{i+1}(t)\big).
$$
At cut $t$ sector S has the older slot at sites of parity $t$ (A) and the current slot elsewhere (B). The other sector stays zero. A step toggles each A bit with at least one occupied neighbour and then interchanges A and B.

The domain $D$ consists of S words $w$ at zero supported in $[-16,1]$, rightmost one at 1, blank on $[-8,-5]$, whose zero extensions to the line satisfy $F^p w=\tau^p w$ for some positive integer $p$. Here $F$ advances both slots and $\tau$ translates right one site. This free test precedes any probe and excludes wraparound.

**Classification.** Use the marks of [OI-CA-1 §5](https://github.com/amaybaum/incompleteness/issues/1912#issuecomment-7656200520). Each adjacent pair of ones on $j,j+1$ carries $R(j)$ if $j$ is A, $L(j)$ if B. Count overlapping pairs. An isolated one carries both marks at its site. The reference is $R(0)\cup R(-10)$. The empty word is a calibration control outside $D$.

Track left marks by their left endpoint or singleton site. Each B one toggles both adjacent A bits. Its old and new contributions are as follows, with the new directions read after the parity change.

| Occupied A neighbours of a B one at $i$ | Incoming | Outgoing |
|---|---|---|
| Left only | $R(i-1)$ | $R(i)$ |
| Right only | $L(i)$ | $L(i-1)$ |
| Both | $R(i-1),L(i)$ | Singleton at $i$ |
| Neither | Singleton at $i$ | $L(i-1),R(i)$ |

An isolated A one stays put for that step. These cases exhaust the marks. Every new bond contains one old B one, and each new singleton is either an old isolated A one or the middle of an incoming triple. Two B ones demanding the same toggle cause it once, so shared endpoints obey the same table.

The number of left marks is conserved and the sum of their positions cannot increase. A translation through $p$ steps would increase that finite sum by $p$ per left mark, since positions and the parity convention advance together. Thus no left mark occurs. This rules out singletons, runs of length at least three and left-facing pairs. Exactly the disjoint right bonds with even bases at least four sites apart remain. Conversely such a train translates one site in one step with its two slots intact. **Every admitted word has least comoving period one tick.** There is no additional oscillation in that frame.

The front is $R(0)$. A bit $x$ selects the presence of $R(-4)$. Independently choose the distances $B_f$ of the remaining bonds $R(-d)$ from $\{10,12,14,16\}$ with successive differences at least four. The possibilities are the empty set, four singletons and the pairs $\{10,14\},\{10,16\},\{12,16\}$. The gap forbids bases $-6,-8$ and the front excludes $-2$. This gives $2\cdot8=16$ words. Write
$$
y=\#B_f,\qquad n=1+x+y,\qquad
A_{\rm peak}=2n,\qquad W_{\rm peak}=2+\max(\{0,4x\}\cup B_f).
$$
The last two are the peak active sites and inclusive covering span, respectively. Both are constant over a free cycle. The ambient aperture has 18 sites, four reserved blank. The binary alphabet and two temporal slots leave one S bit per site. Sixteen admissible words can be indexed by four bits. The sites themselves cannot vary independently. No probability law or physical memory capacity is inferred.

## 2. One probe and close encounters

At zero add $L(b)$ with $(b,s)=(79,128)$ outside or $(-7,40)$ in the gap, in separate runs. The flanks $-8,-5$ of the gap probe start blank. Put $J=[-64,-33]$ and $K=J-32$. Both start blank. All initial supports and ports lie in $[-96,80]$. Expanding by 160 sites on each side covers the forward supports and backward cones for the scheduled reads without wrap.

Let $r_1>\cdots>r_m$ be the right bases initially left of $b$. Thus $m=n$ outside and $m=y$ in the gap. Bases to the right of the probe recede freely. For an incoming triple $R(c),L(c+1)$ the table gives the following four cuts, as in the [250R transport comparison §2](https://github.com/amaybaum/incompleteness/issues/1912#issuecomment-7658137579).

| Offset | Participating marks |
|---:|---|
| 0 | $R(c),L(c+1)$ sharing a site |
| 1 | Singleton at $c+1$, older |
| 2 | Singleton at $c+1$, current |
| 3 | $L(c),R(c+1)$ sharing a site |

Relative to free motion each bond has lost two sites at offset 3. The incoming cut for base $r_i$ and its triple base are
$$
t_i=(b-r_i-1)/2+i-1,\qquad c_i=r_i+t_i.
$$
Indeed the first incoming gap reaches one under free travel. At offset 3 the outgoing right base is $r_i+t-2$ and the probe base is $b-t+2i$ until the next incoming triple. The next gap at $t_i+3$ is $r_i-r_{i+1}-3\ge1$. Thus the next incoming cut is $1+(r_i-r_{i+1})/2$ ticks after $t_i$. Released right bonds keep moving freely and separate from the probe.

At spacing four the next contact is exactly the preceding outgoing cut. The union at that cut has ones on $c-1,c,c+1,c+2$, where $c=c_i$. The two B ones at $c,c+2$ toggle their common neighbour $c+1$ off once. The next cut has a singleton at $c$ and $R(c+2)$. This is the next encounter at offset 1 together with the advancing released bond. The simultaneous cut therefore fits the induction without a free step inserted. For example the outside pair at spacing four has incoming cuts 39 and 42, four consecutive ones at 38 through 41 on cut 42, and a singleton at 39 with $R(41)$ on cut 43.

The last incoming cut is at most 50 outside and 5 in the gap, using $r_i\ge-16$ and at most four or two crossings respectively. Four more ticks suffice for isolation. With no crossing the probe is free throughout. After clearance the left base is $b-t+2m$. Each right base $r$ is at $r+t-2$ if crossed and $r+t$ otherwise.

## 3. Complete records and sharp minima

Set $q=b-s+2m$. A displayed $L(j)$ specifies the full two-slot word on the named region, current one at $j$, older one at $j+1$, all else zero. For every run the entire scheduled record is
$$
(J_s,J_{s+1},K_s,K_{s+32})=(L(q),L(q-1),\varnothing,L(q-32)).
$$
The outside base is $q_o=-49+2n$ and the gap base is $q_g=-47+2y$. Including the empty control both bases lie between $-49$ and $-41$, so there are no clips. Right marks never reach either region. No other flags or failures occur at the named cuts. A blank is the complete zero word.

**Calibration.** Outside, the empty control, front alone and reference give $-49,-47,-45$ respectively. In the gap they give $-47,-47,-45$. The first two coincide because neither sends a right bond through the gap probe. The empty input contributes to no domain count or decoder test.

| $x$ | $y$ | Words | $n$ | Active sites | Spans in sites, with multiplicity | $q_o$ | $q_g$ |
|---:|---:|---:|---:|---:|---|---:|---:|
| 0 | 0 | 1 | 1 | 2 | 2 | $-47$ | $-47$ |
| 1 | 0 | 1 | 2 | 4 | 6 | $-45$ | $-47$ |
| 0 | 1 | 4 | 2 | 4 | 12, 14, 16, 18 | $-45$ | $-45$ |
| 1 | 1 | 4 | 3 | 6 | 12, 14, 16, 18 | $-43$ | $-45$ |
| 0 | 2 | 3 | 3 | 6 | 16, 18, 18 | $-43$ | $-43$ |
| 1 | 2 | 3 | 4 | 8 | 16, 18, 18 | $-41$ | $-43$ |

The outside response classes are exactly the four values of $n$. Across both placements the classes are exactly the six pairs $(n,y)$, equivalently $(x,y)$. In each direction the formulas give the words from the class, and the bases recover the class from the response table. A label assigned before the setting choice cannot merge two distinct tables, since a differing scheduled word would then have two required predictions. The class itself predicts every requested word. This proves the two minimum label counts over $D$.

**Reference matches.** The outside return of $R(0)\cup R(-10)$ forces $n=2$, hence four active sites and a second base at least four sites behind the front. The span is at least six, attained at $-4$. Adding the gap return forces $y=1$ as well. The second base must then be at most $-10$, giving span at least twelve, attained by the reference. The first bound uses the packing of free right bonds. The second also uses the prepared gap, probe location and common front. The upper span of eighteen comes from the aperture. These bounds concern the packet alone. The probe, empty launch space, receivers and timing are separate resources.

**Spacing after contact.** The table shows base separation from clearance through cut 128. The free column is the separation without a probe. The last column uses the initial packet alone, with $n_i$ its S occupation at site $i$.

| Rear base | Free | Outside | Gap | $\sum_i n_i n_{i+10}$ |
|---:|---:|---:|---:|---:|
| $-4$ | 4 | 4 | 4 | 0 |
| $-10$ | 10 | 10 | 12 | 2 |
| $-12$ | 12 | 12 | 14 | 0 |

Outside, both bonds are delayed equally. The gap probe misses both in the first row and delays only the rear in the other two. The new separations persist. Thus the gap placement separates the first row from the reference, while the reference and last row agree at every scheduled read in both placements. Only the reference has both occupied rear sites exactly ten sites behind occupied front sites. This overlap distinguishes preparations even where the scheduled responses coincide.

## 4. What is held on one run?

Apply [MEAS-REC §2](https://github.com/amaybaum/incompleteness/blob/9cf230447e69eb3ff2b2637cb36ca88ea20ddf32/verification/programmes/oi-qm/reconstruction/meas-rec-914-20261206/RESULT.md#L40) and [MEAS-MOVE §1](https://github.com/amaybaum/incompleteness/blob/9cf230447e69eb3ff2b2637cb36ca88ea20ddf32/verification/programmes/oi-qm/reconstruction/meas-move-914-20261207/RESULT.md#L21) as in #1914. A yes requires a decoder over **all 16 words** at the fixed setting and cut. Each row applies separately at $J_s$, $J_{s+1}$ and $K_{s+32}$. At $K_s$ every entry is no.

| Menu | Setting | Active sites | Span | Menu response class |
|---|---|---|---|---|
| Outside only | Outside | Yes | No | Yes |
| Both | Outside | Yes | No | No |
| Both | Gap | No | No | No |

To recover $q$ from the left base add $0,1,32$ at the three respective cuts. Outside this yields $n=(q+49)/2$ and active count $2n$. In the gap it yields $y=(q+47)/2$. The reference and rear $-12$ refute every span decoder. Rear $-4$ and the reference have equal outside words and different two-setting classes. Front alone and the pair with rear $-4$ have equal gap words and different counts and classes. Even a pooled two-setting table would leave span ambiguous. No such pooling is granted.

**Acquisition and retention.** At each fixed launch, the two-slot target on $[-16,-9]\cup[-4,1]$ determines all three quantities. Its complement is fixed, including the chosen probe. Both receivers start blank and each target value varies over the domain (M3). Thus the yes entries meet acquisition (M1) and retention in $J$ over $[s,s+1]$ (M2). For the no entries the requested record itself is missing.

**Access.** Even the left edge of the probe’s causal cone stays right of $J$ through cut 54 outside and cut 9 in the gap. The probe first touches $J$ at $b+2m+33$, after clearance. Its base then decreases to $q$. It has never reached $K$ by $s$, and $K_s$ is blank with no retained earlier evidence there. The complete $K_{s+32}$ word is the translation of $J_s$ by $-32$ with both slots preserved, a function of the starting pair $(K_s,J_s)$. Freshness (A2) and screening (A3) therefore hold. Exactly the yes entries give the requested record at the reader (A1), hence D2 with access starting at $s$ and delay 32. Any retained earlier arrival time from $J$ would itself tell the crossing count at known placement and would need to enter the prior. No such extra reader memory is supplied.

## 5. Physical scope

Translating packet, probes, gap and ports together by an even number of sites preserves the sector and every relative result. An independent, normalized, exactly decoupled addition leaves the fixed original interface unchanged under [Theorem 24(iii)](https://github.com/amaybaum/incompleteness/blob/9cf230447e69eb3ff2b2637cb36ca88ea20ddf32/papers/Substratum.md#L257). The variable rear here interacts. Discarding it as padding would change the comparison. The finite, passive and [controlled observability results](https://github.com/amaybaum/incompleteness/blob/9cf230447e69eb3ff2b2637cb36ca88ea20ddf32/verification/lean-mathlib/OIBridge/ControlledQuotient.lean#L1) distinguish visible histories from action-dependent equivalence. Our label counts apply only to the two specified menus.

| Question | Disposition under §A.47 |
|---|---|
| Mathematical realization | **Derived** on paper under the stated restrictions. Smaller supports than the sharp minima and exact recovery of span on the stated domain are **incompatible** with the records. |
| Physical possibility | **Unresolved** for independent ordinary production. Clean trains, spacing, the blank interval, the launch phase and the optional probe inside the gap are supplied. There is no producer, failure record or account of preparation residue. The [formation](https://github.com/amaybaum/incompleteness/issues/1597#issuecomment-7441457766) and [confinement](https://github.com/amaybaum/incompleteness/issues/1461#issuecomment-7441458192) checks in other arrangements cannot supply them. |
| Dynamical selection | The rule restricts the freely translating patterns and fixes their comoving period. Several spacings persist and the tested displacement shows no restoration. Selection of a characteristic species size remains **unresolved**. |
| Operational sourcing | **Unresolved.** Signals reach the named regions under the same update. Physical placement control, synchronized use of the records and control of earlier evidence still need sources. Granting them would require an **additional premise**. None is adopted. |

The [literature assessment](https://github.com/amaybaum/incompleteness/issues/1913#issuecomment-7658310808) and [#1838](https://github.com/amaybaum/incompleteness/issues/1838#issuecomment-7658316737) require a stated channel and state law for a connected correlation length. No independently justified ensemble is supplied here. That inference stops before a decay fit. Neither a readable spatial correlation channel nor an extended decay regime has been established. The one-tick translation period and the prepared lag-ten overlap give no such length.

The [SM species bridge](https://github.com/amaybaum/incompleteness/blob/9cf230447e69eb3ff2b2637cb36ca88ea20ddf32/papers/SM.md#L467) remains conditional. No particle radius, constituent count, physical mass or calibration follows. Physical energy and invariant mass remain with [#873](https://github.com/amaybaum/incompleteness/issues/873#issuecomment-7658316371). No new kernel claim. Physical measurement sourcing remains **NOT PASSED**. P-C remains unresolved. Node 3, Stage 1 and Q2R remain stopped.
