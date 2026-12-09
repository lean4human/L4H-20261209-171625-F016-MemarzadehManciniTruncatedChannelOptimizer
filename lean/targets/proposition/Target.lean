import Mathlib

open scoped BigOperators Matrix ComplexOrder

abbrev MemarzadehMancini.Index (K : ℕ) := Fin (K + 1)

abbrev MemarzadehMancini.State (K : ℕ) :=
  Matrix (MemarzadehMancini.Index K) (MemarzadehMancini.Index K) ℂ

abbrev MemarzadehMancini.Ket (K : ℕ) := MemarzadehMancini.Index K → ℂ

open MemarzadehMancini

/-- Amplitude damping in the truncated Fock basis, from Eq. (4). -/
noncomputable def MemarzadehMancini.amplitudeKraus {K : ℕ} (j : Index K)
    (f : ℝ) : State K :=
  Matrix.of fun r c =>
    if r.val + j.val = c.val then
      if j.val ≤ c.val then
        Complex.ofReal
          (Real.sqrt (Nat.choose c.val j.val) *
            (Real.sqrt (1 - f)) ^ (c.val - j.val) *
            (Real.sqrt f) ^ j.val)
      else 0
    else 0

/-- Phase damping in the truncated Fock basis, from Eq. (5). -/
noncomputable def MemarzadehMancini.phaseKraus {K : ℕ} (k : ℕ)
    (eta : ℝ) : State K :=
  Matrix.of fun r c =>
    if r = c then
      Complex.ofReal
        (Real.sqrt (((2 : ℝ) * (r.val : ℝ)^2 * eta) ^ k /
          (Nat.factorial k : ℝ)) *
          Real.exp (-((r.val : ℝ)^2 * eta)))
    else 0

/-- The channel in Eq. (3). The phase index ranges over all natural numbers. -/
noncomputable def MemarzadehMancini.lossDephasingChannel {K : ℕ} (ε t : ℝ)
    (ρ : State K) : State K :=
  let f := 1 - Real.exp (-2 * (1 - ε) * t)
  ∑ j : Index K, ∑' k : ℕ,
    (amplitudeKraus j f * phaseKraus k (ε * t)) * ρ *
      (amplitudeKraus j f * phaseKraus k (ε * t))ᴴ

noncomputable def MemarzadehMancini.numberOperator (K : ℕ) : State K :=
  Matrix.diagonal (fun i => (i.val : ℂ))

/-- Eq. (10) in nats, with the continuous convention for zero eigenvalues. -/
noncomputable def MemarzadehMancini.vonNeumannEntropy {K : ℕ} (ρ : State K) : ℝ :=
  if h : ρ.IsHermitian then
    ∑ i, Real.negMulLog (h.eigenvalues i)
  else 0

def MemarzadehMancini.admissible {K : ℕ} (N : ℝ) (ρ : State K) : Prop :=
  ρ.PosSemidef ∧ Matrix.trace ρ = 1 ∧
    (Matrix.trace (ρ * numberOperator K)).re = N

noncomputable def MemarzadehMancini.binomialKet {K : ℕ} (M : ℕ) (μ : ℝ) : Ket K :=
  fun i =>
    if i.val ≤ M then
      Complex.ofReal
        (Real.sqrt ((Nat.choose M i.val : ℝ) * μ ^ i.val * (1 - μ) ^ (M - i.val)))
    else 0

noncomputable def MemarzadehMancini.kappaKet (K : ℕ) (N α : ℝ) : Ket K :=
  fun i =>
    if i.val = 0 then
      Complex.ofReal (Real.sqrt (1 - N / K))
    else if i.val = K then
      Complex.ofReal (Real.sqrt (N / K)) *
        Complex.exp (Complex.I * (α * K : ℂ))
    else 0

noncomputable def MemarzadehMancini.rankOneDensity {K : ℕ} (φ : Ket K) : State K :=
  Matrix.vecMulVec φ (star φ)

def MemarzadehMancini.candidate (K : ℕ) (N : ℝ) (φ : Ket K) : Prop :=
  (∃ M : ℕ, 1 ≤ M ∧ M ≤ K ∧ ∃ μ : ℝ,
    0 ≤ μ ∧ μ ≤ 1 ∧ (M : ℝ) * μ = N ∧ φ = binomialKet M μ) ∨
    ∃ α : ℝ, φ = kappaKet K N α

/-- Memarzadeh–Mancini Conjecture 1, arXiv:1605.04525v1, Section IV. -/
def wishpool_target_prop : Prop :=
  ∀ (K : ℕ) (N ε t : ℝ),
    1 ≤ K → 0 ≤ N → N ≤ K → 0 ≤ ε → ε ≤ 1 → 0 ≤ t →
      ∃ φ : Ket K, candidate K N φ ∧
        ∀ ρ : State K, admissible N ρ →
          vonNeumannEntropy (lossDephasingChannel ε t (rankOneDensity φ)) ≤
            vonNeumannEntropy (lossDephasingChannel ε t ρ)
