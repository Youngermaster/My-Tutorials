# Verificación formal del taller (Lean 4 + Mathlib)

Esta carpeta contiene una verificación por computador de las respuestas del
*Taller de recuperación de Matemáticas 8°*. Cada punto se enuncia como un teorema de
[Lean 4](https://lean-lang.org) usando la biblioteca [Mathlib](https://github.com/leanprover-community/mathlib4),
y Lean comprueba la demostración paso a paso a partir de los axiomas. Si el proyecto compila,
las respuestas son correctas *tal como están enunciadas*.

- `Taller/*.lean`: los teoremas, uno (o varios) por punto, con un comentario en español que dice
  a qué punto corresponde.
- `Axiomas.lean`: imprime (`#print axioms`) los axiomas que usa cada uno de los 47 teoremas.
- `run.sh`: lo ejecuta todo dentro de Docker.

## Cómo ejecutarlo

Solo hace falta Docker (no se instala nada en el equipo):

```bash
cd verificacion
./run.sh
```

El script:

1. construye la imagen `ienspg-lean` (Ubuntu + `elan` + Lean `v4.36.0`) si no existe;
2. revisa que las fuentes no contengan `sorry`, `admit` ni `axiom`;
3. descarga la caché de Mathlib (`lake exe cache get`, solo la primera vez);
4. compila con `lake build`;
5. imprime `#print axioms` de los teoremas principales y falla si aparece algún axioma distinto
   de los tres estándar (`propext`, `Classical.choice`, `Quot.sound`).

Las dependencias compiladas (`.lake/`, unos 7–8 GB) se guardan en el volumen Docker
`ienspg-lean-lake`, fuera del repositorio. Para liberar ese espacio: `./run.sh clean`.
Para experimentar dentro del contenedor: `./run.sh shell`.

## Versiones

- Lean: `leanprover/lean4:v4.36.0` (archivo `lean-toolchain`).
- Mathlib: etiqueta `v4.36.0` (commit `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`, fijado en
  `lake-manifest.json`).

## Qué no se verifica

- Punto 1: el teorema de Tales (paralelas cortadas por secantes) no se formaliza como geometría;
  se verifica la proporción que se obtiene con él.
- Punto 16: solo se formaliza la clasificación de los ocho ángulos por su posición, no la igualdad
  de medidas entre ángulos alternos (que requiere rectas paralelas).
- Pitágoras (punto 2) sí se verifica además como teorema geométrico de Mathlib, y la
  irracionalidad de $e$ (punto 23), que Mathlib no trae, se demuestra en `Taller/NumeroE.lean`.
- Las preguntas de interpretación (leer el diagrama de Venn, traducir el enunciado a una ecuación)
  las hace una persona; Lean verifica las ecuaciones que resultan.
