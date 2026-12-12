import Mathlib

open scoped BigOperators

private def birmanIterate {α : Type*} (f : α → α) : ℕ → α → α
  | 0, x => x
  | n + 1, x => f (birmanIterate f n x)

private def birmanBackwardDifference {R : Type*} [Sub R]
    (u : ℤ → R) (n : ℤ) : R :=
  u n - u (n - 1)

private noncomputable def birmanForwardDifference (u : ℤ → ℝ) (n : ℤ) : ℝ :=
  u (n + 1) - u n

private noncomputable def birmanSignedPower (x a : ℝ) : ℝ :=
  if x = 0 then 0 else x * Real.rpow |x| (a - 1)

-- Equation (2.16), with the product indexed by j + 1.
private noncomputable def alternativeBirmanParameter (order : ℕ) (p : ℝ)
    (n : ℤ) : ℝ :=
  if n < 0 then 0
  else
    Real.rpow (n : ℝ) (1 - 1 / p) *
      (Finset.range (order - 1)).prod (fun j => (n : ℝ) - ((j : ℝ) + 1))

-- Tail index k stands for the original index n = order + k.
private def birmanTailIndex (order k : ℕ) : ℤ :=
  (order : ℤ) + (k : ℤ)

-- Equations (2.3) and (2.17).
private noncomputable def alternativeBirmanWeight (order : ℕ) (p : ℝ)
    (k : ℕ) : ℝ :=
  let n := birmanTailIndex order k
  let g := alternativeBirmanParameter order p
  let flux := fun m =>
    birmanSignedPower (birmanIterate birmanBackwardDifference order g m) (p - 1)
  (-1 : ℝ) ^ order * birmanIterate birmanForwardDifference order flux n /
    Real.rpow (g n) (p - 1)

private def birmanZeroBelow (start : ℕ) (u : ℤ → ℂ) : Prop :=
  ∀ n : ℤ, n < (start : ℤ) → u n = 0

private noncomputable def birmanEnergyTerm (order : ℕ) (p : ℝ)
    (u : ℤ → ℂ) (k : ℕ) : ℝ :=
  Real.rpow ‖birmanIterate birmanBackwardDifference order u (birmanTailIndex order k)‖ p

private noncomputable def birmanWeightedTerm (order : ℕ) (p : ℝ)
    (weight : ℕ → ℝ) (u : ℤ → ℂ) (k : ℕ) : ℝ :=
  weight k * Real.rpow ‖u (birmanTailIndex order k)‖ p

-- Definition 2.1.
private def isBirmanWeight (order : ℕ) (p : ℝ) (weight : ℕ → ℝ) : Prop :=
  (∀ k, 0 ≤ weight k) ∧
    ∀ u : ℤ → ℂ, birmanZeroBelow order u → (Function.support u).Finite →
      (∑' k, birmanWeightedTerm order p weight u k) ≤
        (∑' k, birmanEnergyTerm order p u k)

-- Definition 2.2. A shared real sum expresses equality with a finite right-hand side.
private def isOptimalBirmanWeight (order : ℕ) (p : ℝ) (weight : ℕ → ℝ) : Prop :=
  isBirmanWeight order p weight ∧
    (∀ competitor : ℕ → ℝ, isBirmanWeight order p competitor →
      (∀ k, weight k ≤ competitor k) → competitor = weight) ∧
    (∀ (u : ℤ → ℂ) (total : ℝ), birmanZeroBelow order u →
      HasSum (birmanWeightedTerm order p weight u) total →
      HasSum (birmanEnergyTerm order p u) total → u = 0) ∧
    ∀ (m : ℕ) (ε : ℝ), order ≤ m → 0 < ε →
      ∃ u : ℤ → ℂ, birmanZeroBelow m u ∧ (Function.support u).Finite ∧
        (∑' k, birmanEnergyTerm order p u k) <
          (1 + ε) * (∑' k, birmanWeightedTerm order p weight u k)

/-- Štampach and Waclawek, arXiv:2605.25238v1, Conjecture 5.6(i). -/
def wishpool_target_prop : Prop :=
  ∀ (order : ℕ) (p : ℝ), 0 < order → 1 < p →
    isOptimalBirmanWeight order p (alternativeBirmanWeight order p)
