# Critic Y, phase 1: own attempt (written before seeing any other worker's result)
Read: GR.md 52-104, 112-118, 320-335, §8.5. Slip: a grep for "8.5" also printed the truncated first 120 characters of about ten other lines (among them 774, title of Corollary A.4). Nothing below uses them. No program was run; the algebra is by hand.

## 0. Setup
At horizon h: area A_h, surface gravity k_h, count s_h. Allow three departures from GR's conditions:
- first law dE_H = c^2 k_h dA/(8 pi G) (textbook, Einstein gravity);
- energy factor x_h = m'(0), hidden energy moved per unit of exchanged energy (GR: 1; deep share: 1-delta);
- slope factor y_h: tau_h = y_h 2 pi c/k_h (GR: 1; alpha-vacuum: (1-r)/(1+r)).
Then beta_h = 8 pi G x_h s_h'(A)/(c^2 k_h) and
  **(M)  hbar_h = tau_h/beta_h = (c^3/4G) y_h/(x_h s_h').**   PROVED (substitution)
For s = sigma A/eps^2, x=y=1 this is GR's formula (already in the text).

## 1. What a common hbar forces
**T1 (pointwise converse). PROVED.** hbar_h is the same over a class iff x_h s_h'/y_h is the same over it. That is all it forces. It does not force x=1, y=1 or s'=const one by one. Counterexample: s'=eta (A/A0)^p, x=(A/A0)^(-p), y=1 has the same hbar everywhere and no area law. The converse is about a product.

**T2 (area count). PROVED.** Assume (a) y/x is the same over the class; (b) the count is one differentiable function s(A) of area alone; (c) the areas tested fill an interval. Then common hbar iff s = eta A + s0, eta = c^3 y/(4 G hbar x). Proof: (M) gives s' constant; integrate. Conversely differentiate.
 Each hypothesis is needed:
 - (a): counterexample in T1.
 - (b): on empty de Sitter horizons the exchange derivative is taken at fixed Lambda. s(A,Lambda) = eta A + f(Lambda) + g(Lambda)(A-A_dS(Lambda))^2 gives the same hbar at every empty de Sitter horizon for ANY f, g. So "hbar does not depend on which H calibrates it" does not support an area law across de Sitter horizons. That comes from assuming the count depends on area only.
 - (c): on a discrete set of areas only slopes are fixed there.
 s0 is never fixed. S = A/4l_p^2 without a constant needs s0=0 separately.

**T2' (leaf form). PROVED.** On a state space with allowed exchange directions D and ds = beta dE_H, x=y=1: common hbar iff ds = eta dA on D, iff s - eta A is constant on each set connected by exchanges. Exchanges at fixed Lambda leave one free constant per Lambda.
 The same proof with a first law dE = (c^2 k/8 pi G) dQ gives s = eta Q + const. So common hbar forces the count to follow the quantity in the first law; it is area only because Einstein's first law is assumed. (For higher-curvature gravity Q is not area: textbook.)

**T3 (shapes forced without assuming tau = 2 pi c/k). PROVED.** Assume x=1, Einstein first law, s=s(A), tau=g(k), and a connected open class where (k,A) are independent local coordinates. Common hbar implies k g(k) = C and s' = eta, with hbar = c^2 C/(8 pi G eta).
 Proof: k g(k) = hbar (8 pi G/c^2) s'(A); a function of k equals a function of A, so both are locally constant, and constant by connectedness.
 Schwarzschild-de Sitter horizons qualify: A=4 pi r^2, k = c^2 |1-3r^2/R^2|/(2r) (either horizon, static clock); at fixed r, k varies with R. (Each connected piece, k>0; the black-hole and cosmological pieces share area values, so one s(A) links their eta.)
 Empty de Sitter alone does NOT qualify: k is a function of A, and any s(A) is matched by g(k)=C' s'(A(k))/k. So varying H on empty de Sitter tests nothing about the two shapes separately; a second parameter (mass, or the second horizon) is needed.
 Universality still does not fix C=2 pi c nor eta. (eta,hbar)->(L eta,hbar/L) is a symmetry. Universality gives shape, never the number. The coefficient 2pi/8pi=1/4 needs C and the first law, not sigma or eps.

**T4 (approximate form). PROVED.** With T2's hypotheses and |hbar/hbar_h - 1| <= d on the interval: |s - eta A - s0| <= d eta |A-A1|. A term q ln A gives hbar_h = hbar/(1+q/(eta A)): exact universality excludes it unless x or y compensates.

**Two horizons, one background.** PROVED for SdS: +dm = c^2 k_b dA_b/(8 pi G), -dm = c^2 k_c dA_c/(8 pi G), same clock. The temperatures differ, the ratio tau/beta does not (given equal s'). A probe that sees both with weights w_h (sum 1; each horizon's up and down rates equal at zero frequency) has slopes sum w_h tau_h and sum w_h beta_h, so the same hbar. But -ln(up/down) is then not linear in frequency (a mixture of different exponentials): with two unequal horizons only H-slope can hold, not full H-balance with one tau.

## 2. Is there a reason hbar must be the same?
**T5 (shared-probe theorem). PROVED from its hypotheses.** Hypotheses: (i) GR's matching of one transition at horizon h: beta_h E_p'(0) = tau_h; (ii) E_p(omega) belongs to the probe p and does not change when it is used at another horizon (E and omega on one common clock there); (iii) tau_h, beta_h belong to the horizon, not the probe. Then hbar_h = E_p'(0) for each coupled pair (p,h), so hbar is constant on each connected component of the probe-horizon graph. Proof: equality along each edge.
 So universality need not be assumed as such: it follows from a transportable probe plus H-slope at every horizon. The price is moved, not removed: (ii) is a physical assumption (energy and frequency labels survive transport) and H-slope is needed at each horizon.
 Then T2/T3 read the other way: a non-affine count makes H-slope or the energy clause FAIL at some horizon.
 Without shared probes nothing in the lines I read forces equality; "some universal a_*" (GR line 94) is written in. IDEA, not proved: energy and frequency both conserved in exchanges between two systems would also force one a_*.

## 3. Compensating variations
dln hbar = dln y - dln x - dln s' (fixed G,c).
| change | effect | kind |
|---|---|---|
| clock t->Lt for frequency AND energy | tau, beta both x L | clock only, hbar unchanged |
| clock changed on one side only | hbar x L | real error; mass-dependent L breaks universality |
| units of energy | beta, hbar, G change; hbar G/(c^3 eps^2) does not | units only |
| sigma->L sigma, eps^2->L eps^2 | none | relabelling of what a mode is, unless eps or sigma is known independently |
| other k (other horizon) | both x 1/k | physical change, cancels |
| deep share x=1-delta with y or s' matched | hbar unchanged | physical compensation |
| alpha-vacuum y with s'->y s' | hbar unchanged | physical; first and second order do not show it (ln R_alpha is odd in omega), third order can |
| common x or y at all horizons | hbar shifted by one factor | universal but wrong number: universality cannot detect it |
All PROVED by (M). (The oddness: R_alpha(-w) R_alpha(w) = 1.)

## 4. Second order
Let E=E_dS, h=hbar, -ln R_E = F(e_j)-F(e_i). GR's second-order clause gives F(e) = beta(e + e^2/E). Check PROVED: with x=r/R=1-u, mu=m/E=(x-x^3)/2=u-3u^2/2+..., 1-2mu-2mu^2 = (1-u)^2+O(u^3); k = (c^2/R)(1-2mu+...). GR's expansion and s''=-2beta/E are right.

**T6 (three-way inconsistency). PROVED.** At one horizon these cannot all hold beyond first order on a nondegenerate window:
 (P) full H-balance, -ln R = tau w exactly; (Q) E_n = h w_n + E_0; (S) second-order energy clause under H-count.
 Proof: P and S give tau w = beta(e+e^2/E), so e = h w - (h w)^2/E + ..., not Q. In general P and Q hold together iff the count is affine in the exchanged energy, i.e. k does not change under the exchange; in SdS it does.
 GR line 90 says full H-balance is "required for the global statement E_n = h w_n + E_0". With (S), full H-balance refutes that statement at second order. With the first-order clause only, all is consistent if m(e)=e-e^2/E+O(e^3), which contradicts (S). GR's calibration (first order) is untouched. Size at e~1/beta: 1/(2 s_H).
**T7 (universality decides which one fails). PROVED given T5(ii).** Under P and S, the second coefficient of E(w) is -h^2/E_dS at a de Sitter horizon, different for each Lambda, and +h^2/(2m) at a Schwarzschild horizon (s''=beta/m>0). A probe's own E(w) cannot have all these values. So P and S cannot both hold at all horizons. Keeping S and Q: ln R(w) = s(E_H - h w) - s(E_H), i.e. -ln R = (2 pi c/h) Integral_0^{h w} dm/k(m) for de Sitter exchange. The horizon's own change enters (form known from tunnelling treatments: textbook). Exact H-balance is then a fixed-background approximation.
**T8. PROVED.** Slope from an excited start e_i is beta(1+2e_i/E). hbar stays the same only if tau uses the changed k(e_i)=k(1-2e_i/E). With tau held at its empty value hbar would drift by the factor 1-2e_i/E. So "zero-frequency slope" needs the starting state named.
**T9. PROVED.** Under S two probes have exponent -beta(e1+e2) - beta(e1+e2)^2/E, with cross term -2 beta e1 e2/E: no exact product Gibbs state. Exact one-temperature statements over composites (complete passivity) fail at this order.
**Clock caveat. ARGUED (textbook normalisation from memory).** With the geodesic observer's clock at mass m, L = 1-O((m/E)^(2/3)), and energy on that clock is m+O(m^(5/3)). First order survives; the e^(5/3) term then beats e^2. GR avoids this by fixing the static clock ("on the same clock"); the second-order clause has no meaning without it.

## 5. Weakest set I find
Number: x s'/y at one horizon, C=2 pi c, first law. Same number elsewhere: x s'/y equal there, or T5. Area law up to s0: add s=s(A) and an interval of areas. GR's H-count gives s=sigma A/eps^2 outright, so the area law is an input there, not a result of universality.
Finiteness: (M), T1-T5 use only a differentiable s and a rate ratio exp(change of s). No finite total is used; an infinite rest works if differences of s are defined. ARGUED: the rate-ratio rule itself still needs its own ground (GR gets it from microreversibility, a retired general premise, so it is an extra assumption here).

## 6. Failures and gaps
- No derivation of x=1, y=1, or of T5(ii). No argument excludes a common wrong factor in x/y.
- Tried: universality alone => area law. False (T1, T2(b)).
- Not done: rotating/charged horizons, dynamical horizons, Lean.
