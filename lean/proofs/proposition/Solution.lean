-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S1.Recurrence.Partitions.HalvingPartitionNonregularity

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  have upstream := D5.S1.Recurrence.Partitions.HalvingPartitionNonregularity.result
  exact upstream.1 ((upstream.2.1 _).mp h)
