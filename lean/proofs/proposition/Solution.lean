-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Combinatorics.TraceAvoidingArrays.HardinA233159Row

theorem wishpool_solution : wishpool_target_prop := by
  intro n
  have hCount (k : ℕ) : hardinA233159Count k =
      D5.S3.Combinatorics.TraceAvoidingArrays.HardinA233159Rows.U6 k := by
    first
    | rfl
    | unfold hardinA233159Count D5.S3.Combinatorics.TraceAvoidingArrays.HardinA233159Rows.U6
        D5.S3.Combinatorics.TraceAvoidingArrays.HardinA233155RowTransfer.T
      apply congrArg Finset.card
      ext f
      simp only [Finset.mem_filter, Finset.mem_univ, true_and] <;> rfl
  simpa only [hCount] using D5.S3.Combinatorics.TraceAvoidingArrays.HardinA233159Row.result n
