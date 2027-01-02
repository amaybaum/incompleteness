# Rules for every investigator
- Work only in your own folder. Read nothing else except the files named in your task. No web, no GitHub, no git, no sub-agents. Don't look for earlier work of the project.
- Every computing command goes through the meter: `../run.sh <NAME> <seconds, at most 60> <command>` from your folder. It refuses when your budget is used. Compile C with `gcc -O3 -march=native` (also metered). Four processors are shared by four investigators: one thread each. Keep each command under a minute.
- Before each block of runs, write a short sheet (SHEET-1.md, ...): what, sizes, seeds, control, your prediction, and the reading of each outcome. Hash it with sha256sum into a .sha file BEFORE running. Report wrong predictions.
- Every main run needs a control that could fail. A verdict over a failed control is void.
- Keep apart: proved (complete short proof), exact computation, simulation, estimate, guess. A search that finds nothing is evidence for its range only.
- Say what you put in by hand. Don't claim novelty. Don't call anything observer, quantum or gravity.
- Final files: REPORT.md (at most 120 lines, results first, with numbers and errors, failures, what is not checked), programs, sheets. Your final message: at most 25 lines, plain language.
- Finish by 09:18 UTC (`date -u`). If time or budget gets short, report what you have.

# The rule (three dimensions)
Cells of the cubic lattice, values x in {0,...,q-1}. S = sum of the six neighbours' present values, taken as whole numbers 0..q-1.
x(t+1) = floor((S+1)/3) - x(t-1)  mod q.
Two consecutive slices fix everything; the rule is exactly reversible. A uniform background c is constant. Away from the ends of the alphabet, u = x - c obeys u(t+1) = R(S_u) - u(t-1) on whole numbers, with R(S) = floor((S+1)/3), the nearest whole number to S/3.
The comparison without rounding, u(t+1) = S_u/3 - u(t-1), is the "linear rule". It keeps E = sum over cells of [ u(t)^2 + u(t-1)^2 - u(t) S_u(t-1)/3 ], which is never negative. Use this E, also cell by cell, as the energy of the rounded rule, where it is not exactly kept.
Linear waves: cos w = (cos kx + cos ky + cos kz)/3 . Long waves move at 1/sqrt(3) = 0.577 cells per tick.
