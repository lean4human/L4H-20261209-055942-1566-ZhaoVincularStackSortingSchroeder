-- trureturing-ref: 837f9c718ae0607cf45876459311ba4677717d22
import Target
import D5.S3.Combinatorics.VincularStack.VincularStackSort


open D5.S3.Combinatorics.VincularStack

private theorem zhaoStackPattern_eq (stack : List ℕ) :
    zhaoContains23Dash1 stack = VincularStackDefs.ContainsV stack := rfl

private theorem zhaoPush_eq (x : ℕ) (stack : List ℕ) :
    zhaoPush x stack = VincularStackDefs.Push x stack := by
  induction stack with
  | nil => rfl
  | cons top rest ih =>
    simp only [zhaoPush, VincularStackDefs.Push, zhaoStackPattern_eq, ih]

private theorem zhaoProcess_eq (input stack : List ℕ) :
    zhaoProcess input stack = VincularStackDefs.Process input stack := by
  induction input generalizing stack with
  | nil => rfl
  | cons x input ih =>
    simp only [zhaoProcess, VincularStackDefs.Process, zhaoPush_eq, ih]

private theorem zhaoSortable_eq (n : ℕ) :
    zhaoSortable n = VincularStackDefs.sortable n := by
  ext permutation
  simp only [zhaoSortable, VincularStackDefs.sortable, Set.mem_ofPred_eq,
    zhaoStack23Dash1, VincularStackDefs.SC, zhaoProcess_eq]
  rfl

theorem wishpool_solution : wishpool_target_prop := by
  intro n hn
  rw [zhaoSortable_eq]
  exact VincularStackSort.result n hn
