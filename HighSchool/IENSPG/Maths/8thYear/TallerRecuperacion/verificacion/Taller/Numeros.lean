module

public import Mathlib

/-! # Puntos 21 a 24: conjuntos numéricos, racionales e irracionales

En Mathlib, `Irrational x` significa exactamente "x es real y no es la imagen de ningún racional":
`Irrational x := x ∉ Set.range ((↑) : ℚ → ℝ)`. "x es racional" se escribe `∃ q : ℚ, (q : ℝ) = x`.
-/

@[expose] public section

namespace Taller

/-! ## Punto 21 -/

/-- **Punto 21 a) es falsa:** no todo real es racional; contraejemplo $\sqrt{2}$. -/
theorem p21_a_falsa : ¬ ∀ x : ℝ, ¬ Irrational x :=
  fun h => h (Real.sqrt 2) irrational_sqrt_two

/-- **Punto 21 b) es falsa:** no todo real es irracional; contraejemplo $1$. -/
theorem p21_b_falsa : ¬ ∀ x : ℝ, Irrational x :=
  fun h => not_irrational_one (h 1)

/-- **Punto 21 c) es verdadera:** todo real es racional o irracional, y nunca las dos cosas
($\mathbb{R} = \mathbb{Q} \cup \mathbb{I}$, $\mathbb{Q} \cap \mathbb{I} = \varnothing$). -/
theorem p21_c_verdadera (x : ℝ) :
    ((∃ q : ℚ, (q : ℝ) = x) ∨ Irrational x) ∧ ¬ ((∃ q : ℚ, (q : ℝ) = x) ∧ Irrational x) := by
  constructor
  · by_cases h : ∃ q : ℚ, (q : ℝ) = x
    · exact Or.inl h
    · right
      rintro ⟨q, hq⟩
      exact h ⟨q, hq⟩
  · rintro ⟨⟨q, hq⟩, hirr⟩
    exact hirr ⟨q, hq⟩

/-- **Punto 21 d) es falsa:** los enteros no contienen a los racionales; contraejemplo $1/2$. -/
theorem p21_d_falsa : ¬ ∀ q : ℚ, ∃ z : ℤ, (z : ℚ) = q := by
  intro h
  obtain ⟨z, hz⟩ := h (1 / 2)
  have h2 : ((2 * z : ℤ) : ℚ) = 1 := by
    push_cast
    rw [hz]
    norm_num
  have h3 : 2 * z = 1 := by exact_mod_cast h2
  omega

/-! ## Punto 22 -/

/-- **Punto 22 a) es falsa:** todo entero es racional ($z = z/1$). -/
theorem p22_a_enteros_racionales : ∀ z : ℤ, ∃ q : ℚ, (q : ℝ) = (z : ℝ) :=
  fun z => ⟨(z : ℚ), by push_cast; rfl⟩

/-- **Punto 22 a), dicho como negación:** no existe un entero que no sea racional. -/
theorem p22_a_falsa : ¬ ∃ z : ℤ, ¬ ∃ q : ℚ, (q : ℝ) = (z : ℝ) :=
  fun ⟨z, hz⟩ => hz (p22_a_enteros_racionales z)

/-- **Punto 22 b) es verdadera:** todo racional es real, y la inclusión
$\mathbb{Q} \hookrightarrow \mathbb{R}$ es inyectiva (racionales distintos son reales distintos). -/
theorem p22_b_verdadera :
    (∀ q : ℚ, ∃ x : ℝ, x = (q : ℝ)) ∧ Function.Injective (fun q : ℚ => (q : ℝ)) :=
  ⟨fun q => ⟨q, rfl⟩, Rat.cast_injective⟩

/-- **Punto 22 c) es verdadera:** todo natural es entero, racional y real. -/
theorem p22_c_verdadera (n : ℕ) :
    (∃ z : ℤ, (z : ℝ) = n) ∧ (∃ q : ℚ, (q : ℝ) = n) :=
  ⟨⟨n, by push_cast; rfl⟩, ⟨n, by push_cast; rfl⟩⟩

/-- **Punto 22 d) es verdadera:** ningún número es a la vez irracional y racional. -/
theorem p22_d_verdadera : ∀ x : ℝ, ¬ (Irrational x ∧ ∃ q : ℚ, (q : ℝ) = x) := by
  rintro x ⟨hirr, q, hq⟩
  exact hirr ⟨q, hq⟩

/-! ## Punto 23 -/

/-- **Punto 23 c):** $3/4$ es racional (no es irracional). -/
theorem p23_tres_cuartos : ¬ Irrational ((3 : ℝ) / 4) := by
  have h : ((3 / 4 : ℚ) : ℝ) = (3 : ℝ) / 4 := by push_cast; ring
  rw [← h]
  exact Rat.not_irrational _

/-- **Punto 23 a):** $\sqrt{2}$ es irracional. -/
theorem p23_raiz_dos : Irrational (Real.sqrt 2) := irrational_sqrt_two

/-- **Punto 23 b):** $\pi$ es irracional (teorema de Lambert; en Mathlib, `irrational_pi`). -/
theorem p23_pi : Irrational Real.pi := irrational_pi

/-! ## Punto 24 -/

/-- **Punto 24 d):** $\sqrt{5}$ es irracional (5 es primo). -/
theorem p24_raiz_cinco : Irrational (Real.sqrt 5) := by
  have h := Nat.Prime.irrational_sqrt (p := 5) (by norm_num)
  simpa using h

/-- **Punto 24 a):** $7/2$ es racional. -/
theorem p24_siete_medios : ¬ Irrational ((7 : ℝ) / 2) := by
  have h : ((7 / 2 : ℚ) : ℝ) = (7 : ℝ) / 2 := by push_cast; ring
  rw [← h]
  exact Rat.not_irrational _

/-- **Punto 24 b):** $0{,}75 = 3/4$ es racional. -/
theorem p24_cero_setenta_y_cinco : ¬ Irrational (0.75 : ℝ) := by
  have h : ((3 / 4 : ℚ) : ℝ) = (0.75 : ℝ) := by norm_num
  rw [← h]
  exact Rat.not_irrational _

/-- **Punto 24 c):** el decimal periódico $0{,}333\ldots = \sum_{n \ge 0} 3/10^{n+1}$ vale $1/3$. -/
theorem p24_periodico : ∑' n : ℕ, (3 : ℝ) / 10 ^ (n + 1) = 1 / 3 := by
  have h : ∀ n : ℕ, (3 : ℝ) / 10 ^ (n + 1) = 3 / 10 * (1 / 10) ^ n := by
    intro n
    rw [pow_succ, one_div_pow]
    field_simp
  simp_rw [h]
  rw [tsum_mul_left, tsum_geometric_of_lt_one (by norm_num) (by norm_num)]
  norm_num

/-- **Punto 24 c), conclusión:** $0{,}333\ldots$ es racional. -/
theorem p24_periodico_racional : ¬ Irrational (∑' n : ℕ, (3 : ℝ) / 10 ^ (n + 1)) := by
  rw [p24_periodico]
  have h : ((1 / 3 : ℚ) : ℝ) = (1 : ℝ) / 3 := by push_cast; ring
  rw [← h]
  exact Rat.not_irrational _

end Taller

end -- public section
