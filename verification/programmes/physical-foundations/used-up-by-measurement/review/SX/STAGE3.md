# Opponent's review of stage 3 (law M and the obstruction)

**The five last corrections of my recheck, and the one on the bound, are entered** in both reports as proposed.

**1. The obstruction stands.** It is now in Lean: `Swap.lean`, `joint_first` (finite chances, no gaps). *Premises it needs, all of them:*
- the near answers s, t, once given, stay, and their law together with the far contents doesn't depend on the later far questions (near contact first, free settings);
- each far partner's answer depends on its own question only, chance draws included, so both its answers can be listed side by side for each run;
- "are this partner's two would-be answers equal?" is independent for the two partners, with the same chance u (with unequal pairs use u₁u₂ and v₁v₂);
- the four means for XX and the four for ZZ.

*Not needed:* determinism, silence, definite contents of the near halves, or their independence: they may share any hidden state.
*Quantum theory:* no conflict. There the joint measurement needn't touch the far partners, because their two answers don't exist side by side. The theorem speaks of laws in which hidden contents and local draws fix them. "Must act" means: in such a hidden law.
*Known result.* This is the "bilocality" inequality √|I| + √|J| ≤ 1 of Branciard, Gisin and Pironio for entanglement swapping, with the two far partners as outer parties and √I + √J = S/2 [memory]. It must be cited, not presented as new.
*Against Q's `bridge`:* the same arithmetic, different premises. `bridge` uses would-be answers of the **near** halves, contents that can be reached again, and silence. This one uses would-be answers of the **far** partners and the order of contacts, no silence, no return. Neither implies the other. Law M escapes `bridge` because asking overwrites and draws by chance; it escapes this one because the joint contact changes the far partners.

**One sentence is too strong:** "The joint contact must link the far partners, or …". *Counterexample* [proof; numbers `mqubit.py`]: let the joint contact merely **settle** both far partners with lists of answers to b₀, b₁ drawn together, given s and t. Every sorted table they need has Bell value at most 2, so such lists exist, and all means for S = 14/5 come out. So acting on them is enough; a live link isn't forced by these two far questions.

**2. Law M does what is claimed.** The count is right: 24,240 + 7,488 + 2,368 = 34,096 covers all contents of the touched carriers. Moving all of A's acts behind B's is right for separate groups of carriers (no carriers handed over, no contact between an A and a B carrier).
*But it is the qubit rule, exactly.* I ran it beside ordinary two-level quantum theory, with directions in the Z–X plane and the standard joint test: 30,446 chances in 1,500 random histories on four carriers, largest difference 4·10⁻¹⁶ [sample, numerical]. The circle is the set of pure states in this plane. So every silent finite plan is silent because quantum theory is.
*And it isn't the first.* World W of #2150 has S = 14/5, the same joint test (chance 25 + 25 d·T d′), silence and crossing, as one cell law with settings made inside. M is its flat part: 8 of 30 directions, 4 of 24 relations, without cells, motion or timing. M adds a short complete count, not a new kind of world.

**3. Exact changes**
1. "**Answer.** Yes, one explicit law exists. It allows" → "**Answer.** Yes. World W of #2150 already is such a law; law M is its smallest flat part, easy to count. It allows". Then: "its chances are those of quantum two-level pairs, written in by hand" → "its chances are exactly the quantum rule for two-level pairs in one plane, written in by hand".
2. "**Earliest obstruction** [proof]." → "**Earliest obstruction** [Lean, critic's `joint_first`; known as the bilocality inequality, memory]." After "equally prepared pairs;" add "near answers that stay, settings free;".
3. "The joint contact must link the far partners, or a later far act must reach the other far partner." → "In a law whose far answers are fixed by far contents and local draws, the joint contact must act on the far partners so that their answers depend on each other, or a later far act must reach the other far partner or the near record."
4. "no finite plan with decisions shows them [proof]" → add "as long as no carrier changes sides".
5. "So joint questions set the limit here" → "So the demand that joint chances aren't negative sets the limit here, for directions written in by hand".
