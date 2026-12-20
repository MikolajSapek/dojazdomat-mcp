---
name: verify
description: Check the Dojazdomat plugin manifests and directory rules offline and confirm a change is safe to release.
---

# Verify a change

This repo is a set of manifests, a skill and docs, no server code. Working means every manifest is valid and agrees with the others.

1. Run `bash scripts/check.sh`. It parses every manifest as JSON, then runs `SKIP_LIVE=1 bash tests/manifest-test.sh`.
   Pass: exit 0 and the last line `manifests: all checks passed`.
2. What the test enforces: one version and one name in every manifest, a CHANGELOG entry for that version, directory limits (name, description, logo, icon), README tools table and sections, no em-dash or middle dot in any tracked file, no binary except the one icon, no file over 256 KiB.
3. Changing a version: bump it in every manifest and add a `## [x.y.z]` CHANGELOG entry in the same change, or step 1 fails.
4. Not run here: the live check (README tools table against the live server). The owner runs `bash tests/manifest-test.sh` without SKIP_LIVE before a release.
5. `scripts/package.sh` writes only into gitignored `dist/`; run it only if you changed what goes into the OpenAI upload zip.

Main is the release: users install straight from it. Never merge or publish. A release needs the owner's explicit "wdróż teraz".
