/**
 * Design canvas file → plain HTML you can open in a browser (owner 2026-11-14: "remember this tool for my other
 * projects"; also in app-factory/tools/). The `.dc.html` files of a design package (screens/README.md) cannot be opened
 * directly: they hold `{{expr}}` placeholders, `<sc-for list="{{x}}" as="r">` loops and `<sc-if value="{{x}}">`
 * conditions, with the sample data and theme tokens in a `renderVals()` script. This fills all of them, so a screen can
 * be looked at and compared side by side with the app (the widgets were built from text notes alone and came out far
 * from the design: the reason this exists).
 *
 * Usage: node tools/design-render.js <screen.dc.html> <out.html> [dark] [theme]
 *        (or `node scripts/design-render.js` inside a project created with `-Templates`)
 *        then serve the folder (any static server) and open out.html.
 * Security: `.dc.html` input must be a trusted local design file (`new Function` evaluates `renderVals()`).
 */
const fs = require('fs');

function renderDc(source, { dark = false, theme = 'studio' } = {}) {
  const start = source.indexOf('<x-dc>');
  const end = source.indexOf('</x-dc>');
  if (start < 0 || end < 0) throw new Error('not a design canvas file (no <x-dc>)');
  const markup = source.slice(start + 6, end);
  const scriptStart = source.indexOf('class Component');
  const script = scriptStart < 0 ? 'class Component extends DCLogic { renderVals() { return {}; } }' : source.slice(scriptStart, source.lastIndexOf('</script>'));
  class DCLogic {
    constructor(props) {
      this.props = props;
      this.state = {};
    }
    setState() {}
  }
  const Component = new Function('DCLogic', `${script}; return Component;`)(DCLogic);
  const comp = new Component({ theme, dark });
  if (typeof comp.init === 'function') comp.init();
  const vals = comp.renderVals() || {};

  const evalExpr = (expr, scope) => {
    try {
      return new Function(...Object.keys(scope), `return (${expr});`)(...Object.values(scope));
    } catch {
      return '';
    }
  };
  const fill = (text, scope) =>
    text.replace(/\{\{([\s\S]*?)\}\}/g, (_, e) => {
      const v = evalExpr(e.trim(), scope);
      return typeof v === 'function' || v == null ? '' : String(v);
    });
  const render = (html, scope) => {
    let out = '';
    let i = 0;
    const open = /<sc-(for|if)\b([^>]*)>/g;
    for (;;) {
      open.lastIndex = i;
      const m = open.exec(html);
      if (!m) return out + fill(html.slice(i), scope);
      out += fill(html.slice(i, m.index), scope);
      const tag = m[1];
      const re = new RegExp(`<sc-${tag}\\b[^>]*>|</sc-${tag}>`, 'g');
      re.lastIndex = open.lastIndex;
      let depth = 1;
      let close = null;
      while ((close = re.exec(html))) {
        depth += close[0].startsWith('</') ? -1 : 1;
        if (depth === 0) break;
      }
      if (!close) throw new Error(`unclosed <sc-${tag}>`);
      const inner = html.slice(open.lastIndex, close.index);
      if (tag === 'for') {
        const list = evalExpr((m[2].match(/list="\{\{([\s\S]*?)\}\}"/) || [])[1] || '[]', scope);
        const as = (m[2].match(/as="([^"]+)"/) || [])[1] || 'item';
        (Array.isArray(list) ? list : []).forEach((item, index) => {
          out += render(inner, { ...scope, [as]: item, index });
        });
      } else if (evalExpr((m[2].match(/value="\{\{([\s\S]*?)\}\}"/) || [])[1] || 'false', scope)) {
        out += render(inner, scope);
      }
      i = close.index + close[0].length;
    }
  };
  const head = (markup.match(/<helmet>([\s\S]*?)<\/helmet>/) || [])[1] || '';
  const body = render(markup.replace(/<helmet>[\s\S]*?<\/helmet>/, ''), vals);
  return `<!doctype html><html><head><meta charset="utf-8">${head}</head><body style="margin:0;background:#888">${body}</body></html>`;
}

module.exports = { renderDc };

if (require.main === module) {
  const [, , input, output, ...flags] = process.argv;
  if (!input || !output) {
    console.error('Usage: node scripts/design-render.js <screen.dc.html> <out.html> [dark] [theme]');
    process.exit(1);
  }
  const dark = flags.includes('dark');
  const theme = flags.find((f) => f !== 'dark') || 'studio';
  fs.writeFileSync(output, renderDc(fs.readFileSync(input, 'utf8'), { dark, theme }));
  console.log(`written ${output}`);
}
