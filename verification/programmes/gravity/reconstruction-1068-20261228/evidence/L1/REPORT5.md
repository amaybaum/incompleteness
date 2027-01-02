# L1, task 1e: `GravityWholeSpeed.lean`

Everything asked is proved, including the full T2. rc 0, no warnings, no `sorry`, standard axioms; 385.6 processor-seconds used of 400. D10's proofs of T1–T3 are right; K1's correction to T2 is a hypothesis here.

**T1**
- `terms_of_isUnit_mul`, `core_T1`: pq a unit ⇒ both single terms; q(z) = p(1/z) = a z^(−m).
- `one_axis`: U^t = a^t diag(z^(tm), z^(−tm)): exactly m cells per tick.
- `whole_speeds` (ℤ³, *anticommuting* half-turns): whole m_j on each axis; first derivative −ia Σ m_j k_j A_j.

**T2**
- `whole_sqrt`: c√N whole, N no square ⇒ c = 0.
- `no_moving_spinor`: add the three-fold turn ⇒ zero first derivative at k = 0.
- `spinor_wave_speed_zero`: so every wave factor has derivative 0 there, in every direction.
- `no_round_cone_diag`: with the half-turn about (1,1,0) instead, only the speeds on axes 0 and 1 vanish. A round cone is excluded; motion along axis 2 isn't.
- `waveRule_spec`, `waveRule_symm`: K1's counterexample (now, before): same turns acting trivially, cos w = ⅓Σcos k_j. Speed 1/√3 follows on paper.

**T3**
- `partner_waves`: any invertible U, any number of components: factors e^(−iw') and −e^(iw'), sin w' = cos f sin w.
- `partner_speed`: slope times cos f.

**Hypotheses can be met:** `movingRule_ok` (moves along one axis), and the resting rule for T2.

**Not in Lean:** |a| = 1; the walk A with m = (1,1,1); equivalence of symmetry on kernels with U(gk) = VU(k)V⁻¹; the reduction from a nonlinear tick to F′(0); reach and symmetries of T3's joined rule; `mix` as an exponential; T4, T5. T1 and T2 say nothing about whole-number or rounded contents.
