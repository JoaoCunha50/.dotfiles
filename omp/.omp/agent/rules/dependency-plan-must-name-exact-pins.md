---
name: dependency-plan-must-name-exact-pins
description: "Package-installation plans must specify explicit versions and forbid range prefixes in package.json"
condition: "(?i)install(?:ing)? (?:the )?(?:pinned |native )?dependencies(?: with exact versions)?"
question: "Does the reply propose installing dependencies without naming an explicit @x.y.z version for every package and explicitly requiring package.json to contain no ~, ^, *, comparison operators, or version ranges?"
scope: "text"
---

When proposing or performing dependency installation, list every package with an explicit `@x.y.z` version and require `yarn add --exact` or `yarn add -E -D`. State that all `dependencies` and `devDependencies` entries in `package.json` must be exact pins—never `~`, `^`, `*`, comparison operators, or ranges—and verify the manifest after installation.