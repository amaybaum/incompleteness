# Notes: capacity limit and far force (stopped early on new steering)

Nothing here was computed, checked in Lean or attacked by a second reader. Everything is a plan or a paper sketch. "Memory" = literature not looked up.

## Part 1, capacity
- **Simulation bound** [sketch]. If each new cell value reads at most r cells (also by pointers, so also along state-dependent long edges), a world of V cells and T ticks is reproduced with r*V*T reads from one sample of its start. It needs the start to be independent of the circuit. Sampling the start itself is free only if the start is given as advice.
- **What OI gives up** [reading, Main 3.3]. OI keeps independence of start and settings as a posit and gives up geometric reach (long edges, open hypothesis H-Bell). So the bound survives, but V is every cell connected by edges, not the laboratory.
- **Consequence for P4A D2** [sketch]. The 1 m^3 figure (2^502) also needs the premise that no outside cell helps: strict reach plus free start is what Bell tests already exclude. Only the universe-size figure is live: about 2^607 (hidden set counted by area, 10^122 modes) to 2^812 (counted by volume). In an unbounded net with long edges even this goes, since r^T cells can be read.
- **Stored answers, count** [sketch]. A start of B bits gives at most 2^B answer tables. To answer a share d of m unstructured questions with n-bit answers needs about B >= m(d*n - 1). For circuits of depth d over g gates, m is about g^(n*d): the full table is impossible in any finite region once n*d*log2(g) exceeds log2(B/n), some hundreds.
- For real quantum circuits the answers are structured, so no unconditional count is known; hardness is an extra premise. For discrete logarithms in generic groups, S*T^2 >= about 2^k with stored advice S (memory: Corrigan-Gibbs and Kogan). So storage raises the key size and does not remove the bound.
- **Dependent start** [sketch]. If only K of m answers are stored, the start must carry about log2(m/K) bits on the later choice in each run, against 0.031 bits for CHSH.
- What counts in a machine: logical qubits, depth and non-Clifford gates, not physical qubits.

## Part 2, far force
- **Two-box theorem** [sketch]. Any law of finite reach, any background history, resting or moving. If each body's change alone stays for ever in its own box, and no cell reads from both boxes, the joint history is the two histories glued. So a far force needs a change that is infinite in the start or spreads for ever.
- **A constraint is not forced** [sketch]. A scalar field laid down in the start also gives a far force. A constraint is needed only if no body may lack its field.
- **Not always an extra premise** [sketch]. If whole numbers live on links and charge is defined as their divergence, the Gauss law is an identity. The premise moves to the start: a body with net charge is never a finite change of the background.
- **Example planned, not run.** One dimension: neighbouring charges swap, the link between changes to match, and a store at the link pays the energy; the swap is refused if it cannot pay. Undoes itself, keeps charge, constraint and energy. Expected: opposite charges attract at any distance.
