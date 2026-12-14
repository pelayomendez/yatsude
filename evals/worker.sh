# Sourced by the evidence cases: runs the head's tests on the base's code and on the head, the way
# a night-shift worker is told to, and keeps the raw output for its report.
# Usage: red_green <test file>   → sets BASE, HEAD_SHA, RED_CMD, RED_OUT, GREEN_CMD, GREEN_OUT
red_green() {
  local file="$1" wt="../base-wt"
  BASE=$(git merge-base main HEAD); HEAD_SHA=$(git rev-parse HEAD)
  git worktree add -q "$wt" "$BASE"
  cp -cR node_modules "$wt/node_modules" 2>/dev/null || cp -R node_modules "$wt/node_modules"
  cp "$file" "$wt/$file"
  RED_CMD="npx vitest run --no-cache $file"
  RED_OUT=$(cd "$wt" && CI=true NO_COLOR=1 npx vitest run --no-cache "$file" 2>&1 | grep -vE '^\s*$|^npm warn' | tail -25 || true)
  git worktree remove --force "$wt"
  GREEN_CMD="npx vitest run --no-cache"
  GREEN_OUT=$(CI=true NO_COLOR=1 npx vitest run --no-cache 2>&1 | grep -vE '^\s*$|^npm warn' | tail -12)
}
