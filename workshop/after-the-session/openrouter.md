# Use cheap cloud models with OpenRouter

[OpenRouter](https://openrouter.ai/) gives you one key for models of many
providers. It accepts the OpenAI Chat Completions format. So your agent
works with a different URL, key header and model name.

With one key you can run the same harness on many models, and compare the
scores. That is the main idea of the workshop: you improve the harness, and
the model is one part that you can change.

## 1. Get a key

1. Make an account on [openrouter.ai](https://openrouter.ai/).
2. Make a key under **Keys**. Set a credit limit on the key, so that a loop
   in your agent cannot spend much.
3. Put the key in `.env`, never in your code:
   `OPENROUTER_API_KEY=...`. The file `.env` stays out of git.

Some models are free. Their id ends in `:free`, and they have a low limit
of requests per minute and per day. The other models cost a small amount
per request. The [model list](https://openrouter.ai/models) shows the price
and whether a model supports tools. Choose a model with tool support.

Free models can store your prompts. Do not send secrets or code that you
must keep private. The privacy settings in your account control which
providers OpenRouter uses.

## 2. Point your agent at OpenRouter

Change three things in `my-agent/agent.py`:

| What | Azure (workshop) | OpenRouter |
| --- | --- | --- |
| URL | `$AZURE_OPENAI_ENDPOINT/openai/v1/chat/completions` | `https://openrouter.ai/api/v1/chat/completions` |
| Key header | `api-key: $AZURE_OPENAI_API_KEY` | `Authorization: Bearer $OPENROUTER_API_KEY` |
| `model` | `gpt-6-luna` | a model id from the list, for example `<provider>/<model>` |

If a model does not accept `reasoning_effort`, remove the field.

Test the key with `curl` first:

```bash
curl https://openrouter.ai/api/v1/chat/completions \
  -H "Authorization: Bearer $OPENROUTER_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{"model": "<model id>", "messages": [{"role": "user", "content": "Hello, who are you?"}]}'
```

## 3. Compare models

1. Make the model a command-line option or an environment variable, so
   that you can change it without a code change.
2. Run the showdown (`showdown/README.md`) with three or four models.
   Write down the score and the number of requests per task.
3. Read the traces in `showdown/.logs/`. Does a model fail on a different
   task, or for a different reason?
4. Change one thing in your harness, and run the showdown on all models
   again. Does the change help every model?

The scores change from run to run. Run each model more than once before
you compare.

## Check yourself

- [ ] Why can the same agent code talk to Azure, OpenRouter and a local
      server?
- [ ] A cheap model fails a task, and a better system prompt fixes it.
      Is that a better result than a more expensive model? Why?
