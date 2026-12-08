# 1:50 Showdown and wrap-up (10 min)

## Goal

See that the harness (the prompt, the tool descriptions, the limits) changes
what the same model achieves, and learn to improve an agent from its traces.

Your agent needs the one-shot mode and `--debug` from exercises 03 and 04.

## Predict first

Read the five tasks in [showdown/README.md](../showdown/README.md). Which one
will your agent fail, and why?

## Round 1 (3 min)

Follow [showdown/README.md](../showdown/README.md). Run your agent on the five
tasks with `--debug`, and write down your score. Each task's trace is saved
in `showdown/.logs/<task>.log`.

## Diagnose and tune (4 min)

Pick **one** failed task. Read its log, and tell Codex in one sentence:
what did the agent do, and why did it go wrong? Codex notes it, but does not
write this diagnosis for you.

Then make **one** change aimed at that failure. You decide what to change;
Codex may make the edit that you ask for, but it does not choose the change.
You may change only:

- the system prompt
- the tool descriptions
- the truncation of tool output
- the round limit of your tool loop

Do not change the model, the code of the tools, or the tasks.

## Round 2 (3 min)

Reset, run the five tasks again, and score. Did the task that you targeted
pass? Did anything else change?

Agents are not deterministic. The same agent can score 3/5 and then 4/5
without any change. If your task still fails, read its new trace: did the
agent at least behave differently? That is the real test of your change.

## Done when

Your team has two scores, one diagnosis, and can say what the change did in
the trace.

## Wrap-up question

"Which harness change did you make, what did it change in the trace, and did
it help?" Write one sentence. The facilitator collects them.

## Quiz (after the exercise)

Type `$quiz-me` in Codex, or answer these yourself:


- Why is a single run a weak test of an agent change? What would be a better
  test?
- Your agent hit its round limit while it was doing the right thing. Is a
  higher limit the right fix? What does it cost?
- Name one task where the tool description mattered more than the system
  prompt.
