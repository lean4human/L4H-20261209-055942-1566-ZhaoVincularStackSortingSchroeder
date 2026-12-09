import Mathlib.Data.Set.Card
import Mathlib.Combinatorics.Enumerative.Schroder

/-- In a stack read from top to bottom, the entries playing 2 and 3 are adjacent. -/
def zhaoContains23Dash1 (stack : List ℕ) : Prop :=
  ∃ i < stack.length, ∃ k < stack.length,
    i + 1 < k ∧ stack.getD i 0 < stack.getD (i + 1) 0 ∧
      stack.getD k 0 < stack.getD i 0

instance (stack : List ℕ) : Decidable (zhaoContains23Dash1 stack) := by
  unfold zhaoContains23Dash1
  infer_instance

/-- Push the next input when the new stack avoids 23-1. Otherwise pop and retry.
The first component lists the popped entries in output order. -/
def zhaoPush (x : ℕ) : List ℕ → List ℕ × List ℕ
  | [] => ([], [x])
  | top :: rest =>
    if zhaoContains23Dash1 (x :: top :: rest) then
      let next := zhaoPush x rest
      (top :: next.1, next.2)
    else ([], x :: top :: rest)

/-- Process the input from left to right, then pop the remaining stack. -/
def zhaoProcess : List ℕ → List ℕ → List ℕ
  | [], stack => stack
  | x :: input, stack =>
    let next := zhaoPush x stack
    next.1 ++ zhaoProcess input next.2

/-- The right-greedy stack map starts with an empty stack. -/
def zhaoStack23Dash1 (permutation : List ℕ) : List ℕ :=
  zhaoProcess permutation []

/-- In the output, classical 231 allows any three positions in increasing order. -/
def zhaoContains231 (word : List ℕ) : Prop :=
  ∃ i j k, i < j ∧ j < k ∧ k < word.length ∧
    word.getD k 0 < word.getD i 0 ∧ word.getD i 0 < word.getD j 0

def zhaoSortable (n : ℕ) : Set (List ℕ) :=
  {permutation | permutation.Perm (List.range' 1 n) ∧
    ¬ zhaoContains231 (zhaoStack23Dash1 permutation)}

/-- William Zhao, Conjecture 3.30 of arXiv:2410.17057v1. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 ≤ n → (zhaoSortable n).ncard = Nat.largeSchroder (n - 1)
