# SHEET-1 (I2) 
Laws (d=1, alphabet Z4, x'(n)=G(left,right)-x_before(n) mod 4):
 (a) REL  G=l+r (released rule);  (b) L4  G=s if s=l+r mod 4 is odd, 0 if s even (one table entry changed: s=2 -> 0, not 2);
 (c) RND  G=floor((l+r+1)/2) on representatives (rounded rule, 1-d analogue of SM 4.2).
Families of laws chosen by criterion: a lone cell must be able to rest (value v with 2v=0, G(v)=0) AND some value must travel. Smallest alphabet: q=4 (PROOFS).
Start: cloud = one value in Z4 on each of n sites of one sublattice class (n=6, all 4^6 clouds, exact counts), vacuum elsewhere. Every cloud counted.
Formation rule, fixed before scoring: at time T_f=60 both slices in the window |site|<=12 hold only even values, and not all are 0.
Assay: event = travelling carrier (value 1) from the left, present or absent; it leaves; 40 steps later cue carrier (value 1) from the left, present or absent.
 Read at one fixed place and time on the right. "Working": cue out-value differs between event/no event, both odd, and no odd value there without cue.
Predictions
 P1 REL: second difference (event x cue) is 0 for all clouds: 0 working.  P2 L4: formed clouds: the odd part must cancel: probability 1/2 times P(residue nonzero) ; I guess 1/2*(1-2^-6..2^-4).
 P3 L4: among formed, about 1/2 work at one fixed read-out place. Empty cloud (inactive control): 0. Single cell value 2 in vacuum (prebuilt): decided by position parity; works at one of two adjacent places.
 P4 RND: never settles (formation 0).
 P5 L4 step: single right carrier acts on rest pattern b as b'_n = sum_{j<=n+1} b_j, out value 1+2*sum b.
Controls (void if fail): reversibility of every law (run back to start exactly); REL additivity check; light-cone check (nothing beyond the cone).
Decision: "one-entry change makes working recorders from a generic cloud in blank surroundings" if working unconditional share >= 5 %.
