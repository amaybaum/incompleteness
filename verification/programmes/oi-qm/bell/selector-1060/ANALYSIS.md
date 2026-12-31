# F4 · Which switches can be hidden at first arrival?

**Goal link (§A.47).** Which distinctions can a wing acquire and use when the same local state carries both the memory of a preparation and the effect of a new request? Fix the selector, cut and record in the [approved investigation](PLAN.md). The following criterion preceded the finite outcomes.

## 1. A cut through the update

Use canonical residues $0,\ldots,q-1$ on the integer lift of the ring. With lag $p$, left neighbour $l$, right neighbour $a$ and second right neighbour $b$, the next current is

$$
U(p,l,a,b)=\big(l+(q-p)+(\text{if }a=0\text{ then }b\text{ else }a)\big)\bmod q .
$$

Since $p<q$, natural subtraction in [Selector.lean](Selector.lean) is exact. First hold all except $b$ fixed. Its unit increment passes the contact exactly for $a=0$. The two contacts in `four_site` require this at sites 3 and 1 on successive ticks. The other inputs at each contact must also agree.

Compare states $u,v$ that agree in **both** slots on $[-k,2k)$ and differ by $+1$ modulo $q$ at current $2k$. No condition on the remote lag or on entries farther away is needed. At tick $t$ the two runs still agree on $[-k+t,2k-2t)$. The interval shrinks by one on the left and two on the right at each synchronous step. At the new right endpoint the lag, left input and selector belong to the preceding interval. Only the far value can differ. Each selector $2k-2t-1$, $0\le t<k$, is therefore unchanged by the switch. Write $D=1$ when all those selectors vanish and $D=0$ otherwise. The committed current shifts by $D$ modulo $q$. All earlier pairs at 0 coincide, including the current copied to the committing lag. For $q\ge2$ an open path has a nonzero contrast.

`first_arrival` proves the prefix, selector and current formulas for arbitrary $k$. The lift commutes with every tick by substitution in the stencil. A single isolated switch has no other copy in that interval for any circumference larger than $3k$, covering the reviewed $4k+1$ minimum. At $k=2$ unequal external controllers need only agree on $[-2,4)$ with the stated unit change at 4. This sufficient test concerns Bob’s response and port prefix. A residual outside the interval may still be visible to a broader reader.

## 2. Exact balance and deletion

For a fixed local program keep each start $z$ with its same weight on both sides. Take any identical local prefix $h$ on the paired runs. Define $M(h,r)$ as the sum over the open starts in that prefix whose unswitched final current equals $r$. At $(h,r+1)$ the closed starts contribute an identical mass, while the open contributions change from $M(h,r+1)$ to $M(h,r)$. Cancellation and cycling through all residues give

$$
\mathcal L_0(h,\text{current})=\mathcal L_1(h,\text{current})
\quad\Longleftrightarrow\quad
\forall h,r,s\quad M(h,r)=M(h,s).
$$

In [Balance.lean](Balance.lean), `port_balance` joins the actual update to this equivalence. The record function allows an arbitrary rendering of the past port pairs together with any side information identical on each paired start. That freedom bounds mathematical distinguishability. It grants no physical reader of $z$. The weights need only admit zero, addition, reassociation, interchange and left cancellation as specified by `Sums`. These hold for real nonnegative masses by the real addition laws. Normalization is immaterial.

If one open residue is missing at $h$, every open start in that prefix has weight zero under balance. More generally suppose one side of a required transcript equality has no preimage except already excluded starts. Its total is zero. The finite sum on the other side is zero as well, hence all its terms vanish by nonnegativity. `delete` proves this step under the zero-sum property. Induction makes arbitrary prior sound deletions reusable. For sixteen starts at most sixteen strict reductions can occur. Survival leaves feasibility open.

## 3. Removal controls

* **A prefix that changes.** At $q=2$ give two open starts mass one half each with initial records $(0,0),(1,1)$. Flip both prefix and current. The two records swap. The laws agree although the initial masses are concentrated at one residue per prefix. In the other direction start with $(0,0),(0,1)$ and again flip both. The initial open masses are flat, yet all final prefixes equal 1. Matching marginal prefix laws alone already fails to justify the criterion in the first example.
* **Parity instead of the complete value.** At $q=4$ put equal weight on open currents 0 and 1 within one prefix. The new currents are 1 and 2. Parity stays fair and the full distribution changes. More generally parity balance in a fixed prefix equates just the two open parity totals.

These abstract controls remove premises of the inference. They make no reachability claim. For any autonomous comparison, check the cut, the retained prefix and the actual setting effect first. Directly compare complete transcript masses whenever these conditions fail. The graph still permits causal communication on every open path. No source law, independently triggered later choice or Bell nonlocality follows.
