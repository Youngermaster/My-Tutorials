module

public import Mathlib

/-! # Puntos 13, 14 y 15: diagrama de Venn

Regiones del diagrama: $x_s$ = solo X, $y_s$ = solo Y, $z_s$ = solo Z; X∩Y sin Z = 10,
X∩Y∩Z = 8, X∩Z sin Y = 20, Y∩Z sin X = 15, fuera de los tres = 20. Total 120, $n(X) = 60$,
$n(Y) = 40$. -/

@[expose] public section

namespace Taller

/-- **Puntos 13, 14 y 15 (aritmética).** Las ecuaciones del diagrama obligan a
$x_s = 22$ (punto 13), $y_s = 7$ (punto 14) y $z_s = 18$ (punto 15). -/
theorem p13_15_venn (sx sy sz : ℕ)
    (hX : sx + 10 + 8 + 20 = 60)
    (hY : sy + 10 + 8 + 15 = 40)
    (hU : sx + sy + sz + 10 + 20 + 15 + 8 + 20 = 120) :
    sx = 22 ∧ sy = 7 ∧ sz = 18 := by
  omega

/-- **Puntos 13–15 (consistencia).** Los valores encontrados sí cumplen las tres ecuaciones. -/
theorem p13_15_consistencia :
    22 + 10 + 8 + 20 = 60 ∧ 7 + 10 + 8 + 15 = 40 ∧ 22 + 7 + 18 + 10 + 20 + 15 + 8 + 20 = 120 := by
  decide

/-- **Puntos 13–15 (modelo con conjuntos).** Para conjuntos finitos cualesquiera $X, Y, Z \subseteq U$
con los datos del diagrama, las regiones "solo X", "solo Y" y "solo Z" tienen 22, 7 y 18
elementos. Aquí no se suponen las ecuaciones: se deducen de los cardinales de los conjuntos. -/
theorem p13_15_venn_conjuntos {α : Type*} [DecidableEq α] (U X Y Z : Finset α)
    (hXU : X ⊆ U) (hYU : Y ⊆ U) (hZU : Z ⊆ U)
    (hU : U.card = 120) (hX : X.card = 60) (hY : Y.card = 40)
    (h10 : ((X ∩ Y) \ Z).card = 10) (h8 : (X ∩ Y ∩ Z).card = 8)
    (h20 : ((X ∩ Z) \ Y).card = 20) (h15 : ((Y ∩ Z) \ X).card = 15)
    (hfuera : (U \ (X ∪ Y ∪ Z)).card = 20) :
    (X \ (Y ∪ Z)).card = 22 ∧ (Y \ (X ∪ Z)).card = 7 ∧ (Z \ (X ∪ Y)).card = 18 := by
  have split : ∀ s t : Finset α, s.card = (s \ t).card + (s ∩ t).card := fun s t =>
    (Finset.card_sdiff_add_card_inter s t).symm
  -- las cuatro regiones de X
  have a1 := split X Y
  have a2 := split (X \ Y) Z
  have a3 := split (X ∩ Y) Z
  have e1 : (X \ Y) \ Z = X \ (Y ∪ Z) := by ext; simp only [Finset.mem_sdiff, Finset.mem_union]; tauto
  have e2 : (X \ Y) ∩ Z = (X ∩ Z) \ Y := by ext; simp only [Finset.mem_sdiff, Finset.mem_inter]; tauto
  rw [e1, e2] at a2
  -- las cuatro regiones de Y
  have b1 := split Y X
  have b2 := split (Y \ X) Z
  have b3 := split (Y ∩ X) Z
  have e3 : (Y \ X) \ Z = Y \ (X ∪ Z) := by ext; simp only [Finset.mem_sdiff, Finset.mem_union]; tauto
  have e4 : (Y \ X) ∩ Z = (Y ∩ Z) \ X := by ext; simp only [Finset.mem_sdiff, Finset.mem_inter]; tauto
  have e5 : (Y ∩ X) \ Z = (X ∩ Y) \ Z := by rw [Finset.inter_comm]
  have e6 : Y ∩ X ∩ Z = X ∩ Y ∩ Z := by rw [Finset.inter_comm Y X]
  rw [e3, e4] at b2
  rw [e5, e6] at b3
  -- el universo: afuera + X + (Y sin X) + (solo Z)
  have c1 := split U (X ∪ Y ∪ Z)
  have c2 := split (X ∪ Y ∪ Z) X
  have c3 := split ((X ∪ Y ∪ Z) \ X) Y
  have e7 : U ∩ (X ∪ Y ∪ Z) = X ∪ Y ∪ Z :=
    Finset.inter_eq_right.mpr (Finset.union_subset (Finset.union_subset hXU hYU) hZU)
  have e8 : (X ∪ Y ∪ Z) ∩ X = X := by
    ext; simp only [Finset.mem_inter, Finset.mem_union]; tauto
  have e9 : ((X ∪ Y ∪ Z) \ X) \ Y = Z \ (X ∪ Y) := by
    ext; simp only [Finset.mem_sdiff, Finset.mem_union]; tauto
  have e10 : ((X ∪ Y ∪ Z) \ X) ∩ Y = Y \ X := by
    ext; simp only [Finset.mem_sdiff, Finset.mem_inter, Finset.mem_union]; tauto
  rw [e7] at c1
  rw [e8] at c2
  rw [e9, e10] at c3
  omega

end Taller

end -- public section
