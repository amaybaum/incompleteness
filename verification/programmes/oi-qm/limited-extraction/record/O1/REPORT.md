# O1: an observer whose memory cells are never fully known
## Answers first
1. **Yes, with one real limitation.** One finite, uniform, local, one-to-one law (16 states per cell) runs a machine that records,
   holds, lets a later event depend non-additively on the record, kicks the world and renews itself, for any number of runs, with
   every fresh cell half known: x known, p uniform and unknown to everybody. PROVED for any number of runs; ALL 4^10 local cases of one run.
2. **Something about each carrier stays out of reach of every kept-and-copied transcript.** Each carrier has a "fine" pair (2 bits).
   For any two separate regions A,B, at any time, after any contacts this law offers: I_A + I_B <= 2 bits per carrier; so whatever is
   held in two places carries at most 1 of the 2 bits. PROVED, any number of insiders, contacts, times. The insiders are run by the law itself.
3. **The limitation.** What steers decisions (the coarse bits) and what is protected (the fine bits) are different parts of the same cell.
   In this law a fine bit can NEVER change a coarse bit (PROVED). A coarse record decides which fine question is asked;
   the fine answer is only stored, or added to other fine bits. The coarse bits of a carrier are unprotected.
4. **Negative results.** (a) Cells with one digit per half (2x2 states): once the law offers products, three contacts copy x and leave p untouched:
   no protection, although all supplies are half unknown. (b) Adding a contact that lets the protected bit steer a freely
   copyable event breaks the balance in 2. (c) With real-number cells and a smooth law the protected quantity itself may steer and exact double copying is impossible,
   but where the law offers stretching the limit fails at every finite precision, exponentially fast.
5. **Attacks that win:** carriers prepared equally, or a partner correlated with the source, or supplies whose unknown half is
   known to the insider. A price for this is proved: d missing bits of ignorance buy at most d extra bits of transcript.
6. The protected amount grows only in proportion to the number of carriers, not faster. Nothing here arises by itself.

## The machine
**Cell** (x,p), x and p in Z_4. Write x = xc+2xf, p = pc+2pf (c coarse, f fine).
**Contact rule ("write with kick")** for any integer polynomial f of other cells' values: x_y += f(x_1..x_m), and p_j -= (df/dx_j)*p_y.
Any contact is this or the same after a quarter turn (x,p)->(p,-x). One-to-one: subtract in reverse order.
**Site** = 7 slots. g (program, stays), M (memory, stays), R,E,Z (tokens), C (carrier): move right 1 site/step. F (supply): moves left.
**One law, every site, every step**, in this order, then the streams move (`law.py`):
 1. record:  x_M += g R x_C^2           (x^2 mod 4 = coarse bit of x)
 2. read x:  x_F += g E (1-x_M^2) x_C   and read p: x_F += g E x_M^2 p_C   (kicks: p_C, resp. x_C, shifts by p_F)
 3. renew if gZ=1: M += cF, F -= cM, M += cF with c=gZ (M gets the fresh cell, F carries -M away).
**Layout/timing**: x_g=1 at the machine, 0 elsewhere; x_M=0. x_R=1 with carrier 1 at time t; x_E=1 with carrier 2 at t+h; x_Z=1 at
 t+h+1; all other tokens 0; fresh F cells x=0 at t+h, t+h+1. h>=1 is freely chosen each run.
**Task list**: (a) xc of carrier 1 goes into M; (b) stays h steps; (c) decides whether x or p of carrier 2 is written into the report cell F
 and which half of carrier 2 is kicked; (d) that kick is uniform over 4 values; (e) M is swapped for a fresh cell.
**Any number of runs, PROVED.** With x_g=1, x_M=0 at the start and the layout above: after 1, x_M = s = xc(C1) exactly. While tokens are 0
 every added term on x_M is 0, so it holds. At E: s=0 only the first read acts, x_F = x_C2; s=1 only the second, x_F = p_C2.
 At Z: x_M = 0 again and x_F = -s leaves. x_g and token x are never changed (nothing is ever written on them). No p value of M, F, g, R, E, Z
 entered. So the same start condition holds again for the next run, whatever all these p are. Induction.
**Checks** (`t1.py`,`t2.py`): every shear one-to-one, ALL states (4^8 to 4^10). One run, ALL 4^10 = 1,048,576 settings of the values involved (R,E shared one p each with
 idle cells): 0 errors in record, hold, answer, renewal, program; kick uniform. Lattice of 2600 sites, 300 runs, h=1..8: 0 errors (CALCULATED).
**Control, decision removed** (reads ignore M): the answer no longer follows the record; wrong in 393,216 of 1,048,576 cases. (c) fails as required.

## The limit (PROVED)
**Lemma 1 (fine bits move additively, steered by coarse bits).** Write the state z = c + 2w, w mod 2. Each law step T is an integer polynomial map,
 so T(c+2w) = T(c) + 2 DT(c) w mod 4 (second-order terms carry 4). Hence T(z) mod 2 depends on c only: **fine never influences coarse**.
 For fixed c, w moves by the matrix D = DT(c) mod 2. A write-with-kick preserves the pairing <w,w'> = sum(xf pf' - pf xf') : it is the polynomial
 change x -> X(x), p -> (DX^T)^(-1) p, for which D^T J D = J identically; quarter turns and moves also preserve J. So D always does.
**Start.** Give all insiders every coarse bit of every cell. Fine: n carriers uniform (2n bits, w); on the other cells a known set K of fine
 combinations with zero mutual pairing (here K = all xf of supplies, memory, program, tokens); everything not fixed by K uniform.
**Theorem 2.** For separate regions A,B at any later time, I(w;A)+I(w;B) <= 2n bits. If each non-carrier cell has one known fine half and A,B together are
 everything, equality holds. So a transcript N that can be read from A and also from B has I(N;w) <= n.
 Proof. Express final fine values as initial combinations. Region A gives a space A* of combinations, B gives B*; pairing(A*,B*)=0 as the cells are
 separate and D preserves the pairing. A learns about w exactly those r (combinations of carrier bits) with r+k in A* for some k in span K: a combination containing an unknown
 uniform bit says nothing. Let R_A be this set; uniformity gives I(w;A) = dim R_A. For r in R_A, r' in R_B: 0 = <r+k, r'+k'> = <r,r'>, since carrier cells and K
 cells are different and K pairs to zero. So R_B lies in the pairing-complement of R_A in a 2n-dimensional space: dim R_A + dim R_B <= 2n.
 Equality: N cells, dim K = N-n, K^o = K+W, A*^o = B*. dim R_A = dim(A* & K^o) - dim(A* & K) = 2N - dim B* - dim K + dim(B* & K) - dim(A* & K).
 Add the same for B: 4N - 2N - 2(N-n) = 2n. Last claim: I(N;w) <= min(I_A,I_B) <= n. QED
**Theorem 3 (price of better-known or correlated supplies).** If the joint law of (w, all supposedly unknown fine bits) misses d bits of full uniformity,
 for any reason (bias, correlation with the source, a friend's knowledge), then I_A+I_B <= 2n+2d and I(N;w) <= n+d.
 Proof. Same linear maps. H(a) <= its uniform value; an affine map of rank r on m bits of entropy >= m-d keeps >= r-d; apply this to (a,w); H(w)<=2n.
 Hence I_A <= dim R_A + d. QED (d counts all cells used, so the bound weakens with the number of tampered cells.)
**Same proof elsewhere:** Z_{q^2} for any prime q (coarse digit / fine digit). For Z_{q^k} put the lower ceil(k/2) digits as coarse.

## Attackers
- *Every contact, repeated contact, undoing, late second observer, adaptive (coarse) choice, waste coming back*: all are steps of the same law, so Theorem 2 covers them.
- *Two observers apart who compare*: jointly still <= n in kept-and-copied form. One region may hold both fine bits (it catches
  the carrier, or reunites carrier 2 with its report cell), but then everything outside has exactly 0 bits about it. If the carrier leaves, it still
  contains the half that was read, so all the rest of the world together has at most 1 bit (exactly 1).
- *Late usefulness*: xf and pf can each be answered with certainty if asked alone after the wait (xf+pf too, if the law also offers x+=p inside a cell; Theorem 2 allows it); an early kept-and-copied transcript has 1 bit of the 2.
- *Checks* (`t3.py`): direct counting of all 64 fine settings, 400 random circuits of 5-39 contacts, 5 cells, all 32 splits: max I_A+I_B = 2.0000, never both sides > 1.
  (`t4.py`) the actual lattice law on a ring of 12 sites (waste returns), 2, 4 and 12 machine sites, 96 splits: always exactly 2 per carrier. CALCULATED.
- **Controls that broke, as they must**: supplies fully known: sum up to 4.0 (95% of circuits above 2; in 92 of 150 both sides > 1 bit).
  Equal preparation of two carriers: up to 4.0 (89%): read x from one and p from the other. Lattice with p known: 22 of 24 splits above 2.
- So the protection is per independently prepared carrier, not for a preparation U repeated on many carriers.

## Supply bill per run
| item | amount |
|---|---|
| fresh cells used | 2 (one to receive the report, one to renew M) |
| known in them | x: 2 bits each, 4 in total. Needed for function: x only |
| unknown in them | p: 2 bits each, to everyone. The limit needs only the fine bit pf; pc may be public |
| fully known cells | 0. But single known bits ARE needed: the memory's coarse supply is a clean bit. K runs need at least K such bits (known lemma, r=1) |
| thrown away | 1 cell (old record -s, and p_M with all kicks), plus the report if not kept |
| tokens | 3(h+2) cells pass per run, x unchanged, p collects kicks; reusable as a clock, not used up |
| program cell | reused for ever; its p collects kicks and is never needed |
**If waste returns as supply**: function fails, limit does not. Rings of 40 / 200 sites, 150 runs (tokens put in by hand there): 102 / 55 wrong answers, first in run 9 / 28 (CALCULATED).
 A finite ring therefore runs only while clean x lasts.

## No-go results, with their class
**4a. One-digit cells (PROVED, ALL 16 cases).** Cells (x,p) in Z_2^2, law offering y+=x and y+=xz with kicks. Helpers with x=0, p unknown:
 z+=x; y+=xz; z-=x. Result: y=x, helper x back to 0, and p_x changed by -(z+x)p_y = -2x p_y = 0. A perfect copy with no trace on the carrier;
 then p can be read as well. Reason: x^2=x while its derivative 2x is 0. In Z_4 the same three contacts copy only the coarse bit.
 For prime q use x^q = x. So "half unknown + canonical kicks" is not by itself a protection; the second digit is what saves it.
**4b. Protected bit steering a copyable event.** Assume: one-to-one law, offers the contacts above, plus one contact that writes a carrier's xf into some cell's coarse x, with any kicks.
 Then x_y += x^4 (= coarse bit; kick 4x^3 p_y = 0; built from two squares and a helper) copies it to y with no trace. All cells but y are still a one-to-one image of their start, so
 they give 2 bits, y gives 1: sum 3 > 2. PROVED. Not proved: that both bits can then be copied twice; that happens if the kick on pf comes from a readable cell.
**4c. Smooth real cells.** Assume: finitely many cells touched, smooth law keeping the bracket {x,p}=1; supplies x=k exactly known, p unknown on an interval.
 Claim: no separate A,B with x_0=F(a), p_0=G(b), F,G smooth, on an open set of allowed starts. Proof: extend X=F(a), P=G(b) to all starts; {X,P}=0. On the set k=k0: X=x_0+sum(k_i-k0_i)u_i,
 P=p_0+sum(k_i-k0_i)v_i, so there {X,P} = 1+0 (k's commute with each other, x_0, p_0). Contradiction. QED Here x_0 itself may steer (e.g. x_y += x_0 x_a x_b).
 But if the law offers single-cell shears x+=ap, p+=bx, they compose to x->Lx, p->p/L; the known x=0 stays 0 and the kick shrinks to size 1/L, L exponential in the number of steps.
 So both halves are copied to any precision. An honest limit there needs supplies blurred in both halves.

## Growth (6) and self-formation (7)
- n carriers: 2n fine bits, copied transcript <= n, so at least n stay out: linear in cells and never more than the cells' own content (trivial bound). For k-digit halves at least
  floor(k/2) log q per carrier. Only the NUMBER of late questions grows fast: each of the 2^(2n)-1 fine combinations is answerable alone (with that same extra contact), a copied transcript settles at most 2^n - 1 of them.
- The uniform random start is unchanged by any one-to-one law, and there no x is known, so no record forms. Demanding the exact pattern costs 6(h+2)+4 bits of
  specified x per run, plus 4 once; its chance in a random start falls exponentially with the number of runs. Program, tokens and clean x were all placed by hand.

## Open
- A finite law where the protected quantity itself steers a robust event and the copied-transcript bound survives. 4b excludes it only for the balance I_A+I_B, given the listed contacts.
- Smooth cells with blurred supplies: GUESS that the product of the two errors stays above a constant times the blur area.
- Whether two-digit cells have any physical reason. The split was designed; the fine part is a known additive "half-knowledge" model (Spekkens-type, from memory), and the smooth argument
  resembles Fenyes' no-cloning in classical mechanics (from memory). New to me: both sides come from ONE law through carry-free arithmetic mod 4.
- No comparison with quantum theory was used; nothing here bears on Bell-type correlations.

## Put in by hand
Z_4 arithmetic and the kick rule; the seven slots and the order inside a step; flat line, synchronous steps, one speed; program cell; token timing (clock); supply stream with x=0 and p uniform,
independent of the carriers and unknown to all; independent carriers; infinite line or one-way waste for long function; finitely many states per cell (not in 4c); one-to-one law.
Used processor time: 30 s of 140. Files: law.py, t1-t4.py, SHEET-1.md (hashed first). The first run of t2.py was cut off at its time limit; the lattice test was then shortened
(20000 sites/2000 runs to 2600/300). Equal preparations worked out as expected in the sheet.
