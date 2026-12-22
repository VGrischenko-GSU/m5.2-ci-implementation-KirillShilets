const fs = require('fs');
const [input, output] = process.argv.slice(2);
const data = JSON.parse(fs.readFileSync(input, 'utf8'));
const escape = s => String(s == null ? '' : s).replace(/[&<>"']/g, c => ({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&apos;'}[c]));
const suites = data.testResults.map(s => {
  const cases = s.assertionResults.map(t => {
    const name = escape(t.fullName || t.title);
    const failure = t.status === 'failed' ? `<failure>${escape((t.failureMessages || []).join('\n'))}</failure>` : '';
    const skipped = t.status === 'pending' ? '<skipped/>' : '';
    return `<testcase classname="${escape(s.name)}" name="${name}">${failure}${skipped}</testcase>`;
  }).join('');
  return `<testsuite name="${escape(s.name)}" tests="${s.assertionResults.length}">${cases}</testsuite>`;
}).join('');
fs.writeFileSync(output, `<?xml version="1.0" encoding="UTF-8"?><testsuites>${suites}</testsuites>`);
