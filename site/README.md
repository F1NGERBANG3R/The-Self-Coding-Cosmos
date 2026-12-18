# site/ — Digital companion

Static, dependency-free pages. Regenerate content with `python3 scripts/build-site.py`, then serve locally:

```
cd site && python3 -m http.server 8000   # open http://localhost:8000
```

- `reader.html` / `reader.js` — chapter reader (TOC, search, prev/next, remembers position) over `chapters.json`.
- `glossary.html` / `glossary.js` / `glossary.json` — interactive glossary; terms are linked inline in the reader.
- `automaton.html` / `automaton.js` — elementary cellular automata (Rule 110, 30, 90…) and Conway's Game of Life.
- `quine.html` / `quine.js` — a working JavaScript quine with a self-check.
- `seo.json` — titles, description, and keywords.

Future ideas (not in scope): reader comments and community features, video, audio narration, a Möbius-strip/strange-loop visualization.
