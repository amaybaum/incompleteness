# One bit that keeps acting and can remain hidden

**A × B · #2092.** Use the graph, coordinates and evolution of the [cone theorem](CONE.md). This gives a stronger control on its paired-history experiment and an exact cost of enlarging the observation. There are two initial ensembles below. Their conclusions must be distinguished.

## Acquisition with the entire surrounding world matched

In the iid uniform ensemble of unformed maps take four initial maps at sites −2, −1, 0, 1. Keep all other sites matched between two histories. Let h be the initial choice at −1. The maps act on $(j,b,x)$ in component, side, index order.

| Site | Initial output | Rank |
|---|---|---:|
| −2 | $(1,b,x)$ | 4 |
| −1 | $(h(1\oplus j),b,x)$ | 4 or 8 |
| 0 | $(j,b,0)$ | 4 |
| 1 | $(0,b,bx)$ | 3 |

Each history starts with positive cylinder probability $4064^{-4}$. At tick one, site −1 gives $(0,b,x)$ regardless of h. Site zero gives $(h(1\oplus j),b,0)$ and site one gives $(0,b,0)$. At tick two the latter is unchanged and site zero gives $(h,b,0)$. Every other site then agrees between the histories. The initial transient at −1 is gone. The two possible worlds now differ in **only one bit at one site**, which had an identical starting symbol. This is acquisition under native evolution. The initial word is selected for analysis. The law contains no instruction to assemble this particular device.

Let $g,r$ denote the site's varying phase and selector, G,R those at the receiving site one. After the write,
$$
R'=r,\qquad G'=G\oplus g\oplus R h.
$$
The phase and selector of the sender agree between histories indefinitely because its own L does not enter these coordinates, and its upstream inputs now agree. From tick three onward each new sender pair is iid fair by the unused leftmost factor. At tick two $G=R=g=r=0$ for both histories. Comparing the two receiving phases gives increments $(g,g\oplus R)$ in their joint pair. After the first two updates from tick two the increments are iid uniform on pairs and independent of preceding target phases, since $R_t=r_{t-1}$ and $g_t$ is fresh. Consequently the pair of receiver phases is then iid uniform. At limiting frequency $1/4$ the two complete receiver states agree now and differ at the next tick. At frequency $1/16$ their phases specifically go from (0,0) to (0,1). Use disjoint even and odd transition subsequences for the frequency argument. The simpler intervening mechanism is now isolated from all earlier differences except the single stored component.

There is a short reuse test. With target $(R,G)=(0,0)$, three successive **sender** pairs $(r,g)=(u,0),(u,0),(0,0)$ take it through $(u,0),(u,uh),(0,0)$. This both reads and restores a two-bit temporary state. Every finite such input word occurs with positive probability. The alphabet and the rule do not furnish an independent command port or a mechanism to recognize the end of a successful word.

## A second observation point changes the law one can distinguish

For a simple calibration of access, initialize all maps as independent uniform **formed** maps. The result also holds conditioning on any fixed edge field independent of the initial fair pairs, comparing the two alternatives for the hidden middle component h. Hold the other edges fixed. Put $A=L_{-1}$ and write a for $g_{-1}$. In this experiment the hidden site's initial phase and selector are unknown fair bits. At that site subsequent pairs are iid fair, independent of the initial right-hand configuration. One way to check this is to condition on the edge field. The leftmost new pair enters every site update via an invertible pair transformation, with old terms known. Thus at each tick an independent fresh pair remains.

**Right region alone.** At site one, the drive $(r,g\oplus Rh)$ is an iid fair pair even conditional on the earlier right-hand observations, because the current selector R is known from the last r or the initial state. The transform on strings is triangular and invertible for either h. Everything strictly to the right is determined by this drive and the initial right state. The complete right-hand laws, even over infinite time, coincide. Their total variation is **zero**. This integrates over unobserved incoming phases. The experiment keeping these phases identical between two worlds tests causal influence instead.

**Both neighboring sites.** Observe their symbols from time zero through m updates, keeping the owner site itself hidden. Eliminate the middle phase in the two successive right updates using $g'=g\oplus a\oplus r A$ and $R'=r$. All quantities on the left below are now observed.

$$
G_{t+2}\oplus G_t\oplus a_t\oplus A R_{t+1}
=h(R_{t+1}\oplus R_t).
$$

A selector change from t to $t+1$ reveals h once the response at $t+2$ arrives. Only the m selectors used in the observed updates count. For $m\ge1$ the exact distance is

$$
\boxed{\operatorname{TV}(\text{two flank histories for } h=0,1)=1-2^{-(m-1)}}.
$$

The m relevant selectors are iid fair, so they are all equal with probability $2^{-(m-1)}$. On that event, flip h and add $R_0$ to the initial hidden phase, leaving all other pairs unchanged. The hidden phase difference is constant. It cancels the component change at every observed transition, a measure-preserving pairing proving equality of the restricted laws. On the complementary event the displayed equation gives disjoint support. In particular the first update reveals nothing and the second gives balanced-prior success $3/4$. The same upper argument applies even with the whole two exteriors observed.

The middle endpoint indices $s_0,s_1$ never enter these equations or change a formed neighbor's image. They stay physically present while excluded from **both** exteriors under this setup. This stronger access therefore discriminates the component and still cannot discriminate the two indices. Those are different statements from inspecting the owner itself, or reading records exported before settlement. An added left-hand observation or synchronized copies at a common comparator are physical resources. This result does not claim the homogeneous directed law implements that apparatus. A future action that has to pass through the owner must confront precisely its information filter.

[flank_check.py](flank_check.py) evaluates literal acquisition maps, the reset test and exact two-flank laws through six updates. These joint-history results and the unbounded reuse arguments are mathematical proofs with finite controls.

## Time of access matters

Return to the **first**, four-letter experiment. An observer of site −1 from tick zero can inspect the distinguishing preparation itself. Start both flanks at tick two instead. The first two target selectors are fixed zero, then selectors are iid fair. The left component is zero from tick one, even if its two indices have yet to coalesce. The elimination equation therefore holds with A zero. The paired exteriors agree during the post-write transient until the first enabled update changes the response. The histories separate when the response following the first selector change is observed. For m updates starting at tick two the resulting TV is $1-2^{-\max(m-2,0)}$. Right alone still gives zero by triangular inversion of the fresh phase beginning at tick three, since the first increment is fixed and independent of h. Independent review checked finite prefixes of both experiments. Pre-positioning, a later simultaneous read and an observer born entirely downstream have genuinely different resources.
