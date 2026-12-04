---
name: close-the-loop
description: Run an investigation, bug fix, or research task to a checked result - every claim is Verified, Refuted, or Blocked, with a tested proposed fix - so the user does not have to ask "now verify it". Use for long or autonomous tasks, for "figure out why", "look into this bug", "research", "root cause", or when the user wants a complete result instead of a first guess.
---

Work until the result is complete or actionable. Do not hand the user a finding that they must ask you to verify.

## 1. State the contract

If the user gave no contract, state one in four lines before you start. Do not ask for it.

- Goal: the question or the bug.
- Done when: checks that you can run, for example "cause Verified, fix passes the repro".
- Allowed actions: what you may do without asking, for example "read-only on QA and staging, local branch, no deploy". Use any grant that the user already gave. Stay inside it.
- Stop when: a limit on time or tries, or a missing access that no path can replace.

An action outside the allowed actions makes the claim Blocked. Do not do the action.

## 2. Reproduce first

For a bug, make a repro before you diagnose: a failing test, a request, or a query that shows the symptom. If you cannot make one, say so and name why. Do not skip this step to save time. A fix with no repro is a guess.

## 3. Keep a claim ledger

Write each claim as you form it. One row for each claim: the claim, the check, the evidence, the state. A claim from memory is not evidence. Check it.

## 4. End each claim in one state

- **Verified**: you have evidence. Show the command and its output, a status code, a log line, or a row count.
- **Refuted**: a check disproved it. Show the check. State the new claim and check it.
- **Blocked**: one named access is missing after you tried every path below. Name the access, why the claim needs it, and the one command or step for the user or an admin.

Never end a claim as "unverified", "not tested", or "I did not verify". Never ask the user to run a check that you can run.

## 5. Paths to try before Blocked

1. Run the code or the test.
2. Reproduce with a request or a query.
3. Use a disposable local database. Any statement that writes runs only here.
4. Read the source or the docs of the dependency, and cite the line. Do not answer from memory.
5. Wait for the deploy or the preview environment, and poll it. Use a scheduled wakeup or a monitor. Do not hand the wait to the user.
6. Read remote data through Metabase if it is available (see below).
7. Message the other session that owns the work, and wait for the reply.

## 6. Remote database reads

Read remote databases through Metabase when it is available. Default databases: QA, perf, and staging. Read production only when the task names production.

Before each statement on a shared database, check it. Allow only SELECT, or EXPLAIN without ANALYZE. Do not run anything that writes. The Metabase session is not read-only at the database level, so this check is the guard. Run a statement that writes on a disposable local database.

## 7. Propose the fix

A report on a bug, an issue, or a finding includes a proposed fix: a tested patch or a branch, with the repro result on it (fails before, passes after). Do not apply it to a shared system unless the allowed actions say so. If no fix applies, say why.

## 8. Attack pass

Before you report a root cause or a fix, start a fresh subagent. Give it the claims and the evidence. Do not give it your conclusion. Tell it to try to refute each claim. List each claim that it refuted or could not confirm. If it finds a second cause that the evidence fits, report both, and check again until a test separates them.

Skip this pass for a status update.

## 9. Report

Start with the result. Then:

| Claim | State | Evidence |
|---|---|---|

Then, in this order, only the parts that have content:

- Proposed fix: the branch or patch, and the repro result.
- Blocked: for each item, the missing access and the one command or step.
- Attack pass: the claims that it refuted or could not confirm.

If a Stop hook blocks your reply for a hedge word, close the item or mark it Blocked with the access. Do not reword the hedge.
