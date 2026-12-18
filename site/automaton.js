// Elementary (1D) cellular automata and Conway's Game of Life.
(function () {
  const c1 = document.getElementById('ca1'), x1 = c1.getContext('2d');
  function run1d() {
    const rule = Math.max(0, Math.min(255, parseInt(document.getElementById('rule').value) || 0));
    const W = c1.width, H = c1.height, img = x1.createImageData(W, H);
    let row = new Uint8Array(W);
    if (document.getElementById('init').value === 'random') row = row.map(() => Math.random() < 0.5 ? 1 : 0);
    else row[rule === 110 ? W - 1 : W >> 1] = 1;
    for (let y = 0; y < H; y++) {
      for (let x = 0; x < W; x++) { const o = (y * W + x) * 4, v = row[x] ? 255 : 0; img.data[o] = v; img.data[o + 1] = row[x] ? 210 : 0; img.data[o + 2] = row[x] ? 127 : 0; img.data[o + 3] = 255; }
      const next = new Uint8Array(W);
      for (let x = 0; x < W; x++) {
        const idx = (row[(x - 1 + W) % W] << 2) | (row[x] << 1) | row[(x + 1) % W];
        next[x] = (rule >> idx) & 1;
      }
      row = next;
    }
    x1.putImageData(img, 0, 0);
  }
  document.getElementById('run1d').onclick = run1d; run1d();

  const cv = document.getElementById('life'), ctx = cv.getContext('2d'), W = cv.width, H = cv.height;
  let g = new Uint8Array(W * H), gen = 0, timer = null;
  const draw = () => { const img = ctx.createImageData(W, H); g.forEach((v, i) => { img.data[i * 4] = v ? 159 : 0; img.data[i * 4 + 1] = v ? 195 : 0; img.data[i * 4 + 2] = v ? 255 : 0; img.data[i * 4 + 3] = 255; }); ctx.putImageData(img, 0, 0); document.getElementById('gen').textContent = gen; };
  function step() {
    const n = new Uint8Array(W * H);
    for (let y = 0; y < H; y++) for (let x = 0; x < W; x++) {
      let s = 0;
      for (let dy = -1; dy <= 1; dy++) for (let dx = -1; dx <= 1; dx++) if (dx || dy) s += g[((y + dy + H) % H) * W + (x + dx + W) % W];
      const a = g[y * W + x]; n[y * W + x] = (a && (s === 2 || s === 3)) || (!a && s === 3) ? 1 : 0;
    }
    g = n; gen++; draw();
  }
  const btn = (id, f) => (document.getElementById(id).onclick = f);
  btn('step', step);
  btn('play', () => { if (timer) { clearInterval(timer); timer = null; } else timer = setInterval(step, 80); });
  btn('rand', () => { g = g.map(() => Math.random() < 0.25 ? 1 : 0); gen = 0; draw(); });
  btn('clear', () => { g.fill(0); gen = 0; draw(); });
  btn('glider', () => { g.fill(0); gen = 0; for (let k = 0; k < 12; k++) { const ox = 5 + (k % 6) * 18, oy = 5 + Math.floor(k / 6) * 35; [[1, 0], [2, 1], [0, 2], [1, 2], [2, 2]].forEach(([x, y]) => (g[(oy + y) * W + ox + x] = 1)); } draw(); });
  cv.onclick = e => { const r = cv.getBoundingClientRect(); const x = Math.floor((e.clientX - r.left) / r.width * W), y = Math.floor((e.clientY - r.top) / r.height * H); g[y * W + x] ^= 1; draw(); };
  g = g.map(() => Math.random() < 0.25 ? 1 : 0); draw();
})();
