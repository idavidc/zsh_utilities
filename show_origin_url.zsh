#!/bin/zsh

ORIGIN_URL=$(git remote get-url origin 2>/dev/null)

if [[ -z "$ORIGIN_URL" ]]; then
  echo "Error: No 'origin' remote found, or not a git repository." >&2
  exit 1
fi

# Convert SSH-style URL to HTTP
DISPLAY_URL="$ORIGIN_URL"
if [[ "$ORIGIN_URL" == git@* ]]; then
  # git@host:path -> https://host/path
  rest="${ORIGIN_URL#git@}"
  host="${rest%%:*}"
  path="${rest#*:}"
  DISPLAY_URL="https://${host}/${path}"
fi

printf '\e]8;;%s\a%s\e]8;;\a\n' "$DISPLAY_URL" "$DISPLAY_URL"
