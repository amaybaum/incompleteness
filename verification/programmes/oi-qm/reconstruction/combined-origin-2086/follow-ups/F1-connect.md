# F1: does the record connect all states?
Paper proofs, no critic; `check3.py` is numerical. e is certain "yes" at a, "no" at a′. *Quiet*: V_t w=w all along; V_t is the recorder's relative turn.

## Answer
- **Quiet start w other than a, a′: (3) follows, for any m.**
- **w=a or a′: (3) doesn't follow.** Worlds survive for m=5, 7, 9, …

**Best form.** *Frame; every boundary state of a cell is unlinked; one undoable record that arises gradually, with a quiet start other than a, a′; the two rules ⇒ n quantum bits.*

## 1. Theorem
**(1), (2), (4) and w≠a, a′ give** m=3, a ball K, and undoable one-cell laws that connect all sharp states.

*Proof.* G: the closed group of these laws; it keeps a centre and a scalar product. G₀: its connected part. N: directions with e(n)=0.
1. *Any perfect undoable record of e has only one quiet axis.* From a quiet sharp s the end state is B_s x⊗Us, and B_s n⊗s is linear in s. If the quiet states span more than a line, take four sharp ones with s₄=Σcᵢsᵢ, all cᵢ≠0. Comparing terms, B_s n=Bn for all s. The starts r, Vr, V²r, … are all perfect, so each leaves the cell in a or a′. Their mean is quiet, so Bn=0. But B is one-to-one.
2. *Half turn.* On the axis ww′ that mean is λw+(1−λ)w′, so λB=−(1−λ)B′ on N. Both keep lengths, so B′=−B. H=B′B⁻¹ keeps a, a′ and reverses N. It lies in G₀, so m is odd.
3. *One block.* Split R^m into irreducible blocks of G₀. H and V each fix just one line: the zero-weight line of a maximal torus. It lies in the only block W₁ of odd dimension. So a and w are in W₁, and dim W₁≥3.
4. *All turns of W₁.* Half turns about a and a nearby ga together turn only their plane. As in my Theorem 2, G₀ contains every turn of W₁ that leaves the other blocks alone.
5. *Many contacts.* The relative turns of all contacts for e form a group, normal in G. V isn't ±1 on W₁, so its commutators with turns of W₁ give all turns of W₁ (SO(k) is simple for odd k≥3).
6. *Three.* Choose the relative turn that reverses one plane of W₁ and fixes the rest. It records perfectly from a sharp state of that plane, and has m−2 quiet directions. By step 1, m=3. So W₁ is everything. ∎

## 2. When w=a: surviving worlds
**Shared-axis world.** Cell: (u; n), u real, n in C^k, u²+‖n‖²≤1; m=2k+1, k≥2. ‖·‖ is any norm that ignores a common phase and has no flat pieces, for example (|n₁|⁴+|n₂|⁴)^{1/4}: **not a ball**. a, a′ are u=±1.
- Each complex line in C^k makes, with the axis, a quantum bit.
- *Groups:* choose a line for each cell; take all quantum states of these bits; mix over choices. Tables fix states, so LT and the two rules hold.
- *Laws:* common phases; the contact exp(−iθσ_z⊗σ_z/2) for every choice of lines. It is one linear map: 1⊗n→cosθ·1⊗n+sinθ·Z⊗in, likewise n⊗1; n⊗n′ stays.
- *Record:* from a start with u=0, at θ=π/2. *Quiet start:* a.
- *(1):* a sharp cell in a mixture is sharp in each part, hence unlinked.
- *Readings* on a cell are quantum readings on each line.

All hypotheses but (3) hold; (3) must fail, as T″ would give m=3. *Check (m=5):* 20,000 random cases; the control fails.

**A sub-cell of three numbers does appear here.** The chosen cell isn't smallest.

**In general for w=a or a′** (sketch): m is odd and K is u²+‖n‖²≤1 for some norm. So for m=3, K is a ball without a further law. Whether n cells are then quantum bits: not proved.

## 3. A reason for (1)?
(1) = (1b) boundary states are extreme, and (1a) extreme states have no hidden link.

**(1b) comes from refinement by knowledge.** If a cell can be half known, keep only the states with that certain answer: a face of K, of smaller dimension. This ends after at most m steps. *The last face with more than one state satisfies (1b)*: its own faces are single states. ∎
- Three-level system → quantum bit. Toy cell → classical bit.
- Price: the contact must keep the face; the theorem then covers only these sub-cells. A gradual record excludes the classical bit.
- *Splitting into parts* doesn't give (1b): a three-level system can't be split.

**(1a) doesn't:** a tag that single readings never show may remain. It is harmless only if it never comes out.

**Lasting observers don't need (1):** records last in classical worlds.

## Objections
- A quiet start other than a, a′ gives the recorder a *second* preferred question.
- Step 3 and section 2 need a critic first.
