# 0:25 Chat loop, history, system prompt (15 min)

## Goal

A terminal chat program that remembers the conversation and follows a system
prompt.

From now on, Codex builds with you. You tell it what to build, it writes the
code and shows you the lines that matter, and you test every step. Read
[how we use Codex](how-we-use-codex.md) first (2 minutes). Then start Codex
in the repo root and type `$start`:

```bash
codex
```

The agent goes in `my-agent/agent.py`, in Python, with `httpx` and plain
dicts, so you see the JSON.

## Predict first

Write these down before the first step. Guessing is fine: you check them at
the end.

1. Your program sends only the **latest** message to the model, with no
   history. You type "My name is John", then "What is my name?". The model
   answers: ______________________
2. The finished program (step 3) starts its message list with one system
   message, and keeps every user message and every reply. You type a first
   message and get a reply. You type a second message and get a reply. Now
   you type a third message. How many messages are in the list that your
   program sends? ____

## Step 1: the loop

**Ask Codex** for a program in `my-agent/agent.py` that:

1. Prints a prompt, for example `> `.
2. Reads one line.
3. Sends it as the only message in a request:

   ```json
   {
     "model": "gpt-6-luna",
     "reasoning_effort": "none",
     "messages": [{"role": "user", "content": "<the line>"}]
   }
   ```

4. Prints `choices[0].message.content` from the response.
5. Repeats until you type `exit`.

**Find in the code:**
1. On which line is the request body built? Which fields does it have?
2. Which part of the response is printed?

**Test:**

```bash
python3 my-agent/agent.py
```

`> Say "hello world"` prints something with "hello world". Then type
`> My name is John`, then `> What is my name?`

## Step 2: history

The model keeps nothing between requests. The program must keep a list of
messages and send the whole list every time.

**Ask Codex** to keep a list of messages: add each user message to it, send
the whole list, and add the assistant reply to it.

**Find in the code:**
1. On which line is the assistant reply added to the list?
2. On which line is the list created? What would happen if that line were
   inside the loop?

Turn 2 then sends:

```json
"messages": [
  {"role": "user", "content": "My name is John"},
  {"role": "assistant", "content": "Nice to meet you, John!"},
  {"role": "user", "content": "What is my name?"}
]
```

**Test:** `> My name is John`, then `> What is my name?` The answer contains
John.

## Step 3: system prompt

**Ask Codex** to load a system prompt from `my-agent/system_prompt.md` and
put it first in the message list, once. The file is found relative to
`agent.py`, not to the current folder, because later you start the agent in
other folders. The text of the prompt:

```
You are a helpful assistant who always talks like a pirate.
```

**Find in the code:**
1. Where is the system message added to the list?
2. Why is it added only once, and not on every turn?

**Test:** `> Hi there!` gets an answer in pirate speak.

## Done when

- The three tests pass.
- You have checked your predictions. Ask Codex to add a temporary
  `print(len(messages))` before each call, and count again.

## If it does not work

- The model forgets everything: the assistant reply is not added to the
  list, or the list is created inside the loop.
- The pirate disappears after the first turn, or there are several system
  messages: the system message is added in the wrong place.

## After the exercise

**Teach-back:** explain to your neighbour why the model forgot the name
before step 2. Your neighbour may only ask "why?". Then swap.

## Quiz (after the exercise)

Type `$quiz-me` in Codex, or answer these yourself:

- Why must you send the entire history with every request?
- What happens to the cost of each request as the conversation grows?
- Same prompt twice: same answer? Why, or why not?
- Can a user message override the system prompt? What does that mean for security?
