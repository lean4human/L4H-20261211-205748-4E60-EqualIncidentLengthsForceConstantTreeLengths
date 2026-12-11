import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (q : ℕ), Nat.Prime q →
    ∀ (V : Type) [Infinite V] (G : SimpleGraph V) [G.LocallyFinite] [DecidableRel G.Adj],
      G.IsTree → (∀ i, G.degree i = q + 1) → ∀ ell : V → V → ℝ,
      (∀ i j, G.Adj i j → ell i j = ell j i) →
      (∀ i j, G.Adj i j → 0 < ell i j) →
      let c : V → ℝ := fun i => Finset.sum (G.neighborFinset i) (fun j => 1 / ell i j)
      let d : V → ℝ := fun i => Finset.sum (G.neighborFinset i) (fun j => 1 / ell i j ^ 2)
      let ratio : V → ℝ := fun i => c i / d i
      (∀ i j, G.Adj i j →
        (1 / ell i j) * (ratio i ^ 2 + ratio j ^ 2) - ratio i - ratio j = 0) →
      (∃ i, ∀ j k, G.Adj i j → G.Adj i k → ell i j = ell i k) →
      ∃ C : ℝ, ∀ i j, G.Adj i j → ell i j = C
