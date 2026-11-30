# SUBSTATE-1 (#1014): evidence for plan rev 0

## 1. Pins and authority

- `main` at `dac20314b45e5470e736f2ffa21fc9207cc31bb3` (2026-11-30). All file reads use `git show dac20314:<path>`.
- Owner planning authorization: #1014 c.7285203480, `amaybaum`, 2026-11-30T16:46:24Z (quoted in PLAN §0).
- #1014's planning block reads Tier "Supporting (provisional)", Readiness "ready", Authorization
  "not authorized". The block has not been updated for c.7285203480, and only the owner may add a Goal link
  to it (§A.47 item 1).

## 2. Sources on `main` and what each supports

| Claim in the plan | Source at the pin | Quote or content |
|---|---|---|
| Per-observer finiteness is stipulated | Main:42, Main:48 | "an observer V ⊊ S — a proper subsystem with finitely many distinguishable internal states"; Lemma 1 |
| (xv) is the finite-capacity clause | Main:738 | "(xv) the finite-capacity clause of the Definition (§1.2) ... stipulated, not derived from Axioms 1–2 (§4.3)" |
| S cardinality is open | Main:46, Main:62 | "No restriction is imposed on its cardinality"; "leave the cardinality of the total configuration space open" |
| Holographic bounds are not premises | Main:714 | "invoking holographic bounds at the foundational layer ... would be circular"; "Holographic entropy bounds [2] are not premises of finite representatives" |
| Horizon-scale count | Main:226 | `(L_H/ε)^3 ~ 10^183`, `ln|C_V| ~ 10^183` |
| Finite-substratum obstruction to exact qubit theory | Main:570 | Proposition, classical-dimension form; independent of C1–C4 |
| Uniform continuum realization | Main:608 | "Fix d, ..., m, K, and ε" |
| E3 text | Substratum.md:82 | "(E3) Finite boundary entropy ..." |
| Effective-finiteness corollary under H-BD | Substratum.md:268 | `|C_V × C_B| ≤ e^{S_∂}` read from E3 |
| H-count, with its finite-total clause | GR:58, GR:88 | "that the total system is finite and that the energy-dependent entropy of the whole hidden sector at the shell scale is the boundary count" |
| σ ≤ ln q per mode | GR:98 | "a mode with q internal states carries at most ln q" |
| Boundary count from finite area | GR:90 | one-mode-per-area count; Lemma 1 is a separate premise |
| Gap equation | GR:150 | `ħ = c³ε²/(4Gσ)` |
| Boundary-only Lemma; H-BD | GR:112–130 | (a) cone; (b) correction `≤ 2t/τ_BD` under H-BD (posited) |
| Deep-sector gauge Corollary | GR:132, GR:138 | of any cardinality under (D1)–(D5); recurrence needs S finite |
| Area law | SM:122, SM:124, SM:150 | uniform state class, H-µ(φ,Θ) "assumed as a hypothesis and not adopted"; "uniform initial conditions" |
| Kernel capacity statements | `verification/lean-mathlib/OIBridge/Finiteness.lean` | `finite_of_boundary_modes` (l.66), `card_le_pow` (l.83), `modes_must_be_finite` (l.104), `cells_need_positive_floor` (l.134) |

## 3. Off-`main` references (§A.42 item 8)

| Reference | Used for | Classification |
|---|---|---|
| A1 text, Sub:92 at `feca0cd4` | The detector's comparison text | Support on `main`: `feca0cd4` is an ancestor of the pin (base H of the A1 retirement) |
| A1 retirement: plan `f0fc684e`, execution `5968531f`, landing `7cbf9b43` | A1 is retired; H-count's finite clause kept (row X-71) | Support on `main`: `verification/audits/foundations/a1exit-deletion-20261121/` |
| CAP-PHYS rev 2.1 at `21d74d62`, branch `research/cap-phys-914-20261130` | F* = {K-IND(0), U-T, U-P}; L4 INCONCLUSIVE; CK-2 not run; controls C-2 and C-4 | Provenance. The consumer map is re-derived from `main` at CK-1, and the controls are re-stated in the plan |
| FACT-PHYS r1.1 at `a919890e` | H-OBS named; Lemma A | Provenance. H-OBND cites H-OBS as a source of the idea. Lemma A is not used |
| MIX-PHYS r1.2 at `13929ede` | AW-3: the area-law input is stated for a posited uniform class | Provenance. The fact is read from SM:122 and SM:124 on `main` |
| G3 report at `31c181ff`, branch `research/g3-scope-873-20261130` | The E3-C/E3-S reading names; H-count's first-law clause as 𝓘2; the coordination boundary | Provenance. Only the names and the split of ownership are used |
| Draft #1016 at `be62a24c` | D, R and Q maps and their known answers | Provenance. The answers are re-derived in C-DEC, C-XOR and C-TOG |
| Draft #1009 at `85c20ea4` | The research draft #1014 names | Not available in this clone; not read; not used |
| Decision N: #1245 c.7276768866 and c.7277618675 | E3 closure | Quoted as #914 records it; #1245 not read directly (outside read scope) |
| #914 c.7282165377 | Q-O3 ruling: individual versus uniform | Owner record, quoted |
| #914 c.7282543616 | "E3-ADM: Remain closed under decision N" | Owner record, quoted |

No reference supports a claim from off `main`. There is no gap to close before landing.

## 4. Owner records quoted

- #914 c.7282165377 (`amaybaum`, 2026-11-30T14:55:26Z): "Individual finiteness does not imply uniform
  finiteness." and "E3 remains outside the authorized scope."
- #914 (CAP-PHYS planning decision): "If CAP-PHYS discovers a genuine connection to E3, record it as a candidate
  research direction requiring separate approval."
- #914 c.7282543616 (`amaybaum`, 2026-11-30T15:08:10Z): "Every proposed physical posit must satisfy the amended
  §A.29 requirements, including independent physical motivation, preservation of established results,
  independent predictions and rejection criteria."
- #1014 c.6526668193 (2026-10-30): #1007 adopts "finite observer distinguishability, not finite-total-S", and a
  cumulative-history bound "needs additional physical assumptions".

## 5. Lessons applied

- **CAP-PHYS.** CK-2 was not run, so "labels before yields" went unmeasured. FACT-PHYS ended L0 VOID under D-1
  for checkpoint order. The plan therefore makes checkpoint order an L0 condition and measures it by commit
  order.
- **GR:58.** H-count's finite-total clause is the one surviving finite-total statement on `main`. This is why
  A1-RESTORE item (d) exists.
- **G3 and decision N.** A κ chosen for area scaling relocates the E3 posit. Hence E3-REOPEN item (e).

## 6. Not determined at plan time

- The content of #1009 (head not available) and of #1007's adoption text beyond what #1014 quotes.
- Whether "the coordinator's stage checkpoints" means anything beyond CK-0 to CK-5 (OQ-1).
- An independent prediction for any candidate that survives skepticism. Each dossier carries a tentative one,
  to be verified or recorded as "none".
- The writer designation and the independent plan reviewer for this unit.
- #1401 (OPS-ISSUES-1) was read and bears on nothing in this unit.
