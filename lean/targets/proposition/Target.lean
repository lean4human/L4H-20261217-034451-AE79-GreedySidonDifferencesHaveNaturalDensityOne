import Mathlib

open scoped Topology

-- Scan the positive integers in order. The pairs with equal entries are included.
private def erdos340Below : ℕ → Finset ℕ
  | 0 => ∅
  | n + 1 =>
    let previous := erdos340Below n
    let proposed := insert (n + 1) previous
    let pairs := (proposed.product proposed).filter (fun ab => ab.1 ≤ ab.2)
    let sums := pairs.image (fun ab => ab.1 + ab.2)
    if sums.card = pairs.card then proposed else previous

-- An element belongs to the sequence exactly when the scan accepts it.
private def erdos340PositiveDifferences : Set ℕ :=
  {d | 0 < d ∧ ∃ a b : ℕ, a ∈ erdos340Below a ∧ b ∈ erdos340Below b ∧ a + d = b}

def wishpool_target_prop : Prop :=
  Filter.Tendsto
    (fun N : ℕ => ((erdos340PositiveDifferences ∩ Set.Icc 1 N).ncard : ℝ) / (N : ℝ))
    Filter.atTop (𝓝 (1 : ℝ))
