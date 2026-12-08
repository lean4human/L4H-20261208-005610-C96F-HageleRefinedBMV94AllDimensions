import Mathlib

open scoped Matrix.Norms.L2Operator

/-- List the ordered binary words with the prescribed numbers of A and B.
The Boolean true denotes A and false denotes B. -/
def hageleWords94 : ℕ → ℕ → List (List Bool)
  | 0, 0 => [[]]
  | 0, b + 1 => (hageleWords94 0 b).map (false :: ·)
  | a + 1, 0 => (hageleWords94 a 0).map (true :: ·)
  | a + 1, b + 1 =>
    (hageleWords94 a (b + 1)).map (true :: ·) ++
      (hageleWords94 (a + 1) b).map (false :: ·)

/-- Evaluate the letters as a matrix product in their original order. -/
def hageleEval94 {d : ℕ} (A B : Matrix (Fin d) (Fin d) ℂ) :
    List Bool → Matrix (Fin d) (Fin d) ℂ
  | [] => 1
  | true :: w => A * hageleEval94 A B w
  | false :: w => B * hageleEval94 A B w

noncomputable def hageleWordMean94 {d : ℕ} (A B : Matrix (Fin d) (Fin d) ℂ) : ℂ :=
  ((hageleWords94 9 4).map (fun w => Matrix.trace (hageleEval94 A B w))).sum /
    (715 : ℂ)

/-- Equation (1), lower inequality, for nine copies of exp H and four of exp K. -/
def wishpool_target_prop : Prop :=
  ∀ (d : ℕ) (H K : Matrix (Fin d) (Fin d) ℂ),
    H.IsHermitian → K.IsHermitian →
    (Matrix.trace (NormedSpace.exp ((9 : ℝ) • H + (4 : ℝ) • K))).re ≤
      (hageleWordMean94 (NormedSpace.exp H) (NormedSpace.exp K)).re
