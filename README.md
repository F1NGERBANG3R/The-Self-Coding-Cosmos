# The-Self-Coding-Cosmos

## Build ebook artifacts locally

Requirements:
- `pandoc`
- TeX Live with `pdflatex`

From repository root:

```bash
chmod +x scripts/build.sh
scripts/build.sh
```

Build outputs:
- `release/MANUSCRIPT.md`
- `release/The-Self-Coding-Cosmos.epub`
- `release/The-Self-Coding-Cosmos.pdf`

The build script assembles `manuscript/*.md` in `manifest.json` order when that file is present, otherwise it falls back to alphabetical manuscript file order.
