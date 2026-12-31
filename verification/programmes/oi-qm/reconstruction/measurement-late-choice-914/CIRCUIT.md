# A circuit for both choices

**Goal link (§A.47).** Under the [registered conditions](SCOPE.md), can a receiver attain the [transport bound](BOUND.md) and keep the first record usable? The following is one hand construction. Its start, local switch law, timing and isolation are supplied. No run or search is used.

## Reading the circuit

The state at cut $t$ is the input to layer $t$. A local contact followed by a hold or one edge gives the state at $t+1$. A departure at $t$ on a route of length $d$ reaches its destination at $t+d$. Every slot holds between listed operations. Sent loads vacate their old positions. All unlisted positions start empty. The only outward slots are the ones in the schedule. In particular the doors at S open at 16 and 64 alone.

A pair $[b]$ has one unit on rail $b$. A blank pair has none. Write $F(c\mid a,b)$ for an exchange of $a,b$ when rail $c$ is occupied. The control stays put. A sort of $(a,b)$ puts the larger occupancy first. A connection between banks uses its stated delay. Within a bank the contacts share a site. The two target rails of a contact may advance into two empty stores. This move vacates both sending rails. No unit feeds two destinations.

Each experiment starts with a fixed instruction table and settings. The four shared fair bits are $o,m_0,m_1,r$. They are independent of each other, the data and the late controls. The two banks S and R receive copies as program selections. Fixing all four gives one deterministic apparatus. Use

$$
e=x\oplus o,\qquad y_j=u_j\oplus m_j,\qquad k=1-r .
$$

The live early slot carries $e$. In the comparison with an empty early departure it carries zero irrespective of $x$. The label $r$ names the late rail that will use the spare if two units are needed. The common program has no address input.

## S sends a message and prepares both options

S starts with a unit in just one of eight stores $p_i$ and another in $s$. Fix any bijection from the eight triples $(x,u_0,u_1)$ to the positions. The table contains instructions for **each** position, with no data address into the table.

| Layers | Contact and outgoing state |
|---|---|
| $i=0,\ldots,7$ | On the positions labelled $e=1$ enable $F(p_i\mid s,E)$. Exactly one position is occupied. Thus $E=e$, $s=1-e$, and the occupied $p_i$ still carries the whole triple. For an empty early departure leave all eight contacts idle. |
| 8–16 | Hold $s$ and the position stores. Hold the early signal until its single departure at 16, arriving in R at 17. |
| 24–40 | R sends the same occupancy back at 24. At 40 sort $(s,I)$ with the inward store $I$. In the slow geometry $I$ is still empty. With a return at 40 exactly one of $s,I$ was occupied before this sort. |
| $41+i$ | For a position assigned two late destinations, enable $F(p_i\mid s,Z_{\rm second})$. All destination bins started empty. The occupied position can move at most one spare. |
| $49+i$ | For a position assigned at least one destination, sort $(Z_{\rm first},p_i)$. A blank position leaves any earlier fill untouched. An occupied one fills its assigned first bin. The first and second destinations for any one position are different. |
| 57–65 | Hold the bins until departure at 64. The two binary slots $Z_0,Z_1$ arrive at 65. An extra slot $C$ on a reserved route is enabled only in the placement control. The slow return reaches $I$ at 65 and stays there. |

There is a single return mouth. In the baseline the fixed path has 41 stages from R, including 25 stages before the last 16. Only the return control connects the mouth to the last 16 directly. The other 25 then stay empty. Neither this connection nor the third outward door is an option a baseline program can select.

The assignment rule uses the following destinations for each position. A dash leaves its unit at S. Strings list bits in index order, starting at zero.

| Masked pair | First destination | Second destination | Placement control only |
|---|---|---|---|
| $00$ | — | — | — |
| $10$ | $Z_0$ | — | $Z_0$ |
| $01$ | $Z_1$ | — | $Z_1$ |
| $11$ | $Z_k$ | $Z_r$ | $C$ alone |

For advance notice of address $j$, replace the other masked component by zero when assigning destinations. The pin choosing the assignment is local to S and first read at 41. For the first service alone use no destinations. The same two passes implement these variations.

**Exact range of the transfers.** For an empty early slot the spare survives. For an occupied one it is absent until a return. In either case the position unit is available. Any word using up to that many units and the open bins can be assigned at each position by the same two passes, choosing its one or two destinations. This proves reachability of every word in the two baseline covers, including $00$ by leaving the position occupied. The fast return admits all four words for either early symbol. With three bins and a slow return there are seven possible words for an empty early slot and four for an occupied one. The placement code needs just the empty word and three singletons. Reachability of a word alone makes no promise about its decoding.

**Residue.** The position unit remains at its original position only for an empty assignment. The spare, when available, remains in $s$ unless sent to a second destination. The slow return is isolated in $I$. The fast return joins the spare store before the passes. In particular the fast arm changes **only** delay relative to the live program. No unit from the local supply at R enters S.

## R takes the first record and sets polarity

R reserves a separate local signal source $P=[p]$. Live trials use inert $p=0$. Paid trials prepare $p=x$ at cut 0. Every arm pays for the local copy, live transducer and dummy. A booked first appointment has a unit on $B_1$ and an empty parking rail. When off, the unit occupies that parking rail. The second appointment $B_2$ works the same way.

| Layer | Local operation |
|---|---|
| 0 | $F(P_1\mid T_0,T_1)$ on a fresh pair initially $[0]$ produces $[p]$ at 1. Route both rails through 16 local stages each, arriving at 17. Keep $P$ in place. |
| 17 | In parallel apply $F(E\mid L_0,L_1)$ to $L=[o]$ and $F(T_1\mid V_0,V_1)$ to $V=[0]$. Here $E$ denotes the arrived early slot. The candidate pairs now encode $o\oplus E$ and $p$. |
| 18 | One wire permutation sends the selected candidate to $W$ and the other to a dummy store $M$. Live selects $L$. Paid diversion and bypass select $V$. Both stores get exactly one unit, at 19. Keep $P,T,W,M$. |
| 19 | $F(W_1\mid B_1,\text{blank})$ advances its two target rails into the initially blank holder H at 20. With booking this is $[x]$ on all first-service arms. Off gives blank H. |
| 21, 22 | For $i=0,1$ in order apply $F(H_i\mid a,A'_i)$ with an initial unit in $a$ and empty staging rails. At most one transfer occurs. |
| 23 | Move the staged pair to the blank first actuator A. Its one arrival at 24 selects polarity and stays latched. H remains where it was written. |
| 24 | Send the original early occupancy, held since sensing at 17, back to S. No transducer load travels with it. In diversion its sensing path ends at the dummy $M$, with exactly the same return and debit at S as on live trials. |
| 124, 125, 126 | Using a different reserve $g_*$ and blank stages $G'_i$, apply $F(H_i\mid g_*,G'_i)$ in order and move the stages to display G at 127. Read the same H, with no input from A or W. |

The active zero of H is a unit on rail 0. The appointment supplies the unit for either value, even when the incident slot was empty. Only the valid booked binary task treats such emptiness as a signal. For the later service alone, keep the early departure empty, disconnect the live sensing contact at 17, leave $P$ inert and park the first appointment. H and A stay blank. The neutral setting N then supplies the polarity.

At 65, R also has the late bits $z_0,z_1,c$ on the arrived bins. The closed third route leaves $c=0$. For each $j$ start $U_j=[m_j]$. In layer 65 apply $F(Z_j\mid U_{j0},U_{j1})$ for both $j$. In layers 66 and 67 let $C$ control the same exchange first for $j=0$ and then for $j=1$. At 68 each $U_j$ holds

$$
\widehat u_j=m_j\oplus z_j\oplus c .
$$

Both raw bins and decoded pairs remain. Even if all the earlier inputs of R are available to a different program, they supply no omitted path from S.

## A request after recovery

The chooser keeps two separately prepared pairs $[\alpha],[\beta]$ behind closed contacts, one at each of two sites. It holds one unaddressed request load. The off setting parks that same load. No chooser output leaves before 74.

1. In layer 71 put the booked load at the first contact, on input rail 0 of a blank pair. In 72 exchange the two rails controlled by the 1 rail of $[\alpha]$. They travel one edge to the second contact, arriving in 73 as $[\alpha]$ on a booked request.
2. In 73 exchange these two rails controlled by the 1 rail of $[\beta]$. This is the first meeting of the two influences. The request leaves in 74 as $[q]$ with $q=\alpha\oplus\beta$. An off request leaves both rails empty.
3. Each address line has six stages to its own sealed cell. At 80 cell $j$ applies $F(v_{j,1}\mid \text{incoming},\text{blank})$ controlled by the 1 rail of its stored $[v_j]$. Of the two outputs at 81, only path $v_j$ can carry the incoming unit. A cell without that unit sends nothing on either path. Both cell stores remain.
4. Each of the four address and value paths has fifteen stages to R. At 96 exactly $K_{q,v_q}$ is occupied on a booked delivery. Valid zero takes its own path. The four rails stay in R. They are the only input from the cells.

For each fixed complete source, R, cell and recovery prefix through 71 and each tape, all four control pairs are possible in the common program. Neither control can reach a clock, instruction store, cell or R before the stated contacts. The first pulse alone leaves both choices open as $\beta$ varies. Changing either input with the other fixed reverses the address. No precomputed joint command is read. For probability statements take the two controls independently fair and independent of tape and data. The resulting address is independent of the entire specified apparatus prefix. The complete deterministic initial state including **both** chooser stores does determine it. This is supplied freedom of the separated inputs. The anticipatory pin deliberately gives up independence at S.

## Comparison, act and final stock

| Layers | Local operation in R |
|---|---|
| 97–100 | In order $00,01,10,11$ apply $F(K_{jv}\mid B_2,Y_{jv})$ to four blank stages. Exactly one stage fills on booked delivery. With no return or no second booking all stay blank. |
| 101 | For each $j$ apply $F(U_{j1}\mid Y_{j0},Y_{j1})$. The occupied stage now has second index $d=\widehat u_q\oplus v_q$. |
| 102 | For each $d$ sort $(Y_{0d},Y_{1d})$ and move the two outputs to $D_d$ and an unused store. The unused stores are empty because there was at most one pulse. At 103 D is $[d]$ or blank. |
| 104, 105 | Apply $F(D_d\mid f,J_d)$ for $d=0,1$ with a fresh unit in $f$. This writes the comparison to blank final inputs J while preserving D. |
| 107–110 | In order $00,01,10,11$ for $(i,d)$ apply $F(A_i\mid J_d,O'_{i\oplus d})$. Only one polarity can enable its two exchanges and these address different output rails. The fixed neutral arm alone uses $N=[0]$ in place of A. |
| 111 | Move the staged outputs to the blank final actuator O at 112. Leave both actuators latched through 128. There is no further input to either. |

With both appointments, first service and a valid request, this yields one act at 24 and one at 112. The latter rail is $x\oplus\widehat u_q\oplus v_q$. The first actuator physically sets the polarity. The late-only task uses fixed polarity zero. Internal stages are separate from actuator ports. Their possible earlier fills are included in the history.

At cut 128 the transducer stores, raw and decoded late inputs, H, A, K, D, O and G keep their last values. N stays put. A reserve stays where it was if its transfer never occurred. The appointment units otherwise end in H and D. The action and reread units end in A, O and G on complete service. If no polarity transfers an occupied J it remains there. All link stages have drained. Write $w=z_0+z_1+c$ and let $t$ be 1 for a delivered request and 0 for one left in the chooser. The nominal final stocks are $2-w$ in S, $12+w+t$ in R, $3-t$ in the chooser and one in each cell. The sum is the original 19. This tracks occupancy only. There is no particle label or physical energy calibration.

## Fixed equipment

These are disjoint reserved channel counts, including idle positions. Every indicated local hold uses its own position for the whole indicated duration. No shift register is compressed into a single delayed slot.

| Region | Local positions | Additional link positions charged here | Total reserved | Initially occupied |
|---|---:|---:|---:|---:|
| S | 32 | 1 early and 3 late | 36 | 2 |
| R | 128 | 32 local supplier and 41 return | 201 | 12 |
| Chooser | 24 | 2 between controls and 12 to cells | 38 | 3 |
| Each cell | 16 | 30 return | 46 | 1 |

* S uses eight positions, spare, early store, inward store and three late bins. Remaining positions cover interception or idle space.
* R reserves 32 for $P$, the sending and receiving pairs of $T$, $E,L,V,W,M$, the first booking pair, its blank partner, H, $a,A'$, A and N. Another 48 cover three raw bins, four U rails, four K rails, the second booking pair, four Y rails, D and two sort residues, $f$, J, $O'$, O, $g_*$, $G'$ and G. The last 48 are empty traps or idle. The twelve initial units are in $P,T,L,V$, the two bookings, $a,N$, the two U pairs, $f,g_*$. Only the sending pair of $T$ starts loaded.
* The chooser uses four control rails, active, parked and delayed request stores and two contact pairs. Each cell uses two data rails and a pair for incoming and blank. Unused positions stay empty. The controls, pulse and two cell units were all charged at the start.

The fixed equipment also includes link endpoints and shutters at the specified times, one bank of co-located switches per site and one eight-bit phase counter per region, starting at zero and stopping at 128. For $n$ local pins allow up to $2n^2+n^3$ fixed contact options for wires, sorts and controlled exchanges. Only disjoint options operate at once. These are connections at the pins with no extra data stores. The two chooser sites have separate switches. No local contact bridges a link.

A concrete instruction budget for a region of $N$ total positions is 128 layers of $N$ pairs of 32-bit entries. An entry fits a three-bit role, two eight-bit local peer indices and a destination with three region bits and eight position bits. Fixed geometry restricts the destinations. The second entry permits the single advance pin at S, with identical choices before 41. Other entries can be duplicated. One table is loaded before each run, with copies of four fixed tape bits at S and R and one reserved advance pin at S. These read-only settings, wiring and counters are separate from mobile stock. They have no data write path or interregional output. The same update uses the local row at each tick on every arm. The preloaded settings supply no later intervention or uncharged mobile load.
