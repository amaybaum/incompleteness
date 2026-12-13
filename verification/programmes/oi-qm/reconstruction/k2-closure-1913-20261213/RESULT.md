# #1913 · Four occupied sites per cut force confinement on rounded Q

[Frozen plan](PLAN.md) · [Owner authorization and freeze](https://github.com/amaybaum/incompleteness/issues/1913#issuecomment-7666887019)

**Goal link (§A.47).** Can an interaction shift the region that confines a disturbance using at most as many sites as K2? Can K2 form independently and leave a small recoil free to escape?

**Paper result.** Across six consecutive cuts with at most four occupied sites each, the two-neighbour closure is identical at the two middle cuts. This holds for the full alphabet. A disturbance meeting the cap forever stays in a fixed finite region and returns exactly. It cannot travel freely with nonzero net translation. An initially blank square cannot become a permanent isolated K2 if the only remaining disturbance is a permanently separated autonomous residue meeting this cap. K2’s peak of four sites serves as a mathematical benchmark. A moving relative or its recoil could need more.

## 1. The rule and the claim

Use [rounded Q](https://github.com/amaybaum/incompleteness/blob/9ddef982f69d4948112b7cea9fa6d83770679e1c/verification/programmes/oi-qm/reconstruction/univ-1-20261119/RESULT.md#L113-L125) on the infinite cubic lattice with six face neighbours. Put $q=2^{16}$, $c=q/2$ and $y_t=x_t-c$ for unsigned representatives $0\le x_t<q$. Blank means $y=0$. Write $\rho$ for reduction modulo $q$ into $[-c,c-1]$, $M$ for the neighbour sum and $G(s)=\lfloor(s+1)/3\rfloor$. Then
$$
y_{t+1}=\rho\big(G(My_t)-y_{t-1}\big).
$$
Indeed $G(6c+s)=2c+G(s)$. The same equation recovers $y_{t-1}$ by exchanging the outer slices. In particular the ordered-pair update is invertible.

On integers $G$ is odd, vanishes exactly for $|s|\le1$ and satisfies $|G(s)|\le21845<c$ for $|s|\le2c$. This last bound covers every sum of one or two centered inputs, including $-2c$. We keep the modular reduction in the update. No symmetry under negating the full alphabet is needed.

At cut $t$ let $A_t=\operatorname{supp}y_{t-1}\cup\operatorname{supp}y_t$. Its [two-neighbour closure](https://github.com/amaybaum/incompleteness/blob/9ddef982f69d4948112b7cea9fa6d83770679e1c/verification/programmes/oi-qm/reconstruction/deliver-1-20261119/RESULT.md#L198-L214) $C_t=\operatorname{cl}_2(A_t)$ is the smallest superset containing every site with at least two neighbours in it. A box of coordinate intervals is closed since an exterior site has at most one neighbour inside. Thus the closure of a finite set is finite.

**Six-cut theorem.** For seven slices $-3$ through $3$ obeying Q everywhere, if $|A_t|\le4$ for $t=-2,-1,0,1,2,3$, then $C_0=C_1$ as sets of lattice sites.

## 2. Controls

Write $\delta_v$ for the unit at $v$ and $\mathbf 1_S$ for the indicator of $S$. Let $e_1,e_2,e_3$ be the coordinate unit vectors.

**Interaction and an independent pair.** Use the [published K2 cycle and product comparison](https://github.com/amaybaum/incompleteness/blob/9ddef982f69d4948112b7cea9fa6d83770679e1c/verification/programmes/substratum/structures-1597-1461-20261205/S3-RESULT.md#L39-L60). With $p=e_1+e_2$, $a=\delta_0+\delta_p$ and $b=\delta_{e_1}+\delta_{e_2}$ the successive slices from $-1$ through $6$ are
$$
a,\ 0,\ -a,\ -b,\ 0,\ b,\ a,\ 0.
$$
The pair returns after six ticks. The first difference from two isolated singletons is $-b$ at tick 2. Every cut contains at least one diagonal, which closes to the full square. The square itself is closed. Both diagonals occur together, giving peak size four.

Replace $a$ at $-1$ by $\delta_0-\delta_p$ and keep slice zero blank. The two shared neighbours see cancellation. Every other input sum has magnitude at most one. Hence the drive vanishes, and the two singletons run independently with $y_{t+1}=-y_{t-1}$ throughout. Their closure is the same square at every cut. A closure common to two preparations need not distinguish interaction from independent oscillation.

**Shorter window.** Set $y_0=2\delta_0$ and $y_{-1}=\mathbf 1_{\{\pm e_1,e_2\}}$. All six neighbours receive drive one, so $y_1=\mathbf 1_{\{\pm e_3,-e_2\}}$. For either sign $\epsilon=\pm1$, write $\operatorname{supp}y_\epsilon=\{\pm u,v\}$. Then
$$
y_{2\epsilon}=-\delta_0+\delta_{v+u}+\delta_{v-u},
\qquad y_{3\epsilon}=-y_\epsilon.
$$
The first update reads three at the origin, two at $v\pm u$ and at most one elsewhere. On the next update the sum at $v$ is one, at $\pm u$ zero and elsewhere of magnitude at most one. This accounts for the exterior in both directions.

The central closures are the respective six-site rectangles $\{0,\pm u,v,v\pm u\}$. Each missing corner has two occupied neighbours, and each rectangle is closed. The rectangles lie in different planes. In cut order $-2$ through $3$ the sizes of $A_t$ are $6,6,4,4,6,6$. Closure can change across two capped cuts. Both controls pass.

## 3. Reduction to the six neighbours

By [spacetime parity](https://github.com/amaybaum/incompleteness/blob/9ddef982f69d4948112b7cea9fa6d83770679e1c/verification/programmes/oi-qm/reconstruction/univ-2-20261120/RESULT.md#L167-L173), keep only values with $i_1+i_2+i_3+t$ of one parity and set the rest to blank. Every input to a retained output is retained. The other outputs have only blank inputs. Each projection therefore solves Q and inherits the cap. If its closures are $C_t^0,C_t^1$ for the two choices, then
$$
C_t=\operatorname{cl}_2(C_t^0\cup C_t^1)
$$
by minimality in both directions. Closing again includes any bridges between components. It suffices to prove equality for each projection.

Work in one projection and write $S_t=\operatorname{supp}y_t$. Adjacent slices occupy disjoint spatial parities. If $|y_0|\le1$ everywhere, a site outside $C_0$ has blank older value and at most one nonblank neighbour, hence zero next value. This gives $C_1\subseteq C_0$. Applying the same argument backward gives equality, as in [MQ1](https://github.com/amaybaum/incompleteness/blob/9ddef982f69d4948112b7cea9fa6d83770679e1c/verification/programmes/oi-qm/reconstruction/meas-q-20261120/RESULT.md#L213-L230).

Otherwise translate a site with $|y_0|\ge2$ to the origin. Translation preserves the rule and may exchange the parity labels. Put $h=y_0(0)$, $g=G(h)\ne0$, $n=|S_0|$ and $m=4-n$. Each adjacent slice has room for at most $m$ sites.

Let $N=\{\pm e_1,\pm e_2,\pm e_3\}$ and let $U$ consist of neighbours of the origin with no other neighbour in $S_0$. A second site shares a neighbour with the origin only at lattice distance two. A site $2u$ with $u\in N$ shares one. A site $u+v$ with perpendicular $u,v\in N$ shares exactly $u,v$. Thus each companion accounts for at most two members of $N$. At each site of $U$ the adjacent values sum to $g$ modulo $q$, so at least one is nonzero. It follows that
$$
2m=6-2(n-1)\ \le\ |U|\ \le\ |S_{-1}\cup S_1|
\ \le\ |S_{-1}|+|S_1|\ \le\ 2m.
$$
Every inequality is an equality. This fixes all three central supports up to the following choices.

- All companions are at $u+v$ for disjoint pairs of perpendicular directions. No distant site remains on slice zero.
- $T_- = S_{-1}$ and $T_+ = S_1$ partition $U$ into sets of size $m$. Each occupied value there is exactly $g$. This excludes all other sites on both adjacent slices.

Two distinct companions have distance four. Their direction pairs have no common signed vector, so subtracting their positions cancels no contribution to the sum of absolute coordinates. Each companion therefore has four neighbours outside $N$ that read it alone. Both adjacent slices are blank at these four sites. Its value $k$ satisfies $G(k)\equiv0\pmod q$, hence $|k|=1$. At either neighbour shared with the origin both adjacent slices are again blank. Here $G(h+k)\equiv0\pmod q$, so $|h+k|\le1$ by the two-input bound. Consequently whenever $n\ge2$,
$$
g=\pm1,\qquad h=2g,\qquad k=-g\quad\text{for every companion}.
$$

## 4. All four middle-slice sizes

For either time direction $\epsilon=\pm1$ take $T=T_\epsilon$. Let $D(T)$ be the set of sums of perpendicular pairs in $T$, and $B(T)$ the sites other than the origin with exactly one neighbour in $T$. Only the origin can read more than two members of $T$. Every other site reading two is a unique pair sum, by the same common-neighbour geometry. Thus on the entire lattice
$$
y_{2\epsilon}=\rho\left(-y_0+G(mg)\delta_0
   +G(2g)\mathbf 1_{D(T)}+G(g)\mathbf 1_{B(T)}\right).
$$
The last term accounts for single inputs even when $g$ is large.

1. **One site.** Each triple $T$ contains at most one opposite pair and therefore at least two perpendicular pairs. Their distinct sums are outside $S_0$. There $G(2g)$ is nonzero and lies in the centered range, since $1\le|g|\le10923$. Together with the three sites on slice $\epsilon$ this gives at least five on the adjacent cut.
2. **Two sites.** If the companion uses directions $u,v$, the four remaining directions are $-u,-v$ and the opposite pair on the third axis. At least one of the two sets $T$ is a perpendicular pair. On that side $y_{2\epsilon}$ equals $-g$ at the origin, $g$ at the companion and $g$ at the new pair sum. The new sum differs from the companion because the direction pairs are disjoint. This gives five sites with slice $\epsilon$.
3. **Three sites.** Each $T_\epsilon$ is a singleton carrying a unit. Thus $y_{2\epsilon}=-y_0$. The drive of $y_0$ is $g\mathbf 1_U$ by the shared and unshared sums above. All values on the next step have magnitude at most two, so oddness gives
   $$
   y_{3\epsilon}=-2g\mathbf 1_{T_\epsilon}-g\mathbf 1_{T_{-\epsilon}}.
   $$
   The two singletons are distinct. Together with slice $2\epsilon$ this gives five sites on the outer cut.
4. **Four sites.** Both adjacent slices are blank. Thus $A_0=A_1=S_0$. The three companions cover all six neighbours in pairs, and the drive vanishes everywhere. The second slices in both directions are $-y_0$ and the third slices blank. Such a configuration exists. Place $2$ at the origin and $-1$ at $e_1+e_2,-e_1+e_3,-e_2-e_3$. Each origin neighbour reads one and each other sum has magnitude at most one.

The first three cases contradict the six-cut cap. The fourth gives equality, completing the proof for each projection and hence for the full field.

## 5. Free motion and formation

**A capped future.** Suppose $|A_t|\le4$ for every $t\ge t_0$. Centering the theorem at $k$ gives $C_k=C_{k+1}$ for every $k\ge t_0+2$. From then on the whole pair lies in a fixed finite closure $C$. There are at most $q^{2|C|}$ pairs there with the prescribed blank exterior. Two cuts agree. Invertibility cancels their common preceding steps back to $t_0$, giving a period from the start. Both early cuts therefore recur in the fixed region and have that same closure.

No part of this field can escape every fixed box. A nonblank full pair cannot recur translated by a nonzero vector, since that would translate its finite nonempty closure onto itself. Internal evolution and transient changes of occupied sites are possible. A short change of closure, as in §2, alone establishes no sustained propagation.

**A blank target and separated residue.** Allow arbitrary earlier interactions from finite stock. Suppose that from release onward the whole pair consists of the exact isolated K2 cycle on the target square and a separately evolving residue on blank Q, possibly empty. Its two-slot support stays at lattice distance at least three from the square. Apply the cap only to the entire residue. The distance prevents any site from reading both parts, and the specified separation holds for all future cuts.

The residue has a period by the capped-future argument. Take a common multiple of this period and six, using period one for empty residue. The full pair then returns at release. By the same inverse cancellation it is periodic from the original preparation. Advancing that preparation by enough whole periods puts it after release without changing either slot. The square there contains a nonblank K2 pair in every phase. This contradicts a square initially blank in both slots.

**Scope (§A.47).** The confinement result is derived on paper. Free translation and formation as specified above are incompatible with these bounds. The [two interrupted feeds](https://github.com/amaybaum/incompleteness/blob/9ddef982f69d4948112b7cea9fa6d83770679e1c/verification/programmes/substratum/localized-standard-launch-1597-20261205/RESULT.md#L26-L35) have adjacent residue and remain separate findings. Temporary isolation, continued driving, larger or distributed debris and external media remain open.

The invariant belongs to the whole capped field. It does not assign identity to one component through contact. Independent physical production outside the stated class, selection of a species and embedded access remain unresolved. No new premise, mass or energy identification follows. [ENERGY-INV Module 1](https://github.com/amaybaum/incompleteness/blob/9ddef982f69d4948112b7cea9fa6d83770679e1c/verification/programmes/gravity/energy-inv-lean-873-20261212/RESULT.md#L38-L55) treats a linear Laurent matrix. Its hypotheses do not supply the rounded update used here. Physical measurement sourcing remains **NOT PASSED**. P-C remains unresolved. Node 3, Stage 1 and Q2R remain stopped.
