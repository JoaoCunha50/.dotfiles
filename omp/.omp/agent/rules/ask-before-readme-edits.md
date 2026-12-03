---
name: ask-before-readme-edits
description: "Ask for explicit permission before modifying any README.md file."
question: "Does this output apply changes to a README.md file?"
scope: ["tool:edit(**/README.md)", "tool:write(**/README.md)"]
---

Before modifying any `README.md`, ask the user for explicit permission and wait for approval. General implementation approval and documentation-update conventions do not authorize README edits. If permission has not been obtained, leave the README unchanged and continue with the remaining work.