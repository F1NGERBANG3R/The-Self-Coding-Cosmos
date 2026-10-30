# The Self-Coding Cosmos

*When the Universe Learns to Write Itself*

A sixteen-book, 160-chapter work of speculative cosmology: the universe is not a simulation — it is a program that writes itself. Four movements (Ignition, Embodiment, The Hidden, The Gates), four books each, ten chapters per book.

Live reader site: https://theselfcodingcosmos.grok.me

## Repository layout

| Path | Contents |
|------|----------|
| `manuscript/` | Front matter (`00-title-page` … `04-introduction`) and the 16 books (`book-01-awakening-of-the-code.md` … `book-16-final-gates.md`) |
| `structure/master-outline.md` | Full architecture: movements, books, 160 chapter titles and site slugs |
| `proposal/` | Back-cover copy, synopsis, comparable titles, subtitle options, chapter pitch, categories & keywords |
| `metadata/copyright-page.md` | Copyright/ISBN placeholders (fed to pandoc as metadata) |
| `cover/cover.jpg` | Cover image used by the EPUB build |
| `assets/` | Site artwork: hero, lattice, descent, gates, og |
| `manifest.json` | Manuscript build order |
| `scripts/build.sh` | Pandoc build script |
| `.github/workflows/ebook-build.yml` | CI: builds EPUB/PDF on push/PR, attaches them to published releases |
| `export/` | Export notes and consistency report |
| `release/MANUSCRIPT.md` | Last compiled manuscript (EPUB/PDF are build outputs, not committed) |
| `archive/` | Earlier sci-fi novel-style stubs, metadata and back-cover copy, kept for reference |

## Build locally

Requirements: `pandoc`, plus TeX Live with `xelatex` (recommended) or `pdflatex`.

```bash
chmod +x scripts/build.sh
COVER_IMAGE=cover/cover.jpg PDF_ENGINE=xelatex scripts/build.sh
```

Outputs: `release/The-Self-Coding-Cosmos.epub`, `release/The-Self-Coding-Cosmos.pdf`, `release/MANUSCRIPT.md`. Order is controlled by `manifest.json`.

## Status

All 160 chapters exist in draft (~19.5k words; Book I is the fullest at ~2k words, most later chapters ~100 words). Author bio and final ISBN/publication details are still to come.
