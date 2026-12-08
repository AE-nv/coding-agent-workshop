# 0:40 Tool loop (20 min)

## Goal

Your program now does automatically what you did by hand at 0:10.

## Predict first

Your agent offers the model a `get_secret` tool. You type "What is the
secret?" and wait until the answer is printed. How many HTTP requests does
your program send **to the model API** in that time? ____ What is each
request for?

## Step 1: send the tool definition

**Ask Codex** to send a `get_secret` tool with every request. It returns a
fixed secret that you choose. Keep `"reasoning_effort": "none"`: without it,
this model rejects requests with tools.

**Find in the code:** where is the tool definition, and which field does the
model read to decide when to use the tool? It must look like this:

```json
"tools": [{"type": "function", "function": {
  "name": "get_secret",
  "description": "Gets the magical secret value",
  "parameters": {"type": "object", "properties": {}}
}}]
```

**Test:** ask `What is the secret?` Nothing works yet: your program prints
`None`. The reply has no text, only `tool_calls`, and your program prints
only the text. That is expected; step 2 handles it.

## Step 2: the tool loop

This is the heart of every coding agent.

**Ask Codex** for the tool loop. After each response, the program looks at
`choices[0].message`:

- **It has `tool_calls`:**
  1. Add the assistant message, with its `tool_calls`, to the list.
  2. For each tool call, run the tool and add a tool message:

     ```json
     {"role": "tool", "tool_call_id": "<id of the call>", "content": "<result as text>"}
     ```

  3. Send the list again, without waiting for the user.
- **It has no `tool_calls`:** print `content`, add the message to the list,
  and wait for the user.

Ask for a limit too: at most 10 rounds, so that a confused model cannot loop
forever.

**Find in the code:**
1. Where does the tool message get its `tool_call_id` from?
2. Which line sends the list again, without waiting for the user? And where
   is the round limit checked?

**Test:** `> What is the secret?` prints your secret.

## Step 3: a --debug flag

**Ask Codex** for a `--debug` flag. With `--debug`, the program prints each
message when it is added to the list, one line per message, and one line per
HTTP request with the token usage from the response (`usage`). It also saves
the same trace in `my-agent/trace.txt`: next to `agent.py`, not in the
current folder, so that the agent does not find its own trace when it works
in another folder.

```
[1] system     You are a coding assistant...
[2] user       What is the secret?
    (request 1: 88 prompt tokens, 15 completion tokens)
[3] assistant  tool_calls: get_secret({}) id=call_1
[4] tool       call_1 -> "Key lime pie"
    (request 2: 118 prompt tokens, 9 completion tokens)
[5] assistant  The secret is Key lime pie.
```

**Find in the code:** where is the token usage read from the response?

**Test:**

```bash
python3 my-agent/agent.py --debug
```

Ask `What is the secret?` You see a trace like the one above, and
`my-agent/trace.txt` exists. You use this trace for the rest of the workshop.

## Step 4: annotate the trace

This step is yours, not Codex's. Open `my-agent/trace.txt` in the editor. At the end
of each message line (the lines that start with `[1]`, `[2]`, ...), write
**M** if the model wrote it, or **P** if your program wrote it. Then count
the HTTP requests.

Then check your labels with `$explain-trace` in Codex. It checks them once.

## Done when

You have marked every line M or P, and you have counted the HTTP requests.
Compare the count with your prediction.

## If it does not work

- The API rejects the tool message: the assistant message with `tool_calls`
  was not added to the list before it.
- Nothing happens after the tool runs: the list is not sent again.
- The API says the `tool_call_id` is not found: it does not match the `id`
  of the call.
- The model asks for **several** tools in one reply. All of them must run,
  with one tool message per call, in order, before the next request.
- You only see `400 Bad Request`: ask Codex to print the `error.message`
  from the response body. It says exactly what is wrong.

## Quiz (after the exercise)

Type `$quiz-me` in Codex, or answer these yourself:

- Who executes the tool: the model or your program?
- Why must you call the model again after the tool result?
- What are the four message types in a tool-call exchange, and in which order
  do they come?
- What could go wrong without the round limit?
