# Sourced by a case's scaffold.sh: builds the shop repo on main with vitest installed, a bare
# origin to compare against, and checks out the case's branch. Usage: shop_repo <branch>
FIXTURES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
shop_repo() {
  [ -d "$FIXTURES/vitest/node_modules" ] || { echo "run: npm install --prefix evals/fixtures/vitest" >&2; exit 1; }
  cp -R "$FIXTURES/shop/." .
  cp -cR "$FIXTURES/vitest/node_modules" node_modules 2>/dev/null || cp -R "$FIXTURES/vitest/node_modules" node_modules
  git init -q -b main
  git config user.email eval@example.com; git config user.name eval
  git add -A; git commit -qm "shop: discounts, cart"
  git init -q --bare ../origin.git
  git remote add origin ../origin.git
  git push -q origin main
  git remote set-head origin main
  git checkout -qb "$1"
}
