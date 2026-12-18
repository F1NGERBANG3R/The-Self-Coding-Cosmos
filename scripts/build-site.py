#!/usr/bin/env python3
"""Generate site/chapters.json from manifest.json + manuscript/*.md for the static reader."""
import json, pathlib, re
root = pathlib.Path(__file__).resolve().parent.parent
files = json.loads((root / "manifest.json").read_text())["manuscript"]
books = []
for f in files:
    text = (root / f).read_text(encoding="utf-8")
    fm = {}
    fmm = re.match(r"\A---\s*\n(.*?)\n---\s*\n?", text, re.S)
    if fmm:  # strip YAML front matter; keep simple key: value pairs
        for line in fmm.group(1).splitlines():
            k, _, v = line.partition(":")
            if v.strip(): fm[k.strip()] = v.strip().strip('"\'')
        text = text[fmm.end():]
    if fm.get("title") and not re.search(r"(?m)^# ", text):
        lines = [f"# {fm['title']}", ""]
        if fm.get("subtitle"): lines += [f"*{fm['subtitle']}*", ""]
        if fm.get("author"): lines += [f"by {fm['author']}", ""]
        text = "\n".join(lines) + text
        title_page = True
    else:
        title_page = False
    m = re.search(r"(?m)^# (.+)$", text)
    title = m.group(1).strip() if m else pathlib.Path(f).stem
    chapters = []
    parts = re.split(r"(?m)^## ", text)
    head = re.sub(r"(?m)^# .+$", "", parts[0]).strip()
    if title_page:
        head = "\n\n".join(x for x in [fm.get("subtitle") and f"*{fm['subtitle']}*", fm.get("author") and f"by {fm['author']}"] if x)
        title = "Title Page"
    if head:
        chapters.append({"title": fm.get("title", title) if title_page else title, "markdown": head})
    for p in parts[1:]:
        t, _, body = p.partition("\n")
        chapters.append({"title": t.strip(), "markdown": body.strip()})
    books.append({"id": pathlib.Path(f).stem, "title": title, "chapters": chapters})
(root / "site" / "chapters.json").write_text(json.dumps({"books": books}, ensure_ascii=False, indent=1), encoding="utf-8")
print(f"wrote site/chapters.json: {len(books)} sections, {sum(len(b['chapters']) for b in books)} chapters")
