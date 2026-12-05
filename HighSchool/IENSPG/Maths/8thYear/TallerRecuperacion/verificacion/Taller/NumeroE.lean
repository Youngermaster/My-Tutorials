module

public import Mathlib

/-! # Punto 23 d): el número $e$ es irracional

Mathlib (en la versión usada) **no** trae este teorema, así que lo demostramos aquí con el
argumento clásico de Fourier, usando solo dos cotas de Mathlib para la serie
$e = \sum_{i \ge 0} 1/i!$:

* `Real.sum_le_exp_of_nonneg`: cada suma parcial es menor o igual que $e$;
* `Real.exp_bound'`: $e \le \sum_{i < n} 1/i! + (n+1)/(n!\,n)$.

Idea: si $e = p/q$, entonces $D = q!\,(e - \sum_{i \le q} 1/i!)$ es un número **entero**, pero las
cotas dan $0 < D < 1$. Contradicción.
-/

@[expose] public section

namespace Taller

open Finset

/-- **Punto 23 d):** $e$ es irracional (demostración de Fourier). -/
theorem p23_e_irracional : Irrational (Real.exp 1) := by
  rintro ⟨r, hr⟩
  -- `r = p / q` con `q = r.den ≥ 1`
  have hq : 0 < r.den := r.den_pos
  have hqR : (0 : ℝ) < r.den := by exact_mod_cast hq
  -- Cotas de la serie de `e` alrededor de la suma parcial `S = ∑_{i ≤ q} 1/i!`
  have hlow := Real.sum_le_exp_of_nonneg (x := 1) zero_le_one (r.den + 2)
  have hup := Real.exp_bound' (x := 1) zero_le_one le_rfl (n := r.den + 1) (Nat.succ_pos _)
  rw [sum_range_succ] at hlow
  simp only [one_pow, one_mul] at hlow hup
  set S : ℝ := ∑ i ∈ range (r.den + 1), 1 / (i.factorial : ℝ) with hS
  -- `(q+1)! = (q+1) · q!`
  have hfac : (((r.den + 1).factorial : ℕ) : ℝ) = ((r.den : ℝ) + 1) * (r.den.factorial : ℝ) := by
    rw [Nat.factorial_succ]
    push_cast
    ring
  have hf : (0 : ℝ) < r.den.factorial := by exact_mod_cast Nat.factorial_pos _
  -- `A = q! · e` es entero
  obtain ⟨A, hA⟩ : ∃ A : ℤ, (r.den.factorial : ℝ) * Real.exp 1 = A := by
    refine ⟨r.num * ((r.den - 1).factorial : ℤ), ?_⟩
    have h1 : (r.den.factorial : ℝ) = (r.den : ℝ) * ((r.den - 1).factorial : ℝ) := by
      rw [← Nat.mul_factorial_pred (Nat.pos_iff_ne_zero.mp hq)]
      push_cast
      ring
    rw [← hr, Rat.cast_def, h1]
    push_cast
    field_simp
  -- `B = q! · S` es entero (es natural)
  obtain ⟨B, hB⟩ : ∃ B : ℕ, (r.den.factorial : ℝ) * S = B := by
    refine ⟨∑ i ∈ range (r.den + 1), r.den.factorial / i.factorial, ?_⟩
    rw [hS, mul_sum, Nat.cast_sum]
    apply sum_congr rfl
    intro i hi
    rw [mem_range] at hi
    rw [Nat.cast_div (Nat.factorial_dvd_factorial (by omega)) (by positivity)]
    ring
  -- `0 < A - B`
  have h1 : (0 : ℝ) < (A : ℝ) - (B : ℝ) := by
    rw [← hA, ← hB, ← mul_sub]
    apply mul_pos hf
    have : (0 : ℝ) < 1 / ((r.den + 1).factorial : ℝ) := by positivity
    linarith
  -- `A - B < 1`
  have h2 : (A : ℝ) - (B : ℝ) < 1 := by
    rw [← hA, ← hB, ← mul_sub]
    have he : Real.exp 1 - S ≤
        (((r.den + 1 : ℕ) : ℝ) + 1) / (((r.den + 1).factorial : ℕ) * ((r.den + 1 : ℕ) : ℝ)) := by
      linarith
    rw [hfac] at he
    push_cast at he
    calc (r.den.factorial : ℝ) * (Real.exp 1 - S)
        ≤ (r.den.factorial : ℝ) * (((r.den : ℝ) + 1 + 1) /
            (((r.den : ℝ) + 1) * (r.den.factorial : ℝ) * ((r.den : ℝ) + 1))) := by gcongr
      _ = ((r.den : ℝ) + 2) / (((r.den : ℝ) + 1) * ((r.den : ℝ) + 1)) := by
          field_simp
          ring
      _ < 1 := by
          rw [div_lt_one (by positivity)]
          have h1q : (1 : ℝ) ≤ r.den := by exact_mod_cast hq
          nlinarith
  -- Un entero estrictamente entre 0 y 1: imposible.
  have h1' : (0 : ℤ) < A - B := by exact_mod_cast h1
  have h2' : A - B < (1 : ℤ) := by exact_mod_cast h2
  omega

end Taller

end -- public section
