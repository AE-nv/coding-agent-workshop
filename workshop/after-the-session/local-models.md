# Run your agent on a local model

Your agent sends requests in the OpenAI Chat Completions format. LM Studio
and Ollama accept the same format on your own laptop. So your agent runs
locally with a different URL, no key and no cost.

A local model shows you how much the model does, and how much the harness
does. Small models make more mistakes. Run the showdown on a local model
and compare the score with the score on Azure.

Do this on your laptop, not in a codespace. A codespace has no GPU, and it
cannot reach `localhost` on your laptop. Clone your fork to your laptop
first.

## 1. Get a server and a model

Choose one of the two servers.

**LM Studio** (an app with a window):

1. Install [LM Studio](https://lmstudio.ai/).
2. Download a model with tool support. LM Studio shows a tool icon next to
   these models. A model of about 7B parameters runs on most laptops. A
   larger model gives better results, but needs more RAM.
3. Start the server in the **Developer** tab. The URL is usually
   `http://localhost:1234`. Turn on verbose logging to see every request
   that your agent sends.

**Ollama** (a command-line tool):

1. Install [Ollama](https://ollama.com/).
2. Choose a model with the **tools** label in the
   [model library](https://ollama.com/search?c=tools), and download it:
   `ollama pull <model>`.
3. Ollama runs a server on `http://localhost:11434`.

Test the server with `curl` before you change your agent:

```bash
curl http://localhost:1234/v1/chat/completions \
  -H "Content-Type: application/json" \
  -d '{"model": "<model id>", "messages": [{"role": "user", "content": "Hello, who are you?"}]}'
```

For Ollama, use port `11434` and the model name from `ollama pull`.

## 2. Point your agent at the server

Change three things in `my-agent/agent.py`:

| What | Azure (workshop) | LM Studio | Ollama |
| --- | --- | --- | --- |
| URL | `$AZURE_OPENAI_ENDPOINT/openai/v1/chat/completions` | `http://localhost:1234/v1/chat/completions` | `http://localhost:11434/v1/chat/completions` |
| Key header | `api-key: ...` | none | none |
| `model` | `gpt-6-luna` | the model id that LM Studio shows | the name from `ollama pull` |

Many small models do not accept `reasoning_effort`. If you get an error
about this field, remove it from the request.

Tip: read the three values from environment variables. Then you can change
the model without a code change.

## 3. Try it

- Ask the same questions as in exercises 03 and 04. Does the model call the
  tools? Does it stop at the right moment?
- Run the showdown (`showdown/README.md`). Compare the score with the score
  on Azure.
- In LM Studio, change the temperature (0 gives the same answer each time,
  1 gives more variation) and run the showdown again.
- Some small models write a tool call as JSON in the reply text, not in
  `tool_calls`. How must your agent change to support this? The original
  C# version of this workshop did this:
  <https://github.com/jovaneyck/ai-coding-agent>.

## Check yourself

- [ ] What are the differences between a local model and a cloud API for
      cost, privacy, quality and speed?
- [ ] When do you want temperature 0, and when a higher value?
- [ ] Why do so many servers use the OpenAI request format?
