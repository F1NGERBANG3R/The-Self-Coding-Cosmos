#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
MANUSCRIPT_DIR="${REPO_ROOT}/manuscript"
METADATA_DIR="${REPO_ROOT}/metadata"
RELEASE_DIR="${REPO_ROOT}/release"
MANIFEST_PATH="${REPO_ROOT}/manifest.json"
COMPILED_MANUSCRIPT="${RELEASE_DIR}/MANUSCRIPT.md"
OUTPUT_BASENAME="The-Self-Coding-Cosmos"
PDF_ENGINE="${PDF_ENGINE:-pdflatex}"
SKIP_PDF="${SKIP_PDF:-0}"  # set SKIP_PDF=1 to build EPUB/HTML without TeX
COVER_IMAGE="${COVER_IMAGE:-}"

mkdir -p "${RELEASE_DIR}"

if ! command -v pandoc >/dev/null 2>&1; then
  echo "Error: pandoc is required." >&2
  exit 1
fi

if [[ "${PDF_ENGINE}" != "pdflatex" && "${PDF_ENGINE}" != "xelatex" ]]; then
  echo "Error: PDF_ENGINE must be pdflatex or xelatex (got ${PDF_ENGINE})." >&2
  exit 1
fi

if [[ "${SKIP_PDF}" != "1" ]] && ! command -v "${PDF_ENGINE}" >/dev/null 2>&1; then
  echo "Error: ${PDF_ENGINE} is required for PDF generation." >&2
  exit 1
fi

if [[ ! -d "${MANUSCRIPT_DIR}" ]]; then
  echo "Error: manuscript/ directory not found." >&2
  exit 1
fi

mapfile -t manuscript_files < <(
  if [[ -f "${MANIFEST_PATH}" ]]; then
    python3 - "${MANIFEST_PATH}" <<'PY'
import json
import pathlib
import sys

manifest_path = pathlib.Path(sys.argv[1])
data = json.loads(manifest_path.read_text(encoding="utf-8"))
for item in data.get("manuscript", []):
    print(item)
PY
  fi
)

if [[ ${#manuscript_files[@]} -eq 0 ]]; then
  mapfile -t manuscript_files < <(find "${MANUSCRIPT_DIR}" -maxdepth 1 -type f -name "*.md" | sort)
fi

if [[ ${#manuscript_files[@]} -eq 0 ]]; then
  echo "Error: no manuscript markdown files were found." >&2
  exit 1
fi

> "${COMPILED_MANUSCRIPT}"
for manuscript_file in "${manuscript_files[@]}"; do
  if [[ "${manuscript_file}" != /* ]]; then
    manuscript_file="${REPO_ROOT}/${manuscript_file}"
  fi
  if [[ ! -f "${manuscript_file}" ]]; then
    echo "Error: manuscript file not found: ${manuscript_file}" >&2
    exit 1
  fi
  cat "${manuscript_file}" >> "${COMPILED_MANUSCRIPT}"
  printf "\n\n" >> "${COMPILED_MANUSCRIPT}"
done

pandoc_args=(--toc --toc-depth=2)
if [[ -d "${METADATA_DIR}" ]]; then
  while IFS= read -r metadata_file; do
    pandoc_args+=(--metadata-file "${metadata_file}")
  done < <(find "${METADATA_DIR}" -maxdepth 1 -type f -name "*.md" | sort)
fi

epub_args=()
if [[ -n "${COVER_IMAGE}" ]]; then
  if [[ ! -f "${COVER_IMAGE}" ]]; then
    echo "Error: COVER_IMAGE is set but file was not found: ${COVER_IMAGE}" >&2
    exit 1
  fi
  epub_args+=(--epub-cover-image "${COVER_IMAGE}")
  pandoc_args+=(--metadata "cover-image=${COVER_IMAGE}")
  echo "Using cover image: ${COVER_IMAGE}"
fi

echo "Building EPUB and PDF with ${PDF_ENGINE}..."

pandoc "${COMPILED_MANUSCRIPT}" \
  -o "${RELEASE_DIR}/${OUTPUT_BASENAME}.epub" \
  "${epub_args[@]}" \
  "${pandoc_args[@]}"

pandoc "${COMPILED_MANUSCRIPT}" \
  -o "${RELEASE_DIR}/${OUTPUT_BASENAME}.html" \
  --standalone --metadata title="The Self-Coding Cosmos" \
  "${pandoc_args[@]}"

if [[ "${SKIP_PDF}" != "1" ]]; then
  pandoc "${COMPILED_MANUSCRIPT}" \
    -o "${RELEASE_DIR}/${OUTPUT_BASENAME}.pdf" \
    --pdf-engine="${PDF_ENGINE}" \
    "${pandoc_args[@]}"
else
  echo "SKIP_PDF=1: skipping PDF."
fi

echo "Build complete:"
echo "  - ${RELEASE_DIR}/${OUTPUT_BASENAME}.epub"
echo "  - ${RELEASE_DIR}/${OUTPUT_BASENAME}.html"
[[ "${SKIP_PDF}" != "1" ]] && echo "  - ${RELEASE_DIR}/${OUTPUT_BASENAME}.pdf"
true
echo "  - ${COMPILED_MANUSCRIPT}"
