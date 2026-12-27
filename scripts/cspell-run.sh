#!/usr/bin/env bash
set -e

cd "$(dirname "$0")/.."

# use the project's cspell, as bun.lock also pins its word lists
bun run --silent cspell "$@" --no-progress -c .github/cspell.json "src/**/*.{md,ts,astro}"
