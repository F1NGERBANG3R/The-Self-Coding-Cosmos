// A genuine JavaScript quine, run in the browser and checked against itself.
(function () {
  // Classic function quine: returns its own source when called.
  const SRC = "(function q(){return '('+q+')()'})()";
  const srcEl = document.getElementById('src'), out = document.getElementById('out'), v = document.getElementById('verdict');
  srcEl.textContent = SRC;
  document.getElementById('run').onclick = () => {
    const code = srcEl.textContent;
    let result;
    try { result = String((0, eval)(code)); } catch (e) { result = 'Error: ' + e.message; }
    out.textContent = result;
    v.textContent = result === code ? '✔ Output equals source: this program is a quine.' : '✘ Output differs from source: not a quine.';
  };
  document.getElementById('edit').onclick = () => { srcEl.contentEditable = srcEl.isContentEditable ? 'false' : 'true'; srcEl.focus(); };
})();
