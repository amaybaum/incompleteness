# BORN-PARITY-LEAN: result

**Standing.** Execution of the unit `PLAN.md` in this directory, the text posted at #1059 comment 7463226752 with its preamble and footer omitted. Branched from the BORN-W6-SYMP record at `270b4d8d0eb0456ba77f4c7b29231fa663e7ae28`, whose directory is unchanged. Kernel proofs in Lean 4 with Mathlib, standalone files importing Mathlib only, and one finite scan. Model-written. The one independent non-author review the approval provides for returned REVISE (text corrections only); its fixes are applied here. Nothing here is established (§A.46 items 1 and 7). No premise is adopted, and no manuscript, posit-ledger entry, registry or record outside this directory is changed.

**Authorization.** Owner decision recorded at #1059 comment 7463381262 (`amaybaum`, 2026-12-06T19:25:43Z) and #914 comment 7463380837 (2026-12-06T19:25:41Z), quoted: "Run the Lean unit as posted on #1059: targets 1-4 in order with the stated decision rule and stop conditions, on a research branch, one independent review; no merge, no premise change."

**Goal link (§A.47).** As in the plan: #1059, whether H0 or W6 follows from physical counting and dynamics. The unit decides whether forced commutativity holds for every even ring, eliminating that class as an amplitude mechanism under HM and DQ (i) at all times, and which hypotheses it needs. The lane criterion is "Establish H0 or W6 through physical counting and dynamics, without presupposing the Born rule." It is not met (§5).

**Notation.** As in BORN-W6-SYMP. The ring has $L$ sites $\mathbb Z/L$ and coefficients in a commutative ring $R$. The update is $(p,c)\mapsto(c,Ac-p)$ with $(Af)_j=f_{j-1}+f_{j+1}$ (`stepR`). The time-$t$ slice is the current component after $t$ steps (`slice`). $\mathrm{Im}_i^{(t)}$ is the slice at $t$ of the configurations supported at site $i$ (`Img i t`), and $\ell_t=\bigcap_i\mathrm{Im}_i^{(t)}$. Since each $\mathrm{Im}_i^{(t)}$ is the translate of $\mathrm{Im}_0^{(t)}$ by $i$, $\ell_t$ is the largest translation-invariant submodule of $\mathrm{Im}_0^{(t)}$, the ideal of the plan.

***

## 1. Verdict

`holds-family`.
- Target 2 is kernel-checked for every even $L\ge4$ and every odd $L\ge3$, over every commutative coefficient ring (nontrivial for the odd case).
- Target 3 is kernel-checked in operator form and instantiated on even rings. For every model of the Lean class on an even ring $L\ge4$ with a finite coefficient ring, with `det` at every time, the readouts at any two times commute on $S$, and readouts $U^{-t}P_yU^t$ commute on $\bigvee_mU^mS$. The class is reached from the weakest HM instance and DQ (i) at all times by the two paper links of §2. $\bigvee_mU^mS$ is $K$ when every preparation's support lies in $S$, BORN-W6-SYMP's second HM instance; that identification is paper.
- The characterization "commutativity forced iff $L$ even" has the forcing direction in the kernel for the Lean model class; the two links from HM and DQ (i) to that class are paper (§2). Its other direction is BORN-W6-SYMP's T4 at paper level: for odd $L$, $\ell_h\neq0$ (kernel, here), and a non-commuting model exists. That model's ingredient that the counting laws cannot see $\ell_t$ translations is target 4 (kernel, here); its construction is not formalized.

No instance of the `fails` outcome exists: Lemma E is proved for all even rings.

## 2. Theorems

All files compile with no errors, warnings or other output beyond the `#print axioms` lines. Every headline theorem depends on exactly the axioms `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `admit`, `native_decide` or added axiom. Layers: kernel-checked formal proof, except where a step is marked as paper.

| Target | Kernel name (file) | Statement |
|-|-|-|
| 1 | `BornParity.readable_pair` (`T1.lean`) | For the update $(p,c)\mapsto(c,F(c)-p)$ with any drive $F$ on any additive group, and any period $P>0$: two configurations that agree at site $j$ have equal readouts of component $j$ at $t=0$ ($c_j$) and at $t=P-1$ ($p_j$). |
| 1 | `BornParity.no_common_eigenvector` (`T1.lean`) | Over any field, injective $Z,X$ with $ZX=\zeta XZ$, $\zeta\ne1$, have no common eigenvector. The link to HW (readouts as eigenprojections of Weyl operators) is paper. |
| 2 | `BornParity.adjacent_images_trivial` (`Parity.lean`) | Any commutative $R$, $2\mid L$, $(2:\mathbb Z/L)\ne0$: $\mathrm{Im}_0^{(t)}\cap\mathrm{Im}_{-1}^{(t)}=0$ for every $t$. |
| 2 | `BornParity.common_image_trivial_of_even` | Under the same hypotheses, $\ell_t=0$ for every $t$. |
| 2 | `BornParity.ones_mem_Img_of_odd` | $L=2h+1$, any commutative $R$: the all-ones vector lies in $\mathrm{Im}_i^{(h)}$ for every $i$. |
| 2 | `BornParity.common_image_trivial_iff_even` | $L\ge3$, $R$ nontrivial: $\ell_t=0$ for all $t$ iff $L$ is even. |
| 3 | `BornParity.T3.support_fixed`, `support_fixed_range` | $\rho$ positive semidefinite, $E$ Hermitian idempotent, $\operatorname{tr}(\rho E)=\operatorname{tr}\rho$: then $E\rho=\rho$, so $E$ fixes the range of $\rho$. Over any `RCLike` field. |
| 3 | `BornParity.T3.Model.S_le_iSup_Spt` | T3 (c): with $n\ge3$, $S$ is spanned by the joint eigenspaces of the coordinate readouts $c_k$ (read at $t_0$) and $p_k$ (read at $t_1$). |
| 3 | `BornParity.T3.Model.P_on_Spt` | T3 (d): if DQ (i) holds at $t$ and $\ell_t=0$, then $Q_t(y)$ acts on the joint eigenspace of $x$ as $[\,y=f_t(x)\,]$. |
| 3 | `BornParity.T3.Model.readouts_commute` | T3: with $n\ge3$, at times $s,t$ where DQ (i) holds and $\ell_s=\ell_t=0$, $Q_s(y)$ and $Q_t(y')$ commute on $S$. |
| 3 | `BornParity.T3.commute_on_orbit` | T3 (e): if the readouts $U^{-t}P_yU^t$ commute on $S$ at every pair of times, they commute on $\bigvee_m U^mS$. |
| 3 | `BornParity.ring_readouts_commute`, `ring_readouts_commute_K` | The ring instance. Even $L\ge4$ and finite commutative $R$. The module $H$ is over any commutative ring. Under the weakest HM instance and DQ (i) at every time, readouts at any two times commute on $S$, and for readouts $U^{-t}P_yU^t$ on $\bigvee_mU^mS$. |
| 4 | `BornParity.law_invariant`, `law_invariant_ell` | Finite $R$: for $d\in\mathrm{Im}_i^{(t)}$, the number of points of a fibre free at $i$ with slice $y$ at $t$ equals the number with slice $y+d$. Hence translations in $\ell_t$ leave the counting law at $t$ of every single-site preparation unchanged. |

**The model class of T3 in Lean (`BornParity.T3.Model`).** A module $H$ over a commutative ring, with:
- readouts $Q_t$, projective measurements with finitely many outcomes (idempotent, pairwise orthogonal, summing to the identity), and slice maps $f_t$;
- supports $\mathrm{Supp}(i,x)$ of the single-site preparations, one for every site and every rest value, and $S$;
- `hm` (the weakest HM instance): $S=\bigvee_x\mathrm{Supp}(i,x)$ for every $i$;
- `det` (DQ (i) at the times in $T$): an event that holds at every point of the fibre of $(i,x)$ acts as the identity on $\mathrm{Supp}(i,x)$.

Two links from the physical hypotheses to these fields are paper steps, not composed in the kernel:
- `det` follows from DQ (i) and `support_fixed_range`. DQ (i) gives $\operatorname{tr}(\rho_{i,x}E)=1=\operatorname{tr}\rho_{i,x}$, and the support is the range of $\rho_{i,x}$. Both links are stated for finite-dimensional $H$, where `support_fixed` holds.
- `hm` follows from HM because the range of a sum of positive semidefinite matrices is the sum of their ranges.

**Proof of Lemma E in the kernel.** The route differs from the plan's sketch. Let $g$ lie in the images of sites $0$ and $-1$.
- Both membership forms are reflection-symmetric, so $g$ has period 2 (Lemma S, `period_two_of_sym`).
- The second difference of the columns is $u_n-\tau_2u_n=\delta_{1-n}-\delta_{n+1}$ (`u_sub_two`).
- Evaluating $(1-\tau_2)g=0$ at $j=-t$ and $j=1-t$ kills both coefficients outside two degenerate times. There, $2t+2=0$ or $2t=0$ in $\mathbb Z/L$, and both cannot hold since $2\ne0$.
- In each degenerate case the two membership forms are supported on opposite parity classes (`u_parity`), so $g=0$.

No division and no reducedness is used.

## 3. What formalization exposed

- **Lemma E holds over every commutative ring.** It needs no field, reducedness or odd $q$. The scans over $\mathbb Z/4$, $\mathbb Z/8$, $\mathbb Z/9$, $\mathbb Z/25$ and $\mathbb Z/27$ that first suggested this are superseded by the theorem. The hypotheses are $2\mid L$ and $2\ne0$ in $\mathbb Z/L$, so the infinite chain ($L=0$, sites $\mathbb Z$) is covered as well.
- **Two adjacent sites suffice.** The images of sites $0$ and $-1$ already meet only in $0$. Two sites of equal parity do not suffice. The finite countercontrol `comp/pairscan.py` finds, for $m\in\{3,4,5,9\}$ and $L\in\{4,6,8,10\}$, $t<200$, nonzero common vectors of sites $0$ and $2$ at 53 to 177 times, and none for sites $0$ and $-1$. The latter agrees with the theorem.
- **Lemma O holds over every nontrivial commutative ring.** It is not specific to $\mathbb Z/q$. The proof transfers from $\mathbb Z$: there $s_h+s_{h-1}$ has period 2, hence is constant on the odd ring, with entry sum $2h+1$.
- **T3 needs less than its paper proof.**
  - The orthogonality of the supports $S_{i,v}$ (paper step (a)) is not used. Spanning, $S=\bigvee_x\mathrm{Supp}(i,x)$, and `det` suffice.
  - No inner product, no finite dimension of $K$, and no particular scalar field are used in the operator part.
  - Positivity of $\rho$ and Hermiticity of the readout projectors enter only through the support lemma.
  - DQ (i) is needed only at $t_0$, $t_1$ and the two readout times, with $\ell=0$ at the readout times.
  - $n\ge3$ enters only through the commutation of $c_k$ with $p_l$ on $S$ (`coord_comm`), and through the decomposition built on it.
- **A hidden assumption made explicit in T3.** A single-site preparation exists for every site and every rest value. The decomposition of $S$ uses $\mathrm{Supp}(i_0,x)$ for all $x$ at a fixed site, and `hm` ranges over all rest values. This is plan §10's premise risk.
- **T3 (e) and its time window.** The extension from $S$ to $\bigvee_mU^mS$ (which is $K$ under BORN-W6-SYMP's second HM instance) uses commutation on $S$ at every pair $(s+m,t+m)$. It therefore needs DQ (i) at all times, and $\ell_t=0$ at all times, which even rings supply. Periodicity is not needed.
- **The ring instance needs a finite coefficient ring.** It is used twice. The readout outcomes form a finite set, and the update is a permutation of a finite set, hence periodic, so $p$ is read at $t=P-1$ (`exists_period`).
- **Two scalar rings.** The configuration values ($R$) and the scalars of the quantum model ($H$ over any commutative ring) are independent. This separation was missing in the first committed form of the ring instance, where $H$ was a module over $R$. The final form takes them as independent.
- **Target 1.** `readable_pair` holds for any drive $F$ on any additive group, given a period; linearity of $F$ is not needed. `no_common_eigenvector` needs $\zeta\ne1$ over a field; "odd prime $q$" enters only through the existence of such a Weyl pair.
- The ingredients are standard: a Weyl pair with $ZX=\zeta XZ$, $\zeta\neq1$, has no common eigenvector, and on an even cycle the columns $S_t(A)\delta_0$ lie on one parity class. The unit's content is their assembly into T3 on the ring.

## 4. Stop conditions

None was reached.
- No result contradicts BORN-W6-SYMP's exact outputs: forced commutativity at $(3,4)$ and $(5,4)$, and $\ell_t\ne0$ on $L=3,5$, are both instances of the theorems.
- No hypothesis beyond HW, HM and DQ (i) at all times is needed. The finite coefficient ring is the model class's own.
- Target 3 was completed in the session, at about 580 lines of `Parity.lean`. The whole file has about 1050 lines.

## 5. Lane criterion and open items

**Lane criterion: not met.** The kernel results are eliminations and structure theorems for the class "quantum models of the counting laws under HM and DQ (i) at all times". None derives H0's power form, W6 or the Born rule from counting and dynamics.

Open:
- **Tori with every side even.** This second question of the plan was not attempted, and its label is undecided.
- **The non-commuting direction for odd $L$.** It remains at paper level (BORN-W6-SYMP T4). Target 4 kernel-checks only its confinement ingredient.
- **The two paper links to the physical hypotheses.** These are `det` from DQ (i) with the support lemma, and `hm` from HM.


## 6. Recipe

From the repository root at this record's commit, with the toolchain `leanprover/lean4:v4.33.0` and the Mathlib packages of `verification/lean-mathlib` already built. No `lake` command is run.

```sh
cd verification/lean-mathlib
LP=$(ls -d "$PWD"/.lake/packages/*/.lake/build/lib/lean | paste -sd: -)
LEAN_PATH="$LP" lean ../programmes/oi-qm/born/born-parity-lean-1059-20261206/lean/T1.lean
LEAN_PATH="$LP" lean ../programmes/oi-qm/born/born-parity-lean-1059-20261206/lean/Parity.lean
cd ../programmes/oi-qm/born/born-parity-lean-1059-20261206/comp
python3 pairscan.py | cmp - pairscan.out
```

Expected output:
- `T1.lean` prints 2 lines and `Parity.lean` prints 14 lines, each of the form `'<name>' depends on axioms: [propext, Classical.choice, Quot.sound]`, and nothing else.
- `cmp` prints nothing.

**References off `main`.** #1059 comments 7463226752 and 7463381262 and #914 comment 7463380837 are provenance for the plan text and the authorization. The odd-$L$ direction cites BORN-W6-SYMP T4 at `270b4d8d0`, which is not on `main`; it lands no later than this record (§A.42 item 8).
