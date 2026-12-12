# AX-WIN (#1049, #1236, lane 3): result record

**Standing.** Execution of the plan in `PLAN.md` (posted on #1049, comment 7474057074; the file is the
posted plan text, sha256 `78010b29f35b679bfeb2f527b3349b91e883cedd83071ba6123b4252f28f6e7c`), on branch
`research/ax-win-1049-20261207`, based on AX-CH's head `b2ac5bf8511766d646e7e11716baee7872bda35b`
(which contains JET-T's head `d6ef72c8d8851b6b08d595d1773432f6c143f8cc`, itself based on `main` at
`2f8544bbd283031068d58b85402967915ad7ea9e`). Not merged. Written by the designated writer. The one
independent non-author result review the authorization provides for was made at
`8960c29f12571b29c11de3656139b2b457520994`, verdict ACCEPT WITH FIXES; its fixes F1–F9 are applied
in the commit that follows that head.

- **Authority.** Owner `amaybaum`, 2026-12-07, recorded at #1049 comment 7474464474 and #914 comment
  7474463908: answer "Execute (Recommended)", option text "Run as posted on a research branch from
  AX-CH's head, Lean-first, one independent result review, no merge, no posit change." Method per the
  owner's directions at #914 comments 7465078572 and 7465392532, as relayed to the writer by the
  coordinating session.
- **Goal link (§A.47).** As in plan §1: #1049 (Foundational) and #1236. The unit decides whether G-R
  closes negatively for F_{2/5} and T_ax(κ ≠ 1/3) along all of A/ℓ² → ∞, or names the exact condition
  on which that depends.
- **Hypotheses carried.** H-ARCH (provisional), R-SITE, H-WIN, H-READ (physical source not passed,
  A1-08), as in AX-CH; the trajectory conditions NC₁, NC₂ (plan §2) and, in §5, R-AX(3/2). No premise
  of the framework is added or weakened; no posit-ledger item changes.
- **Layers.** [K] kernel-checked (`lean/AxisWindow.lean`); [exact] exact integer or rational
  computation (`comp/`); [paper] derivation in this record; [EA] external standard result, cited and
  not re-proved; [num] floating point, with a stated error bound where a check reads it; [desc]
  floating-point description that no check or verdict reads.

## 1. Verdict (plan §8)

Generated from the kernel statements of §3, the derivations of §4 and §5, and the control table of §6;
every control is green. Kernel verdicts are read from the compiler exit status (0) and `#print axioms`
(`lean/lean_output.txt`): each of the 20 printed theorems depends only on `propext`,
`Classical.choice` and `Quot.sound`; the module contains no `sorry`, `admit` or `native_decide`.

- **P-AX(NC): established**, lower bound under NC₁ and two-sided under NC₂ [paper on K; the upper half also on [EA]
  (DFT diagonalization of circulant operators and Parseval on ZMod N, not kernel-checked); τ_ax only for the upper half].
  Under H-ARCH and R-SITE, for an axis map f in T_ax(κ), 0 ≤ κ ≤ 1, along every family with
  A/ℓ² → ∞: under NC₁, τ_ax(T) ≥ c_P(κ) − o(1), and τ(T) ≥ τ_ax(T) when f is the axis map of a rule
  F ∈ T; under NC₂, τ_ax(T) ≤ c_P(κ) + o(1). c_P(κ) > 0 iff κ ≠ 1/3 [K]. κ ∈ {0, 1} with C_F > 0 is
  included. The bounds on τ_ax use no monotonicity or covariance of f; the step τ ≥ τ_ax needs F ∈ T,
  whose axis maps are monotone and covariant (AX-CH `axis_mono`, `axis_cov`).
- **P-SHARP: established** [paper on K; (ii) also on the [EA] norm bound of the upper half; CC-SHARP]. The residual-agnostic threshold is of order ℓ²;
  the forcing is not a member of T. Along A ≤ (C_F/|κ − 1/3|)ℓ²(1 − δ), no lower bound on τ derived
  from the κ-scheme comparison and |r| ≤ C_F alone holds; along A/ℓ² → ∞ the P-AX bound with
  |r| ≤ C_F at every site holds. The constant between is not decided.
- **N-AX(2) for the class: not established.** No proof of NC (Stage 2(a)) along A/ℓ^p → ∞ for any
  p < 5/2 was obtained. §5 proves NC₁ [paper] from a gradient condition, R-AX(3/2), for monotone, covariant members with 0 < κ < π²/12 (F_{2/5} included), not from the class axioms.
- **Class insufficient: not established.** No Stage 2(b) map was constructed.
- **Route refuted: no.** KW-EXACT holds, and on every simulated instance (54 member runs) the simulated
  RMS mismatch lies at or above P-AX's explicit finite-ℓ bound from the measured ⟨r(s), c⟩ at every
  t ≤ T.
- **Undecided** for the window ℓ² ≪ A ≲ ℓ^{5/2}: P-AX is conditional and NC is open. Gap G-R for
  F_{2/5} and T_ax(κ), κ ∈ (0, 1) \ {1/3}, stays open in the window, reduced to the averaged
  trajectory condition NC₁ (or its projected form, §7). Nothing is established for members outside
  T_ax(κ ≠ 1/3), for non-axis profiles or for rules outside T. **Owner criterion:** not met.

## 2. Setting

As in AX-CH §2. The torus has side N = 2πℓ ∈ ℤ; by AX-CH K1 the axis profile cos(x₁) stays constant
in the transverse directions and the member dynamics is the ring recursion
y(t + 1) = f(y_{n+1}, y_n, y_{n−1}) − y(t − 1), y(0) = y(1) = Y, Y_n = nint(A cos(n/ℓ)),
ρ = Y − A c, |ρ| ≤ 1/2, c_n = cos(2πn/N) = cos(n/ℓ). Writing f = 2y + κΔ₁y + r defines the residual
r for every axis map (`member_form`). T_ax(κ) is AX-CH's class: |r| ≤ C_F at chamber sites (y weakly
between its axial neighbours). The target φ is the 1/3-scheme from Y. Δ₁c = μc with
μ = 2cos(2π/N) − 2 ∈ [−4, 0] (`cmode_eigen`), so x_κ = 1 + κμ/2 ∈ [−1, 1] for 0 ≤ κ ≤ 1. S_x is the
unforced scalar recursion S(t + 2) = 2xS(t + 1) − S(t), S(0) = S(1) = 1; its closed form is
θ_κ(t) = cos((t − 1/2)ω)/cos(ω/2), cos ω = x_κ, since cos((t + 3/2)ω) + cos((t − 1/2)ω) =
2cos ω cos((t + 1/2)ω) and θ_κ(0) = θ_κ(1) = 1 [paper; agreement to 10⁻⁸ on every instance, §6].
NC₁(t) = (1/N)Σ_{n non-chamber}|r_n(t)|, NC₂(t) its RMS analogue; NC₁, NC₂ are their maxima over
t ≤ T. ‖c‖₂² = N/2 for N ≥ 3 [paper; checked on every instance].

## 3. Kernel statements [K] (`lean/AxisWindow.lean`, 413 lines)

| Plan ID | Statement | Witness |
|-|-|-|
| W1 | for an eigenvector c of Δ₁ (c(n+1) + c(n−1) = (2 + μ)c(n)): ⟨Δ₁y, c⟩ = μ⟨y, c⟩ | `proj_lap` |
| (W1) | c_n = cos(2πn/N) on ZMod N is such an eigenvector, μ = 2cos(2π/N) − 2 | `cmode_eigen`, `cmode_int` |
| W2 | a trajectory written as 2y + κΔ₁y + r has a(t+2) = (2 + κμ)a(t+1) − a(t) + ⟨r(t+1), c⟩; every member step has this form | `proj_recursion`, `member_form` |
| W3 | \|U_{m−1}(x)\| ≤ m for \|x\| ≤ 1; the forced scalar recursion is the Duhamel sum Σ_{1≤s<t} U_{t−s−1}(x) g(s); forced and unforced recursions from the same data differ by at most Σ_{1≤s<t}(t − s)\|g(s)\| | `Uc_bound` (with `Tc_cos`, `Tc_bound`, `Uc_succ`), `scalar_duhamel`, `scalar_duhamel_bound` |
| (W1–W3) | finite lower bound: (\|⟨Y, c⟩\|·\|S_{x_κ}(t) − S_{x_{1/3}}(t)\| − Σ_{s<t}(t − s)\|⟨r(s), c⟩\|)² ≤ ‖y(t) − φ(t)‖²‖c‖² when the base is ≥ 0 | `proj_lower` |
| W4 | \|⟨r, c⟩\| ≤ B(N·C + Σ_{non-chamber}\|r_n\|) when \|r\| ≤ C at chamber sites and \|c\| ≤ B; at a non-chamber triple, 2·min-gap ≤ \|a + b − 2y\| | `nc_split`, `nc_gap`; the K2 clause is AX-CH's `extremum_bound` |
| W5 | c_P(1/3) = 0 (direction κ = 1/3 → c_P = 0); κ ≠ 1/3, 0 ≤ κ ≤ 1 → c_P(κ) > 0 (direction c_P = 0 → κ = 1/3); both together | `cP_zero`; `cP_pos`; `cP_eq_zero_iff` |
| W6 | the κ-scheme forced by (1/3 − κ)μ⟨φ(t+1), c⟩c/⟨c, c⟩ carries ⟨φ(t), c⟩ at every t | `sharp_mode` (with `ip_smul`) |

The two directions of W5 have separate witnesses; `cP_eq_zero_iff` combines them. No statement above
uses monotonicity, covariance or any other property of f.

## 4. P-AX and P-SHARP [paper on K; P-AX upper half and P-SHARP (ii) also on EA]

**Theorem P-AX.** Let f be an axis map in T_ax(κ), 0 ≤ κ ≤ 1, with chamber residual ≤ C_F. Assume
H-ARCH and R-SITE (H-WIN and H-READ carried for the reading as an observer-level statement). Along
every family ℓ → ∞, 2πℓ ∈ ℤ, A/ℓ² → ∞, T = ⌈ℓ√3⌉:
(lower) if NC₁ = o(A/ℓ²), then τ_ax(T) ≥ c_P(κ) − o(1), and τ(T) ≥ τ_ax(T) when f is the axis map of a rule F ∈ T;
(upper) if NC₂ = o(A/ℓ²), then τ_ax(T) ≤ c_P(κ) + o(1).

*Proof of the lower half.*
1. *Finite bound.* By `member_form`, `proj_recursion` and `proj_lower`, with c = cmode, B = 1 and
   ‖c‖² = N/2: RMS(y(t) − φ(t)) ≥ √2(|a₀||θ_κ(t) − θ_{1/3}(t)| − D(t))/N, a₀ = ⟨Y, c⟩,
   D(t) = Σ_{s<t}(t − s)|⟨r(s), c⟩|.
2. *Residual split.* By `nc_split` (C = C_F, B = 1), |⟨r(s), c⟩| ≤ N(C_F + NC₁), so
   D(t) ≤ N(C_F + NC₁)t²/2.
3. *Data.* a₀ = A‖c‖² + ⟨ρ, c⟩ ≥ (A − 1)N/2.
4. *Limits.* For t ≤ T: √2·D(t)/(NA) ≤ (C_F + NC₁)(√3ℓ + 1)²/(√2A) → 0 under A/ℓ² → ∞ and
   NC₁ = o(A/ℓ²); the factor (A − 1)/A → 1. With ω_κℓ → √κ and cos(ω_κ/2) → 1,
   θ_κ(t) = cos(√κ t/ℓ) + O(1/ℓ) uniformly in t ≤ T; the grid {t/ℓ : t ≤ T} has spacing 1/ℓ and covers
   [0, √3], and u ↦ |cos(√κu) − cos(u/√3)| is 2-Lipschitz, so max_{t≤T}|θ_κ(t) − θ_{1/3}(t)| ≥
   √2·c_P(κ) − O(1/ℓ). Hence τ_ax(T) ≥ c_P(κ) − o(1). For f the axis map of F ∈ T, the torus RMS of the axis profile equals its
   ring RMS (AX-CH K1), and τ ≥ τ_ax because the axis profile lies in 𝒫_smooth (EL-PLAN §2.6). □

*Proof of the upper half.* RMS(y − φ) ≤ RMS(z − φ) + RMS(e), z the unforced κ-scheme from Y,
e = y − z. The circulant operators U_m(L_κ) are diagonalized by the discrete Fourier transform, with
eigenvalues U_{m−1}(x_k), x_k = 1 − 2κ sin²(πk/N) ∈ [−1, 1] [EA: diagonalization of circulant
matrices and Parseval on ZMod N, not kernel-checked here]; by `Uc_bound` their ℓ² norm is at most m,
and that of V_t = U_t − U_{t−1} at most 2t − 1. Then z − φ = A(θ_κ − θ_{1/3})c + (V^κ_t − V^{1/3}_t)ρ
has RMS ≤ A|θ_κ(t) − θ_{1/3}(t)|/√2 + (2t − 1) (RMS(ρ) ≤ 1/2), and by AX-CH `duhamel`,
RMS(e(t)) ≤ Σ_{s<t}(t − s)RMS(r(s)) ≤ (C_F + NC₂)t²/2. Dividing by A, for t ≤ T the last two terms
are O(ℓ/A + (C_F + NC₂)ℓ²/A) → 0, and max_{t≤T}|θ_κ(t) − θ_{1/3}(t)| ≤ max_{0≤u≤T/ℓ}|cos(√κu) − cos(u/√3)| + O(1/ℓ)
→ √2·c_P(κ) since T/ℓ → √3 and the function is 2-Lipschitz; dividing by √2, τ_ax(T) ≤ c_P(κ) + o(1). □

*Remarks.* (a) Monotonicity and covariance are not used in the bounds on τ_ax; they hold for the axis map of every F ∈ T, which the step τ ≥ τ_ax needs. The lower half uses of f only its chamber
bound and NC₁. (b) NC₁ is automatic when |r| ≤ C_F at every site; then P-AX gives the negative along
A/ℓ² → ∞ with no trajectory condition. (c) The finite bound of step 1 needs only the measured
projections ⟨r(s), c⟩; NC₁ enters only through step 2.

**Proposition P-SHARP.** Let κ ∈ [0, 1] \ {1/3} and C > 0, and let z′ be the κ-scheme from Y forced
by r(t) = (1/3 − κ)μ⟨φ(t), c⟩c/⟨c, c⟩. Then (i) sup|r| ≤ |κ − 1/3|(A + 1)/(ℓ² cos(ω_{1/3}/2)), so
|r| ≤ C along A ≤ (C/|κ − 1/3|)ℓ²(1 + o(1)); (ii) RMS(z′(t) − φ(t))/A ≤ (2t − 1)/A, so the forced
scheme's τ(T) → 0 along A/ℓ → ∞.
*Proof.* (i) |⟨φ(t), c⟩| = |a₀θ_{1/3}(t)| ≤ (A + 1)(N/2)/cos(ω_{1/3}/2), ⟨c, c⟩ = N/2,
|μ| = 4sin²(π/N) ≤ 1/ℓ². (ii) By `sharp_mode`, ⟨z′ − φ, c⟩ = 0. The forcing lies in span{c}, the
circulant schemes preserve c^⊥, and P⊥Y = P⊥ρ, so z′ − φ = (V^κ_t − V^{1/3}_t)P⊥ρ, whose RMS is at
most (2t − 1) by the norm bounds of the upper half. □
The forced scheme is real-valued and nonlocal and is not a member of T. It satisfies every hypothesis
of a comparison argument that uses only |r| ≤ C_F, so no such argument yields a lower bound on τ along
A ≤ (C_F/|κ − 1/3|)ℓ²(1 − δ). For F_{2/5} the constant is (2/5)/(4/15) = 3/2.

## 5. Stage 2

**(a) A proof of NC.** Not obtained at any p < 5/2. The following reduction was obtained instead.

**Proposition NC-G [paper on K2 (AX-CH, K), `nc_gap` (K) and Lemma G (AX-CH, paper)].** Let f be a
monotone, covariant axis map in T_ax(κ), 0 < κ < π²/12, and e = y − z with z the unforced κ-scheme
from Y. Condition **R-AX(3/2)**: ε := sup_{t≤T, n}|e_{n+1}(t) − e_n(t)| = o(A/ℓ^{3/2}). Along
A/ℓ² → ∞, R-AX(3/2) implies NC₁ = o(A/ℓ²).
*Proof.* At a non-chamber site the two adjacent bond differences of y have opposite signs. Away from
the two crest sites, the bond differences of Aθ_κ(t)c have equal signs on both bonds, so on one of
them |Aθ_κ(t)(c_{b+1} − c_b)| ≤ ε + β, β := sup|∇(V_t ∗ ρ)| ≤ (‖∇U_t‖₁ + ‖∇U_{t−1}‖₁)/2 ≤ √(2t/(κ(1 − κ))) (Lemma G, V_t = U_t − U_{t−1}).
For κ < π²/12, √(3κ) < π/2 and |θ_κ(t)| ≥ cos(√(3κ)) − o(1) > 0 on t ≤ T, so such a bond has
|sin(x_b)| ≤ η := ℓ(ε + β)/(A cos(√(3κ)))(1 + o(1)) = o(1); O(ℓη + 1) sites qualify, the crest
sites included, a fraction O(η + 1/ℓ) of the ring. By K2 and `nc_gap`, |r_n| ≤ C_F + |Δ₁y_n| ≤
C_F + O(A/ℓ²) + 2β + 2ε at those sites. Hence NC₁ ≤ O(η + 1/ℓ)(C_F + A/ℓ² + β + ε). Each product is
o(A/ℓ²): ηA/ℓ² and C_F(η + 1/ℓ) trivially; ηβ = O(ℓ²/A) + o(1) and β/ℓ = O(ℓ^{−1/2}); ηε = o(A/ℓ²)
from ε = o(A/ℓ^{3/2}), and ε/ℓ = o(A/ℓ^{5/2}). □
So through this estimate the window needs the error gradient at rate o(A/ℓ^{3/2}) on the whole ring
and up to T, against AX-CH's R-AX, rate o(A/ℓ) on the cone; R-AX extended to the ring at rate o(A/ℓ)
does not give NC₁ by this estimate. The residual-agnostic gradient bound G(t) = O(ℓ^{3/2}) of AX-CH
meets o(A/ℓ^{3/2}) only along A/ℓ³ → ∞.

**(b) A violating map.** None constructed.

**Finite NC check (plan §5, exact).** NC₁/(A/ℓ²) and NC₂/(A/ℓ²) at N = 512, 1024, 2048, 4096
(`comp/sim_output.txt`); "passes" means strictly decreasing at each doubling.

| member | p | NC₁/(A/ℓ²) | NC₁ check | NC₂/(A/ℓ²) | NC₂ check |
|-|-|-|-|-|-|
| F_{2/5} | 7/4 | 1.178, 1.225, 2.124, 5.170 | fails | 2.816, 3.210, 6.113, 15.62 | fails |
| F_{2/5} | 2 | 0.0711, 0.0738, 0.1055, 0.1309 | fails | 0.323, 0.427, 0.568, 0.963 | fails |
| F_{2/5} | 9/4 | 0.01196, 0.01224, 0.00570, 0.00460 | fails | 0.0841, 0.0925, 0.0781, 0.0977 | fails |
| F_{2/5} | 5/2 | 0.00242, 0.00119, 0.00070, 0.00049 | passes | 0.0291, 0.0270, 0.0173, 0.0140 | passes |
| TOS1 | 7/4 | 1.126, 1.256, 1.867, 2.161 | fails | 2.073, 2.384, 3.480, 4.202 | fails |
| TOS1 | 2 | 0.2226, 0.1250, 0.0967, 0.0938 | passes | 0.603, 0.385, 0.368, 0.339 | passes |
| TOS1 | 9/4 | 0.01690, 0.00328, 0.00781, 0.00445 | fails | 0.0858, 0.0618, 0.0441, 0.0344 | passes |
| TOS1 | 5/2 | 0.00433, 0.00214, 0.00103, 0.00084 | passes | 0.0692, 0.0485, 0.0329, 0.0234 | passes |

Finite-instance evidence only; it neither proves nor refutes NC. For F_{2/5} the check fails inside
the window (p = 9/4: NC₁ falls at two of three doublings, NC₂ rises at two of three) and at p = 2
(NC₁/(A/ℓ²) rises at each doubling), and passes at p = 5/2, where AX-CH already gives the negative.
TOS1 needs no NC (AX-CH Corollary TOS).

## 6. Controls

| Control | Required | Result |
|-|-|-|
| KW-EXACT | W1, W2 exact on N = 4, 6, y(t) ∈ [−3, 3]^N, y(t−1) ∈ {0, ±e_j}, F_{2/5}, RZ, TOS1; mutated μ + 1/2 fails somewhere | 4 653 138 (map, y(t), y(t−1)) configurations exact; W1 on 2401 and 117 649 slices; mutation fails on 2058 and 111 146 slices (W1) and on 18 522 and 1 444 898 pairs per map (W2). Green |
| KW-RZ | κ = 1/3: c_P = 0, no lower bound; τ within EL Theorem 6 | LB_meas = 0 on all 22 RZ and G₁₃ runs; τ(T) ≤ T(T − 1)/(6A) + E(T)/A on all. c_P(1/3) = 0 [K]. Green |
| KW-AXCH | at A = ⌈ℓ^{5/2}⌉, P-AX's explicit bound (from C_F and NC₁) ≤ simulated τ | F_{2/5}: 0.126 ≤ 0.219, 0.154 ≤ 0.221, 0.174 ≤ 0.221, 0.188 ≤ 0.221; TOS1: 0.4907 ≤ 0.4924 … 0.4950 ≤ 0.4952 (N = 512 … 4096). Green |
| KW-TOS1 | τ approaches c_P(1) = 0.4956 | \|τ − c_P(1)\| at N = 4096 at most half its value at N = 512 and ≤ 0.005, p ∈ {2, 9/4, 5/2}: 0.0037 → 0.0004, 0.0032 → 0.0004, 0.0032 → 0.0004. Green |
| CC-NC (i) | the check fails at A = ⌈ℓ^{7/4}⌉ | fails for NC₁ and NC₂, F_{2/5} and TOS1. Green |
| CC-NC (ii) | the check fails on a synthetic field with NC₁ = A/ℓ² on the crest sites at A = ⌈ℓ^{9/4}⌉ | fails for NC₁ and NC₂ (ratio 1.0000002 at every N, π replaced by 355/113 so that the field is exact). Green |
| CC-SHARP | W6 forcing at A = ⌈ℓ²⌉: \|r\| ≤ 2/5, τ ≤ 10⁻³ | \|r\| ≤ 0.2667 and τ ≤ 8.0·10⁻⁵ (float bound ≤ 1.9·10⁻⁸) at N = 512 … 4096; ⟨z′ − φ, c⟩/a₀ ≤ 4·10⁻¹⁴; the bound using only \|r\| ≤ 2/5 does not fire. Green |

Writer's additional controls, all green: the axis maps equal their sorted-six definitions on
[−6, 6]³; W4-EX on [−6, 6]³ (|r| ≤ C_F on 897 chamber triples, |r| ≤ C_F + 2·min-gap and
2·min-gap ≤ |Δ| on 1300 non-chamber triples, for F_{2/5}, TOS1, RZ, G₁₃; exact); on every run,
|r| ≤ C_F at every chamber site, the projection ⟨y(t), c⟩ equals the forced scalar recursion to
relative 10⁻⁹ (W2 on the trajectory), S equals θ to 10⁻⁸, ‖c‖² = N/2, the simulated RMS lies at or
above LB_meas at every t ≤ T, LB_NC ≤ LB_meas (W4), and the simulated RMS lies at or below the upper
half's explicit bound at every t ≤ T. c_P(0) = 0.32506, c_P(3/5) = 0.22143, c_P(1) = 0.49558 [num,
grid error < 1.2·10⁻⁵]. Site updates 48 326 478 (plan limit 5·10⁷). `checks.py` ends
`ALL CONTROLS GREEN` (32 checks), `sim.py` likewise (514 checks); two runs of each gave
byte-identical output.

## 7. What Lean exposed; §A.31 pass

**Lean (§A.47 item 5).**
- The projection argument uses no property of the axis map: `member_form` writes every step in W2's
  form, and `proj_lower` needs only |x_κ| ≤ 1. Monotonicity and covariance, assumed in the plan's
  statement of P-AX, enter only Stage 2 (through K2) and, through F ∈ T, the step τ ≥ τ_ax.
- The finite lower bound is kernel-checked as a single statement in terms of the measured projections
  ⟨r(s), c⟩; only ‖c‖² = N/2, the closed form θ and the limits are paper. The plan had placed the
  whole lower half on paper.
- W3 needs no division by sin θ: the identity U_m = xU_{m−1} + T_m with |T_m| ≤ 1 gives |U_{m−1}| ≤ m
  directly, and the same bound is the symbol bound of the upper half.
- W6 needs no bound on κ or μ, only ⟨c, c⟩ ≠ 0.

Not kernel-checked, with reason: ‖c‖² = N/2 and the DFT diagonalization with Parseval (the pinned
Mathlib lacks a usable shift-diagonalization on ZMod N; within §A.41 the cited standard result
suffices); the limits in ℓ; Lemma G and K3 (AX-CH, unchanged).

**Favourable branch pressure-tested.** The route survives the refutation test. Since `proj_lower` guarantees RMS ≥ LB_meas, the test can fail only through a defect in the code or the floating-point bounds; it checks the implementation and is no evidence for NC. Tested: (1) whether the test is vacuous: LB_meas lies between 0.0002 and 0.103 below τ
on every F_{2/5} and TOS1 run, including p = 7/4; (2) whether float error could hide a violation: the
target carries the a priori bound E(t) and the W2 identity holds on the trajectory to 10⁻⁹; (3)
whether KW-EXACT could pass by construction: the mutated μ fails on most configurations.

**Assumption-watch marker.** Conditions stated on the magnitude of the non-chamber residual discard
the cancellation in the projected residual. [desc, added after the first run] For F_{2/5} at
A = ⌈ℓ²⌉ the measured Duhamel term max_t Σ_{s<t}(t − s)|⟨r(s), c⟩|/|a₀| is 0.059, 0.039, 0.026, 0.018
for N = 512 … 4096, while its NC₁-based bound is about 1.22 and the finite NC check fails. The weaker
condition that `proj_lower` actually needs, PC: max_{t≤T}Σ_{s<t}(t − s)|⟨r(s), c⟩| = o(NA), suffices
for the lower half without A/ℓ² → ∞ (step 1 alone) and is implied by NC₁ together with A/ℓ² → ∞.
PC is not proved for any member.

**Classification (§A.31).** ELABORATING: P-AX reduces the window to one averaged condition; P-SHARP
fixes the residual-agnostic threshold at order ℓ²; NC-G locates NC between the class axioms and a
gradient condition stronger than R-AX. One BORDERLINE item, the PC observation, which is post hoc and
finite-instance.

## 8. Open items

- NC₁ (or PC) for F_{2/5} and T_ax(κ), κ ∈ (0, 1) \ {1/3}, along A/ℓ^p → ∞ for some p < 5/2, or a
  monotone, covariant member with an O_h extension violating it in the window.
- R-AX(3/2) and the ring-wide error gradient: not measured here (the comparison scheme would have
  exceeded the site-update limit).
- NC-G for π²/12 ≤ κ ≤ 1, where θ_κ vanishes before T.
- The constant between (C_F/|κ − 1/3|)ℓ² and the P-AX threshold.
- Kernel formalization of the DFT diagonalization and Parseval on ZMod N.
- F_cpw and non-axis profiles (deferred by the plan).
- The literature of plan §3 (Lax–Wendroff; Richtmyer–Morton; Lowenstein–Vivaldi) was not read; no
  statement here rests on it.

## 9. Discrepancies with the plan (recorded, not repaired)

1. W3: the plan names Mathlib's `Polynomial.Chebyshev.U_real_cos`; the kernel proof uses the
   first-kind identity instead (§7), for the same statement with the index shifted (|U_{m−1}| ≤ m).
   W3 does not reuse AX-CH's `D_rec`/`duhamel`; a scalar Duhamel statement is proved instead.
2. W4's K2 clause is cited from AX-CH's `extremum_bound`, not re-proved in this module. A port to
   real casts compiled in a draft and was removed to keep the module within the 450-line limit.
3. Kernel statements beyond the plan's table: `cmode_eigen`, `cmode_int`, `member_form`,
   `proj_lower`, `cP_eq_zero_iff`, `ip_smul`, `Tc_cos`, `Tc_bound`, `Uc_succ`.
4. Instance set, fixed by the writer before the run (the plan leaves it open within the site-update
   limit): RZ omitted at N = 4096 for p ∈ {7/4, 9/4}; G₁₃ only at N ≤ 1024; CC-SHARP at
   N = 512 … 4096. The half ring is used, by the exact reflection symmetry, as in AX-CH.
5. KW-TOS1's "approach" was made operational by the writer before the run (§6 row); the thresholds
   were chosen with the planning probe's values in view.
6. The finite NC check is evaluated exactly on rational keys proportional to the two ratios; the
   synthetic field of CC-NC (ii) uses 355/113 for π so that it is exact. NC includes r(T), which does
   not enter the trajectory up to T.
7. Two code defects corrected before any output was used: the data-rounding margin assertion
   (AX-CH's 10⁻⁵, then 10⁻⁷) aborted runs at instances whose margin exceeded the float error by
   orders of magnitude, and was replaced by A·10⁻¹⁴ (the float error of A cos(·) is below A·10⁻¹⁵);
   the writer's c_P(1/3) = 0 grid check first used float equality and failed on rounding (value
   below 10⁻¹²), and was replaced by a 10⁻¹² threshold. No statement changed.
8. The descriptive projected-residual table in `sim_output.txt` (PC₁ and the Duhamel terms) was added
   after the first full run; no check or verdict reads it.
9. Plan §2 states P-AX for monotone, covariant maps; the bounds on τ_ax use neither (§4 Remark (a)); the step τ ≥ τ_ax needs f to be the axis map of a rule F ∈ T.

## 10. Files, recipe, §A.42 item 8

| File | Content | SHA-256 |
|-|-|-|
| `PLAN.md` | plan as posted | `78010b29f35b679bfeb2f527b3349b91e883cedd83071ba6123b4252f28f6e7c` |
| `lean/AxisWindow.lean` | W1–W6, `proj_lower` | `9f9468ac9af2faac4f1256a6b739a1e5ae4f722ed56c1fd41dc273b77753a157` |
| `lean/lean_output.txt` | compiler output with `#print axioms` | `4114f02ee35659c77be61f7a2d3c82dcc949a9274a5e39c5b361f2178412bada` |
| `comp/checks.py` | KW-EXACT, W4-EX, c_P | `3af8a7f3dc8225d35551519ae75a826f3ff7c25efd5ea216af74a50f08ea1e68` |
| `comp/checks_output.txt` | its output | `9eb164e2de9cfea3c6cd89c1f571583c6ab4a14a6ad38f8db1f871a46cdc822e` |
| `comp/sim.py` | simulation, controls, finite NC check | `5e3f2bceb82e70412cd8c034c07ce5e4fce624a6e7009d8f8eb7d119103270ca` |
| `comp/sim_output.txt` | its output | `b082bf62719da891bd94d1694019351f35a12da1aa483a3c2b90cea27fe2a6fa` |

Replay:
- `python3 -I checks.py > checks_output.txt` in `comp/` (about 70 s);
  `python3 -I sim.py > sim_output.txt` (about 40 s). Standard library only; deterministic.
- `lean AxisWindow.lean > lean_output.txt 2>&1` (v4.33.0) in `lean/`, with `LEAN_PATH` set to the
  prebuilt library directories `.lake/packages/*/.lake/build/lib/lean` of a Mathlib checkout at tag
  `v4.33.0` (as in AX-CH). No lake build. Expected: exit status 0, the 20 axiom lines of
  `lean_output.txt`.

| Reference | Claim it is attached to | Classification |
|-|-|-|
| AX-CH record, branch `research/ax-ch-1049-20261206`, head `b2ac5bf8` (in this branch's history) | K1 (axis reduction), `extremum_bound` (K2), `axis_mono`, `axis_cov`, T_ax(κ), `duhamel`, Lemma G, N-AX(5/2) and R-AX, used in §4, §5 | support off `main`: this record lands only with or after AX-CH's |
| JET-T record, branch `research/jet-t-1049-20261206`, head `d6ef72c8` (in AX-CH's history) | F_{2/5}, R2 and G-R definitions | support off `main`: lands only with or after JET-T's |
| EL-PLAN, EL-RESULT (`verification/programmes/substratum/emergent-lin-1049-20261201/`, on `main`) | class T, 𝒫_smooth and τ (EL-PLAN §2.6), RZ, T_os, EL Theorem 6 (KW-RZ) | support on `main` |
| Planning probes (`ax-win-probe/`, session scratch) | plan §7 figures only | provenance; no statement here uses them |
| #1049 comments 7474057074, 7474464474; #914 comments 7474463908, 7465078572, 7465392532 | plan text, authority and method | provenance (the plan text is `PLAN.md`) |
