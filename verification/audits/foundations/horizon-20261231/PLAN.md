# Horizon, supply and boundary capacity

Research for #2141 from 3.2.4 at `47e1d0f6fad05f4385392663077c627fb72f9ebc`. Goal link to #1973 M1–M4. Which physical restrictions on an observer follow without global state finiteness? Keep A1 retired. Use Main §§2.3 and 3.3, GR §§2.2 and 8.5 and SM §4. Work independently of concurrent branches.

## First calculation

One binary port, one binary register. At each tick a right-moving tape shifts one cell and the register is the cell at the origin. On the two-sided line the shift is bijective. The register has two values at any tick. For each m the first m readings nevertheless realize exactly 2^m words. Choose the m successive incoming cells arbitrarily and set all others to zero. With independent fair cells this gives m bits of entropy. Replacing the tape by a ring of r cells gives exactly 2^min(m,r) words. The same instantaneous width, speed and alphabet admit either behavior. This is an open port, not a model of a cosmological event horizon.

A local light cone of finite radius at each finite deadline therefore does not settle lifetime supply. The relevant test is whether the union of the required pasts on **one** initial slice stays bounded in independent content, counting all routes. Even a small stock of possible futures at one date need not give a finite time-independent machine if allowed schedules keep changing.

## Research plan

For each line first compare competing mechanisms, then prove or break the most useful implication and check its core in standalone Lean. Include a negative control and separate formal, analytic and physical claims.

- A. Classify when boundary exchanges permit a common return. Test autonomous, forced and moving boundaries and a shortcut around the proposed horizon.
- B. Count hidden information entering repeated two-setting tests. Allow feedback and correlations. Distinguish stored values, innovations and independent choices. Test sharpness and failed hypotheses.
- C. Determine what locality bounds at a spatial cut and over its history. Seek matching constructions, a duration-independent criterion and a test for hidden circularity in gravity arguments.

Ordinary research only. No new physical postulate, frozen plan, manuscript change, special launch or merge. The opening calculation is an analytic control. The three investigations and their verification follow separately.
