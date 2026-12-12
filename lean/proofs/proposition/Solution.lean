import Target
import EqualIncident

open EqualIncident

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  classical
  intro h
  let _ : Infinite (Sum ℤ (ℤ × List Bool)) :=
    Infinite.of_injective (Sum.inl : ℤ → Sum ℤ (ℤ × List Bool)) Sum.inl_injective
  exact nonconstant (h 2 Nat.prime_two _ graph graph_tree graph_degree lengths
    lengths_symmetric lengths_positive residuals
    ⟨Sum.inr (0, []), fun j k hj hk =>
      (branch_length 0 [] j hj).trans (branch_length 0 [] k hk).symm⟩)
