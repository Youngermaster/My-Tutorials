module

public import Mathlib

/-! # Puntos 4 y 5: conteo -/

@[expose] public section

namespace Taller

/-! Nota técnica: el generador automático `deriving Fintype` de esta versión de Mathlib
necesita la opción `backward.isDefEq.respectTransparency false` para tipos enumerados (la
misma que usa el archivo de pruebas de Mathlib `MathlibTest/DeriveFintype.lean`). Solo
afecta a la elaboración; el núcleo de Lean vuelve a revisar todas las pruebas. -/

set_option backward.isDefEq.respectTransparency false in
/-- Los cuatro sabores de helado del punto 4. -/
inductive Sabor | fresa | vainilla | chocolate | mango
  deriving DecidableEq, Fintype

set_option backward.isDefEq.respectTransparency false in
/-- Los tres toppings del punto 4. -/
inductive Topping | arequipe | chips | nuez
  deriving DecidableEq, Fintype

/-- **Punto 4.** Hay 4 sabores y 3 toppings. -/
theorem p04_cardinales : Fintype.card Sabor = 4 ∧ Fintype.card Topping = 3 := by
  constructor <;> rfl

/-- **Punto 4 (principio de multiplicación).** Un helado = (sabor, topping): hay $4 \cdot 3 = 12$. -/
theorem p04_helados : Fintype.card (Sabor × Topping) = 12 := by
  rw [Fintype.card_prod]
  rfl

/-- **Punto 5.** Elegir 2 de 5 marcadores sin importar el orden: los subconjuntos de 2 elementos
de $\{0,1,2,3,4\}$ son 10; además $\binom{5}{2} = 10$ y, si importara el orden, $5 \cdot 4 = 20$. -/
theorem p05_marcadores :
    (Finset.powersetCard 2 (Finset.range 5)).card = 10 ∧
    Nat.choose 5 2 = 10 ∧ Nat.descFactorial 5 2 = 20 := by
  refine ⟨?_, ?_, ?_⟩
  · rw [Finset.card_powersetCard, Finset.card_range]
    rfl
  · rfl
  · rfl

/-- **Punto 5 (pares ordenados).** Los pares ordenados $(i, j)$ con $i \ne j$ tomados de 5 objetos
son 20 = 2 · 10: cada pareja no ordenada se cuenta dos veces. -/
theorem p05_ordenados : (Finset.range 5).offDiag.card = 20 := by
  decide

end Taller

end -- public section
