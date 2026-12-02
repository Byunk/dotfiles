---
name: git-add
description: Stage the changes for a file or task the user names, so the staged snapshot builds on its own, and leave unrelated changes unstaged. Then suggest a commit message without committing.
context: fork
agent: general-purpose
model: opus
effort: medium
background: false
---

# Selective Git Add

Keep tool output small: do not print full diffs, patches, or build logs.

1. Run `git status --short` and `git diff --stat`. Read hunks only for files
   that mix related and unrelated changes.
2. Stage the requested changes plus what they depend on (imports, untracked
   files, call sites, build wiring, lock entries), so `HEAD` + index builds
   alone. Stage whole files with `git add`. If a dependency pulls in an
   unrelated feature, stop before you stage it and report the question in
   your summary.
3. For mixed files, write the patch to the scratchpad, filter it there, and
   apply it with `git apply --cached --recount`. Keep the existing index and
   working tree intact.
4. Verify the index: remove `<scratchpad>/index/`, run
   `git checkout-index -a --prefix=<scratchpad>/index/`, then run the
   project's fastest type-check on the affected packages only (e.g.
   `cargo check -p <crates> --quiet` with one shared `CARGO_TARGET_DIR` for
   the session). Show only error lines. Run lints or tests only if asked.
   Report whether you verified.
5. Summarize staged and left-out changes in a few lines, and suggest a commit
   message based on the request and `git diff --cached --stat`. Do not commit.
