# RET-COST (#1794, #1147): result

Status of this file: in progress. The section below fixes the definitions RC3 is tested
against, before any RC3 execution; verdicts are added when the controls have run.

## Definitions fixed before RC3 execution

The plan (section 5, H-CAGE) requires "fixed boundary class" to be defined before execution and
does not define it. Fixed here, before any RC3 kernel statement or computation is run:

- **D1 (cage, region form).** A finite region `C` of the carrier with `T ∪ R ⊆ C`, a finite set
  `∂` of sites outside `C`, and a set `B` of configurations of `∂` (the fixed boundary class), such
  that for every configuration `x` with `x|∂ ∈ B`: `(φ x)|∂ ∈ B`, and `(φ x)|C = F (x|C)` for one
  map `F` of the configurations of `C`. A *permutation cage* has `F` bijective.
- **D2 (cage, observable form, additive dynamics).** A subgroup `N` of the carrier of finite
  index with `φ N = N`, such that the holder's readings from time `s` on vanish on `N` (they
  factor through the finite quotient by `N`). D1 with `F` additive and `B` a subgroup gives D2.
- **D3 (bounded-cost retention over unbounded windows).** For one holder and target: some `s`
  and `c < ∞` with every window `[s, s + w]` feasible and `c*([s, s + w]) ≤ c` for all `w`.

H-CAGE is tested in both readings: D3 for some holder iff a D1 cage; D3 for some holder iff a D2
cage (additive class). Holder and target are disjoint (section 2: the holder's own initial state
is medium).
