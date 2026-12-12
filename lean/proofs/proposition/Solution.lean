-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S1.Recurrence.Partitions.HalvingPartitionNonregularity

open D5.S1.Recurrence.Partitions.HalvingPartitionNonregularity

private theorem halvingFollows_iff (previous : ℕ) (parts : List ℕ) :
    AlekseyevHalvingPartitions.Follows previous parts ↔ Follows previous parts := by
  induction parts generalizing previous with
  | nil => rfl
  | cons next rest ih =>
    simp only [AlekseyevHalvingPartitions.Follows, Follows,
      AlekseyevHalvingPartitions.IsHalf, IsHalf, ih]

private theorem halvingCount_eq (n : ℕ) : AlekseyevHalvingPartitions.count n = count n := by
  let e : AlekseyevHalvingPartitions.SourceLists n ≃ SourceLists n :=
    { toFun := fun p => ⟨p.1, p.2.1, p.2.2.1, (halvingFollows_iff n p.1).mp p.2.2.2⟩
      invFun := fun p => ⟨p.1, p.2.1, p.2.2.1, (halvingFollows_iff n p.1).mpr p.2.2.2⟩
      left_inv := fun _ => Subtype.ext rfl
      right_inv := fun _ => Subtype.ext rfl }
  exact Nat.card_congr e

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  have upstreamFamily : ClosedFamily (fun n => (count n : ℤ)) := by
    change ClosedFamily (fun n => (AlekseyevHalvingPartitions.count n : ℤ)) at h
    simpa only [halvingCount_eq] using h
  exact result.1 ((result.2.1 _).mp upstreamFamily)
