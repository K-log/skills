---
name: complete-task
description: Complete or clean up a long-running task - choose which worktrees and branches to remove, check for open sessions and unarchived OpenSpec changes, then archive the task file. Use when the human names a task as completed, asks to complete, finish, close, archive, or clean up a task (for example "merged, clean up"), or invokes /complete-task.
---

Complete a task with the tool `~/dotfiles/agents/tools/task.mjs`. A task is a work file in `~/agent-notes/work/` with a `---` header. See `~/dotfiles/agents/tools/README.md`.

The tool marks a row as safe with `preselected: true`: the branch is merged, clean, and pushed. The message that asks to complete or clean the task confirms each safe row. Ask the human only about each other row. If a question has no answer, stop and change nothing.

Complete only a task that the human named in this session. Do not complete a task only because its status is `done`. A message that names the task as completed ("merged, clean up") means complete. A message that asks only for a cleanup means cleanup.

## Rules

- Run the tool by its absolute path: `node ~/dotfiles/agents/tools/task.mjs`. Do not run it from inside a worktree that the human can select. Use `~/dotfiles` as the working folder.
- Put in the selection only the safe rows and the rows that the human confirmed. Then pass `--confirmed`.
- Never close a terminal or agent session for the human. Name each open session, and ask the human to close it.
- Never use `rm`, `git worktree remove --force`, or `git branch -D` yourself. The tool removes a worktree with the tool of its owner, and uses `-D` only for a branch that the human confirmed.
- Write each task id with its title.

## Steps

1. Find the task. If the human gave an id, use it. Else run `node ~/dotfiles/agents/tools/task.mjs list` and ask which task.
2. Run `node ~/dotfiles/agents/tools/task.mjs rows --task <id>`. It changes nothing. It prints `rows`, `openSessions`, `sessionsAvailable`, and `unarchivedChanges`.
3. If `openSessions` is not empty, show each one (address, agent, folder, why). Tell the human to close them, then run step 2 again. Do not go on until the list is empty.
4. If `sessionsAvailable` is false, `hc` is missing. Ask the human to confirm that no terminal uses the selected folders. Add `--sessions-confirmed` only after a yes.
5. If `unarchivedChanges` is not empty, ask for each change: archive it first with `/openspec-archive-change <name>`, or abandon it. If the human abandons, set `abandonOpenspec` to true in the selection.
6. Show each row: project, kind (worktree or branch), branch, path, and state. Rows with `preselected: true` are selected, with no question. Rows with `selectable: false` cannot be selected. If other selectable rows exist, ask which of them to remove. Use the question tool, or a numbered list. The human can select none, and then only the task file is archived.
7. For a selected branch row that is not merged, ask again for that branch alone. Add its row id to `forceBranches` only after a yes.
8. If the message of the human does not show complete or cleanup, ask whether to complete the task (remove the rows and archive the file) or only clean up (remove the rows and keep the task active).
9. Write the selection to a file outside every repo, for example in the scratch folder: `{ "rows": ["<row id>"], "forceBranches": [], "abandonOpenspec": false }`.
10. Show the final list in plain words: what is removed, what stays, and where the file goes. If you asked a question in steps 4 to 8, ask for a last yes. Else, go on.
11. Run `node ~/dotfiles/agents/tools/task.mjs complete --task <id> --selection <file> --confirmed`. For a clean up, use `cleanup` in place of `complete`.
12. Report the result from the JSON: `removed`, `branchesDeleted`, `blocked`, `leftovers`, `errors`, `archived`.

## Exit codes and replies

- Exit 0: done. Say what was removed and where the archive file is.
- Exit 2 with `blockedBySessions`, `unarchivedChanges`, `needsSessionConfirmation`, or `refused`: nothing changed. Follow the matching step above, then run again.
- Exit 2 with `clash`: the task file changed on origin and here. Ask the human to merge the file by hand, then run again.
- Exit 2 with `errors` or `leftovers`: some rows are gone and the task stays active. Name each leftover folder. A leftover that holds files is the human's to delete.
- Exit 1: an error. Show the message and stop.

The tool checks open sessions on this machine only. If the task ran on another machine, say so in the report.
