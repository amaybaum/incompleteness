# A second job can limit measurement on trials when that job is absent

**F1-P2 · #914 · Conditional result for a classical junction**

**Goal link (§A.47).** For #1973 M1/M4 and #1723, does a separate delivery duty compel a physical interaction that limits successive observations? Which physical condition can a controller change to escape it? See the [question](SCOPE.md#L1) and [verification record](VERIFY.md#L1).

## Result

One device has two assignments. On a measurement trial it must keep an old reading and use a new one. On a delivery trial it must forward a remote report. The delivery deadline and installed paths leave just one opportunity to put fresh information into the archive H. Every report can arrive for every prior history. Delivering all nine reports reliably uses every possible incoming word and every archive state. Consequently even on **measurement** trials the junction cannot reserve a special message to mean “keep the old answer”.

There is an exact performance boundary for the installed ports. The device can do either job perfectly. It cannot do both perfectly with one program across the two kinds of trials.

| Device and operating point | Measurement $W_M$ | Delivery $W_T$ | Equal-weight mean |
|---|---:|---:|---:|
| H output, best measurement at perfect delivery | $2/3$ | $1$ | $5/6$ |
| H output, best delivery at perfect measurement | $1$ | $25/27$ | $26/27$ |
| H output, spend early or skip, perfect measurement control | $1$ | $1/9$ | $5/9$ |
| Same output head facing R instead, before turnover | $1$ | $1$ | $1$ |

The second row also maximizes the equal-weight mean on the fixed apparatus. The last row changes one physical connection. It defeats a necessity claim based only on the deadline, the number of registers and the available gate sizes. In the installed H layout the controller has no choice of socket.

For a deterministic program write $S$ for measurement successes out of 243. Write $E$ for missed reports out of 243 combinations of old label, initial visitor value and report. Each miss repeats for all nine new labels, so the actual number of delivery failures is $9E$ out of 2,187. Under a budget $E\le e$ the [exact optimum](Transfer.lean#L1106) is

$$
S_{\max}(e)=\min\{243,\ \max\{162,\ 135+18\lfloor e/3\rfloor\}\}.
$$

| Miss allowance $e$ | 0–5 | 6–8 | 9–11 | 12–14 | 15–17 | 18 or more |
|---|---:|---:|---:|---:|---:|---:|
| Maximum joint M successes | 162 | 171 | 189 | 207 | 225 | 243 |

Allowing five misses in the reduced count leaves measurement performance unchanged at its optimum. Six allow the first improvement. This is a bound under a failure **allowance**, with an attaining program within that allowance. It does not require the program to exhaust it. The integer steps concern one fixed device and the stated uniform counting law. Averaging different programs need not preserve those steps.

## 1. Physical inputs and contacts

Use the [nine-letter shear and register model](https://github.com/amaybaum/incompleteness/blob/1a9dca3e83db9b5629a1af872b22cd81bcfe4351/verification/programmes/oi-qm/reconstruction/physical-access-914/RESULT.md#L24) with one visiting cell at 1, 4, 7. Labels are $x=(a,b)$ and $y=(s,t)$ in $A=\mathbb Z_3^2$. The ternary cell starts at an unknown $p$. After the controls are set, an independent remote input selects M or one of nine reports $T(c)$. Every combination is available. Use the same tables, clock, positions, gates, read assignments and local rules across all inputs and both jobs. The only sample variation is the supplied input family. All occupied attempts count, including wrong, missing and late answers.

* **M** requires H to answer $x$ locally at every cut 0–7, R to answer $y$ at 7, the physical load at 8 to contain $y$, and the cell to have returned to $p$. Score the conjunction on the same attempt.
* **T** requires the remote recipient to answer $c$ by 8. The local measurement hardware still runs. The recipient gets a word on M too. No recognition of the job, silent response on M or simultaneous preservation of $x$ on T is credited.

The independent purpose of T is to put a fresh report at a separate station before a later local record could serve it. An application needing this report must supply that demand. The following argument derives its consequences inside the apparatus. It gives no reason that every measuring device must have such a customer.

| Time | Physical operations |
|---|---|
| 0 | Add $x$ into zero H and R. L starts at zero. The old producer and its residual are thereafter isolated. |
| 1, 2 | With H as control, allow any permutation of R and any docked payload. Add independent $y$ to L at the end of 2. At that same time release M or $T(c)$ at the distant source. |
| 3, 4, 5 | Add R to L at 3, apply $f(s,t)=(s,t+s^2)$ to L at 4 and shift L by a table of H at 5. At 4 and 5 allow any permutation of R and the then docked tuple without H or L. The tuple is empty at 5. At 3, 6 and 7 allow the original separate payload-only permutations. |
| End of 5 | Close earlier sensing, commit the working word $j$, then open the launch contact. It sees only $j$ and the remote input. Send $e_M(j)$ or $e_T(j,c)$ across one edge to R. Both tables are arbitrary. The token is always occupied, with exactly nine states and one arrival time. |
| 6 | After arrival, a still available coupling may act on H and R. An outbound head reads **settled H**, the value exposed to the archive test, into a ready cell. Send it two edges to the isolated recipient for one common decoding rule by 8. |
| 7, 8 | Exchange R and L at 7. H holds. Read R and its assigned visitor at 7. Move first at 8 and use the fixed local R table to add an answer to an isolated zero load. The visitor has left. No copy of the read at 7 enters the action. |

At each cut the archive and receiver see their own register, the clock and their fixed parts of the currently docked tuple. The source, selector, discarded L, previous addresses, settled outputs and external residuals give no extra input. There is no online scheduler. A ready/spent actuator senses the tick and H before a layer. Once, at 1–6, it can apply **any** local function of the pair, including conditional nonuse or a dissipative update. If used at 1–5 it replaces the contacts touching H or R at that layer. Displaced operands hold, independent operations proceed and later tables use the resulting operands. Skipping preserves the regular layer. A spent actuator cannot couple at 6. No earlier choice can see the new remote input. Gates are ideal, with all scheduled work finishing inside its contact. The [forward rules](Transfer.lean#L80) implement these displacements. In particular, replacing 3 skips the shift into L, replacing 5 skips the offset, and the shear at 4 always occurs.

**Time of access.** Three unit advances on 3, 4 and 5 bring the remote signal to the launch site at the **start** of 5. A ten-state holding position and a phase-controlled barrier isolate it until the regular layer and early sensing have finished. This is a supplied physical constraint. Distance alone would allow access earlier. After launch the occupied crossing reaches R at 6. Two outgoing edges require departure by the close of 6 to arrive by 8. The final H read has its own paid contact after the pair update. There is no transient read followed by a free undo. A deadline alone imposes no duty to send.

## 2. Why perfect delivery changes ordinary trials

Call $(x,p)$ a row. Only isolated L carries $y$ before turnover. The row thus fixes the working prefix, the spent state, all cell values and the response to each possible arriving word. A **good row** delivers all nine reports. An early expenditure leaves H independent of the fresh report and can score at most one report on that row. A good row therefore has to preserve the opportunity and use an arrival-dependent response at 6. In particular, perfect delivery forces late contact on all rows. A reciprocal swap is unnecessary.

For a given finite set of reachable recipient views a common decoder exists exactly when no one view requires distinct reports. The decoder fills one entry per occupied view. This ordinary [shared-decoding condition](Transfer.lean#L26) alone says nothing about measurement. The transfer uses two additional facts.

1. On a good row the map $c\mapsto e_T(j,c)$ and the map from arriving words to settled H must both be bijective. Losing a distinction anywhere prevents perfect delivery. The last decoder, including the outgoing head, has a unique inverse on the full H alphabet.
2. Take two good rows with the same $j$. They have the same input code for every report, and the common inverse forces identical H responses for every such code. These exhaust the crossing, **including** $e_M(j)$. Thus on M there is one function $P$ with $H_6=P(j)$ across all good rows. The code permutation can vary with $j$.

The [finite result](Transfer.lean#L41) needs no shear law. For this inference one really needs agreement on the ordinary input. Coverage of that input by a common report and a singleton H fibre for the decoded report suffice. Saturation enforces them here. An unused input, a different test encoder on two histories with the same $j$, or another observable affecting the decoder requires a new argument.

For one comparison rig keep the regular pre-contact gates and restore the original compulsory exchange. On every good row the entire prefix is intact. That rig has H equal to $j$ at 6 and 7. Feed $P(j)$ to the archive rule at just those cuts, leaving its masks and earlier answers unchanged. Use the same receiver and load tables. The different R value at 6 is carried away into L at 7. The incoming L word, R views at 7 and 8 and actual visitor return coincide. This [single comparison](Transfer.lean#L270) works on all good rows. It transfers exactly the M event, without assuming the old swap on the new machine. F1-P's divisibility criterion starts with compulsory exchange and concerns the deadline duties. Applying it directly here would assume an unproved transition and omit the subsequent load.

Perfect T therefore imports [F1-P's 162 ceiling](../physical-access-914/Borrow.lean#L401). Discarding a whole row for one missed report gives $W_M\le 2/3+9(1-W_T)$, informative below $E=9$. The next argument accounts for the cost of individual misses more precisely.

## 3. Why the boundary has steps

Here is the counting argument behind [the upper bound](Transfer.lean#L734). Each row $i$ exposes at the load only the word

$$
z_i(y)=f(y+k_i)+u_i .
$$

The two shifts describe what was physically added to L. A skipped shift is zero. They are proof variables, inaccessible as extra registers. Each row visits all nine words once. Let $s_i$ count joint M successes over the nine $y$ values.

**Two restrictions on rows.** First, when the first coordinates of $k_i,k_j$ differ, the two inverse answers for a common $z$ agree in at most three places. This is the [planar shear argument](../register-incompatibility-914/RegisterIncompatibility.lean#L1370). A nonzero translation of the square has an injective difference, so fixing its value leaves at most one first coordinate and three second coordinates. As the load uses a common decoder, $s_i+s_j\le12$. If $s_i+s_j>9$, some common word is correct on both rows. Then $(k_i+u_i)_1=(k_j+u_j)_1$ by the shear's unchanged first coordinate.

Second, at a fixed first coordinate of $k$ at most nine good rows can keep the archive. Their **marks**, the pair consisting of the other coordinate of $k$ and the visitor value at mixing, must differ. Indeed equal marks give equal complete mixing states on this slice. In the common comparison rig they give the same final archive view, hence the same old label if retained. Loading at fixed old label is injective in $p$. See [the mark argument](Transfer.lean#L327) and [the inherited loading result](../physical-access-914/Flight.lean#L193).

**Charge failures.** Choose a row with maximum score $h$. If $h\le6$ then $S\le162$. Otherwise $7\le h\le9$. Refer to this row as the peak.

* Let $N$ count old labels whose **regular** offset has the same first coordinate as the actual peak offset. Each such label has three starts.
* Let $U$ count unspent rows in this group which retain the archive and have the same first coordinate of $k$ as the peak. Here “unspent” means still ready on entry to 6.
* Let $B$ count rows spent earlier and put $V=U+B$. Then $U\le3N$ and $U+8B\le9+E$. At most nine rows in $U$ are good. All others cost a miss, and a spent row costs at least eight.

On each of the $3N$ group rows outside $U$ and the spent rows, the score is at most $9-h$. Either the archive fails or the first-coordinate shifts into the load disagree with the peak. Outside the group, an unspent row scores at most $12-h$ by the different-$k$ bound or, for the same first coordinate of $k$, disagreement of the offsets. Grant all $V$ exceptions the peak rate, even allowing the full group bonus on spent rows outside the group. Summing [these inequalities](Transfer.lean#L696) gives

$$
S+9N\le27(12-h)+(2h-9)V.
$$

**Rounding matters.** If $U=9+E$, no row spent early, all nine marks are occupied by good retained rows in the peak slice, every miss belongs to a row in $U$, and each affected row misses exactly one report. Take such a row. Its mark matches that of a good row, so their committed $j$ agrees and its launch code is onto. If a different start of the same old label were good, its H response would also be available here, since both H operands before the late contact are the same old label. The resulting map from reports to answers would cover all reports. Such a map cannot get exactly one answer wrong. Hence **all three starts of the affected old label miss once**. This proves [divisibility of $E$ in the tight case](Transfer.lean#L655) only.

Write $m=\lfloor E/3\rfloor$. Then $V-N\le6+2m$. Indeed $3(V-N)\le2U+3B\le18+2E-13B$. When $B=0$ and $U<9+E$ the right side improves by at least two. In the equality case the divisibility just proved removes the rounding ambiguity.

For $V\ge14$ the score inequality is largest at $h=9$, giving $S\le81+9(V-N)\le135+18m$. For $V\le13$ take $h=7$ to get $S\le135+2V+3B$. If $B=0$ this gives at most 161. Otherwise $V+7B\le9+E$ gives $S\le142+2E$, below 162 for $E<6$ and below $135+18m$ thereafter. This proves the claimed upper envelope including all failed rows. Its derivation relies on the complete triples of hidden starts, the common shift table and the absence of a timely helper at the load.

## 4. Attainment, interventions and costs

**Perfect delivery.** Keep R equal to $x$ up to launch, leave the visitor alone and use $u=-x$. Send $j$ on M and $c$ on T. At 6 write the arriving word to H, either exchanging the operands or leaving R unchanged. The recipient reads H through identity tables. H retains $x$ throughout M. Both the R7 answer and the R8 load use $(z_1,z_2-1)$, correct exactly when $s+a\ne0$. Thus both succeed on the same 162 M attempts. Every fixed old label, new label or visitor start separately has rate $2/3$ when the others are uniform. A worst old/new pair fails. All reports succeed. This covers the [forced and local controls](Transfer.lean#L814). A stationary gate enabled by the occupied arrival needs no decision from the remote source beyond the token itself.

**Perfect measurement and intermediate points.** Mark any $n$ of the six old labels with $a\ne0$. Install $r(x)=(0,b)$ on the marked set and $r(x)=x$ elsewhere. At 2 use the H-controlled translation $R\leftarrow R-x+r(x)$. Choose all other ordinary working layers idle, leave the visitor unchanged and set $u=-r(x)$. Thus $j=k=r(x)$. Send the same codes as above. Upon arrival of $w$ at 6, keep $x$ in H if $w=r(x)$ and write $w$ there otherwise. R can keep $w$. This table has no job input. On M it always preserves H. The recipient on T fails only at the single collision $c=r(x)$ for a marked label.

Use $f^{-1}$ on R at 7 and on the load at 8. With $d=r(x)_1$ the word is $(s,t+(s+d)^2)$. Both answers are correct exactly when $d=0$ or $s=d$. Every marked old label and every label with $a=0$ scores nine per start. Each remaining label scores three. Thus $S=135+18n$, $E=3n$, $W_T=1-n/81$ and the equal-weight mean is $(378+15n)/486$. The worst fixed old label on M scores $1/3$ unless all six are marked, when all succeed. The worst fixed new label scores $(3+n)/9$ by setting $s=0$. For fixed cargo, subtract from one the fraction of old labels marked and mapped to that cargo. This exposes every individual failure. Use the first construction for budgets below six and [this family](Transfer.lean#L1036) with $n=\min(6,\lfloor e/3\rfloor)$ otherwise. At $n=6$ every M attempt succeeds.

For both families the archive and return marginals on M are one, the receipt and load events coincide, and any intersection involving either has that same rate. All visitor starts have the same performance. The cell is unchanged on T as well. These optima require no use of the visiting cell. To distinguish this from lack of capability, install the [earlier loan](../physical-access-914/Borrow.lean#L314) with direct delivery and the late exchange. Swap the first R coordinate with the visitor at 1 and back at 4. Now $j=x$, $u=(0,-b)$, $z=f(s+p,t)$. H, return, T and the aided M read are perfect. At 8 the missing-key rule uses zero. The load and M succeed only for $p=0$, giving $W_M=1/3$. The same word can coexist with different $p$ and $s$ at fixed $s+p$. The restoring swap has returned $p$ on either job, leaving correlated information elsewhere. Each fixed old or new label averages $1/3$ over the visitor starts on the load. Its equal-weight mean with T is $2/3$.

**Earlier or skipped contact.** Use all six marks and either spend on the equal copies at 1 or never couple. Both have perfect M service, but the H-facing output always reports $x$, so T succeeds exactly at $c=x$. Fixed cargo has success $1/9$ and a mismatched pair always fails. The [original early subtraction](../physical-access-914/RESULT.md#L170) also works this way with $r=0$ throughout. There the complete subtraction at 2 and zero offset again give $z=f(y)$. Correctness of M alone is insufficient.

**One moved connection.** Let the original outbound head instead sample R at the close of 6, before turnover, with the same two-edge path and table size. In the all-marked controls R still carries $w$, including after the selective update. Every report now reaches the recipient and every M attempt succeeds. The [pointwise witness](Transfer.lean#L1101) even works with the coupling suppressed. This is a comparably provisioned alternative build wherever the two sockets have equal physical reach to the outbound line. No movable selector is installed on the original device.

**Physical reliance.** Hold earlier settings fixed and vary $c$. A direct delivery changes the recipient's record accordingly. The selective rule instead conflates exactly the two reports $r(x)$ and $x$ on marked rows. A disconnected source replaced by a constant cannot serve arbitrary cargo. On M the remote recipient also receives a word and cannot certify a legitimate request. At fixed $x,p$, varying $y$ changes the load bijectively for the exhibited ordinary controls, including on mistaken answers. Replacing the input by a constant removes this dependence. The physical use is the controlled writing of the load. Readability at 7 is a distinct service. The recipient's output establishes delivery, with no further act by that recipient claimed. Replacing the two old inscriptions with supplied copies can reproduce the histories at a different preparation cost. An armed zero input aliases a missing addition. No silence, independent manipulation of linked copies or complete renewal follows.

## 5. What a bypass costs

**Common inventory.** Keep the three core words, one occupied ternary guide and its phase, the original tables and two isolated source systems with residuals. Pay for a ready output at R, a second ready outgoing word at H, the recipients, external motion and isolated spent outputs. The incoming ten-state line occupies three edges and its holding position. The final occupied crossing has one edge and nine payload states. The outbound word has two edges. Pay for the clock, occupancy, the release and read contacts, the actuator's ready/spent state, H sensing and control. The launch table has 90 input addresses. The pair gate has 81 per enabled time. Each output head takes nine addresses at the stated empty-dock cuts. Include even idle options in the shared maximum provision. The old forced pulse, if retained for the reference, needs its [own armed path](../physical-access-914/RESULT.md#L44). It can remain inert and isolated in the local policies. The new contacts and lines are additions to F1-P. Reusing a load or holding a passed word as another input needs an extra route. In particular, at 5 the visitor is absent and at 8 the load sees no old key.

The alternative R-facing head uses the existing blank, identical table ranges, output distance and time slot. Both sockets are at the junction then. Equal installation counts are a physical comparison **conditional on equal reach**. The H-facing machine has no sensor at R for this outgoing contact. Neither the energetic price of relocation nor the feasibility of an in-trial change follows from this inventory. Lossy tables can spend information. In a reversible implementation any retained inputs or work space would require paid residual capacity. Even the launch table can discard the entire previous $j$ on a T trial. Residuals are isolated in the model, never reusable storage on these paths. Neither equality of energy nor automatic rearming, clearing of outputs or repeated operation is established.

| Attempted escape | Physical verdict |
|---|---|
| Earlier decision, wait, conditional suppression or uncomputation | The single opportunity can be kept for 6. Spending it earlier leaves H blind to fresh reports. All conditional pair functions and ordinary reversible work within these layers are covered. A second passive coupling that also writes H early, or a transient read followed by restoration, changes the inventory. |
| Reuse the selector, clock, input address or a previous copy | The ten-state source ends at launch. Neither address nor residue travels with the token. Transit and occupancy are fixed. The spent state before 6 predates access to the job choice. The old copies predate that choice. An extra cooperating reader needs a path and an action before the relevant deadline. |
| One extra timely distinction | Analytically, send a special M symbol and nine literal reports. Keep H on the special symbol, write H on a report, leave a conventional R symbol for turnover and use the perfect M shift above. Both jobs succeed. This needs a ten-state crossing and sensing change, or occupancy control and a timely vacancy detector. With fixed H output and unchanged remaining rules, nine or fewer cannot suffice since any smaller input embeds in nine. This minimum concerns that crossing alone. |
| Delayed recovery, helper or lag | The visitor leaves before the load, L is displaced and inaccessible, and the outbound word is isolated. A stored [earlier receiver value](../register-incompatibility-914/RegisterIncompatibility.lean#L550) could aid the load if actually delivered. That needs a read and retention path. Granting a later answer cannot change an earlier load. An extra tick for departure without another contact leaves the settled H value unchanged. A delayed action with new access needs a different proof. |
| Change the last mixer or routing | A helper at the encoder, a contact before commitment with the selector, or a job-dependent delay invalidates the common code or the nine-state cut. Routing the output from R gives the explicit full-service bypass. |

## 6. Range of the conclusion

* **L1–L2.** Specific working controls and the exact deterministic boundary cover the stated junction. Fixed remote delivery can compel a late information transfer into the same settled state used for retention. Earlier exchange, suppression or a new actuator law within this class alone cannot give both perfect services. The H-facing connection and the lack of another timely distinction are essential qualifications. The delivery demand has an engineering use but remains supplied.
* **Conditional family implication.** The two finite cuts and common decoder explain the transfer across different codes and response laws. To inherit an observational bound in another installation, show the same history coverage and a common comparison with its own bound. The numerical steps use this shear, these three starts per label, the empty load port for helpers and the one-use actuator. The [fourteen-site result](../joint-calibration-proof-914/RESULT.md#L1) uses a different preparation and feedback path. There is no deduction for a microscopic class or all OI systems.
* **Premises.** Derived here are the response constraint, performance trade-off and bypass within their models. Additional conditions include the application, complete source support and uniform scoring, directed motion, phase isolation, finite local payloads, ideal tables, reversible ordinary loading, fixed read location and unavailable side routes. Independent physical sourcing of these conditions, control and renewal is unresolved. No decision of incompatibility with OI foundations is made. The argument requires no global finiteness, fundamental reversibility or microscopic linearity.
* **Sequential measurement and histories.** The transferable check is whether different uses of one instrument genuinely exhaust a shared physical path, including occupancy and residual records. The two jobs have different inputs. They do not test two readers of one carrier. A Q3 application needs a physically justified common instrument, all permissible continuations and its own information and disturbance law. Here classical histories, with ordinary probability addition, reproduce every score. A shared decoder imposes no coherent phase relation. The [successive-contact test](../successive-returns-914/RESULT.md#L1) asks a different question about a common representation. There is no derivation of parity equivalence, contextuality, interference, Feynman composition, Born probabilities, a complete qubit or structural properness.

Physical measurement sourcing remains **NOT PASSED**. P-C remains unresolved.
