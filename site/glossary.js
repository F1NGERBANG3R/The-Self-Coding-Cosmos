// Glossary: loads glossary.json; annotates terms in reader text; renders glossary page.
window.Glossary = (function () {
  let terms = null;
  const ready = fetch('glossary.json').then(r => r.json()).then(d => (terms = d.terms)).catch(() => (terms = []));
  function annotate(root) {
    ready.then(() => {
      const walker = document.createTreeWalker(root, NodeFilter.SHOW_TEXT), nodes = [];
      while (walker.nextNode()) nodes.push(walker.currentNode);
      const used = new Set();
      nodes.forEach(n => {
        for (const t of terms) {
          if (used.has(t.term)) continue;
          const re = new RegExp('\\b(' + t.term.replace(/[.*+?^${}()|[\]\\]/g, '\\$&') + ')\\b', 'i');
          const m = n.nodeValue.match(re); if (!m) continue;
          used.add(t.term);
          const after = n.splitText(m.index); after.nodeValue = after.nodeValue.slice(m[0].length);
          const span = document.createElement('a'); span.className = 'term'; span.textContent = m[0];
          span.title = t.definition; span.href = 'glossary.html#' + encodeURIComponent(t.term);
          n.parentNode.insertBefore(span, after); break;
        }
      });
    });
  }
  function render(el) {
    ready.then(() => {
      const input = document.createElement('input'); input.placeholder = 'Filter terms…'; el.before(input);
      const draw = q => {
        el.innerHTML = terms.filter(t => !q || (t.term + t.definition).toLowerCase().includes(q)).sort((a, b) => a.term.localeCompare(b.term))
          .map(t => `<dt id="${encodeURIComponent(t.term)}">${t.term}</dt><dd>${t.definition}<br><small>Related: ${t.related.map(r => `<a href="#${encodeURIComponent(r)}">${r}</a>`).join(', ')}</small></dd>`).join('');
      };
      input.oninput = () => draw(input.value.toLowerCase()); draw('');
      if (location.hash) setTimeout(() => { const t = document.getElementById(location.hash.slice(1)); t && t.scrollIntoView(); }, 50);
    });
  }
  return { annotate, render };
})();
