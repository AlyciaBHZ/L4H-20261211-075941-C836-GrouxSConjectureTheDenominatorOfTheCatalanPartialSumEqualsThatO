import Mathlib

-- Source: C_n = binom(2n,n)/(n+1), q_n = C_n / 4^(n-1)  (note.tex, Section 1)
noncomputable def grouxQ (n : ℕ) : ℚ :=
  ((Nat.centralBinom n : ℚ) / ((n : ℚ) + 1)) / (4 : ℚ) ^ ((n : ℤ) - 1)

-- Source: S_n = sum_{k=1}^n q_k
noncomputable def grouxS (n : ℕ) : ℚ :=
  ∑ k ∈ Finset.Icc 1 n, grouxQ k

-- Theorem 1: for every n ≥ 1, den(S_n) = den(q_n)  (a_n = den(S_n))
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 ≤ n → (grouxS n).den = (grouxQ n).den
