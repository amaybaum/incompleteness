# Independent scientific result review · Q3–Q4 · #1991

**Private · WP-2 · #914 · 18 December 2026**

**Goal link (§A.47).** For #914, #1723, #1958 and #1973 M1–M3, determine whether the calibrated sequential experiment fixes an independent fringe, which records remove any ambiguity and how much physical necessity follows from the common mechanism.

**Verdict for the owner. PASS within the conditional scope below.** I find no blocking correction to the scientific head. The exact input-conditioned table and local calibrations leave a sharp one-component ambiguity in the unsorted fringe. Both directions of the attainable range and the two matched permutations check out. The new kernel proofs replay and support the specified scalar statements. The rest of the result depends on analytical arguments and supplied physical hypotheses. Keep the difference between a conditional table and an observer's pooled records explicit in any summary. A blind comparator with fair untagged square inputs alone cannot perform the reconstruction.

This review gives no scientific acceptance, publication, integration or merge decision. I was neither the author nor the admission reviewer. I worked independently on the frozen material and the cited sources, with no author assistance, other reviewers, searches for examples, trials or scientific computations beyond the single permitted replay.

## Scope and identity

I read the local owner record for #914 comment 7852208913, the applicable rules in AGENTS.md, revision 2 of PLAN.md, the freeze, scope, admission, law and immutable records, the admission decision and the seven immutable inputs. I used the stored comparison and commit records for the head identification. This is a scientific review of the captured head, independent of current branch, CI or landing status.

- Scientific head **faac5d930e9401060ee06c22d9a8a2c50be2dd21**, tree 3b049912f1046d01b4c21efe478574b96ebaaa9f
- Base 366041a4f02ecf0c8edeca14632aeb333fceb12b, then scope bd850166ca31431d6296f717516d3ae54da22f52, then law eeb0d79508d480e4270b5dd59c69fa3d66fed983, then the head above. The recorded single parents agree in order.
- PLAN.md SHA-256 fcfbcc20ecb44f9a52d49eb1a0cd876e56554a743dd5f2ff54f0f854a289e0df
- Freeze record SHA-256 e9e4f4c68f71e4393e9b6006f4cc5a382c21bd42d8f4df07700d4fda3a104c37
- Immutable manifest SHA-256 2c4e552ebe49cf598c5055a9ad74f380831728b3a18962f10a57b5b0fdc52ff5
- Ffinal-comparison.json SHA-256 36cb877ba967299b065face934547b6b5b6265d48d745b2b7ca47b376d59bf16

The freeze was at 20:19:31 UTC, scope recorded at 20:22:34, admission at 20:24:29, locked law at 20:25:58 and immutable inventory at 20:35:48. The prediction checkpoint already contains the joint event kernel, axes, rail convention, observation cuts, controls and reserved settings. The result specializes that law without refitting. The scope and law hashes persist unchanged. The recorded checkpoints meet their respective time limits.

I recomputed the following hashes. The five new Git blob identifiers match the complete paths-and-readings-914 inventory in the comparison. The two dependencies agree with the preserved #1987 copies and the recorded base dependency hashes.

| Input | SHA-256 | Git blob |
|---|---|---|
| SCOPE.md | 862d147dbe0ca37d00b52e90002bd8cc0fc03bc210b29459be0c65d453c3b9ee | 0591668f048d325ad0d3d81c95589eef77577263 |
| LAW.md | 168d5f6de3f71f7a2912f6be61c4a24ad3b8f3df88b387451ab4d7537d0fc443 | e72f03fe2b263fa000a8c1595cd501d697e88203 |
| RESULT.md | 2e9794f4a97d54631350d5b302921100e4dcc31d9d8f15dfb1ee33bd4e8331b6 | ee3db892e3ba8a130c9a1fec278be8474d01ceda |
| VERIFY.md | f284a81bc5df7f4757c44f00b00a37bc2e6c6799ef8d45486e5cf7133969cc7a | 7aa420f62de38744d2468232395810c5458dea2f |
| PortLaw.lean | a9ed65cd4b9ddd4b35a38eeed39088006c7041210a4015ba37dad094e5df7211 | 216af3d81332986906a1e61dc9481c2e0422b92f |
| Response.lean | 0e872cabe69f71809ea5947ba32e106ea8763b8b7109f2ae304891c484aae8ab | d33a9bba4331145a2f0067ea83dc21685952f77b |
| Support.lean | 3a91d58e6875d38d94de72d8e8da5d82cfda52df63115159a1456d264eb8ae2f | d20c39268a2d7f2e14ab396352b0fa5dbe7574f8 |

## Independent kernel reproduction

Before copying, the review directory contained only the admission document. I copied the three immutable Lean sources unchanged, checked their hashes and used exactly these invocations, once each in order, from F.

~~~sh
python3 -I private/meter.py review core Response
python3 -I private/meter.py review prior Support
python3 -I private/meter.py review ports PortLaw
~~~

The meter SHA-256 was 29566baa8b71b4ada7c8730897d11b62db0f18a7ff234ba622e09650b70b820e. The observed binary SHA-256 was e8baaa71855a616dc351028f3ad2200051b0671f423a1696a100e809302d5550 and Std.olean SHA-256 was bd7dd991679db475b373dde6a810bec0c216fa058b4401bf206ca3fdfefad077, matching the pinned Lean 4.33.0 setup. The meter used LEAN_PATH=. with -DwarningAsError=true -j1 -M3000 and the corresponding local object output. The imports run from Std through Response and Support to PortLaw. No author object entered the replay.

| Module | Exit | Seconds | Peak KiB | Combined output SHA-256 |
|---|---:|---:|---:|---|
| Response | 0 | 1.342598 | 802540 | 886c597c876a5f4ceca87b9e38a136c520d4b3cd81887cc774ae1f4c1115813f |
| Support | 0 | 1.421825 | 799460 | 3fd8989159970cc63f9fced69e18f90770919f1ef963d724559dcf66374ce45d |
| PortLaw | 0 | 2.365092 | 819312 | 8fe3a7371ea62446839d016844657339def4eb6fea102838ff4b231559b8cdd9 |

The recorded replay aggregate is 5.129515111002547 seconds of 240. The seven author invocations including development failures used 13.074133979011094 seconds of 540. Each replay output matched the corresponding final author output byte for byte (core, prior, p5). I checked all 29 printed dependencies against the declarations and VERIFY. PortLaw.predict and PortLaw.predictScan have no axioms. The following 27 report exactly propext, Classical.choice and Quot.sound.

- Response · sqMono, sqReflect, square, diskDot, branches, support.
- Support · nm, slope, constantTerm, noTilt, maximizeAxial, parityBound, repeatEvent.
- PortLaw · coordinates, build, columns, necessary, reflectLE, attainable, cancelPos, recover, recoverScan, momentum, separate, endFace, permutation, diagonal.

The proofs use ring reasoning with the indicated ordering hypotheses where needed. I found no admission, added scientific axiom, numerical oracle or unchecked compilation shortcut. The real instantiation, trigonometric bounds, general rank criterion, physical translation of the signs, feasibility of the apparatus, and quantum operator comparison remain outside the kernel. I checked them separately to the extent claimed below.

## From the real modes to observable records

I used $a_i=q_i+i p_i$ solely as shorthand for two real coordinates. Then $s_1+i s_2=\overline a_1 a_2/2$ and $s_1^2+s_2^2=J_1J_2$. This gives $|s|=(J_1+J_2)/2$ even on a partial launch. The canonical bracket gives $\{s_1,s_2\}=(|a_1|^2-|a_2|^2)/4=s_0$. The $s_0$ flow multiplies $a_1,a_2$ by opposite phases with exponents $-i\alpha/2,+i\alpha/2$, so $\dot s_1=-s_2,\dot s_2=s_1$ at unit drive. This also verifies the two remaining cyclic brackets and the sign of the scan. The $s_2$ flow acts on each real pair of guide components by a rotation through half the drive. A pole therefore gives actions $2\cos^2(\gamma/2),2\sin^2(\gamma/2)$ on a drive $\gamma$. At $-\pi/2$ the new imbalance is the old $s_1$. A prior $-\pi/2$ differential pulse takes $s_2$ into that coordinate. The $-\pi/4$ mixer aligns the positive diagonal. Inverse frames conjugate a rotation about $e_0$ into the claimed proper rotation about $n$.

Both a split launch and two locked pulses with the specified actions work. Pole phases can be left undefined. A common oscillator phase cancels from every component. Exchanging the guides sends $(s_0,s_1,s_2)$ to $(-s_0,s_1,-s_2)$. Reversing the differential phase convention conjugates the complex coordinate, while exchanging output labels reverses the measured sign. Neither changes the visibility. Changing only the physical kick with the plate fixed could change the correlations. External sampling of phase would require a new access analysis.

The integrated contact conserves $P$ and the local imbalance, translates $X$ by $u\,n\cdot s$, and turns the transverse pair by $u\sigma$. Add the active offset before returning to the original frame. At C the final contact senses the rotated projection before its own reaction can affect the read. Uniform translation gives the two sign probabilities $(1\pm w)/2$ for displacement $w$ in the allowed interval. Ties have measure zero. The displacements fit the stated rails. The positive joint law at fixed input and branch is the product of the two rail factors times $\lambda_{\sigma j}$, with C's factor evaluated on the transported modes. Summing both signs leaves that branch weight. This argument requires independence of each rail from the full stated upstream tuple. Individual fair histograms would be insufficient.

The four slots at B and four at C fit the specified axes and rates, with the conjugate setting using both C frame slots. The 2–4 transit, 3 and 6 latches, writes by 7 held through 8, later comparator and independently loaded shunts are consistent given the supplied one-way isolation. In particular the momentum line reads a preparation copy. Its operation requires no routing of the moving sign rail. Changing the line after fixation cannot change the earlier loads. An inaccessible copy persists. Neither inverse dynamics on all relevant correlations nor a working reset is demonstrated. The assumptions about early emissions, timing, power, old records, clocks, supports, unused exits and source keys have real force. Removing them could make a preset, reaction or rail position observable. The schedule alone cannot exclude that.

For each calibration pole the B sign mean is $\pm u$ with either plate and the direct C mean is $\pm1$. B calibration terminates before C. Label weights factor out of the calibration signs. On a blank both signs are fair and independent. With one half of the balanced pulse diverted, the remaining action is one, the shift is $1/4$, and the four cells are $5/16,5/16,3/16,3/16$ in plus-first order. C divides the surviving action equally. In either control both valid strobes can fire. There is no loss monitor. The ideal full-action condition and the rule to retain all attempts are indispensable.

### Square, ports and the inverse question

At fixed square input put $\beta=1/\sqrt2$. B's factor before division by two is $k_r=1+ru\beta g_y$. The C mean on a repeat is $\beta g_y$, on a cross it is $\beta g_{1-y}\cos\theta$, and on the extra axis it is $(-1)^y\beta g_{1-y}\sin\theta$. In particular $e_1\times e_0=-e_2$. Weighting by the branch masses reproduces every row in RESULT §1. With independent requests, $W_B=1/2+u/(2\sqrt2)$ and $W_C=1/2+(1+C)/(4\sqrt2)$. Thus the two scores and the full unlabelled square each determine just $C$ about the variable stock. Neutral bypass yields $C=\cos u,S=0$.

Holding the other bit, rails and controller fixed, the switching intervals have respective radii $u\beta$ at B and $\beta$ or $\beta|\cos\theta|$ at C. In this active half-gain family $|\theta|\le\pi/3+1/2<\pi/2$, so every cosine is positive. The comment on negative cosine is only a general sign convention. Independence gives positive simultaneous sensitivity $u/2$ on repeats and $uC/2$ on crosses, with the requested flips tested separately on crossed attempts. Cutting the enabled line removes the load dependence. A lucky correct bit outside an interval has no such causal interpretation.

On the split, B's sign remains a separate fair factor. The recombiner turns the single cross term into $\cos(\phi+\theta)$. For a group of mass $w$, summing B gives twice the respective port masses $w\pm(C_G\cos\phi-S_G\sin\phi)$. Thus the four positive-port deviations are $C_G,-S_G,-C_G,S_G$. The opposite port gives the negatives. Summation restores $w$ independently of phase. The quadratic action with two fields and the affine rail law leave no higher harmonic for these raw events. A fixed retained event is a sum of such cells, with actual policy weights if applicable. A gate selected using the terminal sign can change the denominator with phase. Keep zero-mass groups unconditioned and sum raw masses before calculating visibility. The positive-mass contrast is $|C_G+i S_G|/w$. A resolved nonempty branch has unit contrast. Full unsorted extrema occur at $-\arg Z$ and its opposite for nonzero $Z$. The zero-gain bypass gives the specified dark ports. There is no dark unsorted active phase by the strict norm bound below. The neutral half-gain reference has contrast $\cos(1/2)$.

**Direction checks.** For a crossed cell pair, the sum and difference after removing the common positive $k_r$ give $2w$ and $2\beta C_G$ in the four-times convention with positive transverse input. Change the signed projection for the normal test. Conversely $w,C_G$ fix every repeat and cross cell, and $w,S_G$ fix the normal cells. PortLaw.cancelPos, recover and predict apply under exactly these sign and nonzero conditions. For the ports use both signs at zero and plus at $\pi/2$ to get $w,C_G,S_G$. Substitution predicts all phases and switching port negates the two coefficients. These are recoverScan and predictScan. All implications hold for null cells as subnormalized equalities.

**Access qualification.** The inverse test takes the conditional laws given $x,y,z$ as data, as in PLAN §3 and RESULT §1. The comparator has no $x$ or scoring key. If it gets only the pooled square records for uniform independent bits, the crossed and normal cells both average to $w_G/4$, since $\mathbb E g_i=\mathbb E g_0g_1=0$. Repeat cells are $w_G(1+rtu/2)/4$. Hence just forwarding a momentum label or changing an axis on such pooled runs cannot reveal the missing component. Even the two aggregate scores carry only $C$. A controlled ensemble or externally tabulated input-conditioned observations are needed for the recovery statements. This qualification preserves the conditional-table theorem and rules out a stronger reading about local inference.

## Exact range, refinements and resources

For an affine calibration and observation slice, remove cells forced to zero and retain every equality including the marginal constraints. A convex average of witnesses positive on each surviving cell is simultaneously positive there. Small perturbations of either sign along any remaining null vector are therefore feasible. A target linear map vanishing on that space gives a unique answer. Conversely a nonzero image yields an attainable separation. A constant modulus on such a convex image with fixed positive mass implies a single vector, since the midpoint of two distinct vectors of equal norm has smaller norm. This is a statement about the entire feasible slice. It does not preclude an equal-length pair inside a larger set. Nonlinear costs or extra residuals require their own measurement equations.

Write the four biases at $+a,-a,+b,-b$ as $m+x,m-x,-m+y,-m-y$. The common row condition fixes the opposite means. Column bounds are equivalent to $|x|,|y|\le 1-|m|$. Each bias $b_j=2t_j-1$ yields weights $(1\pm b_j)/8$ with column mass $1/4$ and row masses $1/2$. Conversely every allowed joint law gives these biases and half differences. This connects PortLaw.coordinates and build to an actual generator, including saturated thresholds.

With the notation of RESULT define $d=Px+Qy$. An individual column contributes $(c\cos j-s b_j\sin j)/4$ and $(c\sin j+s b_j\cos j)/4$ to the cosine and sine sums. Momentum signing exchanges the unit and bias factors. Adding all four gives
\[
2C=cL-sd,\qquad 2S=s(A-B)m,\qquad
2(C_+-C_-)=c(A-B)m,\qquad 2(S_+-S_-)=sL+cd .
\]
These match the scaling of PortLaw.columns. In particular the sign of $S$ is opposite to $m$.

Since $P,Q>0$, necessity gives $|d|\le L(1-|m|)$. For sufficiency set $x=y=d/L$. This includes equality and both signs. PortLaw.necessary, reflectLE and attainable cover the ordered-ring steps with that real quotient supplied. Put $C_0=cL/2,R=sL/2,H=s(B-A)/2$. At fixed compatible $C$, define $f=1-|C-C_0|/R$. Thus $|S|\le Hf$ and
\[
C\le V\le\sqrt{C^2+H^2f^2}.
\]
Every intermediate length occurs. Here $C>0$ since $c>s$. For $f>0$ choose $m=0$ and $m=f$ to separate squared lengths. At either horizontal endpoint $m=0$ and $x=y=\pm1$ with sign given by $d$. At either vertical vertex $m=\pm1$ and $x=y=0$. This checks separate and endFace. The maximum norm is at the positive horizontal extreme because $0<H<R$ and norm is convex. There $V=L(c+s)/2<1$ by $L<\sqrt2$.

At fixed $m,d$, intersect $[-b_0,b_0]$ with $[(d-Qb_0)/P,(d+Qb_0)/P]$ for $x$, where $b_0=1-|m|$, then set $y=(d-Px)/Q$. These are exactly the residual choices. In the strict interior the point $x=y=d/L$ admits perturbations proportional to $(Q,-P)$. At $|d|=Lb_0$ the interval collapses, also when $b_0=0$. Consequently a known sine or the two momentum-resolved crossed cosine sums determine $m$ and both momentum rows, yet can leave different joint selector laws. The latter inversion uses $c(B-A)>0$ as in PortLaw.momentum. Both additions together still leave the same interval. Either alone is inclusion-minimal for the unsorted law away from the two horizontal endpoints in the stated menu. Joint delivery reveals every weight at calibration. Presets known by address also suffice. A selector-only resolved test could recover each bias since every $\sin j$ is nonzero. Hardware for such a tap must be priced separately. No ambiguity survives inspection of all addressed thresholds.

### Paired witnesses

The two bias lists have $d_{\rm I}-d_{\rm II}=[P-Q+(P+3Q)v]/2$. This vanishes at $v_0=(Q-P)/(P+3Q)\in(-1,0)$. They then have identical unlabelled calibrations, square cells and enabled local write laws, but $S_{\rm I}=0$ and $S_{\rm II}=-H(1+v_0)/2$. The plus probability at $\pi/2$ increases by $H(1+v_0)/4$ and squared visibility by $H^2(1+v_0)^2/4$. The momentum-only calibration also matches, while its input-conditioned test separates them. PortLaw.permutation supplies the equal projection and strict squared gap, given the real constraints. This is a length change under any common phase convention.

At $v=-1$ both sines vanish and $d_{\rm I}<d_{\rm II}$, hence $V_{\rm I}>V_{\rm II}>0$. Up to $v_0$, $C_{\rm I}$ strictly falls while $C_{\rm II}$ and $|S_{\rm II}|$ strictly rise. Continuity gives exactly one interior equal-visibility point. At that point $C_{\rm I}>C_{\rm II}$, so C's scores differ. The phase-referenced full scan still fixes both scores. This second witness is analytical.

Uniform addressing preserves the entire threshold multiset and the joint entropy $2+\tfrac14\sum_j h_2(t_j)$. The same comparison rail, setter, precision, equal-time routing, delayed copies, peak drives, terminations and charged residues suffice with a fixed permutation. The real-root preset is ideal, equally charged in each realization. Actions and endpoint free-mode energy match. This establishes equal provision in the declared model. Equality of actual heat, dissipated work, reset effort, preparation stability or microscopic costs has no proof. A readable wiring trace or a cost depending on correlation at a specific offset would need a different comparison.

## Marker, compensation, parity and alternatives

On equal pole priors the B likelihoods are $w_G(1\pm ru)/2$ independently of how the marker labels are partitioned. The optimal guess follows the sign, giving $D=u=a_{\rm read}$. Labels alone give no information. The sign drives the local load on time, whereas a late comparator has only later use. Access to both initial and final rail positions, for example, would expose the exact displacement. Sorting by the fair B sign on a split adds no fringe information. Delaying or shunting a copy at fixed contact leaves the unsorted detector law invariant.

The direct contrast $h=C$ equals $V$ exactly when $S=0$ here. A known fixed phase correction $-\arg Z$ before recombination attains the unit-analyser bound $V$ for the fixed path query if that trim is supplied. It is outside the untrimmed scored data. For the two possible crossed targets the vectors $Ce_0-Se_2$ and $Ce_1+Se_2$ have dot product $-S^2$. Their normalized sum and difference combinations have lengths $C,\sqrt{C^2+2S^2}$. Pairing these with the orthogonal unit combinations of any rigid analyser pair bounds the mean cross response by half the sum of those lengths. Alignment attains it for an unrestricted rigid frame. A separate choice per target can cost repeat sensitivity. Exact unit repeats fix both axes. This does not grant the hidden first query to C.

At the independent center both $u^2+C^2$ and $u^2+V^2$ are below one. At $x=y=-1,m=0$, the lower bounds $\cos(1/2)>7/8,\sin(1/2)>23/48$ imply $C>\sqrt3/2$. Both sums exceed one. Continuity gives equality along the intervening segment. The norm comes from the harmonic extremum and the action coordinates. Positive port masses constrain it without tying it to $u$ by a quantum disk.

For parity $\pi_x$ the two single signs are fair. On a cross the product term in four times the mass is $rt\,\pi_x u C_G/2$, and on the normal setting replace $C_G$ by $(-1)^y S_G$. On repeat the term is $rtu w_G/2$ for both mixtures. The fixed-cross total variation is $u\sum_G |C_G|/2$. Independent fair request flags halve this for the scored table. The diagonal repeat preserves the axial component at every kick and offset. The product means $1/2,0$ give agreement $3/4,1/2$, as TwoReads.repeatEvent and PortLaw.diagonal require. This furnishes a $1/4$ distinguishing event even without input tags. TwoReads.parityBound needs a separate projection comparison at its stated strength. The half-gain event does not license that substitution. Common processing or independent repeats use the actual joint rows. Extra accessible records cannot remove an existing distinguishing event. No arbitrary future menu or within-flight adaptive route is settled.

A single positive ensemble carries the occupied waves, independent rails, joint controller, references and paid copies through all specified operations. Pushing it forward yields the same control, calibration and retained laws. A transferred mixture of full exclusive arms is flat at the port, unlike a fixed-phase split. Uniform independent phase averaging removes the harmonic, and a phase bin retains its conditional mean phasor. Coarse agreement at the port leaves the underlying physical preparation and the finer tests open. Losing a late copy alone performs no phase averaging.

## Source checks and scope of correspondence

I matched the cited original files against the dependency records. The relevant comparisons are as follows.

- #1987 LAW §§1–3, RESULT §§1, 5–7, VERIFY, BENCHMARK and the two replayed modules supply the fixed-program meter, score, repeated-event and comparison context. A preselected exit rotation can be factored outside a fair kick average there. Conditioning on a correlated selector here generally leaves a biased kick. The joint expectation must be taken first.
- #1974 RESULT, HISTORIES and Recoil.lean support the event-resolution cautions. The rational weighted objective gives no continuous phase optimum. #1978 RESULT gives a positive reciprocal transport example. #1981 RESULT requires one realization over all continuations and separates exclusive arms from occupied waves. #1988 RESULT §§5–6 illustrates how a changed connection can invalidate an access restriction. None of their physical return mechanisms or numerical boundaries is needed for this proof.
- I compared the relevant #1989 and #1990 scientific records. In neutral mode write $U=e^{iu\sigma}$. Then $|\mathbb E U^2-(\mathbb E U)^2|\le \mathbb E|U-\mathbb E U|^2=1-|\mathbb E U|^2$. With the active plate, doubling the gain leaves $j$ fixed, whereas squaring doubles it. Conditioning on $j$ and removing its phase restores the argument. The unsorted active response at zero gain is $L/2$, and its two exponentials imply the stated cosine recurrence whenever the settings exist. The earlier variance comparison is independently recoverable. The #1990 distinction between marginal success and joint reliance motivates the control. No unpublished optimization or exchange result is needed.
- I checked the DOI and accessible abstract for Englert, Phys. Rev. Lett. 77, 2154, against the supplied bibliographic records. Only the statement about potentially stored information is attributed to that abstract. I did not have the full publisher text. Jakob and Bergou Eq. 16 confirms the comparison's context. Busch and Shilladay Eq. 14 is the orthogonal unbiased qubit common-POVM criterion. Mohan, Tavakoli and Brunner v2 Eqs. 2, 8 and 11 concern a qubit passed between readers. The subnormalized expression in Eq. 8 retains the preparation dependence. I used neither an unrestricted uniqueness theorem nor a full external operator certificate.

For a balanced pure marker with overlap modulus $v$, taking the partial trace multiplies coherence by the overlap, giving contrast $v$ at an ideal balanced output. In the span of the two marker vectors, the projector difference has trace zero and trace of its square $2(1-v^2)$. Selecting its positive eigenspace gives optimal equal-prior $D=\sqrt{1-v^2}$, with a zero operator at $v=1$. The symmetric positive square-root instrument has reversed pole amplitudes $\sqrt{(1\pm\eta)/2}$, so its basis sign is optimal, the overlap is $\sqrt{1-\eta^2}$ and the longitudinal sum is unchanged. The square scores then give equal performance at $2\eta=1+\sqrt{1-\eta^2}$, uniquely $\eta=4/5$ and $V=3/5$.

More stringently, at $l=n\cdot s$ the subnormalized output trace is $(1+r\eta l)/2$, the signed axial component is $(l+r\eta)/2$, and the transverse component is $\sqrt{1-\eta^2}(s-ln)/2$. A sharp second analyser gives exactly the four-times joint mass in RESULT §6. At matched $\eta=u$ the repeat product is $u$ versus the classical square's $u/2$. The crossed product is zero versus $\pi_x uC/2$. A scalar fringe fit cannot resolve these differences. The classical joint table can distinguish equal-mean mixtures and does not satisfy the general affine qubit premises. No experimental departure from the complete matched quantum set follows.

## Disposition and smallest useful next comparison

L1 contains explicit witnesses. L2 covers the complete installed selector family at the declared controls and incident action. The affine support criterion generalizes mathematically, with no extension to a wider physical family established here. Q1–Q2 retain an observable parity distinction. Q3–Q4 share a conditional classical contact and actual recombination law. Q5 still needs a common operational theory. M1 physical measurement sourcing remains **NOT PASSED**, including readiness and renewal. M2 reconstruction, broader M3 composition and M4 necessity and structural properness remain open. M5 gains restricted recovery at coarse port resolution. P-C is unresolved.

The phase is a supplied integrated frequency difference. Neither a universal scale nor a relative mechanical-action phase is fixed. Real mode mixing and cancellation, matrix composition and exhaustive threshold normalization do not force coherent summation over alternative histories, multiplication over arbitrary segments, composition through intermediate apparatus, observer and environmental states, or Born weights. No new foundational premise or empirical confirmation is warranted.

**Recommendation only.** To decide whether a reader can use the missing component without seeing individual input tags, the smallest informative addition to the scored comparison is one signed quadrature statistic with a known preparation law. In a separately declared even-mixture block use the paid normal analyser and retain $y=0$ rows from independent requests. The same-attempt agreement probability $q$ obeys $q=1/2+uS/4$. Predict the unsorted positive port at $\pi/2$ on independent balanced launches as $1/2-2(q-1/2)/u$. Keep the generator and timing unchanged, isolate any block control from the readers and charge that preparation. The two equal-table permutations predict different answers. This uses the existing parity and quarter-phase rows and requires no per-shot input tag. With unrestricted pooling of the original fair bits the statistic loses the signal. There is no reason to repeat an untagged uniform-square comparison in hopes of recovering it. This recommendation is for a separate decision. No further work was run.

Signed by **paths_result** · independent non-author scientific result reviewer · 2026-12-18 20:42:35 UTC
