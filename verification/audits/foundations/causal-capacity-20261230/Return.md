# C. Sustained use of records and visible return

**Goal link.** For #2136 C, test the inference from repeated observation to the observable near-return condition of Main §2.3. The decisive case has a physical write, a later comparison and an action. It also has a one-bit history effect at every positive order. The conclusion concerns rooted transition matrices, which compare visible states at one later time for different initial visible states.

## C1. Replace the passive shift with an active observer

A fixed junction on an infinite line receives one pair of bits $(b,u)$ each tick from the left and sends a pair to the right. Both wires shift one place. The two visible bits are sample $x$ and change flag $d$. A hidden latch in the junction holds $h$. The local rule is

$$
(x',d')=(b,h\oplus x),\qquad h'=x,\qquad
\text{out}=(d,u\oplus d).
$$

The junction and latch form one cell with distinct registers. Given the new values and output $(e,f)$, the old values are $x=h'$, $h=d'\oplus h'$, $d=e$, $b=x'$, $u=f\oplus e$. This fixed finite-range update is globally reversible. Every finite observation interval reads only a finite input segment. Changing a stored sample at tick $t$ while fixing later inputs flips the flag at $t+2$ and the target delivered at $t+3$. This is a relative flip of an arbitrary target. No initialized blank tape is required.

**Check.** `Return.lean` proves both inverse identities, the sample, comparison and target formulas, and target sensitivity. The apparatus operates indefinitely with supplied input wires. Its formation and the physical cost of the wires remain open.

## C2. Test recurring registration and actual history readback

Use independent fair bits on all registers and wires. This law is invariant because the local gate permutes five fair bits independently of the other sites. Every tick supplies a fresh fair sample. Changes occur infinitely often with probability one, since any fixed eventual constant tail has probability zero.

For every $t\ge1$,

$$
d_{t+1}=x_{t-1}\oplus x_t.
$$

Conditioning on the visible present $(x_t,d_t)$ leaves $x_{t-1}=h_t$ fair. Both previous sample values occur at every endpoint. Indeed $(h_{t-1},x_{t-1},b_{t-1})\mapsto(x_t,d_t,h_t)$ is bijective. The preceding visible record fixes $x_{t-1}$. The two pasts give disjoint next-flag laws. The new sample stays independent, so the conditional information in Main §3.4 is exactly one bit at every such order. This realizes C4 and structural retention. No slow mixing premise is used.

**Check.** Lean proves the context bijection and delayed readback identities. The invariant-law, conditional entropy and almost-sure assertions are paper arguments.

## C3. Test near-return and divisibility

Fix any initial visible pair and use the same independent fair hidden prior for all four roots. At times 1 and 2 the visible pairs are $(b_0,h_0\oplus x_0)$ and $(b_1,x_0\oplus b_0)$. For $t\ge3$ they are $(b_{t-1},b_{t-3}\oplus b_{t-2})$. Each pair is uniform for every root. Thus $\Gamma_0=I$ and $\Gamma_t=J$ at every positive time, where $J$ has all entries $1/4$. The rooted family is P-divisible since $J^2=J$. For every pair at positive overlap time the shared-column mass is $1/4$ and the sum of later return errors is $3/2$. Main's near-return test fails at every later time.

**Check.** Lean proves the three formulas, the invertible fair-bit mask and exact agreement from tick 3 for any two worlds sharing the input tape. Matrix and probability calculations are on paper. A single-time marginal loses the root sample immediately. The joint record at ticks 1 and 2 still recovers $x_0=d_2\oplus x_1$ exactly (`recover`). The outgoing wire carries $d_0$. No claim of global information destruction follows.

## C4. Pressure tests and sharp prior dependence

1. **Change the preparation.** Keep all bits independent with $q=\Pr(h_0=1)$, $p=\Pr(b_0=1)$, and the remaining tape fair. The same rule is P-divisible exactly when

   $$
   |1-2p|\le |1-2q|.
   $$

   For roots differing in sample, the two row distances in total variation at ticks 1 and 2 are respectively $|1-2q|$ and $|1-2p|$. A stochastic postprocessing cannot increase them. Conversely, discard the first sample, generate a fresh fair sample, and independently flip the first flag with probability $[1-(1-2p)/(1-2q)]/2$. This lies in $[0,1]$ under the inequality and reproduces the second row law. When $q=1/2$ the inequality forces $p=1/2$ and a fresh fair flag suffices. From time 3 on, all rows coincide, so a constant channel suffices. In particular an arbitrarily small bias of the first input breaks divisibility at $q=1/2$ while later readback persists. This classification is a paper proof.
2. **Enlarge the observer.** Reading the hidden latch reveals $x_{t-1}$ immediately. The stated one-bit history effect disappears for that enlarged register under the fair law. Partition choice matters.
3. **Close the wires.** Connect output to input through a finite delay. The inverse gate still works, but the system is now a finite permutation with an exact common period. The first-step non-permutation under fair hidden inputs and later identity force indivisibility by contraction. A finite observation window before feedback misses this distinction.

**Verdict.** Even stationary, reversible, locally finite dynamics with sustained causal use and maximal binary readback do not force rooted near-return or P-indivisibility. A finite closed reversible implementation guarantees a common return. More generally, a later increase of even one pair's visible total variation rules out divisibility without requiring a global recurrence. This result concerns the constructed junction only. It does not assert that the selected OI wave rule implements it.
