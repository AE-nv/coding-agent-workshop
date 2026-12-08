---
name: hint
description: Help the student decide what to ask for next in the current workshop exercise, or why a test fails, without giving the answer. Use when the student says "hint", "I'm stuck", "what now", or "give me a clue".
---

# Hint

The student is stuck: they don't know what to ask you to build next, or a test fails and they don't see why. Hints go up one level each time the student asks again in the same exercise. Start at level 1 unless a previous hint was given in this conversation.

1. **Question**: ask what they expected to happen and what actually happened. Often that is enough.
2. **Where to look**: name the concept and the place (a message role, a field in the response, a step in the exercise file, a line of the `--debug` trace, a line in `my-agent/agent.py`).
3. **What to ask**: suggest, in plain words, what they could ask you to build or change next. Let them say it to you in their own words.
4. **Show the cause**: point to the exact lines in their code or trace that cause the problem, and say what is wrong. Then let them decide what to ask you to change.

Never go beyond level 4. Do not change code during a hint. In the break-it round, never give the diagnosis: stay at levels 1 and 2.
