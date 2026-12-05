module

public import Mathlib

/-!
# Puntos 1, 2, 3 y 16: geometría

* Punto 1: el teorema de Tales (rectas paralelas cortadas por secantes) **no** se formaliza como
  teorema geométrico; se verifica su consecuencia aritmética (la proporción).
* Punto 2: se verifica la cuenta $\sqrt{20^2+15^2} = 25$ y, además, la versión geométrica usando el
  teorema de Pitágoras de Mathlib en un espacio euclídeo cualquiera.
* Punto 3: la cuenta con la fórmula de distancia, cotas decimales de $\sqrt{13}$ y la distancia
  euclídea en $\mathbb{R}^2$ calculada con la definición de Mathlib.
* Punto 16: se formaliza solo la **clasificación combinatoria** de los ocho ángulos (por su
  posición); la igualdad de medidas entre ángulos alternos (que requiere paralelas) no.
-/

@[expose] public section

namespace Taller

/-- **Punto 1 (Tales).** La proporción $7/21 = x/30$ tiene una única solución: $x = 10$. -/
theorem p01_tales (x : ℝ) : 7 / 21 = x / 30 ↔ x = 10 := by
  constructor
  · intro h
    linarith
  · intro h
    rw [h]
    norm_num

/-- **Punto 2 (Pitágoras, letra N).** La diagonal mide $\sqrt{20^2 + 15^2} = 25$. -/
theorem p02_pitagoras : Real.sqrt (20 ^ 2 + 15 ^ 2) = 25 := by
  rw [show (20 : ℝ) ^ 2 + 15 ^ 2 = 25 ^ 2 by norm_num]
  exact Real.sqrt_sq (by norm_num)

open EuclideanGeometry in
/-- **Punto 2 (Pitágoras como teorema geométrico).** En cualquier espacio euclídeo, si el ángulo
$\angle ABC$ es recto, $AB = 20$ y $BC = 15$, entonces $AC = 25$. Usa el teorema de Pitágoras de
Mathlib (`dist_sq_eq_dist_sq_add_dist_sq_iff_angle_eq_pi_div_two`). -/
theorem p02_pitagoras_geometrico {V P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
    [MetricSpace P] [NormedAddTorsor V P] (A B C : P) (hang : ∠ A B C = Real.pi / 2)
    (hAB : dist A B = 20) (hBC : dist B C = 15) : dist A C = 25 := by
  have h := (dist_sq_eq_dist_sq_add_dist_sq_iff_angle_eq_pi_div_two A B C).mpr hang
  rw [hAB, dist_comm C B, hBC] at h
  have h0 := dist_nonneg (x := A) (y := C)
  nlinarith

/-- **Punto 3 (distancia entre $(2,1)$ y $(4,4)$).** $\sqrt{(4-2)^2 + (4-1)^2} = \sqrt{13}$. -/
theorem p03_distancia : Real.sqrt ((4 - 2) ^ 2 + (4 - 1) ^ 2) = Real.sqrt 13 := by
  norm_num

/-- **Punto 3 (aproximación).** $3{,}605 < \sqrt{13} < 3{,}61$, así que $\sqrt{13} \approx 3{,}61$. -/
theorem p03_cotas : (3.605 : ℝ) < Real.sqrt 13 ∧ Real.sqrt 13 < 3.61 := by
  constructor
  · rw [Real.lt_sqrt (by norm_num)]
    norm_num
  · rw [Real.sqrt_lt' (by norm_num)]
    norm_num

/-- **Punto 3 (en el plano euclídeo).** La distancia entre $A = (2,1)$ y $B = (4,4)$ en
$\mathbb{R}^2$ con la distancia euclídea de Mathlib es $\sqrt{13}$. -/
theorem p03_distancia_plano :
    dist (!₂[2, 1] : EuclideanSpace ℝ (Fin 2)) !₂[4, 4] = Real.sqrt 13 := by
  rw [EuclideanSpace.dist_eq]
  norm_num [Fin.sum_univ_two, Real.dist_eq, sq_abs]

/-! ## Punto 16: clasificación combinatoria de los ocho ángulos

Dos rectas (`uno`, `dos`) cortadas por una transversal forman ocho ángulos. Cada ángulo queda
determinado por tres datos: en qué recta está, si está arriba o abajo de esa recta y si está a
la izquierda o a la derecha de la transversal. Convención de letras:
recta 1: `a` (arriba-izq), `b` (arriba-der), `c` (abajo-izq), `d` (abajo-der);
recta 2: `e`, `f`, `g`, `h` en las mismas posiciones. -/

/-! Nota técnica: el generador automático `deriving Fintype` de esta versión de Mathlib
necesita la opción `backward.isDefEq.respectTransparency false` para tipos enumerados (la
misma que usa el archivo de pruebas de Mathlib `MathlibTest/DeriveFintype.lean`). Solo
afecta a la elaboración; el núcleo de Lean vuelve a revisar todas las pruebas. -/

set_option backward.isDefEq.respectTransparency false in
/-- Las dos rectas cortadas por la transversal (la recta 1 está arriba). -/
inductive Recta | uno | dos
  deriving DecidableEq, Fintype

set_option backward.isDefEq.respectTransparency false in
/-- Posición respecto a la recta en la que está el ángulo. -/
inductive Vertical | arriba | abajo
  deriving DecidableEq, Fintype

set_option backward.isDefEq.respectTransparency false in
/-- Posición respecto a la transversal. -/
inductive Lado | izq | der
  deriving DecidableEq, Fintype

set_option backward.isDefEq.respectTransparency false in
/-- Los ocho ángulos de la figura. -/
inductive Angulo | a | b | c | d | e | f | g | h
  deriving DecidableEq, Fintype

namespace Angulo

/-- Recta en la que está cada ángulo. -/
def recta : Angulo → Recta
  | a | b | c | d => .uno
  | e | f | g | h => .dos

/-- Arriba o abajo de su recta. -/
def vertical : Angulo → Vertical
  | a | b | e | f => .arriba
  | c | d | g | h => .abajo

/-- Izquierda o derecha de la transversal. -/
def lado : Angulo → Lado
  | a | c | e | g => .izq
  | b | d | f | h => .der

/-- Un ángulo es **externo** si queda por fuera de la franja entre las dos rectas:
arriba de la recta 1 o abajo de la recta 2. -/
def esExterno (x : Angulo) : Bool :=
  (x.recta == .uno && x.vertical == .arriba) || (x.recta == .dos && x.vertical == .abajo)

/-- Un ángulo es **interno** si queda entre las dos rectas. -/
def esInterno (x : Angulo) : Bool := !x.esExterno

/-- **Alternos externos**: los dos son externos, están en rectas distintas y en lados opuestos
de la transversal. -/
def alternosExternos (x y : Angulo) : Bool :=
  x.esExterno && y.esExterno && x.recta != y.recta && x.lado != y.lado

/-- **Alternos internos**: los dos son internos, en rectas distintas y en lados opuestos. -/
def alternosInternos (x y : Angulo) : Bool :=
  x.esInterno && y.esInterno && x.recta != y.recta && x.lado != y.lado

end Angulo

open Angulo in
/-- **Punto 16.** Los únicos pares de ángulos alternos externos son $\{a, h\}$ y $\{b, g\}$. -/
theorem p16_alternos_externos (x y : Angulo) :
    alternosExternos x y = true ↔
      ({x, y} : Finset Angulo) = {a, h} ∨ ({x, y} : Finset Angulo) = {b, g} := by
  cases x <;> cases y <;> decide

open Angulo in
/-- **Punto 16 (contraste).** Los alternos internos son $\{c, f\}$ y $\{d, e\}$. -/
theorem p16_alternos_internos (x y : Angulo) :
    alternosInternos x y = true ↔
      ({x, y} : Finset Angulo) = {c, f} ∨ ({x, y} : Finset Angulo) = {d, e} := by
  cases x <;> cases y <;> decide

end Taller

end -- public section
