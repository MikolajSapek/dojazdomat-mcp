#!/usr/bin/env bash
# Offline gate: every manifest parses as JSON, then the manifest and directory-rule test runs without its one network call.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."

shopt -s nullglob
manifests=(plugin.json .mcp.json mcp.json mcp_config.json gemini-extension.json
  .claude-plugin/*.json .codex-plugin/plugin.json .cursor-plugin/plugin.json
  .agents/plugins/marketplace.json openai/codex-overlay.json)
for f in "${manifests[@]}"; do
  [ -f "$f" ] || continue
  python3 -c 'import json, sys; json.load(open(sys.argv[1]))' "$f" || { echo "FAIL: $f is not valid JSON" >&2; exit 1; }
done

SKIP_LIVE=1 bash tests/manifest-test.sh
