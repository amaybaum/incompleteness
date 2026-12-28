# Second critic: the complete proof, line by line
28 December 2026. Version `b2779cf6…`; sources not read; no program.

**Verdict: the theorem stands. No step is wrong. One frame fact (F3) is too weak for steps 2 and 9, the hypotheses aren't written out, and a few lines need a clause.**

| Step | Verdict |
|---|---|
| 1 extreme | right |
| 2 contact | right with a change (F3; compactness) |
| 3 one quiet axis | right |
| 4 half turn | right |
| 5 H in G₀ | right |
| 6 one block | right; add a line |
| 7 three numbers | right |
| 8 all questions | right |
| 9 local tomography | right with a change (F3) |
| 10 controlled flip | right; add two lines |
| 11 quantum bits | right; add a line |

## Changes that matter
**F3 is too weak.** Step 9 needs three things it doesn't say:
1. *given a result* on other cells, a law acts on its cells as on free ones ("e_u is kept, given any result on R");
2. what it does to its cells **together with R** is the same if further cells are present, unread or read (A is defined beside R, then A⁻¹ is used beside R and the recorder);
3. a separately prepared cell stays as it is.

Without local tomography, 2 doesn't follow from 1. Write: *"The actions of a law beside different groups fit together: reading or ignoring further cells, before or after, makes no difference."* This is a real premise.

**State the hypotheses.** "As in the task" isn't enough: w is *sharp* (the inner centre is always quiet), r is sharp, g₀ does nothing, every g_t can be undone and keeps e. Add to the frame: state sets are closed and bounded; cells can be relabelled; the rest after a result is a possible state.

## Compactness and limits
**Right, also for infinitely many group sizes.** A law is a family of maps, one for each size, each in a compact group. There are countably many sizes, so a diagonal choice gives a limit for all sizes at once, and all conditions are closed. The group's images on a cell and on a pair are compact matrix groups. Tori and Lie algebras are used only there; say so.

**F2 costs less than the flag says.** If "law" means *buildable*, take limits of buildable laws. They still carry states to states, can be undone and fit together, and the proof uses nothing else. So no extra premise is needed. (Step 3 uses F2 too.)

## The delicate places
- **Step 3.** The plane passes through the inner point r̄, so it cuts K in a body without flat pieces. No three sharp states of it are on a line, hence all cᵢ≠0. The mean may run over infinitely many starts; it stays inner, because the orbit of ½(r+Xr) does.
- **Step 5.** X_C commutes with V, so it keeps the segment ww′ and can't exchange its ends. Quietness is needed only at the end of the path.
- **Step 6.** Two blocks of the same kind would give two fixed vectors, so W is unique. *Add for "M_u is constant":* the turns R_t with u_t=R_tu₀ lie in S, so M_{u_t}=R_tM_{u₀}; their generators keep M_{u_t}, so it doesn't move.
- **Step 7.** The half turn exchanges a and a′ because it keeps K and o.
- **Step 9.** The surprising part holds: comparing w-parts needs only that centre, w and s are independent. For Z use the difference of two *states*; Y then vanishes, normalisation included.
- **Step 10.** *Add:* using all signs of n and r, |δ(1+εΛ_{ur})|≤1 gives Λ_{ur}=0, likewise Λ_{nw}=0. Only then is the agreement perfect.
- **κ=−1 is impossible for like cells.** The states of three cells would be the quantum ones with cell 1 mirrored, and by relabelling also with cell 2 mirrored. Then mirroring two of three cells, or equally the third alone, would keep all quantum states; it doesn't. So one identification serves all cells.
- **Step 11.** *Add:* by step 9 and F3 a contact acts on a group as Γ⊗1. Contacts of cell 1 with every other cell, plus turns, suffice.

## Consistency and table
Quantum bits meet everything: turn the recorder about w by ±θ.
*Right:* three-level systems (with e = 1, ½, 0 on the levels), both real-bit rows, shared-axis worlds. B^m: contacts that can't be undone also have a path, by mixing with "nothing", and a quiet start in the sense "same end for a and a′". *Not checked:* that no known world breaks only the linked part of (3).

The quoted theorems are standard and used correctly.
