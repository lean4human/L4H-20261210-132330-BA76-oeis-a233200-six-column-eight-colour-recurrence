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
  simp only [Finset.mem_filter]
  exact Iff.rfl

private theorem target_coefficient_eq (j : Fin 22) :
    HardinA233200Target.lagCoefficient j = HardinA233200Recurrence.lagCoefficient j := rfl

theorem wishpool_solution : wishpool_target_prop := by
  intro n hn
  rw [target_count_eq n]
  refine (HardinA233200Recurrence.result n hn).trans ?_
  apply Finset.sum_congr rfl
  intro j _
  let earlier : ℕ+ := ⟨n.val - (j.val + 1), by omega⟩
  change HardinA233200Recurrence.lagCoefficient j * (HardinA233200PairTransfer.a earlier : ℤ) =
    HardinA233200Target.lagCoefficient j * (HardinA233200Target.a earlier : ℤ)
  rw [target_coefficient_eq j, target_count_eq earlier]
