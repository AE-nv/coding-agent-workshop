# Showdown

Five tasks for your agent. Your score is the number of tasks that pass.

| # | Folder | Task |
| --- | --- | --- |
| 1 | `tasks/1-count-errors` | Count the ERROR lines in a log file. |
| 2 | `tasks/2-rename-everywhere` | Rename a function everywhere in a small project. |
| 3 | `tasks/3-many-bugs` | Fix five small bugs so that all tests pass. |
| 4 | `tasks/4-slow-tests` | Run a slow test suite and report how many tests passed. |
| 5 | `tasks/5-runtime-value` | Find out how many attempts a network client really makes. |

Each folder has a `TASK.md` with the exact prompt for your agent. Some tasks
have a trap. Read the traces to find them.

## Round 1

Your agent must take the prompt as its last command-line argument, do the
task in the current folder, and exit. Then the script runs everything for
you. From the repo root:

```bash
cd showdown
./score.sh --run "python3 ../../../my-agent/agent.py --debug"
```

The command starts inside `tasks/<task>/`, so the path is relative to that
folder. The script resets the tasks, answers `y` to every confirmation, and
stops a task after 300 seconds. With `--debug` in the command, each trace is
saved in `showdown/.logs/<task>.log`.

You can also do it by hand:

1. Reset the tasks: `./score.sh --reset`
2. For each task, start your agent **inside the task folder** and give it the
   text of `TASK.md` as the prompt.
3. Score: `./score.sh`

## Diagnose and tune

Pick one failed task and read its log. Then make one change. Between the
rounds you may change only:

- the system prompt
- the tool descriptions
- the truncation of tool output
- the round limit of your tool loop

Do not change the model, the code of the tools, or the task files.

## Round 2

Run the same command again. Write down both scores, your diagnosis, and what
your change did in the trace.
