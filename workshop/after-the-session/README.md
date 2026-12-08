# After the session: make the agent your own

After the session, the workshop key stops working. Your agent and Codex in
the codespace then get HTTP 401. Your code still works: it only needs
another model.

First, save your agent in your fork. In the codespace terminal:

```bash
git add my-agent
git commit -m "My coding agent"
git push
```

The file `.env` with the workshop key stays out of git (`.gitignore`).

Then choose a next step:

| Guide | What you do | Cost |
| --- | --- | --- |
| [Local models](local-models.md) | Run the agent on your laptop with LM Studio or Ollama. | Free; needs a laptop with enough RAM. |
| [OpenRouter](openrouter.md) | Use one key for many cloud models, and compare them. | Some models are free; the others cost a little per request. |
| [A real CLI](cli.md) | Make the agent a command that you install and use every day. | No model change. |

Your agent sends the same Chat Completions request to each of these
servers. Only three things change: the URL, the key header and the model.
