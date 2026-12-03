---
name: ask-before-updating-readme
description: "Finish and verify the requested work before proposing a README update."
condition: "(?:^|\\n)\\+?#{1,6}[ \\t]+\\S"
scope: ["tool:edit(**/README.md)", "tool:write(**/README.md)"]
---

Leave `README.md` unchanged unless the user explicitly requested or approved the update. Finish and verify the requested work first. If a README update would add lasting value, ask in the final response before editing; otherwise skip it.