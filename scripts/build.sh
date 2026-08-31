#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
MANUSCRIPT_DIR="${REPO_ROOT}/manuscript"
METADATA_DIR="${REPO_ROOT}/metadata"
RELEASE_DIR="${REPO_ROOT}/release"
MANIFEST_PATH="${REPO_ROOT}/manifest.json"
COMPILED_MANUSCRIPT="${RELEASE_DIR}/MANUSCRIPT.md"
OUTPUT_BASENAME="The-Self-Coding-Cosmos"

mkdir -p "${RELEASE_DIR}"

if ! command -v pandoc >/dev/null 2>&1; then
  echo "Error: pandoc is required." >&2
  exit 1
fi

if ! command -v pdflatex >/dev/null 2>&1; then
  echo "Error: pdflatex is required." >&2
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

pandoc "${COMPILED_MANUSCRIPT}" \
  -o "${RELEASE_DIR}/${OUTPUT_BASENAME}.epub" \
  "${pandoc_args[@]}"

pandoc "${COMPILED_MANUSCRIPT}" \
  -o "${RELEASE_DIR}/${OUTPUT_BASENAME}.pdf" \
  --pdf-engine=pdflatex \
  "${pandoc_args[@]}"

echo "Build complete:"
echo "  - ${RELEASE_DIR}/${OUTPUT_BASENAME}.epub"
echo "  - ${RELEASE_DIR}/${OUTPUT_BASENAME}.pdf"
