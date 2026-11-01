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


Project Structure for 'The Self-Coding Cosmos'

Core Project Files

• The-Self-Coding-Cosmos/

• ├── README.md

• ├── README.txt

• ├── manifest.json

Manuscript Chapters

• ├── manuscript/

• │ ├── 00-title-page.md

• │ ├── 01-dedication.md

• │ ├── 02-epigraph.md

• │ ├── 03-authors-note.md

• │ ├── 04-introduction.md

• │ ├── book-01-awakening-of-the-code.md

• │ ├── book-02-descent-engine.md

• │ ├── ...

• │ └── book-16-final-gates.md

Proposal Documents

• ├── proposal/

• │ ├── subtitle-options.md

• │ ├── back-cover-copy.md

• │ ├── authors-note.md

• │ ├── chapter-pitch.md

• │ ├── publisher-synopsis.md

• │ └── full-proposal.md

Structural Planning

• ├── structure/

• │ ├── sixteen-book-architecture.md

• │ ├── final-arc-chapters-131-160.md

• │ └── chapter-template.md

Metadata and Copyright Information

• ├── metadata/

• │ ├── book-description.md

• │ ├── keywords.md

• │ ├── categories.md

• │ ├── copyright-page.md

• │ └── isbn-notes.md

Export Guides

• ├── export/

• │ ├── PDF-EXPORT-GUIDE.md

• │ ├── EPUB-EXPORT-GUIDE.md

• │ └── PRINT-EXPORT-GUIDE.md

Final Release Files

• └── release/

• ├── The-Self-Coding-Cosmos_Proposal.pdf

• ├── The-Self-Coding-Cosmos_Manuscript.pdf

• ├── The-Self-Coding-Cosmos.epub

• └── The-Self-Coding-Cosmos_README.txt


index.html 
https://theselfcodingcosmos.grok.me