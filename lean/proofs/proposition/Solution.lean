-- trureturing-ref: 5946c2135a8058501e3e5253290a7f766ae1443c
import Target
import D5.S3.Quantum.Analysis.RefinedBMV.NineFour

open scoped Matrix.Norms.L2Operator

private theorem words_eq94 (a b : ℕ) :
    hageleWords94 a b = RefinedBMV.balancedWords a b := by
  match a, b with
  | 0, 0 => simp only [hageleWords94, RefinedBMV.balancedWords]
  | 0, b + 1 =>
    simp only [hageleWords94, RefinedBMV.balancedWords, words_eq94 0 b]
  | a + 1, 0 =>
    simp only [hageleWords94, RefinedBMV.balancedWords, words_eq94 a 0]
  | a + 1, b + 1 =>
    simp only [hageleWords94, RefinedBMV.balancedWords, words_eq94 a (b + 1),
      words_eq94 (a + 1) b]

private theorem eval_eq94 {d : ℕ} (A B : Matrix (Fin d) (Fin d) ℂ) (w : List Bool) :
    hageleEval94 A B w = RefinedBMV.evalWord A B w := by
  induction w with
  | nil => rfl
  | cons letter w ih => cases letter <;> simp only [hageleEval94, RefinedBMV.evalWord, ih]

private theorem mean_re94 {d : ℕ} (A B : Matrix (Fin d) (Fin d) ℂ) :
    (hageleWordMean94 A B).re =
      ((RefinedBMV.balancedWords 9 4).map
        (fun w => (Matrix.trace (RefinedBMV.evalWord A B w)).re)).sum / 715 := by
  rw [hageleWordMean94, words_eq94]
  simp only [eval_eq94]
  rw [show (715 : ℂ) = ((715 : ℝ) : ℂ) from (Complex.ofReal_ofNat 715).symm,
    Complex.div_ofReal_re]
  congr 1
  simpa only [List.map_map, Function.comp_def, Complex.coe_reAddGroupHom] using
    map_list_sum Complex.reAddGroupHom
      ((RefinedBMV.balancedWords 9 4).map (fun w => Matrix.trace (RefinedBMV.evalWord A B w)))

theorem wishpool_solution : wishpool_target_prop := by
  intro d H K hH hK
  rw [mean_re94]
  apply (le_div_iff₀ (by norm_num : (0 : ℝ) < 715)).2
  simpa only [mul_comm] using RefinedBMV.exponential_bound94 H K hH hK
