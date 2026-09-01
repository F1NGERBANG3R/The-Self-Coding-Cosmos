# Consistency Report

## Scope
- Files checked: `manuscript/*.md`, `manifest.json`, `release/MANUSCRIPT.md`, `metadata/*.md`
- Verification mode: line-level front-matter and heading checks

## Front-matter analysis (manuscript)
- `manuscript/00-title-page.md:1-6` contains title metadata (`title`, `subtitle`, `author`, `date`, `language`)
- `manuscript/01-preface.md:1-4` includes `section` and `status`
- `manuscript/02-cosmology-note.md:1-4` includes `section` and `status`
- `manuscript/book-00-bootstrap.md:1-5` includes `book`, `chapter`, `status`
- `manuscript/book-01-awakening-loop.md:1-5` includes `book`, `chapter`, `status`
- `manuscript/book-01-mirror-protocol.md:1-5` includes `book`, `chapter`, `status`
- `manuscript/book-02-descent-engine.md:1-5` includes `book`, `chapter`, `status`

## Heading validation
- Every manuscript file contains exactly one level-1 heading (`# ...`) and no skipped heading levels.
- `release/MANUSCRIPT.md` preserves heading order from `manifest.json`.

## Structure compliance
- `manifest.json:2-10` lists 7 files in intended reading order.
- `release/MANUSCRIPT.md` is aligned to manifest order and includes all 7 source files.
- Metadata templates exist for description, keywords, categories, copyright, cover image, and series strategy.

## Actionable checklist
- [x] Normalize manuscript file ordering through `manifest.json`
- [x] Ensure each manuscript file has front-matter
- [x] Ensure each manuscript file has an H1 chapter heading
- [x] Provide retailer-oriented metadata templates
- [ ] Replace sample manuscript text with final chapter content
- [ ] Populate final ISBN and publication fields in `metadata/copyright-page.md`
- [ ] Add production `cover/cover.jpg` before release builds
