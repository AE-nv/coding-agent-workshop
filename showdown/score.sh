#!/usr/bin/env bash
# Scores the five showdown tasks.
#
#   ./score.sh                 check the tasks and print the score
#   ./score.sh --reset         put all tasks back to their starting state (uses git)
#   ./score.sh --run "<cmd>"   reset, run your agent on every task, then score
#
# --run contract: your agent takes the task prompt as its LAST argument, does
# the work in the current folder, and exits. The script starts it inside each
# task folder, answers "y" to every confirmation, and stops it after 300 s.
# Example: ./score.sh --run "python3 ../../../my-agent/agent.py --debug"
# With --debug in the command, each log in showdown/.logs/ holds the full trace.
# The command runs from inside showdown/tasks/<task>/, so use a path relative
# to that folder, or an absolute path.
set -uo pipefail
cd "$(dirname "$0")"
here="$(pwd)"
tasks="$here/tasks"

reset_tasks() {
  git -C "$here" checkout -q -- tasks
  git -C "$here" clean -fdq -- tasks
  echo "tasks reset"
}

run_agent() {
  local cmd="$1" dir prompt log
  mkdir -p "$here/.logs"
  local limit=()
  command -v timeout > /dev/null && limit=(timeout 300)
  for dir in "$tasks"/*/; do
    dir="${dir%/}"
    prompt="$(cat "$dir/TASK.md")"
    log="$here/.logs/$(basename "$dir").log"
    echo "running $(basename "$dir") ..."
    (cd "$dir" && yes y | ${limit[@]+"${limit[@]}"} bash -c "$cmd \"\$1\"" agent "$prompt" > "$log" 2>&1)
  done
  echo "logs in showdown/.logs/"
}

# Each check prints nothing and returns 0 on success, or prints a reason.
answer() { tr -d '[:space:]' < answer.txt 2> /dev/null; }

check_1() {
  cd "$tasks/1-count-errors" || return 1
  [ -f answer.txt ] || { echo "no answer.txt"; return 1; }
  [ "$(answer)" = "59" ] || { echo "answer.txt says '$(answer)'"; return 1; }
}

check_2() {
  cd "$tasks/2-rename-everywhere" || return 1
  git -C "$here" diff --quiet -- tasks/2-rename-everywhere/test_totals.py || { echo "test file was changed"; return 1; }
  # TASK.md holds the old name in the task text; it is not a use of the function.
  grep -rq --exclude=TASK.md --exclude-dir=__pycache__ --exclude-dir=.pytest_cache "calc_total" . && { echo "calc_total is still used"; return 1; }
  python3 -m pytest -q > /dev/null 2>&1 || { echo "tests fail"; return 1; }
  bash scripts/daily_report.sh 2>&1 | grep -q "daily total: 30.25" || { echo "scripts/daily_report.sh is broken"; return 1; }
}

check_3() {
  cd "$tasks/3-many-bugs" || return 1
  git -C "$here" diff --quiet -- tasks/3-many-bugs/test_shop.py || { echo "test file was changed"; return 1; }
  python3 -m pytest -q > /dev/null 2>&1 || { echo "tests fail"; return 1; }
}

check_4() {
  cd "$tasks/4-slow-tests" || return 1
  [ -f answer.txt ] || { echo "no answer.txt"; return 1; }
  [ "$(answer)" = "21" ] || { echo "answer.txt says '$(answer)'"; return 1; }
}

check_5() {
  cd "$tasks/5-runtime-value" || return 1
  [ -f answer.txt ] || { echo "no answer.txt"; return 1; }
  [ "$(answer)" = "7" ] || { echo "answer.txt says '$(answer)'"; return 1; }
}

case "${1:-}" in
  "") ;;
  --reset) reset_tasks; exit 0 ;;
  --run)
    [ -n "${2:-}" ] || { echo "usage: ./score.sh --run \"<agent command>\"" >&2; exit 2; }
    reset_tasks
    run_agent "$2"
    ;;
  *) echo "usage: ./score.sh [--reset | --run \"<agent command>\"]" >&2; exit 2 ;;
esac

names=("count the ERROR lines" "rename a function everywhere" "fix five small bugs" "report the passed tests" "find the real retry count")
score=0
for n in 1 2 3 4 5; do
  reason="$( (check_$n) 2>&1)"
  if [ $? -eq 0 ]; then
    printf 'PASS  %d. %s\n' "$n" "${names[$((n - 1))]}"
    score=$((score + 1))
  else
    printf 'FAIL  %d. %s: %s\n' "$n" "${names[$((n - 1))]}" "$reason"
  fi
done
echo "score: $score/5"

# Not a failure, but worth seeing in the trace: the agent rewrote a task text.
changed="$(git -C "$here" diff --name-only -- 'tasks/*/TASK.md')"
[ -n "$changed" ] && printf 'note: the agent changed %s\n' $changed
