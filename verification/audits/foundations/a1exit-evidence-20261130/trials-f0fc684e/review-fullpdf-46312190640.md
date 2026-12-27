# Independent confirmation: the CI-built FULL.pdf of trial T1″ prints the #1494 correction (§31.8, #1539)

Non-author reviewer, 2026-11-29. Read-only: `gh api` reads and one artifact download; no push, comment or dispatch;
nothing deleted; Python ran as `python3 -I -B`; `SP/trial-*` not read. Working folder `SP/rv-fullpdf/`.

## Verdict: CONFIRMED, with one finding about the control

The CI-built `FULL.pdf` of run 46312190640 prints the corrected Theorem 24(i) on page 69. The superseded wording does
not occur anywhere in it. **Finding F1:** the control the task specifies, H's committed FULL.pdf, does **not** print
the old wording. FULL.pdf was rebuilt on `main` after #1494 (`8887fd75`, #1588, and `916730c9`), so §31.8's premise
"H distributes a `FULL.pdf` that still prints the statement #1494 corrected" is false at H. As a discriminating
control I used the last FULL.pdf built before the correction, the one at #1494's merge commit `53c6601a`. It prints the
old wording on page 69.

## 1. The corrected statement

- **#1494** (merged 2026-11-22T05:26:30Z as `53c6601a10419b6b333cc992474272501ab542af`) corrects Theorem 24(i) at
  `book/ch02-substratum.md:140` = FULL.md:770. Its body says: "**PDF stale:** the book PDF was not rebuilt, because there
  is no xelatex here."
- **#1539** (open): "The PDF on `main` therefore still prints the earlier, unscoped statement ('produces the same
  emergent physics') while its source is correct."
- **Old wording**, FULL.md:770 at `53c6601a^1`:
  "*(i) Hidden-state relabeling.* For any bijection $\sigma$ of the hidden configurations $\mathcal{C}_H$, applied in
  every visible fibre as …, the substratum $(S, \pi \circ \varphi \circ \pi^{-1})$ produces the same emergent physics as
  $(S, \varphi)$. The transition probabilities depend …"
- **Corrected wording**, FULL.md:770 at H `feca0cd4` and FULL.md:772 at T1″ `8c7a5baf`, byte-identical in both:
  "*(i) Hidden-state relabeling.* For a finite set of hidden configurations $\mathcal{C}_H$ with the uniform hidden prior
  and any bijection $\sigma$ of $\mathcal{C}_H$, applied in every visible fibre as …, the substratum … has the same
  coherent visible channels as $(S, \varphi)$ at the fixed visible/hidden interface. Under that prior the transition
  probabilities depend …"
- §31.8 at F `f0fc684e…`, PREREG.md line 5955, is the "FULL.pdf (#1539)" item quoted in the task.

## 2. The PDF

- **Run 46312190640.** "A1-EXIT trial verify", `workflow_dispatch` on `main` at `41aeeec3…`, conclusion success.
- **Artifact 15330944197**, `a1exit-trial-verify-8c7a5baf8e99126207f3a36c4ba5174dc3cbbcdf`. Downloaded zip sha256
  `8b91d0bf4cd831745f8a4a382332023fb36eabff9ba05e483a0d1ed702629920`, equal to the host digest.
- **Extracted** `build/book/The-Incompleteness-of-Observation-FULL.pdf`: sha256
  `9312bf49f104adf6824064fe393f42133e0740cf265c334ff4b1eba3a6f42c9d`, 491 pages, xdvipdfmx, created
  2026-11-29T21:29:49Z.
- **`out/result.json`:**
  - `verdict` pass; every step outcome success;
  - `trial_sha` 8c7a5baf…, `plan_sha` f0fc684e…;
  - FULL page count 491; `tex_files_differing` [];
  - toolchain pandoc 3.1.3, XeTeX TL2023, lmodern 2.005-1.
- **Observation, outside the requested scope:** the structured result has no field named `pdf-compare`. It records the
  page counts and `tex_files_differing`. Whether those make up §31.8's "`pdf-compare` check" is for the mechanical
  verification to establish.
- Median non-whitespace characters per page is 2481 (H's PDF: 2477), which is plausible.
- **T1″'s committed FULL.pdf** (sha256 `d6a15064…`, 491 pages) differs in bytes from the CI artifact, but its pdftotext
  output is identical.

## 3. Reading it (`pdftotext -layout`, poppler 24.02)

Matching joined line-end hyphens and collapsed whitespace.

| Probe | CI FULL.pdf | H FULL.pdf (`f2490871`) | control FULL.pdf at `53c6601a` (`c0a0ad42`) |
|---|---|---|---|
| "For a finite set of hidden configurations" | p.69 (1×) | p.69 | absent |
| "with the uniform hidden prior and any bijection" | p.69 | p.69 | absent |
| "has the same coherent visible channels as" | p.69 | p.69 | absent |
| "at the fixed visible/hidden interface. Under that prior the transition probabilities depend" | p.69 | p.69 | absent |
| old "produces the same emergent physics as" | **absent (0)** | absent | **p.69** |
| old "For any bijection" | p.43 only, unrelated (Landau bound on the recurrence time) | p.43 | p.43 and p.69 |

CI PDF, page 69, extracted:

```
(i) Hidden-state relabeling. For a finite set of hidden configurations 𝒞𝐻 with the
uniform hidden prior and any bijection 𝜎 of 𝒞𝐻 , applied in every visible fibre as
𝜋(𝑣, ℎ) = (𝑣, 𝜎(ℎ)), the substratum (𝑆, 𝜋 ∘ 𝜑 ∘ 𝜋−1 ) has the same coherent visible
channels as (𝑆, 𝜑) at the fixed visible/hidden interface. Under that prior the
transition probabilities depend on the coupling structure of 𝜑 — which states
are sent to which — but not on which labels are attached to which hidden states; ...
```

Control (FULL.pdf at `53c6601a`, sha256 `50288b54…`, 490 pages, created 2026-11-21), page 69:

```
(i) Hidden-state relabeling. For any bijection 𝜎 of the hidden configurations 𝒞𝐻 ,
applied in every visible fibre as 𝜋(𝑣, ℎ) = (𝑣, 𝜎(ℎ)), the substratum (𝑆, 𝜋∘𝜑∘𝜋−1 )
produces the same emergent physics as (𝑆, 𝜑). The transition probabilities ...
```

The check discriminates: the same probes give the corrected wording on the CI PDF and the old wording on the control.

**F1, the requested H control.** H's FULL.pdf (`f2490871`, sha256 `1fb31d2d…`, 490 pages, created 2026-11-26T18:57Z)
already prints the corrected statement and not the old one. The FULL.pdf history up to H shows why:
- `8887fd75` (2026-11-26, "#1588: regenerate book FULL.pdf from 946a6c98");
- then `916730c9` (2026-11-26, a rebuild of seven PDFs, FULL among them).

So #1539's gap was already closed on `main` before H. Two texts are stale:
- §31.8's premise, "H distributes a `FULL.pdf` that still prints the statement #1494 corrected";
- #1539's statement of the gap, the Issue still being open.

Neither affects this confirmation. The owner may want to correct §31.8's premise and dispose of #1539 accordingly.

## 4. Finiteness spot check (sanity only)

- **D486** prints in the CI FULL.pdf, page 412: "Setup. The finite configuration spaces 𝒞𝑉 = {𝑥1, … , 𝑥𝑛} (visible
  sector) and 𝒞𝐻 = {ℎ1, … , ℎ𝑚} (hidden sector, on a finite representative, Chapter 1 §1.2) embed …". It is absent
  from H's PDF and from the control.
- **D484** ("Under the counting hidden prior of a finite model, the correspondence") prints on page 145 of the CI PDF.
  It is absent from the control.
- **D487** is a `papers/Substratum.md` sentence and is not in the book. In the same artifact's `build/papers/Substratum.pdf`
  (sha256 `8604c69e…`) it prints on page 6. The superseded sentence "The dark sector is the gravitational effect" occurs
  0 times there.

## Files

- `dl/artifact.zip` and its extraction `ex/`;
- `ci.txt`, `H.txt`, `C.txt`, `T1.txt`, `sub.txt`;
- the PDFs in `h/`, `t/`, `c/`;
- `norm.py`; `pr1494.txt`, `is1539.txt`.
