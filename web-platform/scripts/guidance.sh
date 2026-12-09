#!/usr/bin/env bash
# Runs the Modern Web Guidance CLI at the version this skill pins, with its telemetry off.
# Usage: bash scripts/guidance.sh <search|retrieve|list|legacy-scan> [args...]
#
# The CLI sends each search query to Google unless telemetry is off, and a query can name the
# project or its feature, so every call goes through this script.
# Renovate does not update this pin: when you bump it, keep to the 3-day release cooldown in the
# dependency security standard and read the release notes first.
set -euo pipefail

version=1.0.3
export DISABLE_TELEMETRY=1

if command -v pnpm >/dev/null 2>&1; then
  exec pnpm --silent dlx "modern-web-guidance@${version}" "$@" --telemetry=false
fi
exec npx --yes --quiet "modern-web-guidance@${version}" "$@" --telemetry=false
