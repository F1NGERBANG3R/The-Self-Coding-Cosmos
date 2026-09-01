# The-Self-Coding-Cosmos

## Build ebook artifacts locally

Requirements:
- `pandoc`
- TeX Live with `pdflatex` (or `xelatex`)

From repository root:

```bash
chmod +x scripts/build.sh
scripts/build.sh
```

Build outputs:
- `release/The-Self-Coding-Cosmos.epub`
- `release/The-Self-Coding-Cosmos.pdf`
- `release/MANUSCRIPT.md`

Optional:

```bash
COVER_IMAGE=cover/cover.jpg scripts/build.sh
PDF_ENGINE=xelatex scripts/build.sh
```

The manuscript order is controlled by `manifest.json`.
