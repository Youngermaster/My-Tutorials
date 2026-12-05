#!/usr/bin/env bash
#
# Verificación formal del taller en Lean 4 + Mathlib, todo dentro de Docker.
#
#   ./run.sh          construye la imagen (si hace falta), descarga la caché de Mathlib,
#                     compila (lake build), revisa que no haya sorry/admit/axiom y
#                     muestra #print axioms de todos los teoremas.
#   ./run.sh shell    abre una terminal dentro del contenedor (para experimentar).
#   ./run.sh clean    borra el volumen Docker con las dependencias compiladas (.lake).
#
set -euo pipefail

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
IMAGE="ienspg-lean"
VOLUME="ienspg-lean-lake"   # aquí vive .lake/ (Mathlib compilado, ~7 GB), fuera del repositorio
LOGS="$(mktemp -d)"
trap 'rm -rf "${LOGS}"' EXIT

run() { docker run --rm -v "${DIR}":/work -v "${VOLUME}":/work/.lake -w /work "${IMAGE}" bash -c "$1"; }
image() { docker image inspect "${IMAGE}" >/dev/null 2>&1 || docker build -t "${IMAGE}" "${DIR}"; }

case "${1:-verify}" in
  clean)  docker volume rm "${VOLUME}"; exit 0 ;;
  shell)  image
          docker run --rm -it -v "${DIR}":/work -v "${VOLUME}":/work/.lake -w /work "${IMAGE}" bash
          exit 0 ;;
  verify) ;;
  *) echo "uso: $0 [verify|shell|clean]" >&2; exit 2 ;;
esac

echo ">> [1/5] Imagen Docker ${IMAGE}"
image

echo ">> [2/5] Las fuentes no contienen sorry / admit / axiom"
SOURCES=("${DIR}/Taller.lean" "${DIR}"/Taller/*.lean)
if grep -nwE 'sorry|admit|axiom' "${SOURCES[@]}"; then
  echo "!! Se encontraron sorry/admit/axiom en las fuentes (ver arriba)." >&2
  exit 1
fi
echo "   OK (ninguno)"

echo ">> [3/5] Caché de Mathlib (lake exe cache get; idempotente)"
run "lake exe cache get 2>&1 | tr '\r' '\n' | grep -vE '^(Downloaded|Decompressing|Unpacking)' | tail -n 4"

echo ">> [4/5] lake build"
run "lake build 2>&1" > "${LOGS}/build.log" || { cat "${LOGS}/build.log"; echo "!! lake build falló." >&2; exit 1; }
grep -vE '^(✔|trace:)' "${LOGS}/build.log" || true
if grep -nE "sorry|^warning|^error|⚠|✖" "${LOGS}/build.log"; then
  echo "!! lake build mostró advertencias, errores o sorry (ver arriba)." >&2
  exit 1
fi

echo ">> [5/5] #print axioms de cada teorema"
# Todo teorema de Taller/*.lean debe aparecer en Axiomas.lean
missing=$(grep -ohE '^theorem [A-Za-z0-9_]+' "${DIR}"/Taller/*.lean | awk '{print $2}' \
          | while read -r t; do grep -qE "^#print axioms ${t}\$" "${DIR}/Axiomas.lean" || echo "${t}"; done)
if [ -n "${missing}" ]; then
  echo "!! Teoremas sin #print axioms en Axiomas.lean: ${missing}" >&2
  exit 1
fi
run "lake env lean Axiomas.lean 2>&1" > "${LOGS}/axioms.log" || { cat "${LOGS}/axioms.log"; exit 1; }
cat "${LOGS}/axioms.log"
if grep -nE 'error|sorryAx' "${LOGS}/axioms.log"; then
  echo "!! Error al imprimir los axiomas." >&2
  exit 1
fi
# Solo se permiten los tres axiomas estándar de Lean/Mathlib.
bad=$(tr '\n' ' ' < "${LOGS}/axioms.log" | grep -oE 'depends on axioms: \[[^]]*\]' \
      | sed -E 's/.*\[(.*)\]/\1/' | tr ',' '\n' | tr -d ' ' | grep -v '^$' \
      | grep -vxE 'propext|Classical\.choice|Quot\.sound' | sort -u || true)
if [ -n "${bad}" ]; then
  echo "!! Axiomas NO estándar: ${bad}" >&2
  exit 1
fi
expected=$(grep -cE '^#print axioms ' "${DIR}/Axiomas.lean")
got=$(grep -oE "depends on axioms|does not depend on any axioms" "${LOGS}/axioms.log" | wc -l | tr -d ' ')
if [ "${got}" != "${expected}" ]; then
  echo "!! Se esperaban ${expected} teoremas en la salida de #print axioms y hay ${got}." >&2
  exit 1
fi
echo ">> OK: lake build limpio y ${got} teoremas revisados; solo usan propext, Classical.choice y Quot.sound."
