import Mathlib

open scoped PowerSeries.WithPiTopology

/-- The integer exponential generating function coefficient of OEIS A305550. -/
noncomputable def oeisA305550 (n : ℕ) : ℤ :=
  ((n.factorial : ℚ) *
    PowerSeries.coeff n
      (∏' j : ℕ, ((1 : PowerSeries ℚ) + (PowerSeries.exp ℚ - 1) ^ (j + 1)))).num

/-- Euler's totient gives a period modulo each positive modulus from some index onward. -/
def wishpool_target_prop : Prop :=
  ∀ m : ℕ, 0 < m → ∃ N : ℕ, ∀ n : ℕ, N ≤ n →
    (oeisA305550 (n + Nat.totient m) : ZMod m) = (oeisA305550 n : ZMod m)
