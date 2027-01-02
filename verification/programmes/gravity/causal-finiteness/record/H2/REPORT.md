# Lifetime information capacity, Bell tests and sustained observation (Investigator H2)

"Bits" are entropies to base 2. S is the CHSH value of a round. K1-K3 as in the common brief. A1 is not used.

## 1. Answer in five lines

1. The proposed bound is right, and it can be made stronger: average S <= 2 + 2B/N + (average signalling). It needs no assumption that the settings are independent of the hidden data.
2. Its real price is one hypothesis: no signal even for someone who holds **all** earlier records. Drop that and it fails completely.
3. For an observer with a memory of m bits, one finite hidden string of L bits, used again and again, gives S = 4 for ever and leaks at most m/L bit per round on average. So a finite horizon does **not** forbid Bell violations, not even for ever.
4. A horizon (K2) does not by itself give a finite lifetime supply. In a stationary world the supply is finite only if the observer's whole record repeats exactly. Otherwise it is infinite.
5. Nothing here is testable. The imported numbers are 10^91 to 10^123 rounds. If all 10^122 bits of the horizon count as hidden data, the energy available runs out before the budget does.

## 2. Results

| # | Statement | Hypotheses | Tag |
|---|---|---|---|
| 1 | Budget: H(hidden) >= sum over rounds of [information of the hidden data on the settings, given the records + (S-2-sig)/2] | finite entropy of all data that ever act (K3 as a *lifetime* supply); answers fixed by hidden data, records and settings | [Lean] `budget`, `info_nonneg` |
| 1' | Constant sharp; every mix of entropy and signalling is reached | - | [proof] |
| 2 | Wings that never compare records: sum (S-2) <= 8 H(hidden) | as 1, no-signalling only for each wing's own record; fair settings independent of the records | [proof]; constant 16/3 instead of 8 [numerical] |
| 3 | Reused string of L bits, memory of M values: at most log2 M bits predicted per period, for ever | bounded observer memory; K3 capacity >= L | [Lean] `leak` |
| 3' | An observer that stores any k-1 earlier rounds sees no signal in 2^(B/k) rounds with S = 4 | hidden seed of B bits | [proof], small cases [finite] |
| 3'' | With finitely many hidden values, one stored round and enough waiting always beats exact no-signalling | S > 2 after every record | [proof] |
| 4 | Stationary law: lifetime supply finite iff the record is exactly periodic on every run | stationary, finite alphabet | [proof] |
| 4' | Linear rule, uniform vacuum, convex region V: supply = [2|V| + (T-1) s] log2 q, s = sites of V with an outside neighbour | no horizon | [proof] from SM §4.1.2, checked for d=1 [finite] |
| 5 | n reset cycles with results from a set Y need carriers with at least |Y|^n states | reversible laboratory + carriers | [Lean] `cycles` |
| 6 | Closed reversible patch of C bits: facts recorded in two separate places at once have entropy <= C/2 | K3 as a closed system | [proof] |
| 7 | Orders of magnitude for our horizon | K2, K3, general relativity, semiclassical entropy: imported | [numerical] |

## 3. Statements and proofs

### 3.1 The budget
Every run has a hidden value Omega: all data other than the settings that ever influence the answers. a_t, b_t are the settings, q_t, r_t = +-1 the answers, P_t the list of all settings and answers of both wings before round t.
Assume: (i) Omega, P_t and the settings of round t fix q_t and r_t. (ii) After every record P_t that occurs, each of the four setting pairs has positive probability.
S_t(z) is the CHSH value computed from the observed conditional means after the record z. sig_t(z) is the sum of the four changes of a mean caused by the far setting: q at a=0, q at a=1, r at b=0, r at b=1. It lies between 0 and 8.

**Theorem 1.** H(Omega) >= sum_t { I(Omega; a_t b_t | P_t) + E[(S_t - 2 - sig_t)/2] }.

*Proof.* One round after a record z: for signs, |mean q - mean r| <= 1 - E and |mean q + mean r| <= 1 + E at each setting pair. Go round the four pairs from q to minus q. Each change of a far setting costs one term of sig.
So 2|mean q| <= 4 - S + sig **at each of the four setting pairs**. The rarer value of q thus has probability >= (S-2-sig)/4, and h(x) >= 2x gives H(q_t | P_t, settings) >= E(S_t-2-sig_t)/2.
Chain rule: I(Omega; P_{t+1}) - I(Omega; P_t) = I(Omega; settings | P_t) + H(answers | P_t, settings), because Omega leaves no doubt about the answers. Add the rounds; I(Omega; P_N) <= H(Omega). QED

**What each hypothesis does.**
- *Deterministic answers.* No loss: put all noise into Omega and count it.
- *One law for all settings.* **Not needed.** Main §3.3 assumes it. Here S and sig are the observed values, and any correlation of Omega with the settings only adds the first, non-negative term. The budget therefore also limits branch (b) of Main §3.3 (measurement dependence).
- *Do settings need fresh randomness?* The bound does not ask for any, only (ii). Is it counted? If settings come from outside and are independent of Omega, no. If they are produced from Omega, yes: fair settings cost 2 more bits per round. At 2 sqrt 2 a round then costs 2.414 bits instead of 0.414.
- *No-signalling given all earlier records.* Essential (3.3 below).

**Corollary.** If H(Omega) <= B0 + bN, the average S over N rounds is at most 2 + 2b + 2B0/N + (average sig). A stationary refresh of b bits per round thus allows S <= 2 + 2b.

**Sharpness.** Three kinds of rounds: PR box with a fresh fair sign (S,sig,H)=(4,0,1); q=1, r=(-1)^(ab): (4,2,0); constant answers: (2,0,0). Each has S = 2 + sig + 2H, so every mixture gives equality in the sum. Hidden entropy and signalling are exchanged at the fixed rate 1 bit : 2 units of sig.
If S and sig have the same value after *every* record, the cost per round rises to h((S-2-sig)/4), for example 0.736 bit at 2 sqrt 2.
With approximate no-signalling, each of the four probabilities shifted by at most eps, sig <= 8 eps. Hence (S-2)/2 - 4 eps bits per round.

**Readings for finite B.** After N rounds with N >> B at least one must hold: the average S has dropped to 2; or a holder of all records can signal (at S = 2 sqrt 2 one of the four means shifts by about 0.2); or some setting pair no longer occurs after the records, that is, the settings are fixed by them. A violation as such is not forbidden.

### 3.2 Wings that never compare notes
Main notes that no-signalling for each wing's own record is weaker and gives no bound for it. A bound still exists.
Assume only: the law of q_1..q_t given all settings up to t does not depend on b_1..b_t, likewise for r and a; the settings are fair coins independent of the earlier records.

**Theorem 2.** sum_t (S_t - 2) <= 8 H(Omega).

*Proof.* U = A's own record, V = B's own record. Let m_a(U) be the likelier value of q for setting a, with mean error x_a, and m'_b(V) likewise with error y_b. By hypothesis the error rates do not depend on the far setting.
The pair (U,V) is independent of the present settings, so m, m' form a local model: its value is <= 2. Replacing q r by m m' changes the mean at (a,b) by at most 2(x_a + y_b). Hence S <= 2 + 4(x_0+x_1+y_0+y_1).
2x <= h(x) gives x_0 + x_1 <= H(q_t | U, a_t), and the same for y. Over all rounds sum_t H(q_t | U_t, a_t) = H(q's | A's settings) = H(q's | all settings) <= H(Omega); the last step is the chain of 3.1. The same holds for r. QED

The factor 4 can be replaced by 8/3, not by 2.6 (linear programme, floating point), which gives 16/3 for 8. PR rounds show that at least 2 is needed. The best constant is open.
Use: a block of N tests done entirely outside each other's light cone needs a growing hidden entropy too, although the wings could not have exchanged records.

### 3.3 A small observer never sees the end of the budget
**Theorem 3.** Let x_1..x_L be independent fair bits held for ever by the hidden sector and used in turn: in round t, q = x and r = x (-1)^(ab) with x = x_(t mod L), as signs. Let an observer have at most M memory contents and update them in any way from what it sees.
Then in each period the information of its memory on the next bit, summed over the L rounds, is at most log2 M.

*Proof.* W is the memory at the start of the period, W_t its content before the use of x_t. W_t depends on W, on the bits already used in this period and on independent data. x_t is independent of the earlier bits of the period. So I(x_t; W_t) <= I(x_t; W | earlier bits), and the sum is I(all x; W) <= log2 M. QED (Lean: `leak`; independent data are handled by fixing their value.)

- S = 4 in every round, for ever, with L bits of hidden data. The mean shift that such an observer can produce or detect, averaged over rounds, is of order sqrt(2 ln 2 * m/L) at most (Pinsker), with m = log2 M.
- The bound m/L is reached: store m of the bits and wait one period.
- **This is where capacity enters the right way round.** OI's condition (C3), a hidden sector much larger than the observer, is what keeps the leak small. The relevant number is the ratio of capacities, not the lifetime.

**3' (exact silence for stored rounds).** Let P be a random polynomial of degree < k over the field with 2^n elements and x_t the last bit of P(t). Any k of the 2^n bits are independent and fair. So an observer that stores any k-1 earlier rounds predicts nothing in N = 2^(B/k) rounds, with B = kn hidden bits.
Compare Theorem 1: N <= B for someone who stores everything. This silence is for stored rounds only. An observer who accumulates the right parity (one bit, plus a clock and the rule) can predict a later round.

**3'' (exact silence cannot last).** Omega with n values gives at most 2^n different functions q_t at settings (0,0). Among more than 2^n rounds two have the same function; whoever stored the first knows the second, so S <= 2 + sig after that record. For S = 4 already n >= N+1 is needed, since the signs and the constant are orthonormal functions on n points.

### 3.4 Instantaneous and lifetime capacity
For a nearest-neighbour rule and a region V, let X_t be its content. Call H(X_1..X_T) the supply up to T.
- *Upper bounds.* Supply <= 2|V| log2 q + T * (number of outside neighbours of V) * log2 q. Supply <= entropy of all initial data in the backward cone of V, for all T together.
- *So it is finite* if the backward cones of all times together contain finitely many cells (a lattice form of K2 with a fixed set of cells), or if the whole patch is closed and finite.
- *It is infinite* for the linear rule in uniform surroundings: given the past, the new values at the s sites of V with an outside neighbour are uniform and independent (SM §4.1.2, proof), and the others are fixed. Hence the exact formula 4'. Capacity stays 2|V| log2 q. **A bounded capacity is thus compatible with an unbounded supply.**
- For the rounded rule I have no formula. Information does flow back there (N28/C1), so the rate may be smaller.

**Theorem 4.** Let X_1, X_2, ... be stationary with finitely many values. sup_T H(X_1..X_T) is finite iff the law sits on countably many exactly periodic sequences and has finite entropy.
*Proof.* If the supremum is finite, the law of the whole sequence is purely atomic: otherwise a non-atomic part would split into cells of arbitrarily small weight and the entropies would grow without bound. Its entropy is the supremum. The shift preserves the law, so the shift of an atom weighs at least as much as the atom.
Weights therefore do not fall along an orbit. With total weight 1 the orbit is finite and ends in a cycle, on which the weight is constant. An atom outside the cycle that is mapped into it would make the weight of its image too large. So every atom is periodic. The converse is clear. QED

*Meaning.* For a stationary observer "finite lifetime supply" and "everything that is ever observed repeats exactly" are the same statement. There is no third case.

### 3.5 Cosmology [imported: general relativity, semiclassical entropy, de Sitter temperature]
Flat model, H0 = 67.4, matter 0.315, for ever dominated by a constant:
- Event horizon now 16.7 Gly; everything that can ever arrive starts within 62.8 Gly (comoving). Light-borne entropy in it: about 4x10^90 bits, i.e. about 10^91 rounds at 2 sqrt 2.
- Horizon entropy 4.8x10^122 bits, i.e. 1.2x10^123 rounds. Elementary operations possible so far (energy x time): about 2x10^121.
- Horizon radiation: about 0.02 bit per Hubble time of 17.5 Gyr (geometric optics, two polarisations; crude, since the wavelength is as large as the horizon).

| | Picture 1: static patch, closed, finite, reversible | Picture 2: infinite outside, fresh inflow |
|---|---|---|
| Lifetime supply | at most about 10^122 bits; radiation is recycled | matter-borne part finite; radiation part unbounded |
| Long run | recurrence; Theorems 1 and 3 apply | no budget, but a tiny rate: 2b per round matters only for fewer than about one round per Hubble time |
| Not settled | whether the patch really is closed | whether new cells (new hidden data) appear as space grows |

The last cell is a hidden assumption. "Finite comoving volume" gives a finite supply only if no new cells are made. A rule on a fixed set of cells has none; expansion at a fixed cell size needs them.

*Energy.* All matter inside the event horizon can erase at most 2x10^122 bits at the horizon temperature, 0.4 of the horizon entropy. If one round erases at least one bit, N <= 0.4 B and 2 + 2B/N >= 7. The budget bound is then empty: above the algebraic limit 4. This is no accident: energy/temperature is bounded by the horizon entropy itself.
If instead only the 10^90 light-borne bits served as hidden data, the budget would end first, after 10^91 rounds. Its end is forced to be visible only to a holder of about 10^90 bits of records; how much a smaller observer sees depends on the hidden sector (Theorem 3).
**Testable? No.** No accessible number of rounds comes near, and finite supply predicts no deviation for small observers (Theorem 3).

### 3.6 Sustained observation
**Theorem 5.** A laboratory (states L) and blank carriers (states K, one known start) evolve reversibly in each cycle; the result y in Y can be read from the laboratory right after it is taken; the resets do not use y from elsewhere. If every list of n results can occur and the laboratory is back in one state after n cycles, then |Y|^n <= |K|. (Lean: `cycles`)
*Proof.* The final state fixes the last result: undo the reset, read, undo the measurement; and so on. The laboratory part is constant, so the carriers alone separate the |Y|^n lists. QED

- Same argument with entropies: n h <= F + M, with h bits of new result per cycle, F bits of carriers, M bits of memory not reset. **F counts every blank that ever arrives.** Finite blank supply means finitely many cycles; the capacity at one time does not enter.
- *Loophole:* if the source still holds y and takes part, the copy can be undone and no carrier is used (Main §4.1). Then the source is the record.
- *Compressed results.* The average S of N rounds needs four counts and four sums: at most 8 log2(N+1) bits at any one time. An exact count needs N+1 states, so log2(N+1) is necessary. Estimating S to error e with fixed confidence needs only about 1/e^2 rounds. **No N bits are held at any time.** They pass through: each used result must be exported or undone, so Theorem 5 still counts N h.
- **So the two halves of a Bell claim cost very different amounts.** "S = 2.8 on average" needs log N bits. "No signal given all earlier records" needs all records, of the order of B bits before the budget must show its end (special hidden sectors, such as one repeated sign, show it sooner).

**Theorem 6.** In a closed reversible patch with 2^C states, let two disjoint parts both determine Y at one time. Then 2 H(Y) <= C.
*Proof.* H(patch) <= H(part 1) + H(part 2 | Y) + H(rest) <= C - H(Y). The patch entropy is constant and at least H(Y). QED
With Y = all records of N rounds held twice: N <= C / (2 x bits per round). Hidden fresh data need high entropy, blank memory needs low entropy; both come from the same C.

### 3.7 Breadth: other statements in OI that need fresh supply
| Statement | Verdict |
|---|---|
| Any repeated unpredictable result (a plain quantum coin) | Same budget: H(answers given settings) <= H(Omega). Bell tests add only that predictability cannot be blamed on an unknown local cause [proof, by 3.1] |
| Process and intervention dilation (Main §3.4) | Finite horizon only: the hidden table needs at least the entropy of the process, the ledger one blank per step. In a patch of C bits a process of rate h is realised for at most C/h steps without reuse [proof] |
| Uniform state as one-time pad (SM §4.2) | One-time resource: a pad of L bits hides L bits. Reuse is safe only against small memory, as in Theorem 3 |
| Readiness budget (SM §4.1.3) | Departure is spent and not renewed in a closed patch; it is the F of Theorem 5 |
| Permanent hiding by a saturated port (Main §2.3 (c)) | Needs endless fresh inflow. By Theorem 4 it cannot hold for ever in a stationary closed finite patch |
| Memory (C4) | Needs no fresh supply: recycled hidden data suffice |

## 4. Negative results
- "Finite B bounds the average violation" is false without the all-records hypothesis: one sign (B = 1) gives S = 4 for ever to an observer without memory.
- K2 alone gives no finite supply; K3 at one time gives none either (4').
- Theorem 3 is an existence result. It needs a string that both wings read at the same time over any distance. No nearest-neighbour rule does that for wings outside the graph cone (Main §3.3, Corollary). It says nothing for H-Bell.

## 5. Assumptions
Omega must include all noise and all data that ever arrive. Finite sets of runs in the Lean statements. Theorem 1 needs every setting pair to occur after every record. Theorem 5 assumes that the source does not help in the reset. All of 3.5 is imported physics, and the patch entropy used there comes from gravity (K3); none of it may be used to derive gravity.
From memory, to be checked: trade-offs of signalling and randomness for one round (Hall; Kar and others); chain rules in randomness certification; the bounded-storage model of cryptography (Maurer). The one-round part of Theorem 1 is likely known. I have not seen the combination with embedded observers.

## 6. Meaning
- **For OI.** Main §3.3 can drop "one law for all settings" and gain the signalling term. The sentence that a completion with N microstates supports at most log2 N/(sqrt 2 - 1) rounds holds for a holder of all records only. The more useful form for OI is the ratio law: leak per round <= observer capacity / hidden capacity. It uses (C3) and no finite universe.
- **The gem.** The hypothesis that makes a finite supply bite is one that a small embedded observer cannot check. Incompleteness protects the violation instead of forbidding it [reading].
- **Part A (recurrence).** Theorem 4: a finite supply in a stationary world is the same as exact repetition.
- **Part C (area).** The inflow bound is surface x time, capacity is volume. Nothing here gives an area law for capacity.

## 7. Best next step
Give the observer a general update and ask for the smallest leak that any hidden sector of B bits can achieve against memory m when S stays at 2 sqrt 2. Theorem 3 gives m/B from above; an exact lower bound would turn (C3) into a quantitative condition. After that, find the best constant in Theorem 2 (between 2 and 16/3).

Files: `Budget.lean` (about 7 s with Mathlib), `check.py` (under 1 s), `lp_own.py`.
