# Independent review: #1597 native-clocks plan (`native-clocks.md`)

Reviewer: independent, non-author. Read-only. Base checked: `origin/main` = `38e8460358ac91c4408cd7b5dde82321aad001bb` (2026-12-10). This matches the plan's `38e846035`.

## Verdict: ACCEPT WITH REQUIRED CHANGES

The question fits the owner's operational framing (#1597 c.7446225067, quoting #914 c.7446188258). It does not duplicate a completed or stopped unit. The premises are stated and no new physical premise is adopted. But four problems must be fixed before execution:

- One of the three observables (O1) is not well posed as written.
- The converse direction of the characterization, as sketched, imports hypotheses the branch does not satisfy.
- One exact cross-check control (C6) is wrong.
- The Galilean countercontrol is incomplete and is tuned so that it cannot discriminate at $O(v^2)$.

The plan's account of what is new also overstates the yield. Most of the $O(v^2)$ boost-sector content, and the $O(k^2)$ kernel lemma, are restatements of Lemma 4a.

## Cited facts checked

| Cited fact | Check | Result |
|---|---|---|
| SM Theorem 4 `:354`, Lemma 4a `:364`, remark `:368` ($1-c_a/c\simeq m_a^2/6$, "species-dependent limiting speeds"), factorized-form conditionality | Read at `origin/main` | Correct |
| SM Corollary 1b `:270`, Theorem 1 `:278`, scope of emergent Lorentz `:130`, d=1 lemma `:126` | Read | Correct. `:126` itself states that the 3-D kernel along an axis is $(2+\cos ak)/3$, not $\cos ak$ (see B3). |
| Main §3.5 lemma, corollary, converse (`:688–696`); posit ledger (`~:750`) | Read | Correct. The lemma's hypothesis is the horizon foliation (see N3). |
| `localized-standard-launch-1597-20261205/RESULT.md` on `main` | Read | Correct: formation fails at ticks 2–3; launch, motion and identity are unreached. `c48e6c0d` is an ancestor of `main`. |
| `structures-1597-1461-20261205/S1S2-RESULT.md`, `S3-RESULT.md` | Read | 23 case representatives; the I1 BOUND case is K2. Correct. |
| `lat-exp-873-20261130/CHECKPOINT-S4.md` C-LOC quote | Line 158 | Verbatim |
| #1597 c.7446225067, c.7441457766, c.7441143266; #914 c.7446188258 | `gh api` GET | All exist. The quotes, tier (Supporting) and writer statements match. |
| Off-`main` branches `research/moving-laboratory-1597-20261205` @ `04de036d`, `research/moving-clock-calibration-1597-20261205` @ `dd89d65d` | `git ls-remote` | Both exist at those heads. They are used as provenance only, which is acceptable. |
| Duplication search ("time dilation", "twin", "Bondi", "Kennedy–Thorndike", "Hughes–Drever", "clock comparison") over `papers`, `book`, `verification/programmes` | `git grep` | No clock-rate law on any branch. Hits are GR, horizon, redshift (lat-exp D6) and greybody only. The plan's claim holds. |
| Expansion $f=1-k^2/6+\sum_j k_j^4/72$; anisotropy split $\sum v_j^4-\tfrac35 v^4$ | Hand check | Correct: the angular mean of $\sum v_j^4$ is $\tfrac35v^4$. |

## Blocking findings

**B1. O1 is not operationally well posed, and its u-independence test is circular.** As written, O1's traveller legs are "the two lattice velocities that a relative speed $w$ along $\hat e$ gives under the composition law being tested". The "equivalent" form is parametrized by lattice velocities with the home leg fixed. Both forms make the claim depend on the law under test:

- Comparing O1 at $\mathbf u$ and at $0$ requires a rule that says which excursion at $\mathbf u$ corresponds to which excursion at $0$. That rule is the velocity-transformation law being tested.
- With the composition law of species $a$'s own cone, a single species is $\mathbf u$-independent at $O(v^2)$ by construction. With a different law it is not.
- Lattice velocities are not available to an embedded observer, so the second form is not a native observable at all (§4 states that $\mathcal O$ is native count ratios).
- The same circularity would enter the (←) direction of step 3, which uses O1 to "bring in the composition law".

*Required:* define the excursion natively, so that O1 is a function of native readings only. For example, fix each traveller leg by the home clock's measured Bondi factor $k$ for that leg (an O3 measurement with massless-block pulses), or by another native count. Then state O1 as a function of $(\mathbf u, k_1, k_2, \hat e)$. Remove the "composition law being tested" and lattice-velocity parametrizations. O2 and O3 as written are internal criteria (a comoving count ratio, and reciprocity $k_{AB}=k_{BA}$) and need no such map.

**B2. The converse (←) as sketched imports hypotheses that are false on the branch at the orders decided.** Step 3 routes (←) through Ignatowsky. Ignatowsky's theorem assumes three things:

- a group of frame transformations satisfying the relativity principle;
- spatial isotropy;
- homogeneity.

It is an exact theorem; no "through order $N$" version is cited. Two problems follow:

- O1–O3 supply count ratios, not a transformation group.
- The branch is cubic, not isotropic, at $O(k^4)$ (SM `:130`; Main §3.5's converse puts isotropy as empirical input E4). Under §A.29 and the owner's instruction at #914 c.7446188258 ("no new physical premises"; conditional characterizations must not be promoted), a converse that silently imports isotropy and a group structure is not admissible.

The display "$\mathbf u$-independence of O1–O3 through order $N$ $\iff$ $F_a=m_a\sqrt{dt^2-K\,d\mathbf x^2}$ with common $K=1/c^2$" is therefore at risk of a §A.34 failure in the (←) direction.

*Required:*

1. State the (←) target allowing direction dependence, $F_a=m_a\sqrt{dt^2-K(\hat e)\,dx^2}$, or restrict (a) explicitly to the $O(v^2)$ isotropic order.
2. Prove (←) from the observables themselves, without Ignatowsky's hypotheses. For collinear motion along $\hat e$, O3 reciprocity alone constrains the clock-rate function against the signal speed $c(\hat e)$. The plan should check whether O3 alone suffices along each line, and whether O1 (once fixed per B1) adds anything.
3. Any group or isotropy assumption kept must be labelled as a hypothesis and carried into every conclusion of (a).
4. Keep the existing rule "where only one direction closes, state that direction only".
5. Add one item to the invariant table: (←) uses no hypothesis outside §4.

**B3. Control C6 is wrong.** C6 requires the closed form for $\cos\omega=\mu\cos k$ (d=1) to "match step 4 restricted to one axis". Along a lattice axis the 3-D kernel is $(2+\cos k)/3=1-k^2/6+k^4/72$ (SM `:126` says so). The d=1 kernel rescaled to the same $k^2$ coefficient, $\cos(k/\sqrt3)$, is $1-k^2/6+k^4/216$. The quartic coefficients differ by a factor of 3, so a correct step 4 would fail C6. A forced "pass" would void the control.

*Required:* restrict C6 to the body diagonal $\mathbf k\parallel(1,1,1)$, where $\frac13\sum_j\cos k_j=\cos(k/\sqrt3)$ exactly, so the d=1 closed form matches after $k\to k/\sqrt3$. Alternatively, derive the axis closed form directly from $\cos\omega=\mu(2+\cos k)/3$. Either version also serves as an exact check on the anisotropic term, because the axis and the diagonal bracket the cubic harmonic.

**B4. The Galilean countercontrol C2 is incomplete and non-discriminating at $O(v^2)$.** There are three problems:

1. *No signal sector.* C2 is $\omega=m+k^2/(2m)$ and has no massless block. O3 (exchange of massless pulses) is undefined in C2, yet C2 "must report a definite verdict for each of O1–O3".
2. *Tuned at $O(v^2)$.* With the rest-energy scale set equal to the signal scale ("$c=1$"), C2's clock rate is $R=m(1-v^2/2)$ exactly. That agrees with the Lorentz rate at $O(v^2)$, so C2 cannot test any $O(v^2)$ verdict. It can only test $O(v^4)$.
3. *O2 is trivial in C2.* $R_a\propto m_a\,g(v)$ with universal $g$, so O2 is $\mathbf u$-independent at all orders. This is a correct way to show "O2 alone insufficient", but the plan should say that any universal-$g$ model decides it, so that C2 is not presented as a sharper test than it is.

The pass criterion "may not report EQUIV(B) through $O(v^4)$ for all three" is also weak. It passes if any one observable deviates, at any order, for any reason.

*Required:*

- Specify C2's signal sector, for example lattice-frame pulses of fixed speed $c_s$, and keep $c_s$ free of the rest-energy scale, so the control is not tuned to Lorentz at $O(v^2)$.
- Add an $O(v^2)$ countercontrol: two hyperboloids with distinct cones $c_a\neq c$, a comparator, not the branch. It must make single-species O3 and two-species O2 non-reciprocal and non-constant at $O(v^2)$.
- For every control, preregister the expected verdict for each observable and order. Derive it independently by standard continuum kinematics, not by the plan's method. Require the method to reproduce each entry, not merely to report "not all EQUIV". Fixing a control's expected outcome in advance is legitimate. It is not a smuggled expectation for the branch.

## Non-blocking findings (changes required, but no change to the design)

**N1. The yield is overstated; restatements must be labelled as such.**

- Once step 2's clock law is granted, Lemma 4a gives each massive block a hyperboloid with its own cone $c_a$ through $O(k^2)$. Two-species O2 then reads $n$ at $O(v^2)$, with a coefficient $\propto 1/c_a^2-1/c_b^2$. That is SM `:368`'s species-dependent limiting speeds translated into counts.
- A reviewer's two-line check (scratch work, not evidence) indicates the same holds for single-species O3. With pulses at $c$ and clock rate $\sqrt{1-u^2/c_a^2}$, the ratio $k_{AB}/k_{BA}$ is a ratio of $(1-u^2/c_a^2)/(1-u^2/c^2)$ factors, which differs from 1 at $O(v^2)$ whenever $c_a\neq c$.
- If that check is right, the "single-species O1 and O3 tests at $O(v^4)$" named in the main-risk paragraph are not where the boost-sector discovery lies. In the boost sector, $O(v^2)$ already decides the lowest order for $m_a>0$.
- Step 5's kernel lemma is immediate at $O(k^2)$: for $f=1-\alpha k^2+\dots$, the ratio $c_\mu^2/c_1^2=m\cot m$ follows because $\alpha$ cancels. That is Lemma 4a's own proof ("$\mu_a$ multiplies one block-independent kernel").

*Required:*

- Rewrite "Main risk" and §3's "New here" so that the following are stated as corollaries of Lemma 4a plus step 2, not as findings: the $O(v^2)$ boost-sector verdicts for O2 and O3, and the $O(k^2)$ kernel lemma.
- Keep these as discovery-bearing: (i) H-PK as a stated, proved clock law; (ii) characterization (a) with both directions; (iii) the rotation-sector order from the massive block's $O(k^4)$ cubic term; (iv) the kernel dependence at $O(k^4)$, if pursued.
- Re-grade the RESULT's output classification accordingly (§A.31 categories).

**N2. Carry the conditional status into every verdict template.** P1 (the factorized multi-component branch; its closure from $\varphi$ is open) and P2 (observer-level CI; its descent is open) appear in §4 and §8. They do not appear in the §6 verdict definitions or the §2 "why next" sentence. The §2 sentence ("the only level … where the same standard exists both at rest and moving") reads as unconditional. The "standard" there is also a free packet with ideally read carrier phase (H-READ); native phase readback is open (#1782 RESULT).

*Required:* every EQUIV, READS-n and characterization template begins "On the conditional branch of SM Theorem 4 (P1, P2), under H-PK, H-TURN, H-READ, for free blocks (P3): …". The §2 sentence states the same conditionality. Add an invariant-table row: "Conditional status carried", checked against every verdict line of RESULT.

**N3. P5 imports a hypothesis the branch does not need.** On the branch, the frame $n$ is simply the update frame of the rule (a property of P1's update). Citing Main §3.5's horizon hypothesis adds a premise. The boost/rotation split in §6 is just $\mathbf u$- versus $\hat e$-dependence, and it does not need the lemma either. *Required:* source P5 as the branch's update simultaneity. Cite Main §3.5 only as context.

**N4. Signal speed and carrier momentum are undefined.** The massless block is dispersive: its group speed is $c$ only as $k\to0$, and it is direction-dependent at $O((ak)^2)$. The decision rule lists the order $O((ak)^2v^2)$ without saying whose $ak$ it means, the signal pulse's or the clock packet's ($ak\sim m_a v$). *Required:*

- Define "$c$" as the $k\to0$ cone.
- Specify the signal pulse class (carrier momentum and width), and the condition under which its $O((ak)^2)$ group-velocity correction stays below the order being decided.
- Otherwise list it as an UNDECIDED trigger.

**N5. Goal link (§A.47 item 2).** The tier is Supporting, while the owner's table has Highest and Very-high items (QM extension E, Born, gravity). Opening a supporting unit while a higher-tier item is ready and unstaffed needs a recorded owner reason. *Required:* state in §1 that execution needs that reason in the owner's decision, or cite one.

**N6. Independence of the "two independent hand derivations".** The single executor's budget is 90 minutes. Two derivations by the same writer are not independent. *Required:* either the second $O(v^4)$ derivation is the result reviewer's, or the exact SymPy check is authorized; otherwise $O(v^4)$ verdicts are reported as single-derivation. Also check that the budget fits step 3 once B2 removes the Ignatowsky shortcut. If it does not, step 3 should stop as "open" rather than be compressed.

**N7. Invariant→checkpoint table gaps (§A.41).** Add these rows:

- the controls C1–C6 (and the new $O(v^2)$ countercontrol) are evaluated, against their preregistered per-observable table, before any branch verdict is issued;
- the O1 definition is native (B1);
- (←) uses no hypothesis outside §4 (B2);
- conditional status is carried (N2).

**N8. Minor.**

- C3's saddle modes have indefinite effective mass in some directions. The plan should state that "clock cone" and $R(\mathbf v)$ are then defined only on the elliptic sector, or report the saddle's hyperbolic signature as the verdict.
- C4 (H-ADD) gives $c^2/c_1^2=m/\sin m>1$ at $O(k^2)$, a superluminal clock cone. That is acceptable as a comparator, but it should be noted so it is not mistaken for a branch property.

## Summary of required changes

1. B1: make O1 native, using Bondi-$k$ or count-fixed legs, and remove the composition-law and lattice-velocity parametrizations.
2. B2: drop the Ignatowsky route or label its hypotheses. Allow $K(\hat e)$, prove (←) from the observables, and add a checkpoint.
3. B3: move C6 to the body diagonal (or derive the axis closed form for $(2+\cos k)/3$).
4. B4: give C2 a signal sector with an untuned speed. Add a distinct-cone $O(v^2)$ countercontrol. Preregister each control's per-observable, per-order expected verdict, derived independently.
5. N1: relabel the $O(v^2)$ boost verdicts and the $O(k^2)$ kernel lemma as Lemma 4a corollaries, and revise "Main risk" and "New here".
6. N2–N8 as stated above.
