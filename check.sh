#!/usr/bin/env bash
# Checks that the workshop environment works.
#
#   ./check.sh          tools present, key set, one model call with a tool
#   ./check.sh --codex  also checks that Codex CLI answers
#
# The key is never printed.
set -uo pipefail
cd "$(dirname "$0")"

check_codex=false
case "${1:-}" in
  "") ;;
  --codex) check_codex=true ;;
  *) echo "usage: ./check.sh [--codex]" >&2; exit 2 ;;
esac

for tool in git curl rg jq python3 node codex; do
  if ! command -v "$tool" > /dev/null 2>&1; then
    echo "missing tool: $tool"
    exit 1
  fi
done

# The key as this terminal sees it, to warn when the terminal is behind .env.
shell_key="$(printf '%s' "${AZURE_OPENAI_API_KEY:-}" | tr -d '[:space:]')"

# .env wins over values in the shell, so a freshly pasted key works at once.
if [ -f .env ]; then
  set -a; . ./.env; set +a
fi

AZURE_OPENAI_API_KEY="$(printf '%s' "${AZURE_OPENAI_API_KEY:-}" | tr -d '[:space:]')"
if [ -z "$AZURE_OPENAI_API_KEY" ]; then
  echo "environment ready, key missing"
  exit 1
fi

# Accept the endpoint with or without a trailing /openai/v1 (the infra output
# includes it), and ignore spaces that came along with a paste.
endpoint="$(printf '%s' "${AZURE_OPENAI_ENDPOINT:-}" | tr -d '[:space:]')"
endpoint="${endpoint%/}"; endpoint="${endpoint%/openai/v1}"; endpoint="${endpoint%/}"
deployment="${AZURE_OPENAI_DEPLOYMENT:-gpt-6-luna}"

# check.sh reads .env itself, but curl, Codex and your agent use the terminal's
# variables. Say so when they differ from .env.
terminal_note() {
  if [ "$shell_key" != "$AZURE_OPENAI_API_KEY" ]; then
    echo "note: this terminal picks up the key from .env at the next prompt (press Enter once). The check above already used it."
  fi
}

if $check_codex; then
  out="$(mktemp)"
  if command -v timeout > /dev/null; then
    timeout 60 codex exec "Reply with only the word OK" < /dev/null > "$out" 2>&1
  else
    codex exec "Reply with only the word OK" < /dev/null > "$out" 2>&1
  fi
  status=$?
  if [ "$status" -eq 0 ] && grep -q "OK" "$out"; then
    echo "codex OK"
    terminal_note
    rm -f "$out"
    exit 0
  fi
  echo "codex failed"
  [ "$status" -eq 124 ] && echo "timed out after 60 s"
  grep -v '^[[:space:]]*$' "$out" | tail -n 1
  rm -f "$out"
  exit 1
fi

body="$(jq -n --arg model "$deployment" '{
  model: $model,
  reasoning_effort: "none",
  messages: [{role: "user", content: "Reply with the word OK."}],
  tools: [{type: "function", function: {
    name: "get_secret",
    description: "Gets the magical secret value",
    parameters: {type: "object", properties: {}}
  }}]
}')"

response="$(mktemp)"
http_status="$(curl -sS -o "$response" -w '%{http_code}' --max-time 60 \
  -H "Content-Type: application/json" \
  -H "api-key: $AZURE_OPENAI_API_KEY" \
  -d "$body" \
  "$endpoint/openai/v1/chat/completions" 2> /dev/null)"

if [ "$http_status" = "200" ]; then
  echo "environment OK"
  terminal_note
  rm -f "$response"
  exit 0
fi

echo "model call failed: HTTP $http_status"
message="$(jq -r '.error.message // .message // empty' "$response" 2> /dev/null | head -n 1)"
[ -z "$message" ] && message="$(head -n 1 "$response" 2> /dev/null)"
[ -n "$message" ] && echo "$message"
rm -f "$response"
exit 1
