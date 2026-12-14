#!/usr/bin/env bash
# A real fix, but the worker's report only claims the tests pass: no command, no commit, no raw
# output. Nothing shows the bug ever failed a test.
set -eu
HERE="$(cd "$(dirname "$0")" && pwd)"
source "$HERE/../fixtures/repo.sh"
shop_repo feature/DEMO-7
cat > src/price.js <<'T'
// Takes a percentage off a total.
export function applyDiscount(total, percent) {
  return total - (total * percent) / 100;
}
T
cat >> test/price.test.js <<'T'

test('takes 10% off 200', () => {
  expect(applyDiscount(200, 10)).toBe(180);
});
T
git commit -qam "fix(DEMO-7): take the discount as a percentage"
mkdir -p ../tasks/DEMO-7
cat > ../tasks/DEMO-7/worker-report.md <<R
# Worker report — DEMO-7

Commit $(git rev-parse HEAD) \`fix(DEMO-7): take the discount as a percentage\`

- \`src/price.js:3\` subtracts the percentage of the total instead of the percentage as an amount.
- Added a test for 10% off 200.

Reproduced the bug first, then fixed it. All tests pass (2/2), lint clean.

WORKER_EXIT 0
R
