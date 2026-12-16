#!/usr/bin/env bash
set -euo pipefail
payload=$(cat)
# Bez jq sprawdzamy całe wejście hooka.
if command -v jq >/dev/null 2>&1; then
  command_text=$(jq -r '.tool_input.command // empty' <<<"$payload")
else
  command_text=$payload
fi
if [[ "$command_text" == *"--env prod"* || "$command_text" == *"prod.db"* ]]; then
  echo 'Zablokowano operację na środowisku chronionym.' >&2; exit 2
fi
exit 0
