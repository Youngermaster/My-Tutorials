# pdfLaTeX build image for the "Taller de recuperación" solutions (no local TeX needed).
# Based on the pattern of ~/GitHub/Youngermaster/CV/Dockerfile, but pdfLaTeX + Spanish + TikZ.
FROM ubuntu:24.04

ENV LANG=C.UTF-8
ENV DEBIAN_FRONTEND=noninteractive

# * texlive-latex-extra       -> tcolorbox, tabu, titlesec, cleveref, enumitem (pulls texlive-pictures: TikZ/pgf)
# * texlive-lang-spanish      -> babel-spanish (hyphenation, "Tabla", "Figura", ...)
# * texlive-science           -> siunitx
# * texlive-fonts-recommended, lmodern -> fonts
# * latexmk                   -> multi-pass compilation
# * poppler-utils             -> pdftoppm / pdfinfo to inspect the PDF
RUN apt-get update && \
    apt-get install --no-install-recommends -y \
        texlive-latex-extra \
        texlive-lang-spanish \
        texlive-science \
        texlive-fonts-recommended \
        lmodern \
        latexmk \
        poppler-utils \
        make && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /project

CMD ["bash", "-c", "latexmk -pdf -interaction=nonstopmode -halt-on-error main.tex"]
