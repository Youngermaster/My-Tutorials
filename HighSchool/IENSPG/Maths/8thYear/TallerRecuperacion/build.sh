#!/usr/bin/env bash
#
# Compile with pdfLaTeX inside Docker (no local TeX needed).
#
# Usage:
#   ./build.sh                         # build main.pdf (whole document)
#   ./build.sh png                     # build main.pdf and render pages to build/pages/page-NN.png
#   ./build.sh check <tag> <files...>  # compile ONLY the given Puntos/*.tex files into
#                                      #   build/<tag>/check.pdf (+ PNG pages in build/<tag>/)
#                                      #   e.g. ./build.sh check A 01-tales 02-pitagoras-letra-n
#                                      #   Safe to run in parallel with different tags.
#   ./build.sh clean                   # remove auxiliary files and build/
#
set -euo pipefail

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
IMAGE="ienspg-latex"
LATEXMK="latexmk -pdf -interaction=nonstopmode -halt-on-error -file-line-error"

docker image inspect "${IMAGE}" >/dev/null 2>&1 || docker build -q -t "${IMAGE}" "${DIR}" >/dev/null

run() { docker run --rm -v "${DIR}":/project "${IMAGE}" bash -c "$1"; }

warnings() { # $1 = log file (host path)
  echo ">> Warnings in $(basename "$1"):"
  grep -nE "Overfull|Underfull|undefined|Undefined|multiply defined|Missing character" "$1" || echo "   (none)"
}

case "${1:-pdf}" in
  clean)
    run "latexmk -C main.tex; rm -rf build" ;;
  png)
    run "${LATEXMK} main.tex >/dev/null && rm -rf build/pages && mkdir -p build/pages && \
         pdftoppm -r 80 -png main.pdf build/pages/page"
    warnings "${DIR}/main.log"
    ls -1 "${DIR}/build/pages" ;;
  check)
    tag="${2:?tag required}"; shift 2
    out="build/${tag}"
    mkdir -p "${DIR}/${out}"
    {
      echo '\documentclass[a4paper, table, 11pt]{article}'
      echo '\input{General/Preamble}'
      echo '\input{General/Settings}'
      echo '\begin{document}'
      for f in "$@"; do f="${f%.tex}"; f="${f#Puntos/}"; echo "\\input{Puntos/${f}}"; done
      echo '\end{document}'
    } > "${DIR}/${out}/check.tex"
    run "${LATEXMK} -outdir=${out} ${out}/check.tex >/dev/null 2>&1; status=\$?; \
         if [ \$status -ne 0 ]; then grep -nE -A3 '^(/project/|\./|!)|Error' ${out}/check.log | head -40; exit \$status; fi; \
         rm -f ${out}/page-*.png; pdftoppm -r 90 -png ${out}/check.pdf ${out}/page"
    warnings "${DIR}/${out}/check.log"
    echo ">> PDF: ${DIR}/${out}/check.pdf"
    ls -1 "${DIR}/${out}"/page-*.png ;;
  *)
    run "${LATEXMK} main.tex"
    warnings "${DIR}/main.log"
    echo ">> main.pdf: ${DIR}/main.pdf" ;;
esac
