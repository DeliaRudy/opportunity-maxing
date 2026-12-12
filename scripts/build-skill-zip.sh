#!/usr/bin/env bash
# Builds dist/opportunity-maxing-skill.zip: the core skill on its own, for
# uploading to Claude.ai or the Claude desktop app (Settings → Capabilities → Skills).
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
mkdir -p "$root/dist"
rm -f "$root/dist/opportunity-maxing-skill.zip"
cd "$root/skills"
zip -rq "$root/dist/opportunity-maxing-skill.zip" opportunity-maxing -x '*.DS_Store'
echo "Built dist/opportunity-maxing-skill.zip"
