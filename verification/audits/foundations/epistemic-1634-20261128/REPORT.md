# Knowledge beyond direct observation

**Goal link (§A.47).** Determine for #1634 how observational incompleteness constrains justified knowledge of specified physical properties. [#1634](https://github.com/amaybaum/incompleteness/issues/1634)

**Status.** Paper argument for independent exact-head review. The source snapshot is `feca0cd4368d8845ea9570f77844df19098b81d8`. The plan at `560afa257f4b7c0dbbe549aa457f30c2a7bd81b3` received independent `ACCEPT`. [Owner authorization](https://github.com/amaybaum/incompleteness/issues/1634#issuecomment-7240991046), [accepted plan](https://github.com/amaybaum/incompleteness/blob/560afa257f4b7c0dbbe549aa457f30c2a7bd81b3/verification/audits/foundations/epistemic-1634-20261128/PLAN.md), [independent plan review](https://github.com/amaybaum/incompleteness/pull/1637#issuecomment-7241164018)

An observer can establish the value of a property it has never sampled if a reliable retained record determines that value under independently warranted premises and the observer can carry out the inference. The obstruction to a guaranteed exact answer is a pair of admissible cases that agree on the record and disagree on the target. Whether the observer can recover a particular property differs from whether it can identify the full state.

## Records, premises and targets

Fix a physical observation protocol, its primitive sampling operations and an inference horizon. A case $s\in S$ describes the relevant configuration or history, including the observer's recorder and, where hypotheses vary, which model governs the case. The map $\pi:S\to O$ returns the record accessible to the observer at that horizon. The target $q:S\to Q$ has the same physical meaning in every case compared. Direct access to $q$ means that an available primitive operation samples the target itself at its declared locus. A physical interaction registers the sample, memory retains it, and deduction uses the retained record and other premises.

Premises $P$ specify a nonempty admitted class $A\subseteq S$. They may concern the mechanism, preparation, calibration and reliability of the record. Their empirical use requires independent grounds available to the observer for restricting the alternatives to $A$. Such grounds can include prior observations or a separately qualified preparation. They can be informative about the target. Assuming the target assertion or selecting a model solely for fitting the trial record fails this requirement. Case-varying auxiliary evidence $e(s)$ available to the observer can enter the record as $(\pi(s),e(s))$. At an attained pair $(o,e_0)$, conditioning on $e=e_0$ gives the same set of compatible cases $\{s\in A\mid \pi(s)=o,\ e(s)=e_0\}$. A physical claim requires that the actual case satisfies $P$ and the record is correctly interpreted.

Two admitted cases are record-equivalent for this protocol if their retained records are equal. For $o\in\pi(A)$ the compatible cases form the nonempty fibre

$$
F_A(o)=\{s\in A\mid\pi(s)=o\}.
$$

An exact answer at $o$ is required to be correct for every admissible way of obtaining $o$. Uniform recovery asks for one function $d:\pi(A)\to Q$ with $d(\pi(s))=q(s)$ for every $s\in A$. The success test applies to the answer a decoder returns and is independent of any definition of knowledge. A claimed record outside $\pi(A)$ conflicts with the joint model and record assumptions. An empty fibre gives no case in which to certify a value.

## Exact recovery

**Instance, necessity.** If the answer $a$ is correct at $o$ for all admissible cases, then $q(s)=a$ for every $s\in F_A(o)$. In particular, if $s,t\in F_A(o)$ have $q(s)\ne q(t)$, any answer at $o$ fails in at least one of the two cases.

**Instance, sufficiency.** If $q$ takes a common value $a$ on $F_A(o)$, returning $a$ at $o$ meets the success condition. Any other output fails because the fibre is nonempty. This establishes the exact value as a semantic consequence of $P$ and the record.

**Uniform recovery, necessity.** If $q|_A=d\circ(\pi|_A)$, then cases $s,t\in A$ with $\pi(s)=\pi(t)$ have the same $q$ value because $d$ receives the same input. In particular a uniform decoder requires instance recovery on every attainable record.

**Uniform recovery, sufficiency.** If $q$ is constant on every nonempty fibre, the set of pairs $\{(\pi(s),q(s))\mid s\in A\}$ is the graph of a function on $\pi(A)$. Its value at $\pi(s)$ is $q(s)$ for every $s\in A$, giving the required factorization. Every point of $\pi(A)$ occurs, so the function is unique on that domain.

With $K$ attainable retained records, a uniform decoder has at most $K$ distinct outputs, so $|q(A)|\le K$ is necessary if $K$ is finite. For the complete-case target $q(s)=s$, more than $K$ possible cases obstruct uniform recovery. When several records are possible, the count alone need not decide whether a specified record has a singleton fibre. The proof works with arbitrary case sets and leaves total-carrier finiteness (OI posit A1) outside its premises. The count is for the declared horizon and retention. [Substratum Proposition 24.5, access and resource scope](https://github.com/amaybaum/incompleteness/blob/feca0cd4368d8845ea9570f77844df19098b81d8/papers/Substratum.md#L348-L361), [observer-relative finiteness](https://github.com/amaybaum/incompleteness/issues/1007)

At the zero-record boundary, $\pi$ is constant and the one nonempty fibre is $A$. An exact answer then needs $q$ to have a single value across the premises alone. Those premises can themselves encode earlier empirical evidence. With a nonconstant record, independent evidence can restrict $A$ and remove candidates from a fibre without changing the trial protocol. Conversely, adding an inferred value $g(\pi(s))$ from a fixed rule to the retained record preserves its distinctions. Equality of the original records implies equality of both entries of $(\pi(s),g(\pi(s)))$, and the first entry preserves any original difference.

The graph construction gives a set-theoretic decoder. To use it, an observer needs an effective representation of the record and premises, a usable inference rule or proof, and enough time and storage to apply it. A probability model can support a credence when several target values remain possible. A predictor can also meet a specified error tolerance even if exact recovery fails. [Halpern and Moses, §6](https://arxiv.org/html/cs/0006009v1#S6), [Computation, record identifiability and computability](https://github.com/amaybaum/incompleteness/blob/feca0cd4368d8845ea9570f77844df19098b81d8/papers/Computation.md#L70-L88)

## A single readout under two setup conditions

A schematic binary apparatus has a signal $x$, an enable setting $c$, a latch with value $h=c\land x$, and an unread bit $z$. The observer is a recorder subsystem. At the inference horizon it has read the signal once, passively, and holds the exact bit $m=x$. There is one sampling operation at the signal locus. The apparatus law and the recorder's exact copying and retention are stipulated. At this horizon the cases have the form

$$
s_c(x,z)=(c,x,z,c\land x,x),\qquad
\pi(s_c(x,z))=x,\qquad q(s_c(x,z))=c\land x,
$$

where the fourth coordinate is the physical latch value in every case and the fifth is the recorder bit. In each model with fixed $c$, use the same signal probabilities $p_0,p_1>0$ with $p_0+p_1=1$. Both values of $z$ are possible for each $c,x$.

**Enabled with independent setup evidence.** A setup certificate available to the observer establishes the gate law and that the installed setting is $c=1$ for this trial. It concerns the circuit before the trial, leaving both signal and latch values possible. Conditioning on that certificate gives $A_+=\{s_1(x,z)\mid x,z\in\{0,1\}\}$, with $\pi$ still the trial record alone. For either record $o$, its two cases $s_1(o,0)$ and $s_1(o,1)$ have $q=o$. The observer can apply the gate law and return the retained bit, giving a uniform decoder for $h$. The two cases differ in $z$, so the same record cannot identify the complete configuration. With the trial record absent, $A_+$ contains cases with both latch values and the setup evidence alone supplies no exact answer for $h$.

**Enable setting unresolved.** Suppose the gate law is given but the setting certificate is unavailable. Admit $A_*=\{s_c(x,z)\mid c,x,z\in\{0,1\}\}$. For each displayed bit $o$, $\Pr(\pi=o\mid c=0)=p_o=\Pr(\pi=o\mid c=1)$, since the recorder copies the same signal prepared with the same law. This equality concerns the trial readout. The extra setup evidence in the enabled analysis is a separate input. At $o=0$ all four compatible cases have $h=0$, so the instance is identified. At $o=1$, the cases $s_0(1,0)$ and $s_1(1,0)$ have identical records and latch values $0$ and $1$, respectively. They defeat exact recovery at that record and any uniform decoder over $A_*$. The same mechanism admits both settings, and the visible law supplies no reason to exclude either.

In the enabled model, the recorder bit and latch value agree at the same time. Under #1558's broader contemporaneous-correlation definition, this counts as direct physical observation of $h$. Under the sampling definition here, the primitive read is direct for $x$ and the result for $h$ is a deduction through the certified gate law. #1558 already analyzes the role of known laws, invariants, prior information and who holds the records. This example fixes who holds the record and keeps the trial law the same across the two setup alternatives. [#1558 definitions](https://github.com/amaybaum/incompleteness/blob/2fdc498dac611d09c6e2bd76d363dc3cd8ebc306/verification/programmes/oi-qm/reconstruction/witten-everett-1558-20261125/REPORT-r2.md#L279-L287), [#1558 §5.4.3](https://github.com/amaybaum/incompleteness/blob/2fdc498dac611d09c6e2bd76d363dc3cd8ebc306/verification/programmes/oi-qm/reconstruction/witten-everett-1558-20261125/REPORT-r2.md#L310-L357)

## A compact-circle spectral record

The domain for this comparison is the family of perturbative closed bosonic string descriptions on a flat circle of radius $R>0$ with fixed $\alpha'>0$. Compact momentum and winding have integer labels $n,w$ and the two oscillator levels are $N,\tilde N$. Delgado gives the squared-mass formula and level matching

$$
M^2=\frac{n^2}{R^2}+\frac{w^2R^2}{(\alpha')^2}+\frac{2}{\alpha'}(N+\tilde N-2),
\qquad N-\tilde N=nw.
$$

The T-dual description uses $D(R)=\alpha'/R$ and interchanges $n$ and $w$. [Delgado, *The Bubble of Nothing under T-duality*, §2, Eqs. (2.4)–(2.6)](https://arxiv.org/html/2312.09291v2#S2)

Choose $N=\tilde N=1$ and the two sectors $(n,w)=(1,0)$ and $(0,1)$. Both satisfy level matching since $nw=0$ and their oscillator term vanishes. The idealized record $\pi_{\rm spec}(R)$ is the unordered pair of squared masses with one entry per sector, counted twice if coincident. Writing the entries in sector order for the calculation gives $(R^{-2},R^2/(\alpha')^2)$. Under $R\mapsto D(R)$ the first entry becomes $R^2/(\alpha')^2$ and the second becomes $R^{-2}$. The momentum and winding sectors exchange and the unordered record agrees.

For the converse on this record family, suppose $R'>0$ produces the same pair as $R$. Its momentum entry $(R')^{-2}$ must equal $R^{-2}$ or $R^2/(\alpha')^2$. Positivity gives $R'=R$ in the first case and $R'=D(R)$ in the second. Since $D(D(R))=R$, the fibre is the orbit $\{R,D(R)\}$. One decoder takes the minimum squared-mass entry $a$ and outputs $\{a^{-1/2},\alpha' a^{1/2}\}$. At $R=\sqrt{\alpha'}$ the two entries are $1/\alpha'$ and the orbit contains one radius. At every other admitted radius both distinct description parameters share the record. Level matching in these sectors permits both descriptions.

The record image consists of pairs of positive squared masses $a,b$ with $ab=(\alpha')^{-2}$. The product follows from the entries above. Given a positive pair satisfying it, $R=a^{-1/2}$ produces $a$ and $1/((\alpha')^2a)=b$. An observed pair incompatible with this image after accounting for measurement uncertainty would challenge the joint spectral and measurement assumptions. Empirical use would require independent grounds for applying the circle model and identifying the measured sector pair, along with a calibrated $\alpha'$ and reliable mass measurements. The differing radius coordinates label descriptions related by duality on the declared observable family. Claims about the physical existence of strings, compact dimensions or distinct universes require evidence beyond this relation. [#1634 case-study scope](https://github.com/amaybaum/incompleteness/issues/1634#issuecomment-7239921352), [Structure §7.7.3](https://github.com/amaybaum/incompleteness/blob/feca0cd4368d8845ea9570f77844df19098b81d8/papers/Structure.md#L477-L483), [#1556 bridge audit](https://github.com/amaybaum/incompleteness/blob/feca0cd4368d8845ea9570f77844df19098b81d8/verification/audits/foundations/oi-string-bridge-1556-20261125/REPORT-r3.md#L27-L36)

## Relation to existing results

The fibre condition in the fixed-model passive setting is Substratum Proposition 24.5(i). Taking a case to be its supported initial state and the record to be its retained passive word gives that instance decision in the notation above. Proposition 24.5(ii) also proves a trace-length bound under finite reversible dynamics. Proposition 24.4 addresses a different data requirement, the recovery of a predictive quotient from exact word probabilities under a support and state bound. Main §3.4 identifies a class of finite observable laws admitting several representations. #1602 separately analyzes what a specified geometry protocol can distinguish. [Substratum Propositions 24.4–24.5](https://github.com/amaybaum/incompleteness/blob/feca0cd4368d8845ea9570f77844df19098b81d8/papers/Substratum.md#L331-L361), [Main §3.4](https://github.com/amaybaum/incompleteness/blob/feca0cd4368d8845ea9570f77844df19098b81d8/papers/Main.md#L439-L441), [#1602 UNIFY-1A result](https://github.com/amaybaum/incompleteness/issues/1602#issuecomment-7195027332)

The factorization is standard. Halpern and Moses evaluate propositions over points with the same local view in a specified system. Rothenberg's parameter identification concerns alternatives with the same observable distribution. In the latch cases the current record fibre is a set of cases with one realized sample, and equality of record laws is a separate property of the two models. Breuer studies physical discrimination of present states when the apparatus is part of the system it measures. Extending any such restriction to what an observer can infer about its own state requires specifying the total accessible record and the warranted preparation and model class. [Halpern and Moses, §6](https://arxiv.org/html/cs/0006009v1#S6), [Rothenberg, *Identification in Parametric Models*, §2](https://doi.org/10.2307/1913267), [Breuer, *The Impossibility of Accurate State Self-Measurements*](https://cqi.inf.usi.ch/qic/Breuer95.pdf)

The contribution is a synthesis of the standard recovery condition and two model applications. The latch construction holds fixed the distribution of the retained bit while varying the setup warrant. The spectral record deliberately omits the sector labels, which fixes the scope of the radius comparison.
