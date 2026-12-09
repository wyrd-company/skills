#!/usr/bin/env bash
# Runs the Modern Web Guidance CLI at the version this skill pins, with its telemetry off.
# Run it from the root of the project you are working on, by its full path:
#   bash <skill-dir>/scripts/guidance.sh <search|retrieve|list|legacy-scan> [args...]
# The CLI reads the project's .mwgrc from the current directory, so running it from elsewhere
# skips the project's opt-ins.
#
# The CLI sends each search query to Google unless telemetry is off, and a query can name the
# project or its feature, so every call goes through this script. DISABLE_TELEMETRY takes
# precedence over any .mwgrc setting. The --telemetry=false flag is not used: legacy-scan
# rejects it.
#
# Nothing proposes updates to this pin yet (see the skill's README): when you bump it, keep to the
# 3-day release cooldown in the dependency security standard and read the release notes first.
set -euo pipefail

version=1.0.3
export DISABLE_TELEMETRY=1

if command -v pnpm >/dev/null 2>&1; then
  exec pnpm --silent dlx "modern-web-guidance@${version}" "$@"
fi
exec npx --yes --quiet "modern-web-guidance@${version}" "$@"
