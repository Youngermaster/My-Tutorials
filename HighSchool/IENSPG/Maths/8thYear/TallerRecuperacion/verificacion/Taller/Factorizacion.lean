module

public import Mathlib

/-! # Puntos 6 a 10: factorización -/

@[expose] public section

namespace Taller

/-- **Punto 6 (factor común).** $-5x^4y^2 + 15x^2y^2 - 10xy^4 = -5xy^2(x^3 - 3x + 2y^2)$. -/
theorem p06_factor_comun (x y : ℝ) :
    -5 * x ^ 4 * y ^ 2 + 15 * x ^ 2 * y ^ 2 - 10 * x * y ^ 4 =
      -5 * x * y ^ 2 * (x ^ 3 - 3 * x + 2 * y ^ 2) := by
  ring

/-- **Punto 7 (diferencia de cuadrados).** $36a^2 - 64b^2 = (6a - 8b)(6a + 8b)
= 4(3a - 4b)(3a + 4b)$ (la segunda es la factorización completa). -/
theorem p07_diferencia_cuadrados (a b : ℝ) :
    36 * a ^ 2 - 64 * b ^ 2 = (6 * a - 8 * b) * (6 * a + 8 * b) ∧
    36 * a ^ 2 - 64 * b ^ 2 = 4 * (3 * a - 4 * b) * (3 * a + 4 * b) := by
  constructor <;> ring

/-- **Punto 8 (diferencia de cuadrados).** $16x^2 - 49y^2 = (4x - 7y)(4x + 7y)$. -/
theorem p08_diferencia_cuadrados (x y : ℝ) :
    16 * x ^ 2 - 49 * y ^ 2 = (4 * x - 7 * y) * (4 * x + 7 * y) := by
  ring

/-- **Punto 9 (trinomio).** $x^2 + 5x + 6 = (x + 2)(x + 3)$. -/
theorem p09_trinomio (x : ℝ) : x ^ 2 + 5 * x + 6 = (x + 2) * (x + 3) := by
  ring

/-- **Punto 9 (búsqueda de los números).** Los únicos enteros $m, n$ con $mn = 6$ y $m + n = 5$
son 2 y 3 (en cualquier orden). -/
theorem p09_pares (m n : ℤ) :
    m * n = 6 ∧ m + n = 5 ↔ (m = 2 ∧ n = 3) ∨ (m = 3 ∧ n = 2) := by
  constructor
  · rintro ⟨h1, h2⟩
    have hn : n = 5 - m := by omega
    subst hn
    have h3 : (m - 2) * (m - 3) = 0 := by linear_combination -h1
    rcases mul_eq_zero.mp h3 with h | h
    · left; constructor <;> omega
    · right; constructor <;> omega
  · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) <;> norm_num

/-- **Punto 10 (trinomio).** $x^2 - 8x + 12 = (x - 2)(x - 6)$. -/
theorem p10_trinomio (x : ℝ) : x ^ 2 - 8 * x + 12 = (x - 2) * (x - 6) := by
  ring

/-- **Punto 10 (búsqueda de los números).** Los únicos enteros $m, n$ con $mn = 12$ y
$m + n = -8$ son $-2$ y $-6$ (en cualquier orden). -/
theorem p10_pares (m n : ℤ) :
    m * n = 12 ∧ m + n = -8 ↔ (m = -2 ∧ n = -6) ∨ (m = -6 ∧ n = -2) := by
  constructor
  · rintro ⟨h1, h2⟩
    have hn : n = -8 - m := by omega
    subst hn
    have h3 : (m + 2) * (m + 6) = 0 := by linear_combination -h1
    rcases mul_eq_zero.mp h3 with h | h
    · left; constructor <;> omega
    · right; constructor <;> omega
  · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) <;> norm_num

end Taller

end -- public section
