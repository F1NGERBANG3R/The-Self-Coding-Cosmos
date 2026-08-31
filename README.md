# README updates: build instructions

This repository contains The Self-Coding Cosmos — a 16-book manuscript package.

Automated EPUB/PDF build
------------------------
A GitHub Actions workflow (ci/ebook-build) is included to build EPUB and PDF artifacts automatically when manuscript or metadata files change.

Local build instructions

1. Install dependencies
   - pandoc
   - TeX Live (pdflatex)
   - jq (optional, used by scripts if manifest.json exists)

2. From the repository root:

   chmod +x scripts/build.sh
   scripts/build.sh

3. Outputs will be created in the release/ directory:
   - The-Self-Coding-Cosmos.epub
   - The-Self-Coding-Cosmos.pdf

Notes

- The build script reads manifest.json (if present) to determine manuscript order. If no manifest is present, files are concatenated alphabetically.
- Metadata files in metadata/*.md are passed to pandoc as metadata.
- To add a cover image include a metadata file with 'cover: path/to/cover.jpg' or add --epub-cover-image to the pandoc command in scripts/build.sh
