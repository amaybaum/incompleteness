# Reading task
You are one of two readers who work without knowing of each other's results. You reconstruct, from the text alone, how a set of arguments hangs together.

**Material.** Only TEXT.md in this folder: sections 2 to 5 and 8.5 of a physics manuscript ("GR"). It refers to other sections and papers in square brackets. You don't have them; treat what is taken from there as imported.
**Not allowed.** Any other file, folder, repository, website or search. No other agents. If you happen to see anything else about this manuscript, or already know an assessment of it, say so under "Exposure" and name what it was.
**Two limits of content.** Section 3.3 is long and mostly concerns another subject. Map only what it takes from, or gives to, the other sections. If you meet experimental values on neutrinos (masses, mixing angles), don't use them and note only the place.

## What to produce (write all files in this folder)
**1. `deps.csv`**, separator `|`, header `to|from|kind|stated|line|quote|note`. One row per dependency that carries weight.
- `to`: a conclusion. Use these codes where they fit, and add your own (prefix X) where needed:
  C1 the classical temperature formula of the horizon count · C2 the value of the slope beta_E · C3 the formula for hbar · C4 the relation between epsilon and the Planck length · C5 the entropy formula of section 5, coefficient included · C6 the statement that hbar doesn't depend on which horizon or which H calibrates it · C7 the linear relation between all energies and frequencies · C8 the conditional universality claim (b) of section 8.5
- `from`: a premise or another conclusion. Use the manuscript's own names where it has them (H-count, H-slope, ...). Give your own short names to unnamed ones. If a named condition has parts, list the parts you need separately as NAME:part.
- `kind`: `reason` (a step of the derivation) · `condition` (the text says it is required, whether or not you see it used) · `support` (offered as physical ground for another premise) · `definition` · `import` · `check` (agreement only)
- `stated`: `explicit` or `implicit`
- `quote`: at most 15 words from that line.
**2. `RETURN.md`**, at most 1,800 words:
 a. For each of C1 to C8: the argument in your own words, the premises it really uses, and which stated conditions it doesn't seem to use.
 b. Every relation you find consequential, with one or more of these labels, the lines, and your reason:
   *genuine circular derivation* (a conclusion depends on itself, directly or through steps presented as derived) · *conditional derivation* (follows from openly stated premises) · *independent assumption* (openly supplied, no derivation claimed) · *consistency check* (two independently stated relations agree) · *alternative derivation* (a separate route to the same result) · *redundant premise* (can be removed or weakened without losing the conclusion) · *shared underlying assumption* (apparently independent results rest on one input) · *unsupported strengthening* (the conclusion goes beyond what is shown) · *unresolved dependency* (can't be decided from the text).
   An openly stated condition isn't concealed merely because it isn't derived. Being openly stated doesn't make it independent if its justification uses the conclusion.
 c. Passages that seem to say different things, or a term whose meaning shifts.
 d. **Open exploration:** anything more consequential than the above, whatever its kind. Try to break your own best finds.
 e. A finding that everything is sound is as welcome as any other, if the evidence supports it.
 f. Exposure, and what you didn't read closely.

Work on paper; at most two short programs, 5 seconds each, logged in COMPUTE.log. Plain, short sentences.
**Time: 10 minutes.** Then reply with at most 200 words. Your files are frozen when you reply.
