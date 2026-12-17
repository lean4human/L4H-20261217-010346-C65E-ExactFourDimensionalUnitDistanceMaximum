import Mathlib

noncomputable def unitDistancePairs {d : ℕ} (points : Finset (EuclideanSpace ℝ (Fin d))) : ℕ := by
  classical
  exact ((points.powersetCard 2).filter fun pair =>
    ∃ x ∈ pair, ∃ y ∈ pair, dist x y = 1).card

noncomputable def maxUnitDistances (d n : ℕ) : ℕ :=
  sSup {k : ℕ | ∃ points : Finset (EuclideanSpace ℝ (Fin d)),
    points.card = n ∧ unitDistancePairs points = k}

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 5 ≤ n →
    maxUnitDistances 4 n =
      if 8 ∣ n ∨ 10 ∣ n then n ^ 2 / 4 + n else n ^ 2 / 4 + n - 1
