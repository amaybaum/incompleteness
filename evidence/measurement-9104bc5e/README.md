# Full tool-acceptance measurement at 9104bc5e (620 rows, reconstructed fixture)

Evidence for PR #1577, not for merge. Tool `9104bc5e910a0a5b98154f4e1b5cc3abe4d17b6c` (draft head: V6 engine work merged with
amendment 12), main `feca0cd4368d8845ea9570f77844df19098b81d8`, the accepted reconstructed fixture rebuilt for this tool
(`bindings.json`). Reproduced by an independent non-author reviewer (`REVIEW.md`, ACCEPT-WITH-NITS for fast-forwarding),
identical to the writer's own run. SW1 and SW2 were not run (CI only). Synthetic fixture: tool-acceptance implementation
evidence only, not candidate-F verification.

Gate: 620 rows, 400 PASS / 194 NOT RUN / 26 FAIL. RECON-OPB is a provisional PASS: its two `equals` invariants are attested
by the runner, and the gate does not derive the comparison itself (review sec. 3); it is not discharged.
`evidence-digest.txt` gives path and SHA-256 of every evidence file; the raw files are not kept.

| File | Original SHA-256 | Copy SHA-256 |
|---|---|---|
| REVIEW.md | `764d0d51e9c93158b0ca8b802975b567d14c42e0f1086c589b59a2ae513ea51d` | `764d0d51e9c93158b0ca8b802975b567d14c42e0f1086c589b59a2ae513ea51d` |
| bindings.json | `e9448b9d8ebf929ca2e559e030c04ed61e1d944510ea8bb973a272c1fd574bc5` | `e9448b9d8ebf929ca2e559e030c04ed61e1d944510ea8bb973a272c1fd574bc5` |
| evidence-digest.txt | `ce0a56803c809de6b3aa87c7d8bf98ab3095df78f9746ee8a15c5d7cd14e5a5e` | `ce0a56803c809de6b3aa87c7d8bf98ab3095df78f9746ee8a15c5d7cd14e5a5e` |
| gate-result.json | `8c0f251d076730470399d6c7234996e34fcb7a331a7ee79472b5e8269035897f` | `8c0f251d076730470399d6c7234996e34fcb7a331a7ee79472b5e8269035897f` |
| rows.tsv | `3bca42a984cc71293b4e273d59edd76103d72f0813ea4b7dc737d2f0b1a2c81b` | `3bca42a984cc71293b4e273d59edd76103d72f0813ea4b7dc737d2f0b1a2c81b` |
| run.log | `8fc4750cce39f633e7d61e461d8f4802ba133913eff800a21ee69d0a46f16617` | `8fc4750cce39f633e7d61e461d8f4802ba133913eff800a21ee69d0a46f16617` |
| steps.tsv | `2afb9eea2ee1aa51dfab89b5fe794d9ebf2a81377fa45a8bb3d659fac8ee3e33` | `2afb9eea2ee1aa51dfab89b5fe794d9ebf2a81377fa45a8bb3d659fac8ee3e33` |
