import Mathlib

def wishpool_target_prop : Prop :=
  ∃ upperBound : (b : ℕ) → ℕ → (ℕ → Fin b) → (ℕ → Fin b) → (ℕ → ℕ) → NNReal,
    ∀ (b d : ℕ) (t delta letters : ℕ → Fin b) (a : ℕ → ℕ)
      (central : ℕ → List (Fin b)),
      let runStart : ℕ → ℕ := Nat.rec 0 (fun k s => s + a k)
      let isPrefix (w v : List (Fin b)) : Prop :=
        ∃ tail : List (Fin b), v = w ++ tail
      let closes (w v : List (Fin b)) : Prop :=
        isPrefix w v ∧ v.reverse = v ∧
          ∀ z : List (Fin b), isPrefix w z → z.reverse = z → v.length ≤ z.length
      let occursIn (w : List (Fin b)) (x : ℕ → Fin b) : Prop :=
        ∃ i : ℕ, ∀ j : Fin w.length, w.get j = x (i + j.val)
      let occursInCentral (w : List (Fin b)) : Prop :=
        ∃ (k : ℕ) (pre post : List (Fin b)), central k = pre ++ w ++ post
      let xi : ℝ := tsum (fun n : ℕ => ((t n).val : ℝ) / (b : ℝ) ^ (n + 1))
      let mu : ENNReal :=
        ⨆ (rho : NNReal) (_ : Set.Infinite
          {r : ℚ | |xi - (r : ℝ)| < Real.rpow (r.den : ℝ) (-(rho : ℝ))}),
          (rho : ENNReal)
      let dio : ENNReal :=
        ⨆ (rho : NNReal) (_ : ∀ L : ℕ, ∃ u p ell : ℕ,
          0 < p ∧ p ≤ ell ∧ L ≤ u + ell ∧
            (∀ j : ℕ, j < ell → t (u + j) = t (u + j % p)) ∧
            (↑(u + ell) : ℝ) / ↑(u + p) ≥ (rho : ℝ)),
          (rho : ENNReal)
      2 ≤ b →
      2 ≤ d →
      (∀ k : ℕ, letters (k + d) = letters k) →
      (∀ i j : ℕ, i < d → j < d → letters i = letters j → i = j) →
      (∃ M : ℕ, ∀ k : ℕ, 0 < a k ∧ a k ≤ M) →
      (∀ k j : ℕ, j < a k → delta (runStart k + j) = letters k) →
      central 0 = [] →
      (∀ k : ℕ, closes (central k ++ [delta k]) (central (k + 1))) →
      (∀ w : List (Fin b), occursIn w t ↔ occursInCentral w) →
      (¬ ∃ N p : ℕ, 0 < p ∧ ∀ n : ℕ, N ≤ n → t (n + p) = t n) →
      mu ≤ (upperBound b d t delta a : ENNReal) ∧
        (upperBound b d t delta a : ENNReal) <
          ((2 * d + 1 : ℕ) : ENNReal) ^ (3 : ℕ) * (dio + 1)
