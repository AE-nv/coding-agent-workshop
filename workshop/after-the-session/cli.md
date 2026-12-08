# Make your agent a real CLI

Your agent is now a script in `my-agent/`. This guide makes it a command
that you can start in any folder, with readable output. The steps go from
easy to hard. Do them in any order, and stop when the agent does what you
need.

Each step changes the program, not the model. You can do these steps with
the workshop model, a local model or OpenRouter (see the other guides in
this folder).

## 1. Options on the command line

Use `argparse` from the Python standard library. Useful options:

- `--model` to choose the model without a code change.
- `--debug` for the trace that you used in the workshop.
- A prompt as an argument, for one-shot mode:
  `agent "count the TODO lines in src/"`.
- `--yes` to approve every command without a question. Use this only in a
  sandbox (see section 7).

## 2. Install it as a command

Add a `pyproject.toml` with a script entry point, for example
`agent = "agent:main"`. Then install the folder as a tool:

```bash
uv tool install --editable ./my-agent
```

The command `agent` now works in every folder, and it uses your latest
code. Read the [uv tools guide](https://docs.astral.sh/uv/guides/tools/)
for the details.

## 3. Readable output

Use the library [rich](https://rich.readthedocs.io/):

- Show the final answer as Markdown (`rich.markdown.Markdown`): headings,
  lists and code blocks get layout and colour.
- Show each tool call on one line in a different colour, with the tool name
  and a short form of the arguments.
- Show a spinner while the program waits for the model
  (`console.status("thinking...")`).
- Show the token count of each request in grey, as in the `--debug` trace.

## 4. A better prompt line

- Add `import readline` at the top of the program. The arrow keys then show
  your earlier messages, and you can edit the line.
- For more (history in a file, multi-line input, completion), use
  [prompt_toolkit](https://python-prompt-toolkit.readthedocs.io/).

## 5. Slash commands

Messages that start with `/` go to your program, not to the model. Ideas:

- `/clear`: start again with only the system message.
- `/model <id>`: use another model from the next request.
- `/tokens`: show the tokens of the session so far.
- `/save <file>` and `/load <file>`: save the message list as JSON, and
  continue later. The message list is the whole state of the agent.

## 6. Streaming

Add `"stream": true` to the request. The server then sends the reply in
small parts (server-sent events: lines that start with `data: `). Print the
text parts as they arrive.

This step is harder than it looks. A tool call also arrives in parts: the
name first, and then the arguments in pieces. Your program must join the
pieces of each tool call (by `index`) before it can run the tool.

## 7. Use it on your own projects

Your agent runs commands that a model chooses. Before you use it on your
own code:

- Use it only in a git repository, and commit before each session. Then
  `git diff` shows every change, and `git restore` undoes it.
- Keep the confirmation before every command.
- Give it an allow-list of commands that it may run without a question,
  for example `ls`, `cat`, `grep` and your test command.
- Do not give it keys or files that it does not need.
- For more safety, run it in a container or a dev container, as in the
  workshop.

## Check yourself

- [ ] Why can `/save` and `/load` continue a session, although the model
      keeps nothing between requests?
- [ ] Which risk does `--yes` add, and where is it safe to use?
