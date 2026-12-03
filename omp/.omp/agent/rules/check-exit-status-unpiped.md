---
name: check-exit-status-unpiped
description: "Run lint, typecheck and test commands so their exit status reaches the agent instead of a pipe's"
condition: "(?:yarn (?:run )?(?:lint|test|tsc)|npx (?:jest|tsc|eslint)|npm (?:run )?(?:lint|test))\\b[^\\n;]*\\|"
scope: ["tool:bash"]
---

Run checks so their own exit status is what you read. A pipeline reports the exit status of its last command (`grep`, `tail`), so a failing check piped into one reads as passing.

Redirect to a file, print the status, then read the end:

```bash
yarn lint > /tmp/lint.log 2>&1; echo "exit=$?"; tail -40 /tmp/lint.log
```

Treat any non-zero `exit=` as a failed check, whatever the tail shows.
