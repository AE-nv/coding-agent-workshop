#!/usr/bin/env bash
# Runs once, when the codespace or dev container is created.
set -euo pipefail

workspace="$(cd "$(dirname "$0")/.." && pwd)"
# Pinned: a new Codex release can break against Azure. Bump only after a dry run.
# .codex/config.toml switches off the background server and in-app updates,
# so this version is the one that runs. Do a dry run with a fresh codespace
# shortly before each session.
codex_version="0.169.0"

# The python base image ships a Yarn apt source with an expired signing key.
# Then "apt-get update" fails and the whole setup stops. We do not need Yarn.
sudo rm -f /etc/apt/sources.list.d/yarn.list

# Search and JSON tools, and bubblewrap for the sandboxing bonus track.
sudo apt-get update -qq
sudo apt-get install -y -qq ripgrep jq bubblewrap > /dev/null

# Codex CLI and the Python packages (httpx, openai, pytest, mcp).
npm install -g --silent "@openai/codex@$codex_version"
python3 -m pip install --quiet --disable-pip-version-check -r "$workspace/requirements.txt"

# Students only paste the key: .env already exists.
[ -f "$workspace/.env" ] || cp "$workspace/.env.example" "$workspace/.env"

# Every terminal reloads .env before each prompt: PROMPT_COMMAND comes from
# containerEnv in devcontainer.json, so it also works in terminals that opened
# before this script finished.

# Codex reads model_provider and model_providers only from the user-level
# config, so the provider lives in .devcontainer/codex-provider.toml. Write it
# first, then the repo's .codex/config.toml, and trust the repo so that the
# project file (for example "model") applies too.
mkdir -p ~/.codex
{
  cat "$workspace/.devcontainer/codex-provider.toml"
  echo
  cat "$workspace/.codex/config.toml"
  printf '\n[projects."%s"]\ntrust_level = "trusted"\n' "$workspace"
} > ~/.codex/config.toml

git config --global --add safe.directory "$workspace"

# Break-it material: a 200 KB log, generated so that it is not in git.
python3 "$workspace/break-it/make_big_log.py"

echo "Setup complete. Open a new terminal and run ./check.sh"
