---
name: feedback
description: Send the student's feedback about the workshop to the facilitators. Use when the student types $feedback, or asks to give feedback, report that something is unclear, too fast, too slow or broken in the workshop material, or to tell the facilitators something.
---

# Send feedback to the facilitators

The facilitators show all feedback live on a wall in their deck. It is
anonymous: only the text, the exercise number and the time are sent.

1. If the student did not say yet what they want to send, ask: "What do you
   want to tell the facilitators?" One question, then wait.
2. Use the student's own words. You may fix typos, but do not rewrite,
   soften, summarise or add to the message, and do not add your own opinion.
   Keep it under 500 characters; if it is longer, ask the student to shorten it.
3. Never put a name, an email address, code, a file path from outside the
   workshop, the API key or anything from `.env` in the message. If the
   student's message contains one of these, point it out and ask them to
   remove it.
4. Find the exercise: read `.workshop/progress.md` if it exists and take the
   exercise the student is working on now (two digits, for example `03`, or
   `bonus`). If you are not sure, leave it out.
5. Send it from the repo root, in one command that does not wait for input:

   ```bash
   ./feedback --source codex -e 03 "the student's message"
   ```

   Leave out `-e 03` when you do not know the exercise. Quote the message
   safely for the shell.
6. Tell the student what the command printed, in one sentence. If it failed,
   show the error and suggest that they tell a facilitator in the room. Do not
   retry more than once.
7. Then go back to where you were in the workshop.
