#!/usr/bin/env bash
set -euo pipefail

# Fails if tracked files include secrets (.env), archives, or node_modules.
violations=0

while IFS= read -r -d '' file; do
  base="$(basename "$file")"
  case "$file" in
    node_modules/*|*/node_modules/*)
      echo "ERROR: Tracked node_modules path: $file"
      violations=$((violations + 1))
      ;;
    *.zip|*.tar|*.tar.gz|*.tgz|*.rar|*.7z)
      echo "ERROR: Tracked archive file: $file"
      violations=$((violations + 1))
      ;;
  esac

  if [[ "$base" == ".env" || ( "$base" == .env.* && "$base" != ".env.example" ) ]]; then
    echo "ERROR: Tracked environment file: $file"
    violations=$((violations + 1))
  fi
done < <(git ls-files -z)

if [[ "$violations" -gt 0 ]]; then
  echo "Repository hygiene check failed with $violations violation(s)."
  exit 1
fi

echo "Repository hygiene check passed."
