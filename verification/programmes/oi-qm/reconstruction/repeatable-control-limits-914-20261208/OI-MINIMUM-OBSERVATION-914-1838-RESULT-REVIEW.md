# Independent result review for #914 and #1838 timing and readiness

One nonauthor reviewer accepted the exact paper result against plan SHA-256 `b516df6249b6ab9d2d2de1198c5474c835b14ade25d2f64e599b74fde5724173` without requesting corrections. The reviewer checked the zero-offset medium kernel, the archived feasible interval and half-turn, and the one-step target block. They verified the relative-tag conditions and decoder collision counts, the independent timing weights for the exact classical errors, the complete-record coupling, and the separate output and input error budgets. [Reviewed result](OI-MINIMUM-OBSERVATION-914-1838-RESULT.md) · [Accepted plan](https://github.com/amaybaum/incompleteness/issues/1838#issuecomment-7534950388) · [Execution decision](https://github.com/amaybaum/incompleteness/issues/1838#issuecomment-7539162930)

> **ACCEPT** the primary #914/#1838 result at SHA-256 `0d215c72ab074bd375ee682ce25bbadeec3a6d41f568a566853a107d1b10c66c`.
>
> The archived half-turn and zero-offset medium kernel give \(A_6(a,b)=(a,b)\) and \(A_7(a,b)=(b,-a)\). Agreement on raw-record collisions is necessary and sufficient for exact decoding. With a uniform target and equally likely independent ticks, the optimal errors are \(4/9\) for the whole pair and \(1/3\) for any nonzero linear readout.
>
> The failure-inclusive coupling supports both strict benchmark margins within the accepted calibration scope. Native timing or timing-insensitive readout with matched readiness and retained access remains unsourced. Physical measurement sourcing remains **NOT PASSED**.
