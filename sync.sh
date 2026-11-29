#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
cd "$ROOT"

MSG="${1:-chore: 同步本地修改到 GitHub Pages}"

# 1. Ensure local HTTP server on port 8080 is running
if ! lsof -i :8080 -sTCP:LISTEN >/dev/null 2>&1; then
  nohup python3 -m http.server 8080 --directory "$ROOT" >/tmp/weiweigame_8080.log 2>&1 &
  echo "[sync] Started local server on http://127.0.0.1:8080/"
else
  echo "[sync] Local server already running on http://127.0.0.1:8080/"
fi

# 2. Commit & push tracked modifications (post-commit hook pushes to origin/master automatically)
if ! git diff --quiet || ! git diff --cached --quiet; then
  git add -u
  git commit -m "$MSG"
else
  echo "[sync] No tracked changes to commit; pushing any unpushed commits..."
  git -c http.version=HTTP/1.1 -c http.postBuffer=524288000 push origin master
fi

# 3. Wait for GitHub Pages deployment if gh CLI is available
if command -v gh >/dev/null 2>&1; then
  sleep 2
  RUN_ID="$(gh run list -L 1 --json databaseId -q '.[0].databaseId' || true)"
  if [ -n "$RUN_ID" ]; then
    gh run watch "$RUN_ID" --exit-status
  fi
fi

echo "[sync] Local:  http://127.0.0.1:8080/"
echo "[sync] Remote: https://liaoyichu.github.io/weiweigame/"
