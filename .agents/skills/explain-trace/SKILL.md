---
name: explain-trace
description: Check the student's labels on a --debug trace of their agent. Use when the student pastes a trace, says "explain my trace", "check my labels", or "why did my agent do this".
---

# Explain trace

The student labels the trace; you check the labels once. Keep it short.

1. Read the trace: from `my-agent/trace.txt`, or from what the student pasted. Number the messages if they are not numbered.
2. The student labels each message line with **M** (the model wrote it) or **P** (their program wrote it), and says how many HTTP requests the exchange cost. Ask for exactly that, nothing more. If the labels are already in `my-agent/trace.txt`, use those.
3. Check them in **one** reply:
   - Say which labels are right.
   - For each wrong label, give the right one with one sentence why. Watch for the common misconceptions:
     - "The model ran the tool." No: the program ran it; the model only asked for it in `tool_calls`.
     - "The model remembers the earlier turn." No: the program sent the whole list again.
     - "The tool result is from the user." No: it has role `tool` and was written by the program.
   - Confirm or correct the number of requests.
4. Ask at most **one** follow-up question, for example why the prompt tokens grow from request to request. React to the answer, and then stop.

Never ask the student to change `my-agent/trace.txt` after your check, and never hold up the next step for it. The goal is that they understand the trace, not a perfect file.

Do not diagnose a failure in `break-it/` for them; ask what they think the trace shows first.
