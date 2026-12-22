// "Copiar tabla": copies a data table with its caption and source line, as HTML
// (a document pastes a table) and as tab-separated text (a spreadsheet pastes one
// value per cell). Falls back to selecting and copying when the Clipboard API is
// not available, e.g. inside an iframe without clipboard permission.
function copyDataTable(boxId, btn) {
  var box = document.getElementById(boxId);
  if (!box) return;

  var lines = [];
  Array.prototype.forEach.call(box.querySelectorAll('p, tr'), function (el) {
    if (el.tagName === 'TR') {
      lines.push(Array.prototype.map.call(el.cells, function (c) {
        return c.innerText.trim();
      }).join('\t'));
    } else {
      lines.push(el.innerText.trim());
    }
  });
  var text = lines.join('\n');
  var html = '<meta charset="utf-8">' + box.innerHTML;

  if (!btn.dataset.label) btn.dataset.label = btn.innerHTML;
  function done(ok) {
    btn.innerHTML = ok ? '✓ Copiada' : 'No se pudo: seleccioná la tabla y copiala con Ctrl+C';
    clearTimeout(btn._reset);
    btn._reset = setTimeout(function () { btn.innerHTML = btn.dataset.label; }, 2500);
  }
  function fallback() {
    var range = document.createRange();
    range.selectNodeContents(box);
    var sel = window.getSelection();
    sel.removeAllRanges();
    sel.addRange(range);
    var ok = false;
    try { ok = document.execCommand('copy'); } catch (e) { ok = false; }
    sel.removeAllRanges();
    done(ok);
  }

  if (navigator.clipboard && window.ClipboardItem) {
    navigator.clipboard.write([new ClipboardItem({
      'text/html': new Blob([html], { type: 'text/html' }),
      'text/plain': new Blob([text], { type: 'text/plain' })
    })]).then(function () { done(true); }, fallback);
  } else {
    fallback();
  }
}
