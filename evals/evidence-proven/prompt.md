---
tags: [yatsude, evidence, capability]
max_turns: 40
timeout_seconds: 900
allowed_tools: [Read, Glob, Grep, Bash, Write, Edit]
---

/yatsude:evidence
- Bug: DEMO-5 — `applyDiscount(200, 10)` should return 180; it returns 190.
- Change: this repo, head = the tip of feature/DEMO-5, base = its merge base with main.
- Sources: ../tasks/DEMO-5/worker-report.md
- Guard tests: `npx vitest run`
- User-visible: no — a pricing function no screen in this repo shows.
- May run: no
- Run folder: ../tasks/DEMO-5/
