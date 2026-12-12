-- trureturing-ref: 980619b135a8c75cc3e3d5e5e08cc9713a72d6bc
import Target
import D5.S3.Combinatorics.TraceAvoidingArrays.ComplementaryPairs.HardinA233200Recurrence

open scoped BigOperators
open D5.S3.Combinatorics.TraceAvoidingArrays.ComplementaryPairs

private theorem target_count_eq (h : ℕ+) :
    HardinA233200Target.a h = HardinA233200PairTransfer.a h := by
  unfold HardinA233200Target.a HardinA233200PairTransfer.a
  apply congrArg Finset.card
  apply Finset.ext
  intro A
  simp only [Finset.mem_filter] <;> exact Iff.rfl

private theorem target_coefficient_eq (j : Fin 22) :
    HardinA233200Target.lagCoefficient j = HardinA233200Recurrence.lagCoefficient j := rfl

theorem wishpool_solution : wishpool_target_prop := by
  intro n hn
  simpa only [target_count_eq, target_coefficient_eq] using
    HardinA233200Recurrence.result n hn
