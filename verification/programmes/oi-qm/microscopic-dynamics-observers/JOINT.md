# The wave that supplies a command

**A × B × C × D · #2096 · after comparison.** This is a single engineered world. It gives a concrete test of whether a propagating physical degree of freedom is read inside the model. The same construction explains why its apparent isolation is fragile.

## 1. Fix the law, change the material

Use the finite cubic token and packet law of [B §4](B/FIRST.md#4-one-reversible-world-with-an-actual-comparator), with **no change to its local instruction table**. Split the binary encoding of each site into fields, reserving the three q bits as separate coordinates. Pad each field individually and leave unused collision patterns fixed. Apply the disjoint transpositions in the report on well formed words with designated blank waste. The exchange, shifts and site permutation on the padded alphabet are bijections. In particular the collision C never changes q. If P is collision followed by transport, the actual law is

$$
X_{t+1}=P X_t\oplus P^{-1}X_t\oplus X_{t-1}.
$$

All six present neighbors can contribute. A present center input is unnecessary. This is a directional nonlinear generalization of the two-slot form, with an engineered finite site group. Time advances synchronously. It is **different from the selected scalar neighbor sum**. On arbitrary configurations each q bit satisfies

$$
q_{t+1}(x,y,z)=q_t(x,y,z-1)\oplus q_t(x,y,z+1)\oplus q_{t-1}(x,y,z).
$$

Consequently $D_t(x,y,z)=q_t(x,y,z)\oplus q_{t-1}(x,y,z+1)$ satisfies $D_{t+1}(x,y,z)=D_t(x,y,z-1)$. The ordinary integer count of these disagreements is an exactly conserved nonnegative extensive charge on every finite torus, with explicit unit-speed flux. Its reverse-direction counterpart also exists. It does not control the energy of the apparatus. Unlike a sector-only invariant this statement about D needs no assumption on the initial lag. We chose a coordinate split for the full-space proof. Any corresponding linear decoder preserving the XOR calculation also suffices.

Initialize the token plane, blank waste and lag exactly as in B. Thus $X_{-1}=P^{-1}X_0$ and by induction $X_t=P^t X_0$. Instead of three spatially independent q bits use two mutually independent iid fair fields (bits 1 and 2), independent of b, and give the least significant bit the following initial law, with b a separate doubly infinite sequence of independent fair bits. The q shifts then give

$$
q_t^{(0)}(x,y,z)=b(t-x+y-z)
$$

at every site. Its ordinary 0/1 value solves the normalized real equation in three dimensions, since three neighbors give each adjacent index. Its profile moves normally at $1/\sqrt3$ lattice units per tick. The microscopic cone speed along an axis is one. Its charge D on the graph is $b(i)\oplus b(i-2)$ for $i=t-x+y-z$. This is a structured diagonal scalar solution of the released binary stencil too. The actual q dynamics here use just the axial transport. A pulse is extended over an entire plane. It does not describe a finite body.

## 2. Which bits the apparatus actually reads

Use one triple centered at $(x,y,0)$ with L and R two steps below and above in the y coordinate. At material time zero the low bits along a line of fixed x on this plane are independent, so the $L,M,R$ role word still costs probability $1/32$. Infinitely many nonoverlapping trials on such a line give infinitely many operating triples almost surely. We claim no independence across the plane. Message motion, acknowledgment, shuttling clock, separated units, cleanup, and outgoing waste are unchanged because those parts of the proof of B are deterministic.

Write $\tau$ for the start of a read in actions, each two microscopic ticks. Define $b_i=b(2\tau-x+y+2i)$ relative to this start. The actual contacts in B/check.py use

| Contact | Signal value |
|---|---|
| Middle M loads H at the first read of a cycle | $b_0$ |
| Left L emits $a_i$ at local action i | $b_{i-1}$ |
| Right R loads the initial selector $R_0$ | $b_1$ |
| Right R chooses the new bit c at action $N+2$ of the first read | $b_{N+3}$ |

The selector sequence is $r_0,l_0,l_1,\dots$ with $r_0$ from the highest bit at M and $l_i$ from bit 1 at L. These are mutually independent fair inputs from separate carriers. The first change N of the selectors therefore has $\Pr(N>n)=2^{-n}$ for $n\ge0$, even given its starting value. No later part of b need be consulted to select N. The first read starts at action 3, so even the earliest b index used in this table follows the three role draws. At a command, $b_{N+3}$ is fresh relative to the earlier entries used by this triple. With N fixed by the stated variables, its index is strictly beyond every preceding one in the table. In particular the left stream used before the decision is behind it. The last extra left data are sent by action $N+3$ and use at most $b_{N+2}$. The next read starts at $N+6$ with earliest index $N+5$ in the old numbering. Induction using independent unused tails proves the claims at every read. This is local operational freshness relative to specified contacts.

The algebra at a selector change requires no stochastic assumption. Put $v_i=g_i+R_i H$, $g_i=g_{i-1}+a_{i-1}$ in bits. Then
$$
v_i+v_{i-1}+a_{i-1}=(R_i+R_{i-1})H=H.
$$
At the first success the command $H+c$ writes **that exact traveling bit c** in M by cancellation. At the next success R recovers c after a physical delay and returns the command that clears it. A countable intersection gives perpetual operation for every formed triple almost surely on the infinite preparation. The mean cycle is still $2(2+6)$ ticks per read times two, i.e. 32. No signal is loaded from outside after initialization. The receiving comparison, the read of q and the write are local dynamics. No global numerical readout by an analyst is required.

## 3. What the new preparation breaks

The initial H equals $a_1$ and $R_0=a_2$. R's physical site already sees $b_0$ in its gas **one action before** starting. Likewise the chosen c crosses M one action after the command and L two actions after. A sufficiently large earlier record can predict it. A change in a single entry of b alters an entire plane of the initial material. The matched isolated edit and the secrecy comparison for the original independent supply cannot be applied here. At a successful read the present operation is causal, while preparing the counterfactual signal requires nonlocal coordination.

Conversely, in this law the memory cannot affect q. The commands change matter and leave the carrier stream untouched. Restricting an experiment to the formed plane on the invariant graph, with the upper half-space initially free of apparatus and waste, still containing gas, gives an exact protection of *outgoing waste from return* because P never sends it back. This is a restriction on this particular supply, wiring and initial condition. The waste still encodes information at other sites. Nothing here constructs a second machine able to intercept the loaded carriers. The full two-slot rule has inverse and return paths. A trapped waste carrier on a ring or an apparatus placed in the outgoing stream changes the experiment. No permission is inferred for an observer to address arbitrary coordinates.

An initial version of the construction reassigned R's c input to bit 2 and used that bit for the plane wave. That additional wiring is unnecessary for acquisition and readback, as shown here. Preserving all independent-source statistics is a different problem. The new construction makes no claim of ideal filtering, fault tolerance, material repair, a positive total energy controlling the entire state, isotropy, quantum coherence or natural production of the required preparation.

**Status.** Level 3 for autonomous operation on a designed sector. The real wave supplies a choice to a physically functioning device. The wave itself is put in the initial data and the carrier is independently transported by design. The law gives no mechanism selecting that sector from typical free initial states. See `joint_check.py` for the microscopic and cross-condition controls.

## 4. What was checked

On a $12\times12\times48$ torus the two periodic profiles used in the control give command choices 0 and 1. The other two q bits use fixed test data and a seeded generator, with the local formation and selector choices specified in the script. The test uses the unchanged B collision, independently implements transport, checks the inverse and lag, and evaluates the integer wave stencil and both sides of the wall transport identity at each of 255,744 site updates per run. The counts were 4,608 and 3,456 respectively. The preview, command, receipt, recovery, clearing and return to readiness were checked at specified ticks. These are constructed finite paths. They do not test infinite independence, and the profile on the torus repeats.

[Signal.lean](Signal.lean) checks the graph recurrence from cancellation and the left inverse, the wall identity from the q equation, the prepared binary solution and its normalized integer stencil, and the comparison, write and recovery equalities given the forwarded values and selector changes. It does not derive the local table from first principles or formalize the token scheduling, probability space or causal availability of the contacts.

## 5. Review correction and stronger paired test

**Period alias.** In the 12-period examples, the first read starts at tick 6 and N is 2. The choice at tick 14 is entry 18 modulo 12, or 6. L already sends entry 6 as its first data bit. R gets this bit at tick 12 via the delayed slot. The original runs establish paths, **not equality of prior observations**. The table did not choose the command before the specified gate.

The independent reviewer supplied a [longer control](joint_pair.py) on a $30\times30\times60$ torus. Changing one entry changes 1,800 sites on the initial current slice, 1,800 **different** sites on the lag slice and 30 role assignments. The earlier 1,800 count reported only the independent current preparation. At residue $-x+y-z=18$ modulo 30 the current changes. At residue 19 the derived lag changes. The paired edit affects **3,600 distinct sites**. Both slots agree at every one of the 12,936 site-times in the cone ending at R on tick 13 and at all unit and spare sites up to then. At tick 14 R differs only in its incident bit c. Both commands, the delayed writes, clearing, leakage and restart were checked across 1,944,000 updates per path. The paired change remains a global preparation. This is stronger evidence for a real local command contact, without a local preparation claim.

**Which candidate is selected matters.** Fix a candidate center and a numbered first-kind read. Put $\phi(w)=-x+y-z$, $r=(x,y+2,0)$ and $J=T+\phi(r)$ at its decision tick T. The chosen bit is $b(J)$. Both slots at site w and time t involve indices at most $t+\phi(w)$ since $\phi$ changes by at most one per edge and the initial lag has the stated form. Throughout the cone ending at r on tick $T-1$ this bound is at most $J-1$. At fixed finite T the candidate's own formation and decision time only use earlier indices and independent upper fields. Condition separately at each T. Thus c stays fair for this prior cone on the infinite preparation. On the boundary of the cone ending at T itself there are copies.

Now also select a formed unit centered twelve y-steps farther along the same line. With $s=-x+y$ its right role requires $b(s+14)=1$. At the first read $N=1$ independently with probability one half and then $c=b(s+14)$. Otherwise the index is at least $s+16$ and c is fair. The conditional probability of one rises from **one half to three quarters**. In fact all raw roles across the plane determine the whole profile almost surely. Each line of fixed $y-x$ supplies repeated independent opportunities for L or R, which fix the corresponding b entry. No native collection mechanism for that entire log is known.

There are also earlier disclosures within the unit. In the first-kind read, packet 2 has H in its delayed slot and arrives before success if $N>2$, of probability $1/4$. At the beginning of action $N+5$ the lag at L's spare site still carries c in the gas. Local reset or secrecy in the original independent-carrier comparison cannot be inferred here.

**Additional finite checks.** [Schedules](joint_independent.py) use the B instruction table with independent timing expectations and test 512 center successes in 16,384 seven-site rows, 1,280 paired schedules, and 1,379,040 forward and reverse pairs on the stated valid domain. The reviewer's first extra selection test counted one M code instead of two. The corrected counts 4 and 12 preserve the ratio. [Padded words](joint_padded.py) give a concrete 47-bit implementation with two eight-bit token fields, two five-bit packet fields, three gas bits and 18 waste bits. Only active triples and valid reverses transpose. The script checks both directions of the disagreement identities and inverses on 179,200 off-graph updates, with an isolated effect from each of six neighbors. This is a sampled control. The earlier driver uses identifiers for encountered words only. Its 16-bit component identifiers do not represent all 172,380 possible saved triples.
