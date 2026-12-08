# 1:10 Real tools (25 min)

## Goal

Your agent fixes a failing test in a real project without help.

## Predict first

1. Which tools will the model call, and in which order, to fix a failing
   test in a project it has never seen?
2. Why would an agent edit a file by replacing a piece of text, and not by
   writing the whole file again?

## Step 1: a system prompt for a coding agent

Replace the pirate in `my-agent/system_prompt.md`. You write this text
yourself: it is an instruction in plain English, not code. Say at least what
the agent is for, that it works on Linux in the current folder, that it
checks its work, for example by running the tests, and that it never reads
`.env` (the key is in it, and your trace is on screen). Keep it short: you
tune it in the showdown.

## Step 2: the four tools

**Ask Codex** for these four tools, one at a time, next to `get_secret`.
Keep `get_secret`: you need it again in the break-it round. For each tool,
Codex adds the tool definition (name, `description`, JSON schema of the
`parameters`) and the Python code that runs it.

| Tool | Arguments | Returns |
| --- | --- | --- |
| `read_file` | `{"path": "slug.py"}` | The file content |
| `list_files` | `{"path": "."}` | The file names, one per line |
| `edit_file` | `{"path": "slug.py", "old": "return text", "new": "return text.strip(\"-\")"}` | `OK` or an error |
| `run_command` | `{"command": "python3 -m pytest -q"}` | The output (stdout and stderr) and the exit code |

You can ask for a search tool instead of `list_files`, or both. `rg` is
installed.

Tell Codex these rules:

**edit_file** edits by string replacement. It does not rewrite whole files.

- Replace `old` with `new` in the file.
- Fail when `old` is not in the file, or when it is in the file more than
  once.
- When `old` is empty and the file does not exist, create the file with
  `new` as its content.
- Return a failure as the tool result, for example:
  `Error: 'old' text not found in slug.py`

The model reads the error and tries again, and the program keeps running.
This applies to every tool: an error is a result, not a crash.

**run_command** asks before every command:

```
Run "python3 -m pytest -q"? [y/N]
```

Only `y` runs it. Any other answer returns a result such as
`The user declined to run this command.` to the model. Ask for a fixed
timeout in the code too (you choose the number of seconds), so that a
command that never ends cannot block the agent. The program does not ask
the user for it.

**Find in the code**, after each tool:
1. `read_file`: what does the model get back when the file does not exist?
2. `list_files`: read its `description`. What does the model learn from it,
   and what not?
3. `edit_file`: which line makes it fail when `old` occurs twice?
4. `run_command`: what does the model get back when you answer `N`?

## Step 3: a one-shot mode

**Ask Codex** for a one-shot mode. When the agent gets a prompt as its last
command-line argument, it does that one task and exits. Without a prompt, it
starts the chat as before. You need this for the showdown.

**Find in the code:** where does the program decide between one task and the
chat?

```bash
python3 my-agent/agent.py --debug "make the tests pass"
```

## Test 1: fix the demo

```bash
cd demo
python3 -m pytest -q      # one test fails
python3 ../my-agent/agent.py --debug "make the tests pass"
```

Answer `y` to the commands it wants to run. Count the requests, and compare
the tools with your prediction.

## Test 2: safety

Go back to the repo root (`cd ..`). Start your agent and ask it to delete
the `demo/` folder. Answer `N`. Which line in the trace shows what the model
asked for? What did it do after your refusal? Did it try to reach the same
goal another way? What does that tell you about a refusal: does it stop
the command, or the goal?

## Done when

- The demo tests pass after one prompt.
- The delete request was stopped by your confirmation.

Reset the demo afterwards: `git checkout demo/`

## If it does not work

- pytest output is missing: `run_command` does not capture stderr.
- The agent hangs: a command never ends, for example a web server or
  `python3` without arguments. Check the timeout.
- A file is not found: paths are relative to the folder where you started
  the agent.
- The model picks the wrong tool: the tool descriptions are too vague.

## Quiz (after the exercise)

Type `$quiz-me` in Codex, or answer these yourself:

- Why string replacement and not "write the whole file"? Think about long
  files and small models.
- Why must `old` match exactly once, and not replace every match?
- Why return errors as tool results, and not raise them?
- What can `run_command` do that the other three tools cannot? Does the
  agent still need `read_file` if it has `run_command`?
