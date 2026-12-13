# #1913 · Periodic profiles with a monotone boundary

[Owner direction](https://github.com/amaybaum/incompleteness/issues/1913#issuecomment-7666237176) · [Accepted paper, §2](https://github.com/amaybaum/incompleteness/blob/b0ca936077ca7ebbed6c347669c3e1596dae2598/verification/programmes/oi-qm/reconstruction/particle-internal-motion-1913-20261213/RESULT.md#L26-L50) · Planning only. Independent plan review and separate owner approval precede freeze and execution.

**Goal link (§A.47).** Which hypotheses exclude internal change in a confined profile, and how much of that obstruction applies beyond W2? The target is the [general rigidity implication](https://github.com/amaybaum/incompleteness/blob/b0ca936077ca7ebbed6c347669c3e1596dae2598/verification/programmes/oi-qm/reconstruction/particle-internal-motion-1913-20261213/RESULT.md#L99).

## Three Lean targets in one module

**1. Recurrence from a finite description.** Let `z : ℕ → X` satisfy $z(t+1)=T(z(t))$. On $R=\operatorname{range}(z)$ require `Set.InjOn T R` and an injective description `R → C` with `[Finite C]`. Derive $\exists p>0,\ \forall t,\ z(t+p)=z(t)$. The ambient type $X$ may be infinite.

Use [`Finite.of_injective`](https://github.com/leanprover-community/mathlib4/blob/db584cd6d46c92f209a44c0f1c829460d327499d/Mathlib/Data/Fintype/EquivFin.lean#L182) on the orbit subtype. Restrict $T$ to this forward-closed subtype and apply [`OIBridge.CombRealization.exists_return`](https://github.com/amaybaum/incompleteness/blob/9ddef982f69d4948112b7cea9fa6d83770679e1c/verification/lean-mathlib/OIBridge/CombRealization.lean#L41-L91) at $z(0)$. Identify its `orbit` with the lifted trace by `orbit_zero` and `orbit_succ`, then propagate return by the step equation. This reuses the pigeonhole and cancellation proof. [`CompositionOrder.exists_return`](https://github.com/amaybaum/incompleteness/blob/9ddef982f69d4948112b7cea9fa6d83770679e1c/verification/lean-mathlib/OIBridge/CompositionOrder.lean#L148-L150) would require global injectivity on its chosen type and a finite invariant set.

**2. Rigidity independent of recurrence.** For `f : ℕ → ℤ → A` with `[PartialOrder A]`, assume [`Function.Periodic f p`](https://github.com/leanprover-community/mathlib4/blob/db584cd6d46c92f209a44c0f1c829460d327499d/Mathlib/Algebra/Ring/Periodic.lean#L43-L52) with $p>0$. Require an upper bound on $V=\{i\mid \exists t,\ f(t,i)\ne f(0,i)\}$. Finitely many varying sites suffice. For each site $i$, constancy of its right neighbour throughout time must imply `Monotone` or `Antitone` for $t\mapsto f(t,i)$. The direction may depend on the site and orbit but must hold for all times. Prove $\forall t,\ f(t)=f(0)$.

If $V$ is nonempty, take its greatest member $j$ by [`Int.exists_greatest_of_bdd`](https://github.com/leanprover-community/mathlib4/blob/db584cd6d46c92f209a44c0f1c829460d327499d/Mathlib/Data/Int/LeastGreatest.lean#L101-L112). Site $j+1$ is constant. At $j$ the equal values at $t$ and $t+p$ force equality at $t+1$ by antisymmetry. Induction contradicts membership in $V$.

**3. W2 digit corollary.** Formalize [the reduced step](https://github.com/amaybaum/incompleteness/blob/b0ca936077ca7ebbed6c347669c3e1596dae2598/verification/programmes/oi-qm/reconstruction/particle-internal-motion-1913-20261213/RESULT.md#L9-L24) on $z(t)=(q,d_t)$ with $q=t\bmod4$ and $d_t:\mathbb Z\to\mathbb Z$. Advance the phase modulo four. At every integer $x$ with $x-q$ odd, add $\lfloor(d_t(x-1)-d_t(x+1)+1)/3\rfloor$ to $d_t(x)$. Carry all other digits. Require $0\le d_t(x)\le2$ and zero digits outside one fixed finite interval $I$ at every cut. Prove $d_t=d_0$ for all $t$.

| Obligation | Proof checkpoint |
|---|---|
| Exact recurrence | Encode phase and restricted digits in `Fin 4 × (↥I → Fin 3)`. Prove injectivity using the zero exterior. Recover the prior phase, then subtract each drive using its two carried neighbours. Apply 1 and project to digits. |
| Boundary direction | For constant right digit $0,1,2$ derive respectively nonnegative, zero and nonpositive increments, including carries. Use [`monotone_nat_of_le_succ` and `antitone_nat_of_succ_le`](https://github.com/leanprover-community/mathlib4/blob/db584cd6d46c92f209a44c0f1c829460d327499d/Mathlib/Order/Monotone/Basic.lean#L529-L553). Apply 2 with $V\subseteq I$. |

**Paper boundary.** The reduction of the prepared single-sublattice wire and its two time slices to these digits remains on paper. Only §2 condition 1 → 2 at digit level is targeted. Exclude moving windows, the distance-two converse, least period, scalar weights and further stationary investigations. No physical inference, new premise, manuscript edit or #873 work.

## Execution limits if approved

Planning base `9ddef982f69d4948112b7cea9fa6d83770679e1c`. One isolated author, one `PeriodicProfile.lean` under `verification/programmes/oi-qm/reconstruction/` in its own #1913 directory, at most 350 lines. Allow 90 minutes including preflight and one independent non-author result review. Use the [isolated check procedure](https://github.com/amaybaum/incompleteness/blob/9ddef982f69d4948112b7cea9fa6d83770679e1c/verification/programmes/oi-qm/reconstruction/collective-readout-914-20261212/BUILD.md#L18-L36) with Lean 4.33.0, the [preserved lock](https://github.com/amaybaum/incompleteness/blob/9ddef982f69d4948112b7cea9fa6d83770679e1c/verification/programmes/oi-qm/reconstruction/joint-realization-914-20261212/lake-manifest.snapshot.json#L1), Mathlib `db584cd6d46c92f209a44c0f1c829460d327499d` and only the imported dependencies. Check pins, space and memory first. Limit all Lean and cache calls including failures and replay to 300 seconds cumulative, two threads and 12 GiB peak process-group memory. No broad builds, dispatch or new infrastructure.

With `BRIDGE` the pinned `verification/lean-mathlib` directory and `SOURCE` the module directory, run in the isolated project.

```bash
set -eu
export LEAN_NUM_THREADS=2
mkdir -p .lake/build/lib/lean/OIBridge
lake env lean --root="$BRIDGE" -o .lake/build/lib/lean/OIBridge/CombRealization.olean "$BRIDGE/OIBridge/CombRealization.lean"
lake env lean --root="$SOURCE" -DwarningAsError=true "$SOURCE/PeriodicProfile.lean"
```

Require clean exits and `#print axioms` for each target with only `propext`, `Classical.choice` and `Quot.sound` permitted. No placeholders or native shortcuts. Preserve source, commands, output, usage and scope. Review the pushed head against all three statements and replay once. Stop on duplication, failed preflight or final check, a missing implication, unresolved objection or limit. Report checked parts and gaps separately. Preserve #1919 before or with dependent integration. Physical measurement sourcing remains **NOT PASSED**. P-C remains unresolved. Node 3, Stage 1 and Q2R remain stopped.
