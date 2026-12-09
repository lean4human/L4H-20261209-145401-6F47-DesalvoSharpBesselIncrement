import Mathlib

open Filter
open scoped BigOperators Topology

private noncomputable def besselWeight (k : ℕ) (ν : ℝ) (i : ℕ) : ℝ :=
  ν ^ i / ((i.factorial : ℝ) * ((i + k).factorial : ℝ))

/-- The mass function in equation (2), with ν = a²/4. -/
private noncomputable def besselMass (k : ℕ) (ν : ℝ) (i : ℕ) : ℝ :=
  besselWeight k ν i / ∑' n : ℕ, besselWeight k ν n

/-- The envelope in equation (8) for a positive index j. -/
private noncomputable def incrementEnvelope (k : ℕ) (ν : ℝ) (j : ℕ) : ℝ :=
  (∑' i : ℕ, besselMass k ν (i + (j + 1))) / ν +
    (∑ i ∈ Finset.range j, besselMass k ν i) / ((j : ℝ) * ((j : ℝ) + k))

private noncomputable def sharpFactor (k : ℕ) (ν : ℝ) : ℝ :=
  (1 - besselMass k ν 0) / ν

/-- DeSalvo, Open Problem 8.1: the exact maximum and its fixed-order asymptotic. -/
def wishpool_target_prop : Prop :=
  (∀ (k : ℕ) (ν : ℝ), 0 < ν →
    IsGreatest {x : ℝ | ∃ j : ℕ, 0 < j ∧ x = incrementEnvelope k ν j} (sharpFactor k ν)) ∧
  ∀ k : ℕ, Tendsto (fun ν : ℝ => ν * sharpFactor k ν) atTop (𝓝 1)
