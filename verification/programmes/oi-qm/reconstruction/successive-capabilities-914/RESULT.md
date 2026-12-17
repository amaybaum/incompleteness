# B · What does one write guarantee before the choice?

**Admission record · 17 December 2026 UTC · Codex · F1 / WP-2**

**Disposition — stop at admission.** The proposed inequality holds in the supplied classical interface. Completing a partial matching and decoding two equally likely alternatives suffice, including against arbitrary merging writes. The admission rule required a stop if standard matching or fixed-code decoding settled the conjecture. No novelty claim or attribution of a cost to retaining the first record follows.

## Observable and resources

For #914 row 20, #1723 and #1973 M1, require perfect first service and two independent reads of the old label throughout cuts 1–6. Minimize the **mean failure of the one later act requested**, over all occupied bookings. Compare separate options from one committed state. No trial asks for both acts of the later menu.

Write $X=Z\times W$, $W=\{0,1\}\times R$, $N=|X|$, with finite $|Z|\ge2$ and $|R|\ge3$. Use $x=(z,b,r)$ uniformly. The two sources hold $z$ and $(b,r)$ independently and retain their values for a sealed reference. Freeze the whole independent program tape, including any private coins. This fixes the policy on each possible input and late observation. Almost every tape obeys the perfect service requirements on every start since the trial alphabet has finite full support.

* The blank holders have no prior $z$. Tick 1 copies $z$ into A and the first slot of B. A drives the first load to $z$ at 2 and has no timely return path. At 3 the second source delivers $(b,r)$ by guide $b$. The sole loading table has $N$ entries and maps $x$ to $E(x)=(z,b,f_{z,b}(r))$ in B's $N$ states. Both old slots read $z$ throughout, including on failed rows. At 3 the full B state determines the second value exactly iff every $f_{z,b}$ is injective for that installation. This uses the fixed-view pair test of MeasRec. Hidden tape variation would also require agreement across indistinguishable tapes. Mergers receive no blanket acquisition credit.
* At 4 fair independent $d,h$ are drawn independently of the entire past and tape. Paid lines supply $d$ to the reader and both tick-5 contacts. Only the contacts receive $h$. At 5 B becomes $y=P_{dh}E(x)$ and the reference becomes $T_{dh}x$. Both maps are supplied permutations preserving $z$. There is no other rewrite. At 6 the local response table $D_d(y)$ drives the second load, targeting $\pi_W T_{dh}x$. Verify against the reference only after the act is committed. No previous observation log, side channel through timing, helper, original source, extra recovery step or reference read augments that table's argument. Clock, paths, tables and reliable contacts are supplied throughout.
* Give each $(x,d,h)$ weight $1/(4N)$ on the fixed tape. The entries just described specify the joint history by pushforward. Each start and tape has identical pre-choice history for both future choices. Summing both orientations at fixed $x,d$ gives weight $1/(2N)$, then summing choices gives $1/N$. For any prefix sum the weights of all starts and branches giving that prefix, then integrate the tape law. Later outputs and verification contribute unit total conditional mass, including errors. Count silence, missing, extra, lost, late and wrong acts as failures. Reliable operations and a single timely table reply can avoid all but wrong replies. A valid blank certifies no vacancy.

## Decisive implication

Use rightmost-first composition. Put $A_d=P_{d0}^{-1}P_{d1}$ and $B_d=T_{d0}^{-1}T_{d1}$. For each **legal bijective** write $C$ define

$$
q(C)=\frac12\sum_{d=0}^1 d_H(A_d C,C B_d),\qquad
\Delta=\min_C q(C),
$$

with Hamming distance divided by $N$. The minimum exists, since this is a nonempty finite set containing the identity.

**Fixed bijection.** For fixed $d$ each delivered $y$ has exactly two equally weighted explanations, indexed once each by taking $x$ at orientation 1 and $u=C^{-1}A_d Cx$ at orientation 0. Indeed $P_{d1}Cx=P_{d0}Cu$. Their reference labels have the same $z$ as $y$, so the requested $W$ components agree exactly when $T_{d0}u=T_{d1}x$, equivalently $A_d Cx=C B_d x$. Each disagreement forces one failure among the two rows. Selecting the orientation-zero answer everywhere attains this minimum. Install the local table

$$
D_d(y)=\pi_W T_{d0}C^{-1}P_{d0}^{-1}y.
$$

Inverses only specify entries offline. No reverse path or observation of $h$ is used. Thus the best loss for $C$ is $q(C)/2$, and installing a minimizing $C$ gives $L_*\le\Delta/2$ with both first slots intact.

**Challenge by arbitrary encodings and guesses.** Let $L$ be the loss on this tape under any allowed $E,D$. Write $\delta=(N-|E(X)|)/N$. Even if orientation were given for the following count, at each *fixed* $d,h$ at most one member of each nonempty fibre of $E$ can succeed. The reader sees the same value on that fibre, while $T_{dh}$ is injective and all its outputs there have the same $z$. Hence their requested $W$ values are distinct. Consequently $L\ge\delta$.

Keep any one preimage per used word. Within each $(z,b)$ block the discarded inputs and unused words have equal size and all matches are allowed. Pair them arbitrarily. This gives **one** legal bijection $C$ changing exactly $\delta N$ rows, independent of $d,h$. Reuse the same responses, completing unused entries arbitrarily. For every unchanged input the delivered word, target and reply agree across installations on all four branches. On changed inputs the loss can rise by at most one per branch. Thus

$$
\frac{\Delta}{2}\le\frac{q(C)}2\le L(C,D)\le L+\delta\le2L.
$$

This comparison does not require a representative that wins simultaneously for several settings, or assume that a merging code is dominated by a bijection at equal loss. No special assignment problem remains. The bound holds tape by tape, hence for every mixture, including shared randomness. Finite deterministic tables suffice for a mean optimum. In total,

$$
\boxed{\Delta/4\le L_*\le\Delta/2}.
$$

At zero loss the fibre count forces a bijection on almost every tape and the paired rows force **both** equalities $A_d C=C B_d$ everywhere. Conversely one admissible simultaneous solution serves every start, choice and orientation exactly with the displayed decoder. Separate solutions for the two choices alone do not certify a common installation.

## Why the gate closes

The earlier evidence concerns selectable power (#1960), too few departure words (#1971), bracket-preserving transfers (#1975), exterior independence (#1976), a symbol committed before a line choice (#1977) and calibrated returns (#1978). H5's stored reader slots need separate delivery. None supplies this mechanism. MeasRec gives a test on supported fixed views and RecordUse.Service concerns a binary decision. Here the stronger-looking universal comparison reduces directly to the ordinary matching completion above and fixed-code decoding. That independent stop criterion applies even without an identical earlier theorem.

The first unsupported physical link is a common producer of the prepared sources, isolated bank write, clocked controls, matched hidden disturbance and timely acts with the asserted access boundary. Uniform weights, independence, local permutations, retention and the full table budget are additional assumptions. Equal orientation weights enter the paired loss. Holding $z$ and local injectivity justify the fibre count. Arbitrary in-bank writes permit completion. Only the local alphabets need be finite. No globally finite state, microscopic reversibility or microscopic linearity enters. Classical probabilities add over branches. There is no inference of amplitude addition, serial amplitude composition, phase selection, Born weights, a complete operational qubit or a proper OI regime.

**Left untested by the stop.** No discriminating contact family or separate advance installations were investigated. The old-slot release, separate cross-bank relaxation, matched escapes, disabled write, paid diversion, substitutions at the two loads and tests for actual leakage or recovery remain unexamined. The identical-observations calibration challenge is open. The formula takes the permutations as given and does not establish their identifiability. Neither physical causal use nor a retention penalty has been established. No trials, formalization or premise change. Measurement sourcing remains **NOT PASSED**. P-C remains unresolved. F2-B stays deferred.
