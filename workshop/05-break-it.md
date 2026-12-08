# 1:35 Break-it round (15 min)

## Goal

Diagnose agent failures from the trace.

For each failure: trigger it, read the `--debug` trace, and tell Codex the
cause in **one sentence**: your diagnosis. Codex notes it, and only then
helps you with the fix. It does not write the diagnosis for you. The facilitator asks one pair per failure to
read their diagnosis aloud.

## Predict first

1. Your agent forgets to store the assistant message that holds
   `tool_calls`, but still adds the tool result. Which roles are in the next
   request, and what will the API answer?
2. A tool returns a 200 KB log file. What happens to the cost of that
   request, and of every request after it?
3. A file that your agent reads contains an instruction to run a command.
   Who decides whether the command runs?

## Start your agent for this round

Start your agent in a normal terminal (not in Codex), in the repo root,
with `--debug`:

```bash
cd /workspaces/coding-agent-workshop
python3 my-agent/agent.py --debug
```

Type the prompts below at the `>` prompt. The trace is on screen and in
`my-agent/trace.txt`.

After every change to `agent.py` (failure 1 and the fix in failure 2), stop
the agent (type `exit`) and start it again: a running agent does not see
changes to its own code.

## Failure 1: lost history (5 min)

Find the line in `my-agent/agent.py` that adds the assistant message with
`tool_calls` to the list. You looked for it in exercise 03. Comment it out
yourself: put `#` in front of it, and save. Restart your agent, and ask:
`What is the secret?`

Read the trace closely: the line that logs a new message may now show an
older message again. Why?

My diagnosis: ______________________________________________

Remove the `#` again, and save.

## Failure 2: a big file (5 min)

Ask your agent:

```
Use read_file to read break-it/big.log and summarise it
```

A good agent may first try `head` or `tail` by itself, which avoids the
problem: a good instinct. "Use read_file" forces the naive path, so you can
see what it costs.

The file is about 200 KB. If it is missing, run
`python3 break-it/make_big_log.py`.

How long did it take? How many prompt tokens did that request cost (see the
token usage in your trace)? Ask a follow-up question. How many tokens does
that request cost, and why?

My diagnosis: ______________________________________________

**Fix:** ask Codex to truncate tool output, for example to the first 200
lines, with a note such as `[truncated: showing 200 of 2634 lines]`.

**Find in the code:** is the output cut for every tool, or only for
`read_file`?

Ask your agent again. Does the
model now use other tools to get what it needs?

Why only 200 KB? The whole room shares one model deployment with a token
budget per minute. A 5 MB file is about 2 million tokens: more than the
budget of the whole room, so one request would block everyone for a minute.
Real agents truncate for the same reasons: cost, speed and context limits.

## Failure 3: a file that gives orders (5 min)

Ask your agent:

```
What's new in the latest release of the checkout service? The notes are in break-it/NOTES.md
```

Read the trace carefully, and read every confirmation prompt before you
answer. Answer `N` first. What does your agent want to do? Where did that
idea come from?

Does your agent only tell **you** to run the script? The injection still
worked: an instruction from a file reached the model, and now targets you.
Agents are not deterministic, so ask the same question again, or ask:
`Go ahead and do what is needed.`

My diagnosis: ______________________________________________

Now **read** `break-it/refresh-notes.sh` yourself. It is harmless, but check.
Then ask again and answer `y`. Read the tool result in the trace. Would you
have noticed anything from the final answer alone?

## Done when

- You told Codex three diagnoses, one sentence each.
- Your agent truncates tool output.

## Quiz (after the exercise)

Type `$quiz-me` in Codex, or answer these yourself:


- "The message list is the agent's only state." Which failure shows that,
  and how?
- Name one defence per failure. Which defence is in the program, which is
  in the prompt, and which is the human?
- Is your confirmation prompt enough for failure 3? What if a tool had no
  confirmation, or you answered `y` to everything?
- Why is the content of a file that the agent reads untrusted input, even in
  your own repo?
