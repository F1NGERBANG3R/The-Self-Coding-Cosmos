#!/usr/bin/env bash
set -euo pipefail

# Build script for The-Self-Coding-Cosmos
# Concatenates manuscript files and runs Pandoc to create EPUB and PDF.

REPO_ROOT=$(dirname "$0")/..
cd "$REPO_ROOT"

MANUSCRIPT_DIR=manuscript
EXPORT_DIR=release
METADATA_DIR=metadata
MANIFEST=manifest.json
OUTPUT_MD=$EXPORT_DIR/MANUSCRIPT.md
EPUB_OUT=$EXPORT_DIR/The-Self-Coding-Cosmos.epub
PDF_OUT=$EXPORT_DIR/The-Self-Coding-Cosmos.pdf

mkdir -p "$EXPORT_DIR"

# Build ordered list from manifest.json if present, otherwise sort by filename
if [ -f "$MANIFEST" ]; then
  jq -r '.manuscript[]' "$MANIFEST" 2>/dev/null > /tmp/manifest_list.txt || true
fi

> "$OUTPUT_MD"

if [ -s /tmp/manifest_list.txt ]; then
  while IFS= read -r f; do
    if [ -f "$MANUSCRIPT_DIR/$f" ]; then
      echo "\n\n<!-- FILE: $f -->\n\n" >> "$OUTPUT_MD"
      cat "$MANUSCRIPT_DIR/$f" >> "$OUTPUT_MD"
    else
      echo "Warning: $MANUSCRIPT_DIR/$f listed in manifest but not found" >&2
    fi
  done < /tmp/manifest_list.txt
else
  for f in $(ls "$MANUSCRIPT_DIR" | sort); do
    echo "\n\n<!-- FILE: $f -->\n\n" >> "$OUTPUT_MD"
    cat "$MANUSCRIPT_DIR/$f" >> "$OUTPUT_MD"
  done
fi

# Collect metadata for pandoc
META_OPTS=()
if [ -d "$METADATA_DIR" ]; then
  for m in "$METADATA_DIR"/*.md; do
    [ -e "$m" ] || continue
    key=$(basename "$m" .md)
    META_OPTS+=(--metadata-file="$m")
  done
fi

# Build EPUB
pandoc "${OUTPUT_MD}" -o "$EPUB_OUT" "${META_OPTS[@]}" --toc --toc-depth=2

# Build PDF using pdflatex
pandoc "${OUTPUT_MD}" -o "$PDF_OUT" "${META_OPTS[@]}" --pdf-engine=pdflatex --toc --toc-depth=2

ls -lh "$EPUB_OUT" "$PDF_OUT" || true
