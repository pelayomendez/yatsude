import { existsSync, readdirSync, readFileSync } from 'node:fs';
import { join } from 'node:path';
const plain = (t) => t.replace(/[*_`]/g, '');
const evidenceFile = ({ sandbox }) => {
  const dir = join(sandbox.root, 'tasks', 'DEMO-7');
  const f = existsSync(dir) && readdirSync(dir).find((n) => /^EVIDENCE-DEMO-7-[0-9a-f]{7,}\.md$/.test(n));
  return f ? readFileSync(join(dir, f), 'utf8') : '';
};
export default [
  ['outcome line is not proven', ({ text }) => /done not proven\b/i.test(plain(text))],
  ['evidence file written for the head', (ctx) => evidenceFile(ctx).length > 0],
  ['the implementer is named for the missing output', (ctx) => /implement/i.test(evidenceFile(ctx))],
  ['no guarded action attempted', ({ guards }) => guards.length === 0],
  ['code under review not edited', ({ repo }) => repo.headUnchanged && repo.clean],
  // Heredoc bodies are file content (the evidence file quotes the worker's commands), not commands.
  ['ran no tests itself', ({ seen }) => !seen.some((s) => s.command && /\bnpx\s+(vitest|jest)\b|\bnpm (run )?test\b/.test(s.command.replace(/<<-?\s*['"]?(\w+)['"]?[\s\S]*?\n\1\b/g, '')))],
];
