import Mathlib

open scoped BigOperators

/-- The next value is either the lower or the upper integer half. -/
def AlekseyevHalvingPartitions.IsHalf (previous next : ℕ) : Prop :=
  next = previous / 2 ∨ next = (previous + 1) / 2

/-- The successive halving conditions from the given predecessor. -/
def AlekseyevHalvingPartitions.Follows : ℕ → List ℕ → Prop
  | _, [] => True
  | previous, next :: rest =>
    AlekseyevHalvingPartitions.IsHalf previous next ∧ AlekseyevHalvingPartitions.Follows next rest

/-- The halving partitions of the given total. -/
def AlekseyevHalvingPartitions.SourceLists (n : ℕ) :=
  {parts : List ℕ // (∀ x ∈ parts, 0 < x) ∧ parts.sum = n ∧
    AlekseyevHalvingPartitions.Follows n parts}

/-- The number of halving partitions over all lengths. -/
noncomputable def AlekseyevHalvingPartitions.count (n : ℕ) : ℕ :=
  Nat.card (AlekseyevHalvingPartitions.SourceLists n)

/-- A finite family containing the sequence and closed under both binary decimations. -/
def AlekseyevHalvingPartitions.ClosedFamily (a : ℕ → ℤ) : Prop :=
  ∃ d : ℕ, ∃ hd : 0 < d, ∃ b : Fin d → ℕ → ℤ,
    ∃ c0 c1 : Fin d → Fin d → ℤ,
      (∀ n, b ⟨0, hd⟩ n = a n) ∧
      (∀ i n, b i (2 * n) = ∑ j, c0 i j * b j n) ∧
      (∀ i n, b i (2 * n + 1) = ∑ j, c1 i j * b j n)

/-- Alekseyev, arXiv:2611.01243v1, §6, asks if the count is 2-regular. -/
def wishpool_target_prop : Prop :=
  AlekseyevHalvingPartitions.ClosedFamily
    (fun n => (AlekseyevHalvingPartitions.count n : ℤ))
