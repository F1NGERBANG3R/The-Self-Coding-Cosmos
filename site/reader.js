// Static reader: renders site/chapters.json (built by scripts/build-site.py).
(function () {
  const toc = document.getElementById('toc'), art = document.getElementById('chapter');
  let flat = [];
  const esc = s => s.replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;');
  function inline(s) {
    return esc(s).replace(/\*\*(.+?)\*\*/g, '<strong>$1</strong>').replace(/\*(.+?)\*/g, '<em>$1</em>')
      .replace(/`(.+?)`/g, '<code>$1</code>');
  }
  function md(text) {
    text = text.replace(/^\s*---\s*\n[\s\S]*?\n---\s*(\n|$)/, ""); // defensive: drop YAML front matter
    return text.split(/\n{2,}/).map(b => {
      b = b.trim(); if (!b) return '';
      const h = b.match(/^(#{1,4})\s+(.*)/); if (h) return `<h${h[1].length + 1}>${inline(h[2])}</h${h[1].length + 1}>`;
      if (/^-{3,}$/.test(b)) return '<hr>';
      return `<p>${inline(b).replace(/\n/g, '<br>')}</p>`;
    }).join('\n');
  }
  function show(i) {
    i = Math.max(0, Math.min(flat.length - 1, i));
    const c = flat[i];
    art.innerHTML = `<p><em>${esc(c.book)}</em></p><h2>${esc(c.title)}</h2>` + md(c.markdown);
    if (window.Glossary) Glossary.annotate(art);
    document.querySelectorAll('#toc a').forEach(a => a.classList.toggle('active', +a.dataset.i === i));
    document.getElementById('prev').onclick = e => { e.preventDefault(); go(i - 1); };
    document.getElementById('next').onclick = e => { e.preventDefault(); go(i + 1); };
    document.title = `${c.title} — The Self-Coding Cosmos`; window.scrollTo(0, 0);
    try { localStorage.setItem('scc-pos', i); } catch (e) {}
  }
  function go(i) { location.hash = 'c' + i; }
  window.addEventListener('hashchange', () => show(parseInt(location.hash.slice(2)) || 0));
  fetch('chapters.json').then(r => r.json()).then(data => {
    data.books.forEach(b => {
      const d = document.createElement('details'); d.innerHTML = `<summary>${esc(b.title)}</summary>`;
      b.chapters.forEach(c => {
        const i = flat.length; flat.push({ book: b.title, title: c.title, markdown: c.markdown });
        const a = document.createElement('a'); a.href = '#c' + i; a.dataset.i = i; a.textContent = c.title; d.appendChild(a);
      });
      toc.appendChild(d);
    });
    document.getElementById('search').addEventListener('input', e => {
      const q = e.target.value.toLowerCase();
      document.querySelectorAll('#toc a').forEach(a => {
        const c = flat[a.dataset.i];
        a.style.display = !q || (c.title + ' ' + c.markdown).toLowerCase().includes(q) ? '' : 'none';
      });
      document.querySelectorAll('#toc details').forEach(d => d.open = !!q);
    });
    let start = location.hash ? parseInt(location.hash.slice(2)) : parseInt(localStorage.getItem('scc-pos') || '0');
    show(isNaN(start) ? 0 : start);
  }).catch(() => { art.innerHTML = '<p>Could not load chapters.json. Serve this folder over HTTP (e.g. <code>python3 -m http.server</code> in site/).</p>'; });
})();
