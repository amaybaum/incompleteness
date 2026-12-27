# VERDICT5, critic K1 (K5.1 to K5.4; folder C4)
OWN5.md was fixed before C4 was opened. Checks: chk5.py. C4.lean recompiled: no sorry, no added axioms.

| | Verdict | Reason / corrected wording | Layer | Known? (memory) |
|---|---|---|---|---|
| K5.1 | CONFIRMED WITH CHANGE | Two proofs agree (mine expands R_u in A's three coordinates; C4 compares genuine mixtures). I couldn't break it. The premises need four additions, below. V = average of the two mean lengths | paper; Lean only the CHSH algebra | qubit case yes; disc plus arbitrary device: don't know. Kin to one-sided device-independent (steering) tests |
| K5.2 | CONFIRMED | "Deficit" must mean 1-\|z\|. \|x\|<=sqrt(2 delta), concavity, average over w+ and w-. 2000 noisy real-qubit instances: no violation of the bound | paper; numeric support | don't know |
| K5.3 | CONFIRMED | Without U: read-and-copy. Without W: toy bits with x,y,z all readable (L,R,U hold, Bell-local). Without L, simplest example (mine): A a real qubit, device readable only in Z, undoing returns (Z1, -YY). V=1, R and U hold, h_± are constant, the only useful record is e, S<=2 | paper | - |
| K5.4 | CONFIRMED | Silence is linear in the split. World: uniform hidden direction, sign records: S=4 checked. It lacks W given records; it isn't claimed to satisfy R or U | paper; coin in Lean | in spirit |

## C4's proof line by line
1. Same average state, so <Ze>=1 in both w±, xi_+=-xi_-: correct.
2. D_±: replace A by a fresh a_i beside the device state conditioned on Z=±. Averages give a_i x r_i; a_i extreme: correct. This REQUIRES that such products are possible inputs of R_u.
3. Both sides have total weight 3/2; I recomputed beta, zeta, xi: 3/2 beta, zeta, xi_+/2 on each side. V=[xi_+(h_+)-xi_+(h_-)]/2: correct. No coin needed.
4. Correct. If the lengths differ, take the sign whose length is at least the average.
5. Correct, needs the disc also given records.

## Hidden premises (add them)
- **H1 Fresh carrier.** An A' of the same kind, independent of everything earlier, can be put beside a USED device; the pair is then the product a x sigma for every conditional device state sigma, and R_u acts on it as on any pair state.
- **H2 Three members.** While the first A is away and still correlated with B, R_u on (A',B) acts on each conditional device state separately and leaves the first A alone. The theorem is formulated for pairs, but g is a three-member experiment. Without H2 h_± isn't a device record.
- **H3** Mixtures are respected also for conditional states.
- **H4** X_t is a reading of A alone. If X_t means "wait, then read", device B must be readable at its own time while A waits. No rotation of a correlated pair state is needed, so my objection to R1's follow-on does NOT apply here.

## Shared noise
Excluded, but not by silence alone. If the click of h also uses noise from the first A's outcome, then either the noise is part of B's conditional state (allowed, and counted in E[Xh]) or the click depends on more than sigma, against H1/H2. If A' itself carried the noise, a x sigma wouldn't be a product, against H1. So the excluding premise is H1+H2, now only half visible in U ("also to a fresh A"). It must be written out: this is the theorem's independence assumption, next to free choice of settings.

## The main limitation: W and L together don't describe real matter
- An ordinary qubit has THREE numbers: W fails. A real qubit obeys W but its pairs violate L (YY). By K1.22, discs with L admit no reversible interaction at all. So the premises hold together only for a cut-down description in which T and R_u are maps A->pair->A, not motions of a pair (C4 says this in part, P4). C4's phrase "or ball section" hides a real change:
- **For a ball the construction gives less.** Then V=<X f1>+<Y f3>, where f1,f3 come from fresh A in ±x, ±y. The better of the two is only guaranteed V/2, so
     CHSH >= 2 sqrt(1+V^2/4), still > 2 for every V>0; at V=1: sqrt5 = 2.236, not 2 sqrt2.
  Example: a coin between the undoings with X_out=XX and X_out=-YY restores a1,a2 and has V=1, yet each constructed record has strength 1/2. (The state itself reaches 2sqrt2 with another device record; for an ARBITRARY device nothing guarantees that this record is available.) Upper bound 2sqrt2 unchanged.
  Hence "V=1: exactly 2sqrt2" is a statement about discs, not about ordinary qubits. State the ball version beside it.

## Which premise contains entanglement already?
U on x_± together with R. With W's equality of the two mixtures this already forces a non-divided pair state (K1.11). L and W turn it into a Bell violation: L makes the undoing an ordinary bilinear function of local data, so half of it can be moved to the device as a record. W given records supplies the upper bound; it is the click rule for A, assumed and passed on to the device (C4 says so correctly).

## What is new against Richens, Selby, Al-Safi (from memory)
Theirs: a theory with a classical limit through decoherence must contain entangled states; no Bell violation, no number, whole-theory assumptions. Here: one carrier, one arbitrary device, one undoable record; the visibility V fixes a lower bound for a Bell value, with errors, and an upper bound. Non-divided doesn't in general imply Bell violation, so this step is a genuine addition. Not new: the qubit relation between restored fringe and 2sqrt(1+V^2).

## Most serious objection
The theorem converts preserved coherence of one carrier into a Bell value. It doesn't explain why a record can be undone, nor why A has two (or three) numbers even given all records. The second is the quantum click rule. "Quantum reconstruction from inside observation" would overstate it; "undoability of records, for round carriers and locally determined pairs, is quantitatively incompatible with local hidden descriptions" is exact.

## Label
SUFFICIENCY for CHSH>2 (lower bound); NECESSITY for the bound 2sqrt2. No enforcement, no uniqueness, no representation of the pair. Paper proof; call it "checked by one independent critic", not "verified in Lean".
