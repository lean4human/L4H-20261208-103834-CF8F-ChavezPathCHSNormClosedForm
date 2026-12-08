import Mathlib.Analysis.Matrix.Spectrum
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Combinatorics.SimpleGraph.Hasse
import Mathlib.Combinatorics.SimpleGraph.LapMatrix
import Mathlib.RingTheory.MvPolynomial.Symmetric.Defs

open scoped BigOperators

/-- The adjacency matrix of the path with n vertices, indexed from zero. -/
def pathCHSAdj (n : ℕ) : Matrix (Fin n) (Fin n) ℝ :=
  Matrix.of (fun i j => if (i : ℕ) + 1 = j ∨ (j : ℕ) + 1 = i then 1 else 0)

theorem pathCHSAdj_isHermitian (n : ℕ) : (pathCHSAdj n).IsHermitian := by
  classical
  simpa only [pathCHSAdj, SimpleGraph.adjMatrix, SimpleGraph.pathGraph_adj] using
    (SimpleGraph.pathGraph n).isHermitian_adjMatrix ℝ

/-- The complete homogeneous symmetric polynomial evaluated at the path spectrum. -/
noncomputable def pathCHSValue (n d : ℕ) : ℝ :=
  MvPolynomial.eval (pathCHSAdj_isHermitian n).eigenvalues
    (MvPolynomial.hsymm (Fin n) ℝ d)

/-- The graph CHS norm of Theorem 1.4 in the even positive degrees. -/
noncomputable def pathCHSNorm (n d : ℕ) : ℝ :=
  pathCHSValue n d ^ ((1 : ℝ) / d)

/-- The binomial coefficient extended by zero for negative lower indices. -/
def pathCHSBinom (upper : ℕ) (lower : ℤ) : ℤ :=
  if lower < 0 then 0 else Nat.choose upper lower.toNat

/-- The finite binomial expression for the degree 2m symmetric value. -/
def pathCHSClosedForm (n m : ℕ) : ℤ :=
  let upper := 2 * m + n - 1
  ∑ k ∈ Finset.range (m / (n + 1) + 1),
    let lower : ℤ := (m : ℤ) - k * (n + 1)
    pathCHSBinom upper lower - 2 * pathCHSBinom upper (lower - 1) +
      pathCHSBinom upper (lower - 2)

/-- Problem 1 of Chávez et al. in every even degree d = 2m at least four. -/
def wishpool_target_prop : Prop :=
  ∀ n m : ℕ, 1 ≤ n → 2 ≤ m →
    pathCHSValue n (2 * m) = (pathCHSClosedForm n m : ℝ) ∧
      pathCHSNorm n (2 * m) = (pathCHSClosedForm n m : ℝ) ^ ((1 : ℝ) / (2 * m : ℕ))
