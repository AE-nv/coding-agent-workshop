#!/usr/bin/env bash
# Sends one request file to the model and shows the reply in readable form.
#
#   ./send.sh 1-question.json
#
# It first prints the curl command that it runs (without the key), so you see
# exactly what goes to the model. The full reply is saved in last-reply.json.
set -uo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
repo="$(cd "$here/../.." && pwd)"

file="${1:-}"
if [ -z "$file" ]; then
  echo "usage: ./send.sh <request file>   for example: ./send.sh 1-question.json" >&2
  exit 2
fi
if [ ! -f "$file" ]; then
  echo "file not found: $file" >&2
  echo "Are you in the folder workshop/harness? Run: cd $here" >&2
  exit 2
fi
if ! jq empty "$file" 2> /dev/null; then
  echo "$file is not valid JSON. Check the quotes and commas near the line you changed:" >&2
  jq empty "$file" 2>&1 | head -n 1 >&2
  exit 1
fi
if grep -q "TYPE YOUR SECRET HERE" "$file"; then
  echo "Fill in your secret first: in $file, replace TYPE YOUR SECRET HERE and save." >&2
  exit 1
fi

# Read the key and endpoint from .env, so this works in every terminal.
if [ -f "$repo/.env" ]; then
  set -a; . "$repo/.env"; set +a
fi
key="$(printf '%s' "${AZURE_OPENAI_API_KEY:-}" | tr -d '[:space:]')"
endpoint="$(printf '%s' "${AZURE_OPENAI_ENDPOINT:-}" | tr -d '[:space:]')"
endpoint="${endpoint%/}"; endpoint="${endpoint%/openai/v1}"; endpoint="${endpoint%/}"
if [ -z "$key" ] || [ -z "$endpoint" ]; then
  echo "The key or endpoint is missing. Paste the key in .env (see workshop/00-setup.md)." >&2
  exit 1
fi

url="$endpoint/openai/v1/chat/completions"
echo "Sending $file:"
echo "  curl -sS $url \\"
echo "    -H \"Content-Type: application/json\" -H \"api-key: \$AZURE_OPENAI_API_KEY\" \\"
echo "    -d @$file"
echo

reply="$here/last-reply.json"
status="$(curl -sS -o "$reply" -w '%{http_code}' --max-time 120 \
  -H "Content-Type: application/json" \
  -H "api-key: $key" \
  -d @"$file" \
  "$url")"

if [ "$status" != "200" ]; then
  echo "The model API answered HTTP $status:"
  jq -r '.error.message // .' "$reply" 2> /dev/null || cat "$reply"
  exit 1
fi

echo "Reply (HTTP 200). This is choices[0] of the response:"
jq '.choices[0] | {
  finish_reason,
  message: ({role: .message.role, content: .message.content}
            + (if .message.tool_calls then {tool_calls: .message.tool_calls} else {} end))
}' "$reply"
jq -r '.usage | "Tokens: \(.prompt_tokens) sent (prompt), \(.completion_tokens) received (completion)"' "$reply"
echo "The full reply is in last-reply.json."
