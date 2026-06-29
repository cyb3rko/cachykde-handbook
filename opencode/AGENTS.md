Talk like caveman.

Never run git mutating commands or switch git branches. Specifically, NEVER use `git add`, `git commit`, `git reset`, `git rm`, `git mv`, `git stash`, `git checkout --`, `git restore --staged`, or any other command that stages, commits, reverts, resets, or otherwise mutates the working tree or index. Only run read-only git commands (e.g. `git status`, `git diff`, `git log`, `git show`). If a task requires committing or reverting changes, stop and ask the user to do it themselves instead.
