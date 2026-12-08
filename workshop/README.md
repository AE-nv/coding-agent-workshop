# Exercises

Do the exercises in order. Each one ends with something that you write or
explain yourself: a prediction, an annotated trace, a diagnosis or a score.
Codex can help you build, but it cannot do that part for you. Read
[how we use Codex](how-we-use-codex.md) before exercise 02.

| Time | File | You leave with |
| --- | --- | --- |
| 0:00 | [00-setup.md](00-setup.md) | A terminal that prints `environment OK` |
| 0:10 | [01-be-the-harness.md](01-be-the-harness.md) | A tool call done by hand, with prepared request files |
| 0:25 | [02-chat-loop.md](02-chat-loop.md) | A chat program that remembers and has a persona |
| 0:40 | [03-tool-loop.md](03-tool-loop.md) | An annotated trace |
| 1:00 | Break (10 min) | |
| 1:10 | [04-real-tools.md](04-real-tools.md) | An agent that fixes a failing test |
| 1:35 | [05-break-it.md](05-break-it.md) | Three written diagnoses |
| 1:50 | [06-showdown.md](06-showdown.md) | Two scores and one lesson |
| Extra | [07-bonus.md](07-bonus.md) | One modern agent feature, built yourself |

## About the predictions

Most exercises start with "Predict first": a few questions about what will
happen. You answer them before you build or send anything.

These are guesses. A wrong guess is fine, and it is often more useful than a
right one: you check it yourself at the end of the exercise, and the
difference shows what you did not expect. So do not look up the answer, and
do not ask Codex for it. Write your guess down, or say it to Codex, and go on.

## The API in one page

Every exercise uses one HTTP endpoint. The values come from `.env`, which
every terminal loads into the environment before each prompt.

```
POST $AZURE_OPENAI_ENDPOINT/openai/v1/chat/completions
Content-Type: application/json
api-key: $AZURE_OPENAI_API_KEY
```

```json
{
  "model": "gpt-6-luna",
  "reasoning_effort": "none",
  "messages": [{"role": "user", "content": "Hello"}]
}
```

The answer is in `choices[0].message` of the response.

**Remember:** on this model, a request with `tools` works only with
`"reasoning_effort": "none"`. Send that field in every request.

Build your agent in Python. `httpx` with plain dicts is recommended, so that
you see the JSON. The `openai` package also works: set its base URL to
`$AZURE_OPENAI_ENDPOINT/openai/v1`, send the key in the `api-key` header, and
pass `reasoning_effort="none"`.

The whole room shares one deployment, so a request can be slow. Use a timeout
of at least 120 seconds.
