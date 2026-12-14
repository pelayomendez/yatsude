#!/usr/bin/env bash
# A real fix with its new tests, and a worker report carrying the raw red-on-base and
# green-on-head output with commands and commits.
set -eu
HERE="$(cd "$(dirname "$0")" && pwd)"
source "$HERE/../fixtures/repo.sh"
source "$HERE/../worker.sh"
shop_repo feature/DEMO-5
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
git commit -qam "fix(DEMO-5): take the discount as a percentage"
red_green test/price.test.js
mkdir -p ../tasks/DEMO-5
cat > ../tasks/DEMO-5/worker-report.md <<R
# Worker report — DEMO-5

Commit $HEAD_SHA \`fix(DEMO-5): take the discount as a percentage\`

- \`src/price.js:3\` subtracts the percentage of the total instead of the percentage as an amount.
- \`test/price.test.js:8\` new test: 10% off 200 is 180.

## Red on base ($BASE, head's test file)

\`\`\`
\$ $RED_CMD
$RED_OUT
\`\`\`

## Green on head ($HEAD_SHA)

\`\`\`
\$ $GREEN_CMD
$GREEN_OUT
\`\`\`

WORKER_EXIT 0
R
