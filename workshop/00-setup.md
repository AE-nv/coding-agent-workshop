# 0:00 Demo and setup check (10 min)

## Watch

The facilitator runs a finished agent on `demo/` with the prompt
"make the tests pass". Look at what it does:

1. It lists the files.
2. It reads the test.
3. It edits one line.
4. It runs the tests again.

While you watch, think about these questions:

- How many times does it call the model?
- Who decides to run the tests: the model or the program?

That agent is under 300 lines of code. You will build one like it today.

## Do

1. Open your codespace. If VS Code asks whether you trust the authors of
   the files, click **Trust Folder & Continue**. Close the Chat panel on
   the right (the ×): today you use Codex in the terminal.
2. Get the key: open the link that the facilitator shows on screen, and
   copy the key with the copy button on that page.
3. In the file explorer on the left, click `.env`. Paste the key after
   `AZURE_OPENAI_API_KEY=`, without spaces or quotes. Save the file
   (Ctrl+S, or Cmd+S on a Mac).

   If `.env` does not exist, make it first in the terminal:
   `cp .env.example .env`

4. In the terminal, run:

   ```bash
   ./check.sh
   ./check.sh --codex
   ```

   Every terminal loads `.env` again before each prompt, so you do not need
   a new terminal.

## Done when

Your terminal prints `environment OK` and then `codex OK`.

| It prints | Do this |
| --- | --- |
| `environment ready, key missing` | The key is not in `.env`, or the file is not saved (a dot on the editor tab means unsaved). |
| `model call failed: HTTP 401` | The key is wrong. Copy it again. |
| `model call failed: HTTP 404` | The endpoint or deployment in `.env` is wrong. Ask the facilitator. |
| `missing tool: ...` | Your codespace did not finish its setup. Run `bash .devcontainer/post-create.sh`. |
| `codex failed` | Run `bash .devcontainer/post-create.sh`, open a new terminal, and try again. |
| `note: this terminal picks up the key from .env at the next prompt` | Nothing is wrong: press Enter once, and the terminal has the key. |

Never commit `.env` and never paste the key into a source file.

Then read [how we use Codex](how-we-use-codex.md) (2 minutes).
