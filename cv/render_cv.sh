#!/usr/bin/env bash
# Build both CV versions and copy the PDFs into assets/pdf:
#   main.tex   -> assets/pdf/Jiahuan_s_CV.pdf       (academic CV)
#   resume.tex -> assets/pdf/Jiahuan_Liu_Resume.pdf (industry resume)
set -euo pipefail

CV_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SITE_ROOT="$(cd "$CV_DIR/.." && pwd)"
PDF_DIR="$SITE_ROOT/assets/pdf"

# "<tex file>:<pdf name without extension>"
TARGETS=(
  "main.tex:Jiahuan_s_CV"
  "resume.tex:Jiahuan_Liu_Resume"
)

cd "$CV_DIR"
mkdir -p "$PDF_DIR"

build_one() {
  local tex_file="$1" job="$2"
  local pdf_tmp="$job.pdf"

  if [[ ! -f "$tex_file" ]]; then
    echo "Error: missing $CV_DIR/$tex_file" >&2
    exit 1
  fi

  if command -v latexmk >/dev/null 2>&1; then
    echo "Building $tex_file with latexmk..."
    latexmk -pdf \
      -interaction=nonstopmode \
      -halt-on-error \
      -file-line-error \
      -jobname="$job" \
      "$tex_file"
  else
    local engine=""
    if command -v xelatex >/dev/null 2>&1; then
      engine="xelatex"
    elif command -v lualatex >/dev/null 2>&1; then
      engine="lualatex"
    elif command -v pdflatex >/dev/null 2>&1; then
      engine="pdflatex"
    fi

    if [[ -z "$engine" ]]; then
      echo "Error: no TeX compiler found (latexmk/xelatex/lualatex/pdflatex)." >&2
      exit 1
    fi

    echo "Building $tex_file with $engine..."
    "$engine" -interaction=nonstopmode -halt-on-error -file-line-error -jobname="$job" "$tex_file"
    if command -v biber >/dev/null 2>&1; then
      biber "$job" || true
    fi
    "$engine" -interaction=nonstopmode -halt-on-error -file-line-error -jobname="$job" "$tex_file"
    "$engine" -interaction=nonstopmode -halt-on-error -file-line-error -jobname="$job" "$tex_file"
  fi

  if [[ ! -f "$pdf_tmp" ]]; then
    echo "Error: expected output $CV_DIR/$pdf_tmp not found." >&2
    exit 1
  fi

  cp -f "$pdf_tmp" "$PDF_DIR/$pdf_tmp"

  if command -v latexmk >/dev/null 2>&1; then
    latexmk -c -jobname="$job" "$tex_file" >/dev/null 2>&1 || true
  fi
  rm -f "$job.bbl" "$job.run.xml" comment.cut
  rm -f "$pdf_tmp"

  echo "Done: $PDF_DIR/$pdf_tmp"
}

for target in "${TARGETS[@]}"; do
  build_one "${target%%:*}" "${target##*:}"
done
