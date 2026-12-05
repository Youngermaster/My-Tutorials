module

public import Mathlib

/-! # Puntos 17, 18 y 19: operaciones con polinomios -/

@[expose] public section

namespace Taller

/-- **Punto 17.** $(a + 3b) + (2a + 3b) + (4b + 2ab) = 3a + 10b + 2ab$. -/
theorem p17_suma (a b : ℝ) :
    (a + 3 * b) + (2 * a + 3 * b) + (4 * b + 2 * a * b) = 3 * a + 10 * b + 2 * a * b := by
  ring

/-- **Punto 18.** $6x^2 - 4x^2 + x^2 = 3x^2$. -/
theorem p18_semejantes (x : ℝ) : 6 * x ^ 2 - 4 * x ^ 2 + x ^ 2 = 3 * x ^ 2 := by
  ring

/-- **Punto 19.** $(3x^3 + 4x - 5) + (3x^3 - 2x^2 + 5x) = 6x^3 - 2x^2 + 9x - 5$. -/
theorem p19_suma (x : ℝ) :
    (3 * x ^ 3 + 4 * x - 5) + (3 * x ^ 3 - 2 * x ^ 2 + 5 * x) =
      6 * x ^ 3 - 2 * x ^ 2 + 9 * x - 5 := by
  ring

end Taller

end -- public section
