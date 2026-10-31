#!/usr/bin/env python3
"""Generate site/chapters.json from manifest.json + manuscript/*.md for the static reader."""
import json, pathlib, re
root = pathlib.Path(__file__).resolve().parent.parent
files = json.loads((root / "manifest.json").read_text())["manuscript"]
books = []
for f in files:
    text = (root / f).read_text(encoding="utf-8")
    m = re.search(r"(?m)^# (.+)$", text)
    title = m.group(1).strip() if m else pathlib.Path(f).stem
    chapters = []
    parts = re.split(r"(?m)^## ", text)
    head = re.sub(r"(?m)^# .+$", "", parts[0]).strip()
    if head:
        chapters.append({"title": title, "markdown": head})
    for p in parts[1:]:
        t, _, body = p.partition("\n")
        chapters.append({"title": t.strip(), "markdown": body.strip()})
    books.append({"id": pathlib.Path(f).stem, "title": title, "chapters": chapters})
(root / "site" / "chapters.json").write_text(json.dumps({"books": books}, ensure_ascii=False, indent=1), encoding="utf-8")
print(f"wrote site/chapters.json: {len(books)} sections, {sum(len(b['chapters']) for b in books)} chapters")
