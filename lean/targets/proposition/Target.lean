import Mathlib

open scoped BigOperators

/-- The probability of exactly k successes for independent Bernoulli parameters c. -/
noncomputable def monkmanSirkerMass {M : ℕ} (c : Fin M → ℝ) (k : ℕ) : ℝ :=
  ∑ A ∈ (Finset.univ.powerset.filter (fun A => A.card = k)),
    (∏ i ∈ A, c i) * ∏ i ∈ Aᶜ, (1 - c i)

/-- The sum of the binary entropies minus the entropy of the success count. -/
noncomputable def monkmanSirkerEntropy {M : ℕ} (c : Fin M → ℝ) : ℝ :=
  (∑ i, Real.binEntropy (c i)) -
    ∑ k ∈ Finset.range (M + 1), Real.negMulLog (monkmanSirkerMass c k)

noncomputable def monkmanSirkerDescending {M : ℕ} (c : Fin M → ℝ) : List ℝ :=
  (List.ofFn c).mergeSort (fun a b => decide (b ≤ a))

def monkmanSirkerPrefixSum (xs : List ℝ) (k : ℕ) : ℝ :=
  (xs.take k).sum

/-- The parameter vector d is majorized by c. -/
def monkmanSirkerMoreMixed {M : ℕ} (d c : Fin M → ℝ) : Prop :=
  (∀ k < M, monkmanSirkerPrefixSum (monkmanSirkerDescending d) k ≤
    monkmanSirkerPrefixSum (monkmanSirkerDescending c) k) ∧
  monkmanSirkerPrefixSum (monkmanSirkerDescending d) M =
    monkmanSirkerPrefixSum (monkmanSirkerDescending c) M

/-- Configurational entropy is Schur concave on every finite unit cube. -/
def wishpool_target_prop : Prop :=
  ∀ (M : ℕ) (c d : Fin M → ℝ),
    (∀ i, c i ∈ Set.Icc 0 1) →
    (∀ i, d i ∈ Set.Icc 0 1) →
    monkmanSirkerMoreMixed d c →
    monkmanSirkerEntropy c ≤ monkmanSirkerEntropy d
