# N1, revised: the text of §32.3 (i), the §32.6 entry and the §32.10 additions

Status: proposed and not adopted. This is the N1 package's §1.2 with revisions 1–10 of the independent review applied
(`fd8ab1be…:evidence/reviews-20261128/n1-independent-review-d861cef5/review.md` §9). The targeted review
(`SP/rv-n1c/review.md`) adds the corrections R-A to R-E. Bound to the candidate `4574b621a50edaa357a9cf5aaaa70946c7e665c7`,
H = `feca0cd4368d8845ea9570f77844df19098b81d8` and P = `4c79be642ca631573f06b444903be75ec4f5e2b6`. Owner adoption is
needed before it applies (owner decision Q5 item 1, #1477 comment 7252481714).

Revision 10 concerns a claim in the package (its §3 "Limit"), not the rule. Its replacement text is given at the end
of this file, outside the text of §32.

***

## In §32.3, item 2 (i) reads:

1. `ledger_check.py build` is run in a disposable clone at H. It writes the rebuilt site map M. M's line numbers are
   those of H. Its `pin` field, the line keys of `rows.json`'s `site_overrides` and the keys of its `new_site_rules`
   `read` lists remain those of the ledger pin, which is M's `pin` field, `e837e3dbaa605efc867a213f3345cee14c36d8f5`.
   Item 2 (i) is decided by `item2i_check.py`, pinned in §32.10, run in that clone under §32.6 rules 1–5. It reads:
   - M;
   - the frozen site map `verification/audits/foundations/a1exit-ledger-20261120/sitemap.json` at F;
   - `rows.json` at H;
   - F's `edits.json`;
   - F's `stale-edit-records.json`, pinned in §32.10;
   - P's `edits.json`, `verification/audits/foundations/a1exit-deletion-20261121/edits.json` at
     `4c79be642ca631573f06b444903be75ec4f5e2b6`;
   - the texts at the pin and at H, each read as `git show <commit>:<path>`.

   It writes a structured result, one entry per site or finding with its clause and the evidence for its
   disposition, and its exit status decides (§32.6 rule 3). It exits 0 exactly when clauses (a)–(e) hold; item 2 (i)
   then also requires (f). Each clause is evaluated per site or per finding; no clause refers to a number of sites,
   findings or dispositions.

   **Terms.**
   - A *site* is an entry of a map's `sites` list. Its *key* is its `file` and `line`, and it is a *ptr site* when its
     `code` is `ptr`. The *frozen code at (f, p)* is the `code` of the frozen map's site with key (f, p).
   - For a file f, L_f is `edits_check.line_map(text of f at the pin, text of f at H)`. It maps H line numbers to pin
     line numbers. If f is absent at the pin or at H, L_f is empty.
     - An H line h *maps back to* pin line p when L_f[h] = p.
     - h is *unmapped* when L_f has no entry for h, or the entry is None.
     - The *H counterparts* of pin line p are the H lines that map back to p.
     - h *corresponds to* p when h maps back to p and h is the only H counterpart of p.
   - A line *carries* a string when the string is a substring of the line.
   - A line *matches a pointer pattern* when it matches `edits_check.PTR` or `\bA1\b`.
   - An edit's `old` is *located once at H* when it occurs exactly once in its file's text at H. Its *span* is the
     H lines from the line holding its first character through the line holding its last character. The same holds
     for `old_step2` where a record has one. An `old` not located once at H has no span.
   - A site *listed for (f)* is recorded in the result with its clause and its evidence; listing does not change the
     exit status.

   - **(a) Other scans.** `item2i_check.py` calls the pinned `edits_check.py`'s functions `static_new(data)`,
     `preservation(data)`, `mirror_parity(data)` and `lean_check(data, read)`, with `data` F's `edits.json` and
     `read` the reader of `git show <data['drafting_base']>:<path>`. Every element of every list they return is a
     finding, and each finding fails item 2. If F's `edits.json` has a `drafting_base` other than H, item 2 fails.
     Printed output is not read. The exit status of `edits_check.py --static` in that clone is recorded and does not
     decide item 2 (i).
   - **(b) Re-key.** Every ptr site of M at H line h of file f is re-keyed:
     - to (f, L_f[h]) when h is mapped;
     - to (f, H, h) when h is unmapped. This key is distinct for each h, equals no pin line, and equals no value
       `sitemap_check` gives an edit line (−1 or None).

     A ptr site of M with no line fails item 2. If two or more ptr sites of M re-key to the same pin line, each of
     them fails item 2. A pin line is ptr if a re-keyed ptr site of M, or a frozen ptr code restored under (c), falls
     on it.
   - **(c) Override keys and numbering.** A `site_overrides` key that is not of the form `<file>:<line>` fails item 2.
     For each site of M whose `reason` begins "override anchor mismatch at K":
     - K is the override's own key, read as pin line p of file f;
     - A is that override's `anchor`;
     - the *receiving site* is that site of M, at H line h.

     Then:
     1. If the frozen map has no site at (f, p), the site fails item 2. Otherwise:
        - if A occurs on exactly one line of f at H, and that line corresponds to p, the frozen site at (f, p) keeps
          its frozen code;
        - if not, the site fails item 2 if the frozen code at (f, p) is ptr, and is listed for (f) if it is not.
     2. The receiving site depends on its `p0_id`:
        - **another value than `new`, `extra` and `p2-census`.** Let s0 be the frozen map's site with that `p0_id`.
          If there is no s0, the site fails item 2. If s0 has a line and h corresponds to it, s0 keeps its frozen
          code at its line. Otherwise the site fails item 2 if s0's code is ptr, and is listed for (f) if it is not.
        - **`new` or `p2-census`.** The site fails item 2 if its line at H matches a pointer pattern, and is listed
          for (f) otherwise.
        - **`extra`.** The site is the override's own key, and c1 disposes of it.
     3. Every other site of M at H line h of file f takes its row and code from an entry keyed by the pin line h in
        either of two cases:
        - **a `site_overrides` entry.** Its key (f, h) is a `site_overrides` key, and its `reason` does not begin
          "override anchor mismatch".
        - **a `new_site_rules` entry, through that entry's `read` list.** Its `p0_id` is `new`, and its `reason` is
          not "unclassified new site".

        Its H line h must correspond to pin line h. If it does not, the site fails item 2 in three cases:
        - the code it received is ptr;
        - the frozen code at (f, h) is ptr;
        - its line at H matches a pointer pattern.

        Otherwise it is listed for (f).
   - **(d) Cross-check.** `edits_check.sitemap_check` runs with these inputs:
     - as its site map, the map of (b) and (c), with M's `pin` as its pin and the ptr pin lines and keys of (b) as
       its ptr sites;
     - `read_pin`, the reader of texts at the pin;
     - `read_base`, the reader of texts at H.

     So each ptr edit's `old` is located at H, and its line is mapped back to the pin by L_f. Each finding it returns
     fails item 2, with one exception. A finding "ptr site f:p has no edit", with p a pin line, is admitted when all
     three hold:
     - pin line p has exactly one H counterpart h;
     - exactly one record r of F's `stale-edit-records.json` meets all of these conditions:
       - its `id` is one of D184, D185, D255, D256 and D404–D409 (G1 item 4);
       - its `action` is `withdraw`;
       - its `file` is f;
       - the record with its `id` in P's `edits.json` has `kind` `ptr`;
       - its `old_P` occurs exactly once in f at the pin, on line p;
       - line h carries its `new_P` and does not carry its `old_P`;
     - line h matches neither `edits_check.PTR` nor `edits_check.REPO_PAT`.

     The result names r.
   - **(e) Unclassified new sites.** A site of M whose `reason` is "unclassified new site" fails item 2 if both of
     these hold:
     - its line at H matches a pointer pattern;
     - no record of F's `edits.json`, of any kind, has an `old` (or `old_step2`) located once at H whose span includes
       that line.

     Otherwise it is listed for (f).
   - **(f) Independent verification.** A non-author reviewer does two things:
     - **Admitted dispositions.** For each disposition the result admits under (c) and (d), the reviewer re-derives
       each condition of the clause that admitted it from the git objects, and records the object ids and lines used.
       For (d), the reviewer also confirms that the reason recorded for the named record's withdrawal under G1
       item 4 holds at h.
     - **Listed sites.** The reviewer classifies each site listed under (c) and (e) by the method of #1169 comment
       7092885251 (a), as one of five kinds:
       - finite-scoped;
       - interrogative;
       - open;
       - scoped by reference;
       - carrying no finiteness statement: no sentence of the line at H states or uses finiteness of the substratum,
         the universe, $S$ or the total configuration space.

     Item 2 (i) passes only when all three hold:
     - the exit status is 0;
     - the reviewer has re-derived every condition of every admitted disposition, and confirmed each (d) reason;
     - the reviewer has classified every listed site as one of the five kinds.

     A condition that does not re-derive, a reason not confirmed, or a site not so classified fails item 2.

## In §32.6, "Checks that must pass at H", the `edits_check.py` entry reads:

> `edits_check.py`: `--self-test`; `--static`, decided by `item2i_check.py` as §32.3 (i) states, with every finding of
> the other scans failing it; `--commit H --simulate`, with every record's `old` unique and no unqualified residual
> line; `--pins --commit H`, with no unresolved pin; `--repo-scan --simulate --final --commit H`, with no unexplained
> line;

## In §32.10, two rows are added to the table of record pins:

| File | SHA-256 |
|---|---|
| `item2i_check.py` | *(its sha256, once written to this text and independently reviewed, before F is requested)* |
| `stale-edit-records.json` | `1afb334a9f516081caefdc9658ca7d70d32cb87b60746d96cfac28bfcc69f535` |

**The FAIL stays.** The FAIL recorded at `a65793a063d33f2575870bdb3d341d1199a99475` under the earlier wording is a
result, and it is kept. The amended criterion applies only to the final-candidate run, on a plan commit F that carries
it, with `item2i_check.py` and `stale-edit-records.json` pinned in §32.10 before that run.

***

## Revision 10 (the package's §3 "Limit"; a claim, not part of §32)

Replace the package's §3 "Limit" paragraph with:

> **Limit.** Item 2 (i) checks site coverage. A pointer that matches `edits_check.PTR`, added inside a line that
> already carries a covering edit, is outside item 2 (i). It is caught by `edits_check --commit X --simulate`
> (residual pointer scan) and by item 2 (iii). A pointer worded as a paraphrase matches no pattern family, and no
> mechanical check catches it, whether it is in a covered line or in an edit's `new` (controls f3 and f4; regression
> files R5 and R6). Outside every splice it is caught by the classification that owner decision Q5 item 2 appends to
> item 2 (ii). In an edit's `new` it is caught by the scientific delta review.
