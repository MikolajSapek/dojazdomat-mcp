#!/usr/bin/env bash
# Manifest and directory-rule checks for the Dojazdomat plugin: one version in every
# manifest, names and listing fields inside the limits of the Claude, OpenAI and Cursor
# directories, and the documented tool list equal to what the live server reports.
# SKIP_LIVE=1 skips the one network call (tools/list on https://dojazdomat.pl/mcp).
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "${REPO_ROOT}"
fail() { echo "FAIL: $*" >&2; exit 1; }
TMP_DIR="$(mktemp -d)"; export TMP_DIR; trap 'rm -rf "${TMP_DIR}"' EXIT

python3 - <<'PY' || fail "manifest checks"
import json, os, re, subprocess, sys
from pathlib import Path

errs = []
load = lambda p: json.loads(Path(p).read_text())
claude, market = load(".claude-plugin/plugin.json"), load(".claude-plugin/marketplace.json")
codex, cursor, agent = load(".codex-plugin/plugin.json"), load(".cursor-plugin/plugin.json"), load("plugin.json")
codex_market = load(".agents/plugins/marketplace.json")
gemini = load("gemini-extension.json")
URL = "https://dojazdomat.pl/mcp"

# One version and one name everywhere; the version follows the server.
versions = {"gemini": gemini["version"], "claude": claude["version"], "marketplace": market["plugins"][0]["version"], "codex": codex["version"],
            "cursor": cursor["version"], "agent-plugins": agent["version"]}
if len(set(versions.values())) != 1: errs.append(f"versions differ: {versions}")
version = claude["version"]
if not re.fullmatch(r"\d+\.\d+\.\d+", version): errs.append(f"version {version!r} is not semver")
if f"## [{version}]" not in Path("CHANGELOG.md").read_text(): errs.append(f"CHANGELOG has no entry for {version}")
names = {gemini["name"], claude["name"], market["name"], market["plugins"][0]["name"], codex["name"], cursor["name"], agent["name"],
         codex_market["name"], codex_market["plugins"][0]["name"]}
if names != {"dojazdomat"}: errs.append(f"plugin name must be dojazdomat everywhere, got {sorted(names)}")
for n in names:
    if not re.fullmatch(r"[a-z0-9]([a-z0-9-]{0,62}[a-z0-9])?", n): errs.append(f"name {n!r} breaks the directory name rule")
    if n in {"claude", "anthropic", "official", "plugin", "mcp", "test"}: errs.append(f"name {n!r} is reserved")
for label, m in (("claude", claude), ("codex", codex), ("cursor", cursor), ("agent-plugins", agent)):
    if not m.get("description") or len(m["description"]) > 1024: errs.append(f"{label} description missing or over 1024")
    if not m.get("author", {}).get("name"): errs.append(f"{label} author.name missing")
    if m.get("license") != "Apache-2.0": errs.append(f"{label} license must be Apache-2.0")
if set(cursor["author"]) - {"name", "email"}: errs.append("cursor author allows only name and email")
if agent.get("$schema") != "https://agent-plugins.org/schemas/1.0.0/plugin.schema.json": errs.append("root plugin.json $schema")
if set(agent) - {"$schema", "name", "version", "description", "author", "homepage", "repository", "license", "keywords", "extensions"}:
    errs.append("root plugin.json has a key outside the Agent Plugins 1.0.0 schema")
for k in ("privacyPolicyUrl", "termsOfServiceUrl", "supportUrl"):  # directory listing fields, Claude Code >= 2.1.281
    if not claude.get(k, "").startswith("https://"): errs.append(f"claude {k} must be https")

# MCP config: Claude reads .mcp.json (type http); Codex and Cursor are pointed at the same file;
# mcp.json is the Agent Plugins form (type streamable-http). One https server, same URL in both.
for path, kind in ((".mcp.json", "http"), ("mcp.json", "streamable-http")):
    servers = load(path)["mcpServers"]
    if list(servers) != ["dojazdomat"]: errs.append(f"{path}: exactly one server named dojazdomat")
    s = servers.get("dojazdomat", {})
    if s.get("type") != kind or s.get("url") != URL or set(s) != {"type", "url"}: errs.append(f"{path}: want type {kind}, url {URL}, nothing else")
for label, m in (("codex", codex), ("cursor", cursor)):
    if m.get("mcpServers") != "./.mcp.json": errs.append(f"{label} manifest must set mcpServers to ./.mcp.json")
    if m.get("skills") != "./skills/": errs.append(f"{label} manifest must set skills to ./skills/")

# Gemini CLI extension: manifest at the repo root, streamable HTTP under httpUrl (url would mean SSE), no trust key.
g = gemini.get("mcpServers", {})
if list(g) != ["dojazdomat"] or g["dojazdomat"] != {"httpUrl": URL}: errs.append(f"gemini-extension.json: one server dojazdomat with httpUrl {URL}")
if not gemini.get("description") or gemini["description"] != agent["description"]: errs.append("gemini description must equal the root plugin.json description")
if not Path(gemini.get("contextFileName", "")).is_file(): errs.append("gemini contextFileName must name an existing file")
descs = {claude["description"], codex["description"], cursor["description"], agent["description"], market["plugins"][0]["description"]}
if len(descs) != 1: errs.append("the plugin description differs between manifests")

# OpenAI listing limits (final directory, not the looser package check).
i = codex["interface"]
cats = {"Productivity", "Creativity", "Developer Tools", "Business & Operations", "Data & Analytics", "Communication",
        "Education & Research", "Security", "Finance", "Healthcare", "Travel", "Entertainment", "Other"}
for k, n in (("displayName", 30), ("shortDescription", 30), ("developerName", 80), ("longDescription", 4000)):
    if not i.get(k) or len(i[k]) > n or (n == 30 and "\n" in i[k]): errs.append(f"interface.{k} missing or over {n}")
if i.get("category") not in cats: errs.append(f"interface.category {i.get('category')!r} unsupported")
caps = i.get("capabilities", [])
if len(caps) > 20 or any(len(c) > 120 for c in caps): errs.append("interface.capabilities: max 20, 120 chars each")
p = i.get("defaultPrompt", [])
if not 1 <= len(p) <= 3 or len(set(p)) != len(p) or any(len(x) > 128 or "@" in x for x in p):
    errs.append("interface.defaultPrompt: 1 to 3, unique, 128 chars each, no @mention")
for k in ("websiteURL", "privacyPolicyURL", "supportURL", "termsOfServiceURL"):
    if not i.get(k, "").startswith("https://") or len(i[k]) > 1024: errs.append(f"interface.{k} must be https (MCP review needs all four)")
for m in (claude, codex, cursor, agent):
    for k in ("homepage", "repository"):
        if not m.get(k, "").startswith("https://"): errs.append(f"{m['name']} {k} must be https")

def luminance(hex_color):
    ch = [int(hex_color[j:j + 2], 16) / 255 for j in (1, 3, 5)]
    r, g, b = (c / 12.92 if c <= 0.03928 else ((c + 0.055) / 1.055) ** 2.4 for c in ch)
    return 0.2126 * r + 0.7152 * g + 0.0722 * b
def contrast(a, b):
    hi, lo = sorted((luminance(a), luminance(b)), reverse=True)
    return (hi + 0.05) / (lo + 0.05)
for k, against in (("brandColor", "#FFFFFF"), ("brandColorDark", "#212121")):
    c = i.get(k)
    if c is None and k == "brandColorDark": continue
    if not c or not re.fullmatch(r"#[0-9A-Fa-f]{6}", c) or contrast(c, against) < 2: errs.append(f"interface.{k} needs 6-digit hex with contrast >= 2 against {against}")

# Logos: square SVG with a numeric viewBox for OpenAI and Cursor, square PNG >= 512 for Claude.
for label, f in (("codex logo", i.get("logo", "")), ("codex composerIcon", i.get("composerIcon", "")), ("cursor logo", cursor.get("logo", ""))):
    path = Path(f)
    if not f or not path.is_file(): errs.append(f"{label} {f!r} missing"); continue
    m = re.search(r'viewBox="0 0 (\d+) (\d+)"', path.read_text())
    if not m or m[1] != m[2] or int(m[1]) < 48: errs.append(f"{label} needs a square numeric viewBox >= 48")
icon = Path(claude.get("icon", ""))
if claude.get("icon") != "./.claude-plugin/icon.png" or not icon.is_file(): errs.append("claude icon must be ./.claude-plugin/icon.png")
else:
    b = icon.read_bytes()
    w, h = int.from_bytes(b[16:20], "big"), int.from_bytes(b[20:24], "big")
    if b[:8] != b"\x89PNG\r\n\x1a\n" or w != h or not 512 <= w <= 2048 or len(b) >= 2 * 1024 * 1024:
        errs.append(f"claude icon must be a square PNG, 512 to 2048 px, under 2 MB (got {w}x{h})")

# Skill front matter.
skill = Path("skills/dojazdomat/SKILL.md").read_text()
fm = re.match(r"---\n(.*?)\n---\n(.*)", skill, re.S)
if not fm or not fm[2].strip(): errs.append("SKILL.md needs front matter and a body")
else:
    name = re.search(r"^name: (.+)$", fm[1], re.M)
    desc = re.search(r'^description: "?(.+?)"?$', fm[1], re.M)
    if not name or name[1] != "dojazdomat": errs.append("SKILL.md name must be dojazdomat")
    if not desc or len(desc[1]) > 1024 or "<" in desc[1] or ">" in desc[1]: errs.append("SKILL.md description: required, <= 1024, no angle brackets")

# README: long enough, absolute Privacy link, disclosure section.
readme = Path("README.md").read_text()
if len(re.sub(r"```.*?```", "", readme, flags=re.S).split()) < 40: errs.append("README under 40 words outside code blocks")
if "[Privacy](https://github.com/MikolajSapek/dojazdomat-mcp/blob/main/PRIVACY.md)" not in readme: errs.append("README needs the absolute [Privacy](...) link")
if "## What the plugin does on your machine" not in readme: errs.append("README needs the section 'What the plugin does on your machine'")
for f in ("LICENSE", "PRIVACY.md", "TERMS.md"):
    if not Path(f).is_file(): errs.append(f"{f} missing")

# OpenAI review draft: 5 positive and 3 negative cases, only real tools.
review = load("openai/codex-overlay.json")["extensions"]["com.openai"]["review"]
cases = review["test_cases"]
if len(cases["positive"]) != 5 or len(cases["negative"]) != 3: errs.append("openai overlay needs 5 positive and 3 negative cases")
for c in cases["positive"]:
    if not all(c.get(k) for k in ("description", "prompt", "tools_triggered", "expected_behavior")): errs.append(f"incomplete positive case {c.get('description')!r}")
for c in cases["negative"]:
    if not all(c.get(k) for k in ("description", "prompt")): errs.append("incomplete negative case")
if not review.get("demo_recording_url"): errs.append("openai overlay needs demo_recording_url (placeholder until the video exists)")
if "demo_recording_url" in review and not review["demo_recording_url"].startswith("https://"): errs.append("demo_recording_url must be https")

# Repo hygiene: the whole repo is the plugin, so the directory scans every tracked file.
tracked = subprocess.run(["git", "ls-files"], capture_output=True, text=True, check=True).stdout.split("\n")[:-1]
if len(tracked) > 512: errs.append("more than 512 files")
for f in tracked:
    if re.search(r"(^|/)(\.DS_Store|Thumbs\.db|desktop\.ini|__MACOSX)", f): errs.append(f"OS junk tracked: {f}")
    if re.search(r"\.(png|jpe?g|gif|webp|ico|pdf|zip)$", f, re.I) and f != ".claude-plugin/icon.png": errs.append(f"binary file tracked: {f}")
    if not Path(f).is_file(): continue
    if Path(f).stat().st_size > 262144: errs.append(f"{f} is over 256 KiB")
    if f.endswith(".png"): continue
    text = Path(f).read_text()
    for bad, what in ((chr(0x2014), "em-dash"), (chr(0x00B7), "middle dot")):
        if bad in text: errs.append(f"{f} contains a {what}")
    if re.search("kra" + "k[o" + chr(0xF3) + "]w", text, re.I): errs.append(f"{f} names a city that is not public")
Path(os.environ["TMP_DIR"], "tools").write_text("\n".join(sorted(set(re.findall(r"^\| `([a-z_]+)` \|", readme, re.M)))) + "\n")
Path(os.environ["TMP_DIR"], "cases").write_text("\n".join(sorted({t.strip() for c in cases["positive"] for t in c.get("tools_triggered", "").split(",")})) + "\n")
Path(os.environ["TMP_DIR"], "skill").write_text(skill)
print("\n".join(errs), file=sys.stderr); sys.exit(bool(errs))
PY

# The tools table in README is the live tools/list, name for name; the skill names every tool.
if [ "${SKIP_LIVE:-0}" = 1 ]; then
  echo "live tools/list check skipped (SKIP_LIVE=1)"
else
  curl -fsS -m 20 -X POST https://dojazdomat.pl/mcp -H 'Content-Type: application/json' \
    -H 'Accept: application/json, text/event-stream' -d '{"jsonrpc":"2.0","id":1,"method":"tools/list"}' \
    | sed 's/^data: //' | python3 -c 'import json,sys
tools = json.loads(next(l for l in sys.stdin if l.startswith("{")))["result"]["tools"]
bad = [t["name"] for t in tools if (t.get("annotations") or {}).get("readOnlyHint") is not True or (t.get("annotations") or {}).get("destructiveHint") is not False]
sys.exit("tools not annotated read-only: %s" % bad) if bad else print("\n".join(sorted(t["name"] for t in tools)))' \
    > "${TMP_DIR}/live" || fail "could not read tools/list from the live server"
  diff "${TMP_DIR}/tools" "${TMP_DIR}/live" >&2 || fail "README tools table differs from live tools/list (left: README, right: live)"
  while IFS= read -r tool; do
    grep -q "\`${tool}\`" "${TMP_DIR}/skill" || fail "SKILL.md does not name ${tool}"
  done < "${TMP_DIR}/live"
  while IFS= read -r tool; do
    grep -qx "${tool}" "${TMP_DIR}/live" || fail "openai overlay names an unknown tool: ${tool}"
  done < "${TMP_DIR}/cases"
  echo "live tools: $(wc -l < "${TMP_DIR}/live" | tr -d ' ') documented"
fi

echo "manifests: all checks passed"
