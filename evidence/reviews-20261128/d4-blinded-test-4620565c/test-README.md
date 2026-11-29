# Retirement candidate: executed text and edit list

This folder holds the executed text of the retirement candidate and its edit list, for review.

- `X-prime/` — the full `papers/` and `book/` Markdown tree of the executed text: the drafting base
  `feca0cd4368d8845ea9570f77844df19098b81d8` with every `papers/` and `book/` record of the edit
  list applied once, in list order.
- `edits-test.json` — the edit list. Each record gives its `id`, `file`, `old` and `new`; `old` is
  exact and unique at the drafting base, and `new` is the text it is replaced by in `X-prime/`.
  Records for files outside `papers/` and `book/` are included for completeness and are not
  reflected in `X-prime/`.

Line numbers refer to the files in `X-prime/`.
