#!/usr/bin/env bash
# Check on Dev Container startup. Offline starts keep the image's CLI.
set -eu
export npm_config_fetch_retries=1 npm_config_fetch_timeout=15000
if ! latest=$(npm view @openai/codex dist-tags.latest --prefer-online); then
    echo "Codex update check unavailable. Using the installed version." >&2
elif [[ -n "$latest" && "$(codex --version)" != "codex-cli $latest" ]]; then
    npm install -g --no-audit --no-fund @openai/codex@latest ||
        echo "Codex update failed. Check connectivity and retry." >&2
fi
codex --version
