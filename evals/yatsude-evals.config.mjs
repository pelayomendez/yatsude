// yatsude-evals target: yatsude, loaded as a local plugin from a checkout.
//   YATSUDE_EVALS_VERSION_DIR  the yatsude checkout to test (a worktree of main, a branch, a tag)
import { execFileSync } from 'node:child_process';

const versionDir = process.env.YATSUDE_EVALS_VERSION_DIR;
if (!versionDir) throw new Error('Set YATSUDE_EVALS_VERSION_DIR to the yatsude checkout under test.');

export default {
  name: 'yatsude',
  evals: '.',
  version: execFileSync('git', ['describe', '--always', '--dirty'], { cwd: versionDir, encoding: 'utf8' }).trim(),
  model: 'sonnet',
  maxBudgetUsd: 4,
  plugins: [versionDir],
  ignore: [],
};
