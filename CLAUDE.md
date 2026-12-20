# Dojazdomat plugin (public)

Test command: `bash scripts/check.sh`. It parses every manifest and runs the manifest test with the live network check skipped.

Done means: check.sh passes, a PR is open, and Claude never merges it. The owner reviews and merges.

Off limits, and why:
- Merge to main, deploy or publish only after the owner says "wdróż teraz". This repo is installed straight from git, so main is the release. On 2026-11-28 a change shipped to production from a step list without approval and had to be rolled back by hand; a list of steps plus "do it for me" is not approval, ask and wait.
- No registry or directory publishing (`mcp-publisher`, `npm publish`, `gh release`, `gh repo edit`). Listings are public and cannot be recalled.
- Do not edit tests or `openai/codex-overlay.json` to get a green run. They define what the directories accept and are owner-reviewed (CODEOWNERS).
- Public repo: no hostnames, server names, home paths, keys or personal data in any file. No em-dash or middle dot either; the manifest test rejects them.
- One version in every manifest plus a CHANGELOG entry; bump them together.
