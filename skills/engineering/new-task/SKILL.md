---
name: new-task
description: Make a new long-running task, a work file in ~/agent-notes with a header that many sessions, worktrees, projects, and machines share. Use when the human asks to start, create, or track a task or a long-running project, or invokes /new-task.
---

Make a task with the tool `~/dotfiles/agents/tools/task.mjs`. A task is a work file in `~/agent-notes/work/` with a `---` header. The Herdr board shows one tile for it. See `~/agent-notes/work/README.md`.

A task is one unit of work, for example one ticket, with a row for each branch. A new branch of an existing task is a new row in its Projects table, not a new task.

## Steps

1. Get a title from the human. Get the main project name from `~/dotfiles/agents/rules/projects.md`, or none for a task of no one project.
2. Run `node ~/dotfiles/agents/tools/task.mjs new --title "<title>" [--project <project>]`. It prints the task id and the file path. It refuses a name that is taken.
3. Open the file. Fill the Goal, the Projects table (project, branch, worktree), and the Next step. Set `openspec` in the header to the names of the OpenSpec changes, or leave it empty.
4. Write no secrets. Name where a secret is kept.
5. Run `node ~/dotfiles/agents/tools/task.mjs list` and check that the task shows with the title.
6. Tell the human the task id, the file path, and that the task stays on the board until the `complete-task` skill completes it.

Do not delete the file. Do not set `status: complete`. To pause or resume, run `node ~/dotfiles/agents/tools/task.mjs status <id> paused|active`. After the last merge of the task, or when the human says that the work is merged or done, run `node ~/dotfiles/agents/tools/task.mjs status <id> done` with no question: the task then waits for its cleanup.
