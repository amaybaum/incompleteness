# Unit plan OI-ACCESS: limits on accessible information for an embedded observer (#914)

Planning only, under the owner direction of 2026-12-07 (`amaybaum`, #914 comment 7479834483). No manuscript, posit-ledger, census or `AGENTS.md` change.

## 1. Goal link (§A.47)

Serves #914 (OI ↔ QM) and the owner's question of which access limits follow from embedding. It decides (a) under which invariant structure of the available interactions one record necessarily prevents another, and whether finite reversible embedding alone suffices; (b) whether each native class's effective theory is classical, noncontextual but incompatible, or contextual. Every outcome is a finding.

## 2. Minimal overlap check

Reused results are cited by name and not reproved.

| Existing result (layer, location) | Content used | Relation to new targets |
|-|-|-|
| `HoldsRecord`, `rec_char`, `ready_copy_iff`, `no_copy_unready` (K, `ObsFoundRecord.lean`, `main`) | record; counting criterion for recording under a product preparation; copying needs readiness | A1 is a corollary of `rec_char` plus arithmetic, not new |
| MEAS-MOVE `region_holds_iff`, `least_region`, `MM7_no_go`, `D2` (K) | a region holds a full pair once it contains the propagator support; access depends on a reader family fixed in advance | the family is an explicit input; one register can hold a conjugate pair, so A2 concerns broadcast |
| COPY-1 `c1`, `c1_isotropic`, `c1_no_partner`, `isotropic_of_loc`, `bmap_broadcast` (K) | no-broadcast for the native update; isotropic families broadcast | `c1_no_partner` covers the native `step A` over a field with disjoint parts and coset decoders; the generic β-preserving statement needs a new bridge, proved inside A2 (`k = 1` subsumes the field case); `bmap_broadcast` gives the converse construction |
| DIST-1 arm A `sufficient`, arm B `incompatible-pairing`; MEAS-REC `T1_exists_iff` (K, E) | capacity versus pairing failures; additive record existence | B reuses the split; nothing repeats D0 or T1 |
| `complete_passive_iff_commutative`, `W_commute_iff` (K, `main`) | Hilbert-side | comparators, never imported |
| access-detection-erasure (P, off `main`) | a captured token blocks a second write | motivates C; provenance |
| Prior art (L) | Bennett 1973 (A1); Spekkens 2007, Bartlett–Rudolph–Spekkens 2012, Spekkens 2016, Gross 2006, Barnum–Barrett–Leifer–Wilce 2007 (A2); Wigner–Araki–Yanase, Marvian–Spekkens (C); Schmid et al. 2021, Selby et al. 2023, Heinosaari–Miyadera–Ziman 2016 (B) | novelty only for ℤ/q^k, the schema and native instantiation, after full reading before freeze |

**New:** the schema with A2 as nontrivial instance, class C, battery B.

## 3. Definitions, physical property first

**Property.** An observer is part of a closed system under a fixed update; it learns about the rest only through available interactions, and a record is a correlation so established between a register value and a quantity of the prepared state.

**Representation.** A finite carrier `S = O × X`. Register coordinates are prepared in a readiness set `R ⊆ O` (singleton: sharp). An available family `𝒜` of maps `S → S`, each a stretch of the update under an observer-local setting, used in sequences `w ∈ 𝒜*`; `G` is the group they generate. A quantity `f` of the prepared rest. Preparations are products `P = R × X` unless stated otherwise.

Three notions, kept apart, and one qualifier:

- **Jointly accessible (one register):** some `w` gives `HoldsRecord` of `(f, g)` by the register.
- **Necessary exclusion (no broadcast):** every `w` that gives a register record of `f` leaves `g` unrecordable by every continuation that acts on `X` and fresh ready registers and neither reads nor changes the first register; the variant whose continuation may read, not change, the first register is stated separately.
- **Joint measurability** (battery B only): compatibility of readouts in the effective theory of §5.
- **Structural:** persisting for every extension of `O` by fresh cells with the same readiness law; otherwise capacity-type. Exclusion by a fixed `w` (a swap) is not necessary exclusion.

## 4. Hypotheses

No premise is added; no Hilbert space or amplitude enters. H-ISO stays a tested hypothesis adopted by nothing. Each class (unrestricted U, symplectic S, conserved-count C) states its support at §A.29's three levels; a family chosen to produce a target structure is not admitted.

## 5. Targets

`lean/OIAccess.lean` imports only `ObsFoundRecord`; one witness per direction (§A.34).

- **A0 (orbit lemma, definitional).** `(f, g)` is jointly accessible iff some partition in the `G`-orbit of the register partition on `P` refines `π_f ∧ π_g`. Graded non-gem.
- **General schema (target).** For `G = Aut(Σ)`, `Σ` additive over fresh cells and readiness compatible with `Σ`, after enough fresh ready cells, necessary exclusion of `g` by `f` holds iff a `Σ`-pairing of `f` and `g` is nonzero. A1 (`Σ` trivial) and A2 (`Σ = β`) are its instances; for class C the pairing is not preregistered, and the schema stays a conjecture until C fixes it.
- **A1 (class U, corollary of `rec_char`).** For `P = R × X` and a family containing every bijection of `O × X`: `(f, g)` is jointly accessible iff `rec_char`'s counting inequality holds for `q = (f, g)`; if a fresh cell has more states than ready states, after finitely many cells every quantity of `X` is jointly accessible and no necessary exclusion holds. Sharpness, a `decide` countermodel per dropped hypothesis: restricted family (an A2 instance); non-product preparation; no extension (capacity incompatibility); every fresh state ready (`rec_char` with `|PV| = |V|`).
- **A2 (class S).** Over ℤ/q^k with an alternating biadditive form β and H-ISO readiness, every β-preserving recording of `f` excludes `g` iff β(f, g) ≠ 0; and a family admits records in pairwise disjoint parts iff it is pairwise β-orthogonal (a no-broadcast property, not Specker's principle). "Determined ⇒ in the annihilator pullback" uses self-injectivity of ℤ/q^k, proved, not assumed. Sharpness: at q^k = 4 a pair with β(f, g) a zero divisor (`decide`); arm A readiness (no exclusion). A β-preserving swap records a conjugate pair in one register, so A2 bounds broadcast, not single-register access.
- **A3 (exclusion bridge).** A bijective record of `f` with readiness `R` leaves `g` determined by the rest iff `g` is constant on the classes of the equivalence generated by `x ~ y ⇔ ∃ r, r′ ∈ R, X′(x, r) = X′(y, r′)`. Graded non-gem alone (§A.31).
- **C (exhaustive exact computation).** Count-preserving permutations on rings and stars of at most 8 cells: exclusion and joint-access tables. Lean is not apt until the tables fix a pairing.

**Domain boundary (B), exact rational computation** (`comp/oi_access.py`) over classes U, S (native ring, q ∈ {3, 5}, L ∈ {4, 6, 8}, H-ISO and arm A readiness, family generated by the native update and declared observer-local couplings) and C. Admitted preparations: uniform distributions on `w(R × X₀)`, `w ∈ G`, `X₀` fixed by the class's ready law, and their mixtures. Effects: those generated by available readouts. Per class:

- B1, compatibility hypergraph and Specker's principle. Every hypergraph is quantum-realizable (Kunjwal, Heunen, Fritz 2014); a match is not evidence.
- B2, simplex-embeddability of the effective restricted theory, equivalent to a generalized-noncontextual model (Schmid et al. 2021), by exact LP. Plávala's criterion (2016) is reported only for the no-restriction closure; B1 and B2 are read separately (Selby et al. 2023).
- B3, η*: noise is white (the trivial effect), the pair is the one minimizing η* over available two-outcome readouts. Comparators 1, 1/√2 (Busch 1986), 1/2 (Busch et al. 2013). A finite polytope cannot match a Bloch ball; η* is descriptive, not a discriminator (Spekkens' toy bit: η* = 1/2, noncontextual).
- B4, the boundary in physical terms: which readiness laws and families fall in each label, with cost from `cone_budget`.

## 6. Controls

Any failure halts and voids every verdict.

- **K-IMPORT.** Static: no A-target declaration depends on `Complex`, `InnerProductSpace`, `Matrix.unitaryGroup` or `WeylTwirl`. Semantic: every family map is tested for membership in the group generated by the native update and declared couplings, by exact closure; a planted two-qubit Pauli menu over ℤ/3 with no generating coupling must be classified `imported-menu`, and the generated family must pass.
- **K-CLASS:** sharp readiness in class U gives B2 holding, every pair compatible, η* = 1.
- **K-CAP:** a one-cell register in class U is capacity-incompatible, and compatible after one fresh cell.
- **K-SPEK:** Spekkens' toy bit (four ontic states, six pair-indicator effects) returns pairwise-incompatible x, y, z, Specker vacuous, B2 simplex-embeddable, and η*(x, z) = 1/2 exactly.
- **K-BOX:** the square bit returns η* = 1/2 and B2 failing; a simplex returns η* = 1.
- **K-SPECKER:** a hypergraph with three pairwise but not triply compatible measurements is flagged.

## 7. Decision rule

Kernel verdicts read the build exit status and `#print axioms`, over green controls; text is generated from measurements.

- **A1:** "With every bijection available and a product preparation, joint access is `rec_char`'s counting condition and no necessary exclusion survives register extension." One direction: that direction only.
- **A2:** "Over ℤ/q^k, with H-ISO readiness, every β-preserving record of f excludes g iff β(f, g) ≠ 0." A failed direction prints its `decide` countermodel (pair, map, readiness set).
- **Schema:** "proved for Σ trivial and Σ = β; open for class C" unless C fixes a pairing that a kernel proof then confirms.
- **Class C:** "In the conserved-count class, necessary exclusion holds for exactly the pairs listed", with the tables as the record.
- **Per class (B):** `classical` if B2 holds and every pair is compatible; `noncontextual-incompatible` if B2 holds and some pair is incompatible; `contextual` if B2 fails; independently, `non-specker` on a Specker violation; η* is reported, not a label. No `quantum-like` label is issued in finite polytope classes, where no exact quantum match is reachable; `contextual` is the reachable nonclassical label, and whether such a class approaches quantum structure stays open.
- §A.31 skepticism: a `contextual` label is rechecked against K-SPEK and K-BOX.

## 8. Record, branch, trace, authority

Record `verification/programmes/oi-qm/reconstruction/oi-access-914-20261207/` (`PLAN.md`, `RESULT.md`, `lean/`, `comp/` with outputs). Branch `research/oi-access-914-20261207` from `main` at `2f8544bb`, not `b461ae4e`: the module imports only `ObsFoundRecord`, and A2 cannot reuse `Copy1`'s field lemmas, so `9782f54d` is not merged and no predecessor commit reaches `main`. Recipe as MEAS-MOVE's.

§A.42 item 8: no verdict uses COPY-1, DIST-1, MEAS-REC or MEAS-MOVE as support; a RESULT sentence that does lands no earlier than that predecessor, by its own owner decision. `ObsFoundRecord`, `ReadinessBudget`, `CentralObservation` and `WeylTwirl` are support on `main` at `2f8544bb`.

Hard stops: over 900 Lean lines; an axiom beyond `propext`, `Classical.choice`, `Quot.sound`; any `sorry`, `admit` or `native_decide`; a failed control, a contradicted predecessor, a step outside authorization. One writer, one independent result review, ordinary CI, no dispatch, merge or premise adoption. Freezing this plan and designating its execution require owner approval (§A.50 item 5); execution needs a new owner authorization.
