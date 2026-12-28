# Integration receipt

State on 28 December 2026.

| Pull request | Approved commit | State |
|---|---|---|
| #2078 | `0b85229898a572a40fe4d8ad7e85faf7d47fd316` | **merged** 09:33 UTC as `311ba2c90d6b4cfdfda280d21f73b2a1f1cb3396`. Checks on `main` afterwards: 26 passed, 2 skipped |
| #2080 | `6769c7b0fb095334adcedb975b9895fd0ed23884` | not merged: `main` accepts only branches that are up to date, and this commit no longer is |
| #2082 | `b59043afde73bbc8f389dce36e7da5ddfed957f1` | waits for #2080 |
| #2084 | `a3ef9385454155b22aff9a96205168ffdec4f84d` | waits for #2082 |
| #2085 | `e8f356417bbacf6ac8bf9de75f47b5d142af34ea` | waits for #2084 |

**Why it stopped.** The approval names exact commits and says that a different commit needs a new decision. Bringing #2080 up to date makes a different commit. After it the same would happen three more times.

**Proposed way: one decision instead of four.** #2085 now points at `c8bae40caf480e62f9322fb7d84d7efa4dcb951b` and at `main`.
- It contains all five approved commits unchanged, as ancestors.
- Its files are exactly those of the approved commit `e8f356417` (same tree, `1affbc343543412bf30e28e15321c7e5e35d73c2`).
- Checks: 26 passed, 2 skipped. No conflict.
- Merging it lands #2080, #2082, #2084 and #2085 together. GitHub will then show the first three as merged, since their commits are on `main`.

**One wording to repair separately.** `papers/Introduction.md`, lines 135 and 136, says "every fully known state of a cell" where Main §3.2 means every state on the boundary of the cell's states. The difference matters: this round shows that much depends on it. A small separate text change is proposed; it isn't part of the approved commits.
