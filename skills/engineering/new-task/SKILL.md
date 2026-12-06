---
name: new-task
description: Make a new long-running task, a work file in ~/dotfiles with a header that many sessions, worktrees, projects, and machines share. Use when the human asks to start, create, or track a task or a long-running project, or invokes /new-task.
---

Make a task with the tool `~/dotfiles/agents/tools/task.mjs`. A task is a work file in `~/dotfiles/agents/work/` with a `---` header. The Herdr board shows one tile for it. See `~/dotfiles/agents/work/README.md`.

## Steps

1. Get a title from the human. Get the main project name from `~/dotfiles/agents/rules/projects.md`, or none for a task of no one project.
2. Run `node ~/dotfiles/agents/tools/task.mjs new --title "<title>" [--project <project>]`. It prints the task id and the file path. It refuses a name that is taken.
3. Open the file. Fill the Goal, the Projects table (project, branch, worktree), and the Next step. Set `openspec` in the header to the names of the OpenSpec changes, or leave it empty.
4. Write no secrets. Name where a secret is kept.
5. Run `node ~/dotfiles/agents/tools/task.mjs list` and check that the task shows with the title.
6. Tell the human the task id, the file path, and that the task stays on the board until a human completes it with the `complete-task` skill.

Do not delete the file. Do not set `status: complete`. To pause or resume, run `node ~/dotfiles/agents/tools/task.mjs status <id> paused|active`.
