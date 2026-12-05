# Lean 4 + Mathlib en Docker (nada se instala en el equipo anfitrión).
# El toolchain de Lean (elan) queda dentro de la imagen; las dependencias compiladas
# (.lake, varios GB) viven en el volumen Docker "ienspg-lean-lake" (ver run.sh).
FROM ubuntu:24.04

ENV LANG=C.UTF-8
ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && \
    apt-get install --no-install-recommends -y curl git ca-certificates && \
    rm -rf /var/lib/apt/lists/*

# Debe coincidir con ./lean-toolchain (y con el lean-toolchain de la etiqueta de Mathlib).
ARG LEAN_TOOLCHAIN=leanprover/lean4:v4.36.0

ENV ELAN_HOME=/opt/elan
ENV PATH=/opt/elan/bin:$PATH
RUN curl -sSfL https://raw.githubusercontent.com/leanprover/elan/master/elan-init.sh -o /tmp/elan-init.sh && \
    sh /tmp/elan-init.sh -y --no-modify-path --default-toolchain "${LEAN_TOOLCHAIN}" && \
    rm /tmp/elan-init.sh && \
    lean --version && lake --version

# git se queja de directorios montados con otro dueño
RUN git config --system --add safe.directory '*'

WORKDIR /work
CMD ["lake", "build"]
