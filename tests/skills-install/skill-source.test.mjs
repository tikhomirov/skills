import { test } from 'node:test';
import assert from 'node:assert/strict';
import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';
import { parse as parseYaml } from 'yaml';

const repoRoot = fileURLToPath(new URL('../..', import.meta.url));
const skillsRoot = path.join(repoRoot, 'skills');
const EXPECTED_SOURCE = 'tikhomirov/skills';

function listSkillFiles(dir, out = []) {
  for (const entry of fs.readdirSync(dir, { withFileTypes: true })) {
    if (entry.name.startsWith('.')) continue;
    const full = path.join(dir, entry.name);
    if (entry.isDirectory()) listSkillFiles(full, out);
    else if (entry.name === 'SKILL.md') out.push(full);
  }
  return out;
}

test('each skill declares source: the repository it came from', () => {
  const files = listSkillFiles(skillsRoot);
  assert.ok(files.length > 0, 'expected at least one SKILL.md');

  const failures = [];
  for (const file of files) {
    const rel = path.relative(repoRoot, file);
    const text = fs.readFileSync(file, 'utf8');
    const match = text.match(/^---\r?\n([\s\S]*?)\r?\n---/);
    if (!match) {
      failures.push(`${rel}: missing YAML frontmatter`);
      continue;
    }
    const fm = parseYaml(match[1]);
    if (!fm || fm.source !== EXPECTED_SOURCE) {
      failures.push(`${rel}: source is missing or not «${EXPECTED_SOURCE}»`);
    }
  }

  assert.deepEqual(failures, [], failures.join('\n'));
});