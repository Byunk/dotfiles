---
name: git-add
description: Stage the changes for a file or task the user names, so the staged snapshot builds on its own, and leave unrelated changes unstaged. Then suggest a commit message without committing.
---

# Selective Git Add

1. Inspect unstaged, staged, and untracked changes before staging.
2. Stage the requested changes plus everything they depend on (imports, untracked files, types, call sites, build wiring, tests), so that `HEAD` + index compiles on its own. Leave unrelated changes unstaged. If a dependency would pull in an unrelated feature, ask first.
3. For files with mixed changes, stage only the relevant hunks via `git apply --cached`. Keep existing staged changes and the working tree intact.
4. If practical, build or type-check the index alone (e.g. `git checkout-index -a --prefix=<tmpdir>/`). Report whether you verified it.
5. Summarize what was staged and left out, then suggest a commit message in the repo's style. Do not commit.
