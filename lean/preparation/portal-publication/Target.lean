import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Data.EReal.Basic
import Mathlib.Data.Nat.BinaryRec
import Mathlib.Order.LiminfLimsup

/-- The zero-indexed Thue–Morse word, with `false` for `a` and `true` for `b`. -/
def thueMorseFactorLimsupLetter : ℕ → Bool :=
  Nat.binaryRec false fun bit _ parity => bit != parity

/-- The contiguous factor of length `n` starting at position `start`. -/
def thueMorseFactorLimsupFactor (n start : ℕ) : List Bool :=
  (List.range n).map fun offset => thueMorseFactorLimsupLetter (start + offset)

/-- The minimum number of nonempty palindromes that concatenate to `word`. -/
noncomputable def thueMorseFactorLimsupLength (word : List Bool) : ℕ :=
  sInf {k : ℕ | ∃ pieces : List (List Bool),
    pieces.length = k ∧ pieces.flatten = word ∧
      ∀ piece ∈ pieces, piece ≠ [] ∧ piece.reverse = piece}

/-- The maximum palindromic length of any length-`n` Thue–Morse factor. -/
noncomputable def thueMorseFactorLimsupMaximum (n : ℕ) : ℕ :=
  sSup (Set.range fun start : ℕ => thueMorseFactorLimsupLength
    (thueMorseFactorLimsupFactor n start))

/-- The all-factor conjecture in §4 of Ambrož–Kadlec–Masáková–Pelantová. -/
def wishpool_target_prop : Prop :=
    Filter.limsup (fun n : ℕ =>
      (((thueMorseFactorLimsupMaximum n : ℕ) : ℝ) / Real.log (n : ℝ) : EReal))
      Filter.atTop = ((3 / Real.log 4 : ℝ) : EReal)
