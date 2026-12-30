# Does OI predict cosmic polarization rotation?

30 December 2026 · [Investigation #2127](https://github.com/amaybaum/incompleteness/issues/2127) · Conditional research

## Decision

A cubic rule can preserve mirror symmetry and still respond differently to two mirror probes on a structured background. The rounded rule gives an exact example. We found no derivation of cosmic polarization rotation from OI 3.2.4. A null prediction follows for a specific symmetric optical sector. The release leaves those hypotheses open for physical photons.

Three parallel analyses of the rules, boundary and vacuum law ran alongside the lead's observational analysis. The lead combined the arguments and constructed the small lattice test after the initial work. The investigation used the released corpus and primary literature independently of Claude. No priorities, premises or papers change. No claim of novelty, Lean certification, specialist replication or new sky measurement is made.

**Goal.** Decide whether the proposed origin of vacuum evolution gives an independently falsifiable prediction for photon propagation, and identify any further premise required. The baseline is [release 3.2.4](https://github.com/amaybaum/incompleteness/releases/tag/3.2.4), commit 47e1d0f6fad05f4385392663077c627fb72f9ebc. Line references below use that revision.

## 1. Mirror symmetry and a native counterexample

Both displayed rules in papers/SM.md lines 240–242 and 362 commute with cubic reflections. Reflection merely permutes the six nearest neighbours. It commutes with addition, rounding of their sum and subtraction of the previous slice. This holds on the infinite lattice and compatible periodic boxes.

In a transported polarization basis write $P=Q+iU$ and $P_{\rm out}=e^{2i\beta}P_{\rm ref}$ up to a positive normalization. A reflection reverses the sign of the angle modulo $\pi$ if the physical identification of polarization, the medium and measurement transform accordingly. The statistic $\operatorname{Im}(P_{\rm out}P_{\rm ref}^*)$ is odd. A parity-invariant conditional background distribution and mirrored readout weights therefore give zero expectation of this statistic. A particular sky need not give zero. Conditioning on a source class $C$ generally maps the law to the one conditioned on its mirror $PC$.

A deterministic direction-independent angle invariant under its own mirror satisfies $2\beta=0\bmod\pi$. The branch continuously connected to identity through symmetric nonzero transmission has $\beta=0$. A right angle is a separate possibility for an angle defined only through linear polarization. At zero polarization the angle is undefined. These arguments leave room for anisotropic splitting of linear modes.

SM line 130 distinguishes proper rotations from the full cubic group for a helicity term such as $\mathbf A\cdot\nabla\times\mathbf A$. Substratum.md line 478 excludes degenerate polarizations from the scalar dispersion argument. SM lines 406–410 concern the symmetric carrier. SM line 897 distinguishes flat cutoff hypercharge from physical electromagnetism after symmetry breaking. The latter has a curved contribution. Weak chirality alone supplies no quantified cosmological optical response.

### A period-four witness for both rules

Use coordinates $a,b,c$ modulo four, $C=(1,0,-1,0)$ indexed from zero and brackets for indicators. Put

$$
F(a,b,c)=(-1)^b[(a+b)\ {\rm odd}]C_c+
(-1)^c[b+c=1\bmod 4]C_a+
(-1)^a[c+a=3\bmod 4]C_b .
$$

Each term has zero neighbour sum. The two shifts along one axis cancel those along the other axis in the indicator, and the shifts of $C$ sum to zero. The field ranges from $-2$ to $2$. Use $q=8$ with representatives 0 through 7 as in SM line 368. Take the consecutive slices $2+F,2+F,2-F,2-F$ and repeat. On every slice the neighbour sum is 12, so the selected force modulo 8 and rounded force both equal 4. The update is exactly $4-x_{\rm previous}$. Periodic extension gives a solution on the infinite lattice.

For the raw field $x$, form a matrix at each site $r$ with rows along the coordinate axes and columns indexed by $p=1,2,3$,

$$
D_{ip}(r)=x(r+e_i)^p-x(r-e_i)^p .
$$

The spatial sum of $\det D$ is $-288$ per period cell in every phase. Permuting or reversing axes acts by the corresponding signed row permutation. Under a mirror the sum becomes $+288$. Averaging over translations, proper cubic rotations and time phases gives a homogeneous, stationary ensemble with a nonzero pseudoscalar. Reversing the time sequence amounts to a phase shift. Including its mirror equally restores parity. The orientation was prepared. This is a structured alternative to uniform counting, with cubic symmetry only.

### A local response to a mirror probe

Pick a center and an ordered signed orthonormal cubic frame. On the current slice subtract $1,2,4$ modulo 8 at the three positive tips of this frame, respectively. Update once and read the center directly. Use the same phase and prior slice for both probe classes. Average uniformly over the 64 translations and 24 frames of each handedness. Equivalently keep the probe fixed and rotate and translate the background. All four phases give the same counts.

| Law and input | Right-handed frames giving 2 | Left-handed frames giving 2 | Probability gap |
|---|---:|---:|---:|
| Rounded, prepared field | 832/1536 | 820/1536 | +1/128 |
| Rounded, mirrored field | 820/1536 | 832/1536 | −1/128 |
| Selected, either field | 144/1536 | 144/1536 | 0 |

The rounded output distributions differ only at values 2 and 5. Total variation is $1/128$. With equal prior probabilities the best single-output classification advantage over chance is $1/256$. Changing the probe to additions $1,2,3$ avoids wraparound and removes the effect for both laws. The selected rule adds the probe linearly and cannot distinguish the two handed frames by this center reading.

**Why the rounded effect survives averaging.** If $k$ of the three subtractions wrap around, the modified sum is $5+8k$. Define $M_{ij}=[x(r+e_i)<j]-[x(r-e_i)<j]$ for columns $j=1,2,4$. At a given center the difference of the two frame counts weighted by $t^k$ is $(t-1)^3\det M$. Summation over each axis sign gives its corresponding threshold difference times $t-1$, and alternating over axis permutations gives the determinant. On the positive phase only four centers contribute, $(0,0,2),(0,2,0),(0,2,2),(2,2,0)$. Each gives determinant 1 and prior value 2. For $k=0,1,2,3$ the center returns $0,2,5,0$, respectively. Thus the coefficient vector $(-1,3,-3,1)$ gives $4\cdot3=12$ excess occurrences of 2. The other sign is the translation by $(2,2,2)$. Direct enumeration checks all phases and mirrors.

This finite amplitude effect depends on the representative convention. It uses an externally prepared pattern and probes. It establishes neither spontaneous selection, transverse waves, propagation over a distance, a linear response nor a cosmological angle. The number $1/128$ has no angular units.

## 2. Boundaries, loss and actual interactions

Consider a fixed physical polarization mode $V$ contained in each visible region $B_t$. For a common global state $\rho(t)$ with those subsystem factors,

$$
\operatorname{Tr}_{B_t\setminus V}\operatorname{Tr}_{B_t^c}\rho(t)
=\operatorname{Tr}_{V^c}\rho(t).
$$

The classical statement is summation over the same variables in either order. A passive change of cut alone leaves that mode unchanged at each time. This comparison assumes neither resetting nor interventions on the discarded variables. A real medium, whose state can influence the mode before marginalization, is a separate dynamical question. See papers/Main.md §1.4 and papers/GR.md Appendix A for context.

On the component-symmetric branch of SM Proposition 4b a predetermined moving site mask has the form $B_t\otimes I_6$. If the dynamics, source law, successive masks and exact reduction all respect independent component sign changes and permutations, the two-time linear response blocks commute with that group. Sign changes force them diagonal and permutations make the entries equal. This extends the symmetry test to a component-complete moving cut with memory. It remains a carrier result. It requires fresh justification for a physical photon map or a history-dependent selection.

**Control for selection.** For incoherent rays of equal initial polarization with respective rotations $\pm\theta$, give them relative weights $1\pm m$, $|m|\le1$. The normalized multiplier on $Q+iU$ is $\cos(2\theta)+i m\sin(2\theta)$. The inferred half-argument reverses with $m$. A common rotation of the rays is instead invariant under reweighting. Selection can change an inferred angle when there is structure to select.

**Control for active filtering.** Write $R$ for a plane rotation, $W_0=(I,0)^T$, $W_1=(I,I)^T/\sqrt2$, and let $W_2$ be the block column with blocks $I,R(2\theta)$ divided by $\sqrt2$. For $P_i=W_iW_i^T$ direct multiplication gives

$$
W_0^TP_2P_1W_0=\tfrac14(I+R(-2\theta))=\tfrac12\cos(\theta) R(-\theta).
$$

Reversing filter order flips the angle at equal loss. The ordered physical filters supply handedness. Passive re-description with identity propagation and return to the initial basis gives identity. This separates a possible mechanism from a consequence of tracing out variables.

## 3. What a vacuum history can determine

GR §7.1 lines 392–420 gives a local expansion in $X=H^2$ with slope $3\nu/(8\pi G_0)$ and free quadratic remainder. In the flat Type II implementation with conserved nonvacuum fluid and $p_\Lambda=-\rho_\Lambda$, Bianchi consistency gives $(\rho_f+\rho_\Lambda)\dot G+G\dot\rho_\Lambda=0$. Substitution of the Friedmann equation gives $d(G^{-1})/dX=(8\pi/3X)d\rho_\Lambda/dX$ along a locally invertible history. It leaves the higher coefficients free. A direct identification with a minimally coupled homogeneous canonical rolling scalar would require $\rho_\phi+p_\phi=\dot\phi^2=0$, ruling out rolling in that identification.

Even granting the entire background, minimal Maxwell propagation on homogeneous isotropic FLRW gives zero extra rotation. In contrast, one can hypothesize the probe term $-\Theta F_{\mu\nu}\tilde F^{\mu\nu}/4$ with dimensionless $\Theta$. Its background contribution vanishes at electromagnetic $F=0$. It changes the wave equation by a term proportional to $\partial_\mu\Theta$. In one CMB sign convention the geometric-optics result for a thin source plane is

$$
\beta(z)=[\Theta_0-\Theta(z)]/2 .
$$

See [Nakatsuka, Namikawa and Komatsu, Eq. 2](https://arxiv.org/abs/2203.08560). Rapid evolution across the CMB visibility function requires a transfer calculation. A changing parity-even scalar alone cannot supply the spatial pseudoscalar needed for a reflection-invariant action with this term. A handed background or an explicit parity-breaking coupling is extra input.

For a smoothly invertible history $X(z)$ and any smooth slowly varying angle $b(0)=0$, set $\Theta(X)=\Theta_0-2b(z(X))$ on that history. Thus even an exact expansion history is compatible at probe level with many rotations. This construction establishes underdetermination of the background-based inference. It does not supply a microscopic OI realization.

A narrower hypothesis $\Theta=f(y)$, $y=(\rho_\Lambda-\rho_{\Lambda0})/\rho_{\rm crit,0}$, with the required orientation input gives

$$
\beta'(0)=-f'(0)\nu(1+q_0),
$$

where $q_0$ is the deceleration parameter and $H'(0)=H_0(1+q_0)$. The optical derivative is free. For monotone $y$ reaching nonzero $y_\star$, put $u=y/y_\star$. The curves $\beta_\star[u+\lambda u^2(1-u)]$, $|\lambda|<1$, all have the same endpoints and initial slope and remain monotone. Even these three constraints leave the interior rotation free. If the vacuum density is constant, this particular density-only response gives zero.

## 4. What the observations distinguish

The [POSSUM preprint, §§5–7 and Table 3](https://arxiv.org/html/2611.31411v1) reports 16,649 double radio sources, a rotation of $+0.48^\circ\pm0.35^\circ$ in the CMB convention and a $0.30^\circ$ common calibration prior. Its radio-only statistical significance is about 1.4 standard deviations. A common offset is degenerate with the rotation. [Eskilt's ACT and Planck analysis](https://doi.org/10.1103/hcsm-39qw) gives $0.277^\circ\pm0.057^\circ$ under its instrumental priors, with a separate dust robustness check at 3.5 standard deviations. [Lonappan, Keating and Arnold](https://arxiv.org/html/2612.13768v1) obtain a joint $0.200^\circ\pm0.036^\circ$ statistical $\pm0.064^\circ$ calibration result under a different calibration, about 2.7 standard deviations. Their Planck-only transfer result is $0.05^\circ\pm0.12^\circ$. These are overlapping CMB analyses, used here as alternatives.

### Detection versus timing

Use independent Gaussian radio and CMB summaries $(r,s_r)$ and $(c,s_c)$ in degrees. Treat the quoted errors as fixed. If both signals have the same true angle, the fitted angle is $c+w(r-c)$, where $w=s_c^2/(s_c^2+s_r^2)$. Compare this with a model where the CMB angle is free and radio rotation is zero. The difference between their minimized chi-squares is

$$
\Delta\chi^2=\chi^2_{\rm early}-\chi^2_{\rm common}
=(r/s_r)^2-(r-c)^2/(s_c^2+s_r^2).
$$

Both comparisons have one fitted amplitude. The ratio of maximized likelihoods is $\exp(\Delta\chi^2/2)$. These are non-nested templates. The ratio is neither posterior odds nor a detection significance. This diagnostic uses rounded published summaries, with no catalogue or map refit.

| Assumptions | Radio weight | Common angle in degrees | Common angle / error | Common vs early likelihood ratio |
|---|---:|---:|---:|---:|
| Eskilt, statistical radio error | 2.58% | 0.2822 ± 0.0563 | 5.02 | 2.17 |
| Eskilt, add radio prior in quadrature | 1.51% | 0.2801 ± 0.0566 | 4.95 | 1.56 |
| Alternative joint CMB calibration, same radio prior | 2.47% | 0.2069 ± 0.0725 | 2.85 | 1.44 |

The first row reproduces the reported five-sigma scale. The last row is our sensitivity calculation. The radio data distinguish these timing hypotheses only weakly. The paper's roughly four percent radio weight refers to ACT alone, whereas the table here compares against the joint CMB estimate. A shared angle is possible for some late-evolving fields and some oscillating dark-matter models. A strictly early effect can leave the radio angle zero. Identifying the field responsible for acceleration would require independent evidence about its stress and evolution.

### A test that cancels a calibration offset

Compare matched redshift bins in the same fields with common angular reference, frequency coverage and selection. On an unwrapped angle branch use $a_{ij}=\alpha_j+\beta_i+R_i\lambda_j^2$, where $\alpha_j$ is a band offset shared by bins, and $R_i$ is a residual Faraday coefficient. With two wavelengths take the difference $d_j=a_{2j}-a_{1j}$ and form

$$
\frac{\lambda_2^2 d_1-\lambda_1^2 d_2}{\lambda_2^2-\lambda_1^2}=\beta_2-\beta_1.
$$

This removes a common calibration offset in each band and a pure wavelength-squared rotation. At least three bands provide a residual test. Field weights must match. Intrinsic source evolution, frequency-dependent emission, angle ambiguity, dust and bin-dependent calibration can still bias it. A constant achromatic cosmic rotation cancels too, so this test cannot replace absolute calibration.

For comparison, the [slow-roll profile](https://doi.org/10.1103/srfg-9fdy) in [Naokawa and Namikawa, Eq. 4](https://arxiv.org/html/2612.25071v1) gives the approximate fraction

$$
g(z)=\frac{1.77}{3\Omega_{\Lambda0}}\log\left(\frac{1}{1-\Omega_{\Lambda0}+\Omega_{\Lambda0}(1+z)^{-3}}\right).
$$

For the illustrative choice $\Omega_{\Lambda0}=0.7$, the fractions at $z=0.2,0.5,1,2$ are 0.295, 0.572, 0.799, 0.945. A $0.277^\circ$ CMB amplitude would give about $0.140^\circ$ difference between narrow bins at 0.2 and 1. A strict early-only model predicts zero there. A real sample needs the redshift distribution integrated with its weights. The radio mean need not equal the CMB value even for evolving dark energy. Some dark matter models also generate late rotation. The comparison tests profiles, with no identification of a unique substance. These numbers are external model illustrations, independent of OI.

## Verification and next decision

Run the supplied replay with Python 3.10 or later from this directory using `python3 -I -B replay.py`. Only the standard library is required. Exit zero means the discrete controls and the rounded numeric summaries match `expected.json`. The integer tests cover all 48 orientations, 64 centers, four phases, two rules and their mirrored backgrounds. The question-one investigator separately recomputed the probe counts from the stated field and operations without using the lead's code. This is an internal cross-check by another AI instance. The optical arguments remain analytical, the sky comparison is summary-level and the extension to propagating modes remains open.

The decisive next test is a controlled propagation measurement. Try to identify two degenerate transverse modes in a single microscopic evolution, with a source and a calibrated receiver. Reverse the prepared handedness, vary range and amplitude, and compare the signed phase with source-only and receiver-only controls. Require a common signal after excluding local threshold effects. If there is no transverse pair or the effect stays at the endpoints, stop the optical interpretation there. A positive result would still require a physical explanation of cosmological state preparation and an independently predicted redshift law.
