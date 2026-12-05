module

public import Mathlib

/-! # Puntos 11, 12 y 20: ecuaciones lineales -/

@[expose] public section

namespace Taller

/-- **Punto 11 (lectura principal).** $\tfrac{1}{3}x + 4 = 0 \iff x = -12$. -/
theorem p11_ecuacion (x : ℝ) : (1 / 3) * x + 4 = 0 ↔ x = -12 := by
  constructor
  · intro h
    linarith
  · intro h
    rw [h]
    norm_num

/-- **Punto 11 (lectura alternativa).** Si $x \ne 0$: $\tfrac{1}{3x} + 4 = 0 \iff x = -\tfrac{1}{12}$. -/
theorem p11_lectura_alternativa (x : ℝ) (hx : x ≠ 0) :
    1 / (3 * x) + 4 = 0 ↔ x = -1 / 12 := by
  constructor
  · intro h
    field_simp at h
    linarith
  · intro h
    rw [h]
    norm_num

/-- **Punto 12.** $12x - 5 - 4x = 3x - 10 \iff x = -1$. -/
theorem p12_ecuacion (x : ℝ) : 12 * x - 5 - 4 * x = 3 * x - 10 ↔ x = -1 := by
  constructor
  · intro h
    linarith
  · intro h
    rw [h]
    norm_num

/-- **Punto 20 (circo).** Con boletas de \$4.500 y \$10.000 por persona y un total de \$188.500,
el número de personas es 13 (y es el único natural que sirve). -/
theorem p20_circo (n : ℕ) : 4500 * n + 10000 * n = 188500 ↔ n = 13 := by
  omega

end Taller

end -- public section
