# How we use Codex in this workshop

You build your coding agent **with** a coding agent: Codex. You do not write the code. You tell Codex what to build, Codex writes it and shows you the lines that matter, and you test the result. That is how many developers work today.

The goal is not only a working agent. You must also understand how it is built. In a 2026 study by Anthropic, developers who **generated code with an AI and then asked questions until they understood it** scored 86% on a quiz afterwards. Developers who **delegated** without that scored 39%. Pasting an error and accepting the fix scored worst: 24%. Same tool, very different results. ([source](https://www.anthropic.com/research/AI-assistance-coding-skills))

So: let Codex type, but you stay in charge, and you ask until you understand.

## The working agreement

| You | Codex |
|---|---|
| Say what to build next, in your own words | Says what the next step is, then waits for you |
| Read the lines that Codex points to | Makes one small change and points to the lines that matter |
| Run the test yourself and say what you saw | Explains the change in three sentences and tells you how to test it |
| Ask "why?" whenever something is unclear | Answers every question |
| Write the predictions, trace labels and diagnoses yourself | Never writes those for you |

The rules live in [`AGENTS.md`](../AGENTS.md), which Codex reads at start-up.

## Starting Codex

```bash
codex            # interactive, in the repo root
```

Prefer clicking? The Codex extension in VS Code (in the codespace's sidebar) uses the same rules and skills.

Type `$start` and Codex guides you through the exercises from 02 on, one step at a time, and remembers where you were. Or work on your own and tell it where you are: *"I'm on workshop/02-chat-loop.md."*

Copy and paste in the codespace terminal:

| Action | How |
|---|---|
| Select | Drag with the mouse |
| Copy | **Ctrl+Shift+C**, or right-click > Copy (plain Ctrl+C stops the running program) |
| Paste | **Ctrl+Shift+V**, or right-click > Paste |

The first time, the browser may ask for clipboard access. Click **Allow**.

## Skills to call

Type these in Codex:

| Skill | When |
|---|---|
| `$start` | Begin at exercise 02, or pick up where you left off. |
| `$hint` | You don't know what to ask Codex next. |
| `$explain-trace` | You have a `--debug` trace and want to check you read it right. |
| `$quiz-me` | You finished an exercise. Check that you understand it before you move on. |

## Red flags that you are delegating, not learning

- You can't say what the last change did without scrolling back.
- You said "yes, continue" without running the test.
- You pasted an error into Codex without reading it first.
- Your neighbour asks "why?" and your answer is "Codex did it".

If you notice one, stop, ask Codex to walk you through `my-agent/agent.py` from top to bottom, and run `$quiz-me`.
