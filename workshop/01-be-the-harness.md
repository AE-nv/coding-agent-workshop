# 0:10 Be the harness by hand (15 min, coding agent off)

## Goal

See that the model only **asks** for a tool call. Your program (today: you)
runs the tool.

Work in pairs. Do not use Codex in this block. All files are ready in
`workshop/harness/`. You read them, fill in one value, and send them.

## Predict first

Guess before you send anything. A wrong guess is fine: you check it in
step 2.

1. You ask the model "What is the secret?" and give it a tool called
   `get_secret`. What will the reply contain? Pick one:
   - a. The secret.
   - b. An error, because there is no secret anywhere.
   - c. A request to run `get_secret`, and no answer yet.
   - d. A message that the model cannot know the secret.
2. Where does the secret come from?

## Step 0: go to the folder

In the terminal:

```bash
cd workshop/harness
```

In the file explorer on the left, open the folder `workshop/harness` too.

## Step 1: send a question with a tool

Click `1-question.json` in the file explorer and read it. It holds one user
message (the question) and one tool that the model may ask for:
`get_secret`. There is no secret anywhere.

`"reasoning_effort": "none"` is required on this model whenever you send
`tools`.

Send it:

```bash
./send.sh 1-question.json
```

Type the `./` in front: it means "the file `send.sh` in this folder". The
terminal does not look in the current folder by itself.

`send.sh` first shows the `curl` command that it runs, so you see exactly
what goes to the model. Then it shows the reply in readable form.

## Step 2: read the reply

The reply holds a request and no answer. Look at these three fields:

- `content`: what is in it? Why?
- `tool_calls`: what does the model ask for? Who must do it?
- `finish_reason`: why did the model stop?

Also look at the token line. You need token counts later in the workshop.

## Step 3: run the tool yourself

You are the program now. The model asked for `get_secret`, so you "run" it:
you make up the secret.

Click `2-answer.json` and read it. It holds the whole conversation that the
program sends back:

1. **user**: the question from step 1.
2. **assistant**: the reply from step 2, with its `tool_calls`. The `id` is
   simplified to `call_1`. The model has no memory, so the program must send
   the model's own request back.
3. **tool**: the result of the tool. Its `tool_call_id` says which call it
   answers.

Fill in **one** thing: in the last message, replace `TYPE YOUR SECRET HERE`
with a secret that you make up. Keep the quotes. Save the file (Ctrl+S, or
Cmd+S on a Mac).

Send it:

```bash
./send.sh 2-answer.json
```

## Done when

- The second reply states your secret.
- You can say, as a pair, who ran the tool, and how many HTTP requests this
  cost.

## Try to break it (optional)

Each file is ready to send. Read the error and say why the API cares.

| Command | What is different |
| --- | --- |
| `./send.sh try-without-reasoning-effort.json` | The question without `"reasoning_effort": "none"` |
| `./send.sh try-without-assistant-message.json` | The answer without the assistant message |
| `./send.sh try-wrong-id.json` | The tool message answers `call_2`, which does not exist |

Also try a secret that is clearly a lie, for example
`There is no secret`. Does the model question it?

Want to see the raw request? Copy the `curl` command that `send.sh` shows
and run it yourself.

## If it does not work

| You see | Do this |
| --- | --- |
| `send.sh: command not found` | Type `./send.sh`, with `./` in front. |
| `file not found` | You are not in `workshop/harness`. Run the `cd` command that the message shows. |
| `Fill in your secret first` | Replace `TYPE YOUR SECRET HERE` in `2-answer.json`, and save. |
| `is not valid JSON` | A quote or comma is missing near the line you changed. Compare with the other lines. |
| `The key or endpoint is missing` | The key is not in `.env`. See [00-setup.md](00-setup.md). |
| The editor shows a dot on the tab | The file is not saved yet. Press Ctrl+S (Cmd+S on a Mac). |

## Quiz (after the exercise)

- Who executed `get_secret`: the model, Azure, or you?
- Why must you send back the assistant message with `tool_calls`, although
  the model wrote it?
- The model has no memory. How did it know which question the secret
  answers?
- Which three message roles have you seen now, and who writes each one?
- `2-answer.json` uses the id `call_1`, not the real id from your reply in
  step 2, and it still works. What does that tell you about what the API
  remembers between requests?
