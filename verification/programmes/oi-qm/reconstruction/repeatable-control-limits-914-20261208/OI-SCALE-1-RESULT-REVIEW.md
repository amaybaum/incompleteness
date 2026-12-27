# Independent result review for OI-SCALE-1

**ACCEPT** for the initial #1838 paper result at SHA-256 `474e181071a1376245c17c278b4f2ed996da596b1269f57b75f9177968779d8d`, against the accepted plan at `dc3a7857b97cb838b6f09f62ffd95a1f128c3c8f8615819766bc294198e9f0e5`. One nonauthor reviewer independently re-derived the bounds and matching comparison and requested no corrections. [Reviewed result](OI-SCALE-1-RESULT.md) · [Accepted plan and review](https://github.com/amaybaum/incompleteness/issues/1838#issuecomment-7525845207)

The review checked the induction through an actual adaptive trace, including the need to cover the controller, clock and status inputs and the two simultaneous completions. In the passive comparison it checked the padding argument, the lower bound from the span of counts sharing a final message, and the balanced grouping with a midpoint decoder. It checked the zero-read and one-message edges, the two 60% examples, the scaling statements and the distinction between the two supplied probability laws. The inherited control bound keeps its policy, coupling and preparation mass hypotheses. The quantum benchmark requires a common preparation. The disturbance statement concerns the chosen observable at a fixed deadline. Native preparation support, access, resource availability and physical calibration remain open.

> **ACCEPT** at SHA-256 `474e181071a1376245c17c278b4f2ed996da596b1269f57b75f9177968779d8d`.
>
> I independently checked the adaptive causal argument, the exact passive radius and matching construction, the edge cases and 60% examples, and the scaling limits. The control-error and quantum comparisons retain their separate hypotheses. The disturbance claim concerns only the chosen observable at the deadline.
>
> The result is a conditional paper proof within the accepted scope. Native access, preparation support and physical calibration remain unresolved. No corrections requested.
