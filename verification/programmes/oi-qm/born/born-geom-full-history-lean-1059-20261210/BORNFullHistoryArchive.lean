import BORNFullHistory
import BORNFullHistoryArchiveData
import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum

/-! # Full-period equivalence for the fourteen BORN-GEOM keys

Words are enumerated from `0000` to `1111` in binary order. Each column is an original
source multiset at one of its four cyclic delays. Both matrix identities are proved using
the archived word multiplicities and the unnormalized singleton certificates.
-/

open scoped BigOperators

namespace BORNFullHistory.Archive

abbrev WordCode := Fin 16
abbrev Key := Fin 14
abbrev Column := Fin 8
abbrev SingletonRow := Fin 5

/-- The displayed word uses its most significant bit at position zero. -/
def bitAt (word : WordCode) (position : Fin 4) : Bool :=
  word.val.testBit (3 - position.val)

/-- Delay corresponds to left rotation of the displayed word. -/
def rotate (word : WordCode) (delay : Fin 4) : WordCode :=
  ⟨((word.val * 2 ^ delay.val) % 16 + word.val / 2 ^ (4 - delay.val)) % 16,
    Nat.mod_lt _ (by decide)⟩

private def source (column : Column) : Fin 2 :=
  if column.val < 4 then 0 else 1

private def delay (column : Column) : Fin 4 :=
  ⟨column.val % 4, Nat.mod_lt _ (by decide)⟩

/-- Count words with multiplicity and normalize by the size of the same source multiset. -/
def fullWord (key : Key) : Matrix WordCode Column ℚ :=
  fun word column =>
    let seeds := seedWords key (source column)
    let atDelay := seeds.map (fun seed => rotate seed (delay column))
    (atDelay.count word : ℚ) / (seeds.length : ℚ)

/-- Evaluate the raw archived effects on the normalized rays in archived column order. -/
def singletonSignature (key : Key) : Matrix SingletonRow Column ℚ :=
  fun row column =>
    let fragment := fragmentOf key
    ∑ j : Fin 4, rawEffects fragment row j * (rawRays fragment column j / rawScales fragment column)

private def rowPosition (row : SingletonRow) : Fin 4 :=
  ⟨(row.val - 1) % 4, Nat.mod_lt _ (by decide)⟩

/-- Row zero is the total mass and rows one through four are the `1`-bit marginals. -/
def marginal : Matrix SingletonRow WordCode ℚ :=
  fun row word => if row = 0 then 1 else if bitAt word (rowPosition row) then 1 else 0

private def unitCoeff (column : SingletonRow) : ℚ :=
  if column = 0 then 1 else 0

private def singletonCoeff (position : Fin 4) (column : SingletonRow) : ℚ :=
  if column.val = position.val + 1 then 1 else 0

private def meanCoeff (column : SingletonRow) : ℚ :=
  if column = 0 then 0 else 1 / 4

/-- The reviewed factor for the orbit-invariant sum of the two opposite-zero masses. -/
def oppositeSumCoeff (key : Key) (column : SingletonRow) : ℚ :=
  let u := unitCoeff column
  let m := meanCoeff column
  if (fragmentOf key).val < 2 then 0
  else if (fragmentOf key).val < 4 then 2 * u - (12 / 5) * m
  else 3 * u - 4 * m

/-- The reviewed adjacent `00` factor recovers the all-zero word mass. -/
def zeroWordCoeff (key : Key) (column : SingletonRow) : ℚ :=
  if (fragmentOf key).val < 4 then 0
  else (3 * unitCoeff column - 4 * meanCoeff column) / 2

/-- Reconstruct a complete word law from its signature using the reviewed rows for
    the all-zero mass and half the opposite-zero sum. -/
def reconstruct (key : Key) : Matrix WordCode SingletonRow ℚ :=
  fun word column =>
    let u := unitCoeff column
    let s := oppositeSumCoeff key column
    let t := zeroWordCoeff key column
    match word.val with
    | 0 => t
    | 5 => s / 2 - t
    | 10 => s / 2 - t
    | 7 => u - singletonCoeff 0 column - s / 2
    | 11 => u - singletonCoeff 1 column - s / 2
    | 13 => u - singletonCoeff 2 column - s / 2
    | 14 => u - singletonCoeff 3 column - s / 2
    | 15 => 4 * meanCoeff column - 3 * u + s + t
    | _ => 0

set_option maxRecDepth 4096 in
set_option maxHeartbeats 6000000 in
/-- All 14 keys have exactly the archived singleton statistics under marginalization. -/
theorem singleton_eq_marginal (key : Key) :
    singletonSignature key = marginal * fullWord key := by
  have entries : ∀ entry : SingletonRow × Column, singletonSignature key entry.1 entry.2 =
      (marginal * fullWord key) entry.1 entry.2 := by
    fin_cases key <;> decide +kernel
  exact Matrix.ext fun row column => entries (row, column)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 12000000 in
/-- Exact rational full-word factorization at all 14 keys, including unattained word rows. -/
theorem fullWord_eq_reconstruct (key : Key) : fullWord key = reconstruct key * singletonSignature key := by
  have entries : ∀ entry : WordCode × Column, fullWord key entry.1 entry.2 =
      (reconstruct key * singletonSignature key) entry.1 entry.2 := by
    fin_cases key <;> decide +kernel
  exact Matrix.ext fun word column => entries (word, column)

/-- The archived full word and singleton signature have identical kernels as maps on
    the same eight rational preparation weights. -/
theorem archive_kernel_eq (key : Key) :
    (singletonSignature key).mulVecLin.ker = (fullWord key).mulVecLin.ker :=
  matrix_ker_eq (fullWord_eq_reconstruct key) (singleton_eq_marginal key)

private def leadingRows (key : Key) : Matrix (Fin 4) Column ℚ :=
  (singletonSignature key).submatrix (Fin.castLE (by decide)) id

private def extendRows : Matrix SingletonRow (Fin 4) ℚ :=
  ![![1, 0, 0, 0], ![0, 1, 0, 0], ![0, 0, 1, 0], ![0, 0, 0, 1], ![0, 1, -1, 1]]

private def rankWitness (key : Key) : Matrix Column (Fin 4) ℚ :=
  rawRankWitness (fragmentOf key)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 6000000 in
private theorem leadingRows_span (key : Key) :
    singletonSignature key = extendRows * leadingRows key := by
  have entries : ∀ entry : SingletonRow × Column, singletonSignature key entry.1 entry.2 =
      (extendRows * leadingRows key) entry.1 entry.2 := by
    fin_cases key <;> decide +kernel
  exact Matrix.ext fun row column => entries (row, column)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 6000000 in
private theorem checked_rank_witness (key : Key) :
    leadingRows key * rankWitness key = (1 : Matrix (Fin 4) (Fin 4) ℚ) := by
  have entries : ∀ entry : Fin 4 × Fin 4,
      (leadingRows key * rankWitness key) entry.1 entry.2 =
        (1 : Matrix (Fin 4) (Fin 4) ℚ) entry.1 entry.2 := by
    fin_cases key <;> decide +kernel
  exact Matrix.ext fun row column => entries (row, column)

/-- The alternating row relation bounds the rank by four, and the checked right inverse
    of the leading rows attains four. Mutual recovery carries the rank to the full word. -/
theorem archive_rank_four (key : Key) :
    (singletonSignature key).rank = 4 ∧ (fullWord key).rank = 4 := by
  have singleton_rank : (singletonSignature key).rank = 4 := by
    apply le_antisymm
    · calc
        (singletonSignature key).rank = (extendRows * leadingRows key).rank :=
          congrArg Matrix.rank (leadingRows_span key)
        _ ≤ extendRows.rank := Matrix.rank_mul_le_left _ _
        _ ≤ 4 := Matrix.rank_le_width _
    · calc
        4 = (1 : Matrix (Fin 4) (Fin 4) ℚ).rank := by simp
        _ = (leadingRows key * rankWitness key).rank :=
          congrArg Matrix.rank (checked_rank_witness key).symm
        _ ≤ (leadingRows key).rank := Matrix.rank_mul_le_left _ _
        _ ≤ (singletonSignature key).rank := Matrix.rank_submatrix_le _ _ _
  refine ⟨singleton_rank, ?_⟩
  have rank_eq : (fullWord key).rank = (singletonSignature key).rank := by
    apply le_antisymm
    · rw [fullWord_eq_reconstruct key]
      exact Matrix.rank_mul_le_right _ _
    · rw [singleton_eq_marginal key]
      exact Matrix.rank_mul_le_right _ _
  exact rank_eq.trans singleton_rank

/-- Advance a four-bit word as a periodic record. This acts on word codes. -/
def phaseStep (word : WordCode) : WordCode := rotate word 1

/-- Read the current bit of a word code. -/
def firstBit (word : WordCode) : Bool := bitAt word 0

private def encodeWord (word : Fin 4 → Bool) : WordCode :=
  ⟨(∑ i : Fin 4, if word i then 2 ^ (3 - i.val) else 0) % 16, Nat.mod_lt _ (by decide)⟩

/-- Interpret a matrix row index as its four archived bits in time order. -/
def decodedWord (word : WordCode) : Fin 4 → Bool := bitAt word

private theorem cycle_word_record :
    scheduleRecord phaseStep firstBit (fun i : Fin 4 => (i : ℕ)) = decodedWord := by
  funext word position
  exact (by decide : ∀ entry : WordCode × Fin 4,
    scheduleRecord phaseStep firstBit (fun i : Fin 4 => (i : ℕ)) entry.1 entry.2 =
      decodedWord entry.1 entry.2) (word, position)

private theorem encode_decodedWord (word : WordCode) : encodeWord (decodedWord word) = word :=
  (by decide : ∀ w : WordCode, encodeWord (decodedWord w) = w) word

private theorem phase_period : phaseStep^[4] = id := by
  funext word
  exact (by decide : ∀ w : WordCode, (phaseStep^[4]) w = w) word

private theorem decode_has_left_inverse :
    recordMatrix (R := ℚ) encodeWord * recordMatrix decodedWord = (1 : Matrix WordCode WordCode ℚ) := by
  rw [← recordMatrix_comp]
  have composition : encodeWord ∘ decodedWord = id := funext encode_decodedWord
  rw [composition]
  ext row column
  simp [recordMatrix, Matrix.one_apply, eq_comm]

/-- Transfer the exact archive result to an identified archive carrier with a period-four
    update and the stated full-period record law. These are explicit native-model inputs. -/
theorem archive_fixed_schedule_equivalence {S : Type*} [Fintype S]
    (key : Key) (F : S → S) (read : S → Bool) (hperiod : F^[4] = id)
    (inputs : Matrix S Column ℚ)
    (archiveLaw : recordMatrix (scheduleRecord F read (fun i : Fin 4 => (i : ℕ))) * inputs =
      recordMatrix decodedWord * fullWord key)
    (x y : Column → ℚ) :
    (singletonSignature key).mulVec x = (singletonSignature key).mulVec y ↔
      ∀ n (times : Fin n → ℕ),
        (recordMatrix (scheduleRecord F read times) * inputs).mulVec x =
          (recordMatrix (scheduleRecord F read times) * inputs).mulVec y := by
  refine fixed_schedule_equivalence F read (by decide : 0 < 4) hperiod inputs
    (singletonSignature key) (recordMatrix decodedWord * reconstruct key)
    (marginal * recordMatrix encodeWord) ?_ ?_ x y
  · rw [archiveLaw, fullWord_eq_reconstruct, Matrix.mul_assoc]
  · rw [archiveLaw, Matrix.mul_assoc, ← Matrix.mul_assoc (recordMatrix encodeWord),
      decode_has_left_inverse, Matrix.one_mul, singleton_eq_marginal]

/-- At the four-bit word carrier the periodic schedule consequence needs no external
    period hypothesis. The native-carrier transfer is made separately above. -/
theorem archive_word_cycle_equivalence (key : Key) (x y : Column → ℚ) :
    (singletonSignature key).mulVec x = (singletonSignature key).mulVec y ↔
      ∀ n (times : Fin n → ℕ),
        (recordMatrix (scheduleRecord phaseStep firstBit times) * fullWord key).mulVec x =
          (recordMatrix (scheduleRecord phaseStep firstBit times) * fullWord key).mulVec y :=
  archive_fixed_schedule_equivalence key phaseStep firstBit phase_period (fullWord key)
    (by rw [cycle_word_record]) x y

end BORNFullHistory.Archive

#print axioms BORNFullHistory.Archive.singleton_eq_marginal
#print axioms BORNFullHistory.Archive.fullWord_eq_reconstruct
#print axioms BORNFullHistory.Archive.archive_kernel_eq
#print axioms BORNFullHistory.Archive.archive_rank_four
#print axioms BORNFullHistory.Archive.archive_fixed_schedule_equivalence
#print axioms BORNFullHistory.Archive.archive_word_cycle_equivalence
