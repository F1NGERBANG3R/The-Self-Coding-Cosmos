#!/usr/bin/env bash
set -euo pipefail

# Enhanced build script for The-Self-Coding-Cosmos
# Concatenates manuscript files and runs Pandoc to create EPUB and PDF.
# Supports optional cover image and xelatex for advanced PDF rendering.

REPO_ROOT=$(dirname "$0")/..
cd "$REPO_ROOT"

MANUSCRIPT_DIR=manuscript
EXPORT_DIR=release
METADATA_DIR=metadata
MANIFEST=manifest.json
OUTPUT_MD=$EXPORT_DIR/MANUSCRIPT.md
EPUB_OUT=$EXPORT_DIR/The-Self-Coding-Cosmos.epub
PDF_OUT=$EXPORT_DIR/The-Self-Coding-Cosmos.pdf

# Optional cover image path (set to empty string if no cover)
COVER_IMAGE="${COVER_IMAGE:-cover/cover.jpg}"

# PDF engine: pdflatex or xelatex (xelatex supports custom fonts)
PDF_ENGINE="${PDF_ENGINE:-pdflatex}"

mkdir -p "$EXPORT_DIR"

# Build ordered list from manifest.json if present, otherwise sort by filename
if [ -f "$MANIFEST" ]; then
  jq -r '.manuscript[]' "$MANIFEST" 2>/dev/null > /tmp/manifest_list.txt || true
fi

> "$OUTPUT_MD"

# Add front matter / title info if available
if [ -f "metadata/front-matter.md" ]; then
  cat "metadata/front-matter.md" >> "$OUTPUT_MD"
  echo "" >> "$OUTPUT_MD"
fi

# Concatenate manuscript files
if [ -s /tmp/manifest_list.txt ]; then
  while IFS= read -r f; do
    if [ -f "$MANUSCRIPT_DIR/$f" ]; then
      echo "" >> "$OUTPUT_MD"
      echo "<!-- FILE: $f -->" >> "$OUTPUT_MD"
      echo "" >> "$OUTPUT_MD"
      cat "$MANUSCRIPT_DIR/$f" >> "$OUTPUT_MD"
    else
      echo "Warning: $MANUSCRIPT_DIR/$f listed in manifest but not found" >&2
    fi
  done < /tmp/manifest_list.txt
else
  for f in $(ls "$MANUSCRIPT_DIR" 2>/dev/null | sort); do
    echo "" >> "$OUTPUT_MD"
    echo "<!-- FILE: $f -->" >> "$OUTPUT_MD"
    echo "" >> "$OUTPUT_MD"
    cat "$MANUSCRIPT_DIR/$f" >> "$OUTPUT_MD"
  done
fi

# Add back matter if available
if [ -f "metadata/back-matter.md" ]; then
  echo "" >> "$OUTPUT_MD"
  cat "metadata/back-matter.md" >> "$OUTPUT_MD"
fi

# Collect metadata for pandoc
META_OPTS=()
if [ -d "$METADATA_DIR" ]; then
  for m in "$METADATA_DIR"/*.md; do
    [ -e "$m" ] || continue
    # Skip back-matter and front-matter (handled separately)
    case "$(basename "$m")" in
      back-matter.md|front-matter.md|cover-image.md) continue ;;
    esac
    META_OPTS+=(--metadata-file="$m")
  done
fi

# Build EPUB
echo "Building EPUB..."
EPUB_OPTS=("${META_OPTS[@]}")

# Add cover image if it exists
if [ -n "$COVER_IMAGE" ] && [ -f "$COVER_IMAGE" ]; then
  EPUB_OPTS+=(--epub-cover-image="$COVER_IMAGE")
  echo "  → Cover image: $COVER_IMAGE"
fi

pandoc "${OUTPUT_MD}" -o "$EPUB_OUT" "${EPUB_OPTS[@]}" --toc --toc-depth=2 -f markdown -t epub3
echo "  ✓ Created: $EPUB_OUT"

# Build PDF using specified engine
echo "Building PDF (engine: $PDF_ENGINE)..."
PDF_OPTS=("${META_OPTS[@]}")
pandoc "${OUTPUT_MD}" -o "$PDF_OUT" "${PDF_OPTS[@]}" --pdf-engine="$PDF_ENGINE" --toc --toc-depth=2 -f markdown -t pdf
echo "  ✓ Created: $PDF_OUT"

# Display file sizes
echo ""
echo "Build complete. Artifacts:"
ls -lh "$EPUB_OUT" "$PDF_OUT" 2>/dev/null || true
