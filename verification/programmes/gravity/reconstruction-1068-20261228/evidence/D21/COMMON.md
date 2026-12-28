# Which rule is OI's? (correction found by the final reader, verified by the coordinator)
Release 3.2.3, SM paper section 4.2 (`lib/papers/SM.md` lines 246, 308, 350-356):
- **Basic rule (selected):** x'(n) = sum of the 2d neighbours - x_before, contents in Z/q, factor ALPHA = 1. Linear over Z/q. No rounding.
- **Normalised wave rule:** factor 1/d on real numbers; an observer-level operator. The paper says its link to the basic rule isn't proved.
- **Rounded rule:** floor((S+1)/3) - x_before mod q: "a different operation", used in simulations.
The programme called the 1/3 rule "OI's selected rule". That is wrong. Everything proved stays proved for the rule it names.
