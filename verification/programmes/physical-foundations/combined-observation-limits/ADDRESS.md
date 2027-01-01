# One request at a movable address

**Why this extra experiment matters.** Requiring two simultaneous copies may be excessive. Instead send just one request. Along with the choice of old bit, specify **where** an answer must be available. Ask at either of two disjoint destinations with equal probability. Even let the last receiver examine its entire local microscopic state and use any decoder. Under the hypotheses below, the same half-unit price still follows. The original fixed question did not require this extra service.

## A consequence of affine evolution and the location of the recipient

Use the [paired encoding, material and dynamics](depth/writer/JOINT.md). The team picks one installation before the two fresh labels and the late request. The late request is independent of data, unknown auxiliary material and the chosen installation. Condition on its public settings and on any independent seeds. Every command carrier and reference that can interact with the data must still satisfy the readiness and pairing hypotheses on the full space. An offset may represent a translation, with no additional usable blank. Require one common **linear part** for the dynamics through an agreed delivery tick. This follows in particular when a fixed linear world accepts all programme and query pulses as additive data. Conditional on the independently chosen commands and independent public seeds, the received block at address i has form

$$
Z_{i,r}=L_i z+b_{i,r}.
$$

Here z includes the source and the unknown equipment, r specifies the requested bit and address, and the offset does not depend on z. An independent offset unknown to a reader can be granted for the upper bound. The same z law must work on all arms and both choices must have the same underlying map. The linear part may differ for installations chosen before the trial. It must agree across the late alternatives for each fixed installation. Any physical command carrier that supplies a known extra initial slot has to pass the same readiness test. For example a fully known pair could be used as a doubly clean blank. Changing the detector interactions, preparing correlated programme stock or using a data-dependent final location can invalidate this step. A request-controlled swap that sends the whole pair to either destination changes the map and can evade the bound. Query information must be available at the chosen endpoint by the cut if the actual decoder needs it. The model does not suppose that a future input influences an earlier state.

For a fixed address, compose any command-specific answer function with its offset. Its performance now depends on a function of $L_i z$ alone. No observer needs to run the other arm or to subtract anything. This is a mathematical comparison of the four laws. The two full blocks for **different** addresses have zero cross pairing. The two-register theorem now gives
$$
A_1+B_2\le 3/2,\qquad A_2+B_1\le3/2.
$$
Averaging proves $A+B\le3/2$ for an independent fair destination. Only one reply is due. Even a differently programmed decoder for each arm cannot help. [JointAccess.lateAddress](depth/writer/Joint.lean) proves the counting inequality for the four decoders, under the common pullback, cross and uniform-shift hypotheses. The offset reduction and physical interpretation are paper arguments.

The experiment must keep its addresses and delivery cut meaningful as the team grows. If the receiver is allowed to annex the other receiver's output block before being graded, or answer only in a prearranged central laboratory, cross compatibility can fail. Conversely earlier communication and all additional material acting by the stated global dynamics are already included. This is a restriction on **delivery**, not a theorem that no one ever possessed the data. Failure to deliver at the required place counts as error. See [three timing attacks](opposition/TIMING.md). Two disjoint locations on **different** ticks need not have compatible pulled-back readings. A physical request line also needs careful treatment. If a late pair $(R,0)$ arrives with R independently known to the decoder, copying X to it leaves Y intact. Broadcasting the two currents after a slot exchange and decoding with R exposes both bits. The conditioned preparation now has a doubly known pair.

## Exact location dependence with rich installations

Use mutually disjoint blocks and a fixed finite list of destinations. Let $u_i,v_i$ be their respective probabilities conditional on an X and a Y request. Set $a=2A-1,b=2B-1$ and keep the nonnegative quadrant. Each installation has a set S of ports where X is determined and a set T where Y is determined, since a bit there is either fixed or fair conditional on the entire block. No $i\in S,j\in T$ may be different. Either one set is empty or both sets are the same singleton. Thus the strengths lie in the downward closure of the convex hull of
$$
(1,0),\quad(0,1),\quad(u_i,v_i)\text{ for all }i .
$$

This is exact if the apparatus can broadcast either selected coordinate to all the addresses or move the entire pair to any single destination, the decoder knows the request and can inspect its designated full pair, and independent marked randomization and deliberate degradation are available. Broadcast uses the reciprocal copies of one coordinate into as many fresh current blanks as needed. Transport uses pair swaps. On a missed address guess. No information must cross between distinct endpoints after the cut. Richness and the ability to interpret a microscopic pair are extra conditions for the lower constructions. Without them keep the upper inclusion only. In this class
$$
\sup(A+B)=1+\tfrac12\max\{1,\max_i(u_i+v_i)\}.
$$

For the same address distribution on either request the loss equals $\min(1/2,1-\max_i u_i)$. A single certain destination costs nothing, and two equiprobable destinations cost half. For a distribution concentrating on one address as equipment grows the gap can vanish. That changes a fixed test. At most one extra vertex can be strictly above the diagonal $a+b=1$. [address.py](depth/writer/address.py) checks all crossed availability sets on one to four addresses with both probability vectors on the quarter grid. The theorem for arbitrary finite vectors uses the argument above.

## A direct control in the selected binary law

Consider the nearest-neighbour **linear** ring with at least seven sites, integer coordinates modulo its size. Write $(q_i(t),p_i(t))$ for current and previous. Site 0 contains $(X,Y)$ at tick zero. Use the same two exterior addresses $i=\pm1$ and delivery at tick two. A ready site has one specified zero slot and its other slot independently fair. All non-source sites have this form. Grant a choice between two prepared layouts before the trial.

* Make previous zero at $\pm1$ and current zero at $\pm2$. The previous slots at both recipients at tick two equal X.
* Make current zero at $\pm1,\pm3$ and previous zero at $\pm2$. The current slots at both recipients at tick two equal Y.

Indeed $p_i(2)=p_i(0)+q_{i-1}(0)+q_{i+1}(0)$ and
$$
q_i(2)=q_i(0)+q_{i-2}(0)+q_{i+2}(0)+p_{i-1}(0)+p_{i+1}(0)
$$
over the binary field. Choose the other unspecified current slots initially zero. Commit the two exterior field pairs at tick two, with no further access to the source. In this passive control the late challenge only selects a receipt to grade. An earlier cut at tick one excluding the source would be unjustified since the Y transfer can still depend on site 0 at that time. The designated coordinate is a physical data slot at each address. A reader can use the same prescribed coordinate for every request in its installation, ignoring the question and obtaining chance on the other bit. This demonstrates separate feasibility and sharpness at the level of **delivered fields**. The challenge can name which receipt to inspect without changing the field. Delivery does not depend on an exterior XOR. If a local challenge pulse is demanded, an independent additive offset can be used provided it leaves the displayed slot unchanged or is known to the specified reader. This does not demonstrate an active switch or a protected record that can be copied freely by a receiver inside the ring.

In the seven-site instance the calculation enumerates all $2^6$ ready-slot orientations and $2^8$ assignments per orientation. Four layouts give both addresses X, one gives both Y, none gives the two different bits at different addresses. The other layouts and individual hit counts are in [address.txt](depth/writer/address.txt). The initial layout choices and auditing of sites are supplied. If the orientation is fixed forever, separate perfection can fail. Changing **only** a programme pulse in an additive world cannot rotate the input row. These demonstrations are a test of a specified capability in the model, not the formation of a self-sufficient observer.

A removal control keeps two time slots and reversibility while dropping reciprocal adjacency. On two sites take $q'_0=p_0,q'_1=p_1+q_0,p'_i=q_i$. Start at $(X,Y),(0,h)$. The two currents at time two are X and Y for either value of h. This defeats the simultaneous common-current bound once spatial symmetry is lost. It does not promise every additional address service.

## Distinction from B's one-answer test

Here the two old bits occupy **one paired site**, the supply has one clean direction per auxiliary, and two locations are offered. [B](exploration/B/FIRST.md) also studied independent input channels under other preparations and an answer forced through one two-slot event with a fixed interpretation. There the obstruction is the inability of an affine word to act as a selector with only that output even when both signals have arrived. B's working addressed lanes and the bound here have different encodings, stock, admissible addresses and decoders. They are physically distinct requirements. Neither establishes which task OI requires.
