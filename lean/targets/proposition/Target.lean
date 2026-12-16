import Mathlib

def wishpool_target_prop : Prop :=
  let ramsey : ℕ → ℕ → ℕ := fun s t =>
    sInf {n : ℕ | ∀ G : SimpleGraph (Fin n),
      (∃ S : Finset (Fin n), S.card = s ∧ SimpleGraph.IsClique G (↑S : Set (Fin n))) ∨
      (∃ T : Finset (Fin n), T.card = t ∧ SimpleGraph.IsClique (Gᶜ) (↑T : Set (Fin n)))}
  ∃ L : ℝ, 1 < L ∧
    Filter.Tendsto
      (fun k : ℕ => (ramsey (k + 1) k : ℝ) / (ramsey k k : ℝ))
      Filter.atTop (nhds L)
