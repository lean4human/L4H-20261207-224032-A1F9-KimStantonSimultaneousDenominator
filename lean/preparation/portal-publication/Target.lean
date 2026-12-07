import Mathlib

def wishpool_target_prop : Prop := (
let R := MvPolynomial (Fin 4) ℤ
let K := FractionRing R
let a : K := algebraMap R K (MvPolynomial.X 0)
let b : K := algebraMap R K (MvPolynomial.X 1)
let c : K := algebraMap R K (MvPolynomial.X 2)
let q : K := algebraMap R K (MvPolynomial.X 3)
let qShiftedFactorial (u v : K) (r : ℕ) : K :=
  (Finset.range r).prod (fun j => 1 - u * v ^ j)
let F (A B C Q : K) : PowerSeries K :=
  PowerSeries.mk (fun r : ℕ =>
    qShiftedFactorial A Q r * qShiftedFactorial B Q r /
      (qShiftedFactorial C Q r * qShiftedFactorial Q Q r))
let gamma (n : ℕ) : K :=
  PowerSeries.coeff n (F (a * q) (b * q) (c * q) q * (F a b c q)⁻¹)
let D (n : ℕ) : K :=
  (Finset.range (n + 1)).prod (fun k => (1 - c * q ^ k) ^ ((n + 1) / (k + 1)))
∀ n : ℕ, ∃ P : R, gamma n / (1 - c) = algebraMap R K P / D n
)
