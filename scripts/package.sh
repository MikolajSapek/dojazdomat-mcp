#!/usr/bin/env bash
# Build the upload zip for the OpenAI (ChatGPT and Codex) directory from tracked files only:
# the Codex manifest merged with openai/codex-overlay.json (review test cases), the MCP
# config, the skill, the logo and the documents. Output: dist/dojazdomat-<version>-openai.zip
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "${REPO_ROOT}"
version="$(python3 -c 'import json; print(json.load(open(".codex-plugin/plugin.json"))["version"])')"
out="dist/dojazdomat-${version}-openai.zip"
files=(.codex-plugin .mcp.json skills assets README.md LICENSE NOTICE PRIVACY.md TERMS.md)

stage="$(mktemp -d)"; trap 'rm -rf "${stage}"' EXIT
git ls-files "${files[@]}" | rsync -a --files-from=- . "${stage}/"
python3 - "${stage}/.codex-plugin/plugin.json" openai/codex-overlay.json <<'PY'
import json, sys
manifest_path, overlay_path = sys.argv[1:]
manifest = json.load(open(manifest_path))
manifest.update(json.load(open(overlay_path)))
json.dump(manifest, open(manifest_path, "w"), indent=2, ensure_ascii=False)
PY
# OpenAI review needs the auth mode on the server entry; only the upload copy gets it, because Codex CLI
# rejects an `extensions` key in the repo's .mcp.json ("unknown field `extensions`").
python3 - "${stage}/.mcp.json" <<'PY'
import json, sys
path = sys.argv[1]
cfg = json.load(open(path))
for server in cfg["mcpServers"].values():
    server.setdefault("extensions", {})["com.openai"] = {"auth": {"type": "none"}}
json.dump(cfg, open(path, "w"), indent=2)
PY
grep -q "REPLACE-WITH-DEMO-VIDEO" openai/codex-overlay.json \
  && echo "NOTE: demo_recording_url is the placeholder, as in the local 1.6.0 build; set a real video URL only if OpenAI asks" >&2
mkdir -p dist
rm -f "${out}"
(cd "${stage}" && find . -type f ! -name '.DS_Store' | sed 's#^\./##' | sort | zip -q -X "${REPO_ROOT}/${out}" -@)
echo "${out} ($(unzip -l "${out}" | tail -1 | awk '{print $2}') files)"
