# Build a coding agent

In this workshop you build a terminal program that talks to a language model
and uses tools to read, search, edit and run code. Everything runs in a GitHub
Codespace. You install nothing on your laptop.

You build it **with** a coding agent (Codex), set up as a tutor: you tell it
what to build, it writes the code and shows you the lines that matter, and
you test every step. Read [how we use Codex](workshop/how-we-use-codex.md)
before exercise 02.

## What you can do afterwards

1. Explain that an agent is a model called in a loop, with the message list
   as its only state.
2. Describe the four message types in a tool call and say who executes the
   tool.
3. Read a raw trace and tell which lines the model wrote and which your
   program wrote.
4. Name three ways an agent fails (lost history, oversized output, prompt
   injection) and one defence for each.
5. Improve an agent's results by changing its tools and prompts, not the
   model.

## Before the session

1. Sign in to GitHub, or create a free account.
2. Fork this repo: click **Fork** at the top of this page, then **Create
   fork**. The fork is your own copy, so you can keep your agent after the
   session.
3. On your fork, click **Code**, then the **Codespaces** tab, then
   **Create codespace on main**.
4. Wait until the editor loads in the browser. In the terminal, run:

   ```bash
   ./check.sh
   ```

   Without a key it prints `environment ready, key missing`. That is correct.
   The first start takes a few minutes, because the codespace installs its
   tools.
5. Stop the codespace: **Code** > **Codespaces** > **...** > **Stop codespace**.

No GitHub account? With Docker and VS Code you can open this repo locally with
**Dev Containers: Reopen in Container**.

## In the session

1. Open the link that the facilitator shows, and copy the key. In the file
   explorer, click `.env`, paste the key after `AZURE_OPENAI_API_KEY=`, and
   save.
2. Run `./check.sh` in the terminal. It must print `environment OK`.
3. Follow the exercises in [workshop/](workshop/), in order.

The easiest way in: run `codex` in the repo root and type `$start`. Codex then
guides you through every exercise, one step at a time, and remembers where you
were. Claude Code and Copilot can use `/start`.

Something unclear, too fast or broken? Tell us at any moment, anonymously:
`./feedback "your message"` in the terminal, or `$feedback` in Codex. It
shows up live on the facilitators' screen.

## What is in this repo

| Folder or file | Purpose |
| --- | --- |
| `workshop/` | The exercises, one file for each block, and the bonus tracks. |
| `demo/` | A tiny Python project with one failing test. Your agent fixes it. |
| `break-it/` | Files that make agents fail. Used in the break-it round. |
| `showdown/` | Five tasks and a scoring script for the final round. |
| `AGENTS.md` | Rules for Codex: it acts as a tutor, not as a code generator. |
| `.agents/skills/` | `$start`, `$hint`, `$quiz-me`, `$explain-trace` and `$feedback` for Codex. `.claude/skills` points here too. |
| `bonus/` | Material for the bonus tracks: an MCP server and example skills. |
| `requirements.txt` | The Python packages that are installed: `httpx`, `openai`, `pytest`, `mcp`. |
| `.codex/config.toml` | Codex configuration: the model and the tutor settings. The Azure endpoint is in `.devcontainer/codex-provider.toml`. |
| `check.sh` | Checks the tools, the key and one model call. |
| `feedback` | Sends anonymous feedback to the facilitators' live wall. |

Build your own agent in a new folder, `my-agent/`. The workshop supports
Python: the exercises, the tutor rules and the bonus tracks assume it.
JavaScript/TypeScript is installed too, if you want to try it at your own
risk.

## Safety

From exercise 04 on, your agent runs shell commands that a language model
chooses. That is why it asks before every command, and why you work in a
disposable codespace. Do not point it at anything you care about.

## After the session

The workshop key stops working after the session. Your agent keeps working
with another model. First save it in your fork:

```bash
git add my-agent && git commit -m "My coding agent" && git push
```

Then delete your codespace. A stopped codespace still uses your free storage
quota. You can create a new codespace on your fork at any time.

Next steps, in [`workshop/after-the-session/`](workshop/after-the-session/README.md):

- [Run your agent on a local model](workshop/after-the-session/local-models.md)
  with LM Studio or Ollama.
- [Use cheap cloud models with OpenRouter](workshop/after-the-session/openrouter.md),
  and compare them on the showdown.
- [Make your agent a real CLI](workshop/after-the-session/cli.md): a command,
  readable output, slash commands, streaming.
- The [bonus tracks](workshop/07-bonus.md): context files, skills, MCP,
  sandboxing, compaction and sub-agents.
