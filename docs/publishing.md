# Publishing guide

Maintainer's guide: where Dojazdomat can be listed, what each directory asks for and the text to paste. Nothing here is submitted automatically. Listing statuses were checked on 2026-11-30 unless a row gives another date. Texts for the current update: `docs/listing-update-1.9.0.md`.

Live state (checked 2026-12-23): server 1.9.0, 11 tools, every tool has a `title`, the read-only hints and an output schema. The server returns data only.

## Shared texts

Use these wherever a form asks for them.

- **Name:** Dojazdomat
- **Slug or package name:** `dojazdomat`
- **Tagline, 30 characters:** Warsaw, Kraków rent vs commute
- **One line, 94 characters (the MCP registry allows 100):** Warsaw and Kraków commute times, rent medians and ad links; rank offices from staff postcodes.
- **Short description:** Warsaw and Kraków commute times, rent medians and links to rental ads for AI assistants: rank neighborhoods for a workplace, compare areas and rank offices from staff postcodes.
- **Long description:** the `interface.longDescription` field in `.codex-plugin/plugin.json`.
- **Server URL:** `https://dojazdomat.pl/mcp` (Streamable HTTP, no authentication, 11 read-only tools)
- **Website:** `https://dojazdomat.pl`
- **Documentation:** `https://github.com/MikolajSapek/dojazdomat-mcp#readme`
- **Privacy policy:** `https://github.com/MikolajSapek/dojazdomat-mcp/blob/main/PRIVACY.md` (site policy, in Polish: `https://dojazdomat.pl/polityka-prywatnosci`)
- **Terms:** `https://dojazdomat.pl/regulamin` (Polish, on the site; live after the site deploy). English text of the same terms: `https://github.com/MikolajSapek/dojazdomat-mcp/blob/main/TERMS.md`
- **Support:** `https://github.com/MikolajSapek/dojazdomat-mcp/issues`
- **Logo, SVG:** `https://raw.githubusercontent.com/MikolajSapek/dojazdomat-mcp/main/assets/logo.svg`
- **Icon, PNG 1024 px:** `.claude-plugin/icon.png`. For another size: `resvg -w 400 -h 400 assets/logo.svg logo-400.png`
- **Categories and tags:** travel, real estate, data; warsaw, krakow, rent, commute, transit, housing, poland
- **Use cases:** find neighborhoods with low rent within a commute limit; compare neighborhoods for one or two workplaces; get links to current rental ads near a point; rank offices for a team from postcodes.
- **Example prompts:**
  - Where in Warsaw can I rent cheaply within 30 minutes of Rondo ONZ?
  - Where in Kraków can I rent cheaply within 30 minutes of Rondo Mogilskie?
  - Compare rent and commute for Saska Kępa, Muranów and Stary Mokotów
  - Show two-room flats to rent near Metro Wilanowska under 4000 PLN
- **Data handling answers:** reads public data only; own API; no accounts; no personal health data; no sponsored content; no payments; tool arguments are not stored (see `PRIVACY.md`).

## Status at a glance

| Platform | Listed now | Kit ready | Blocked by |
|---|---|---|---|
| Official MCP registry | yes, 1.8.0 (checked 2026-12-23) | 1.9.0 `server.json` in the site repo | owner publishes 1.9.0 |
| Glama | yes, TDQS A 3.7 (2026-12-12, server 1.8.0) | nothing to do | |
| Claude plugin directory | no | yes | push to `main` |
| Claude connectors directory | yes, published 2026-12-11 | done | |
| OpenAI (ChatGPT and Codex) | yes, 1.6.0 published (seen 2026-12-22) | 1.9.0 ready to upload: `scripts/package.sh` builds the zip, no hand edits | owner uploads the zip, rescans the MCP and submits; demo video only if asked |
| Codex marketplace from GitHub | no | yes | push to `main` |
| Cursor Marketplace | no | entry text ready | publisher application pending |
| cursor.directory | hidden, scan failed | yes | Cursor admin re-run, issue 496 |
| Gemini CLI gallery | no | yes | push, repository topic, tag |
| Docker MCP Catalog | no | draft entry | pull request by the owner |
| Cline MCP Marketplace | submitted: cline/mcp-marketplace#4958 (2026-12-17) | `llms-install.md` in the repo | wait for review; remote-only may be refused |
| Smithery | not found | command ready | Smithery login |
| mcp.so | no | form texts | owner submits the form |
| PulseMCP | not verified | form texts | site blocks automated checks |
| VS Code and GitHub MCP registry | no | nothing to submit | no self-serve path found |
| Windsurf, LobeHub | not verified | skipped | no public submission path found |

## Claude plugin directory

- **Submit at:** `https://claude.ai/directory/manage`, Submit new, Plugin bundle.
- **Source step:** repository `MikolajSapek/dojazdomat-mcp`, path empty (the plugin is the repository root), branch `main`.
- **Listing details:** read from `.claude-plugin/plugin.json` and `README.md`. To change them, edit the files, push and press Re-validate.
- **Data handling:** personal data: reads none from the user's machine; sends data only to the plugin's own declared MCP server, `https://dojazdomat.pl/mcp`, which receives the tool arguments, and to no other service; retention: not retained; under 18: no.
- **Compliance:** the owner ticks the attestations. `PRIVACY.md` is in the repository.
- **Review step:** keep Auto-publish off.
- **Prerequisites:** paid Claude plan, GitHub connected on claude.ai, branch merged and pushed.
- **Local result:** `claude plugin validate --strict .` passes; `directory-preflight` reports no findings. A bundled MCP server is always read by a reviewer, so expect a policy hold. The docs also ask to submit the server itself as a connector (next section).

## Claude connectors directory (remote MCP server)

- **Submit at:** `https://claude.ai/directory/manage`, Submit new, MCP connector. Docs: `https://claude.com/docs/connectors/building/submission.md`.
- **Titles (since 1.4.0):** `find_place` Find a place; `commute_time` Commute time; `rent_stats` Rent statistics near a point; `list_offers` Rental ads near a point; `rank_neighborhoods` Rank neighborhoods for a workplace; `rank_for_two` Rank neighborhoods for two workplaces; `compare_neighborhoods` Compare neighborhoods; `reachable_neighborhoods` Neighborhoods within N minutes; `rent_trend` Rent trend; `rank_office_locations` Rank offices for a team; `dataset_info` Data sources and dates.
- **Step 1, Connection:** `https://dojazdomat.pl/mcp`
- **Step 3, Listing:** name `Dojazdomat`; one-liner: the one line above; description: the long description; categories: pick up to five from the portal's list (travel and data fit best); documentation, privacy and support: the shared links; icon: `.claude-plugin/icon.png`; slug `dojazdomat` (permanent once published).
- **Step 4, Use cases:** the use cases above. Users need nothing before connecting. The connector reads data only.
- **Step 5, Company:** the owner's name and `https://dojazdomat.pl`.
- **Step 6, Authentication:** no sign-in.
- **Step 7, Data handling:** own API; no personal health data; no sponsored content.
- **Step 8, Test and launch:** every tool was run through MCP Inspector 2.16.0 on 2026-11-30, 11 of 11 without error. The owner should also call each tool once from Claude as a custom connector.
- **Step 9, Compliance:** seven acknowledgments, ticked by the owner.
- **Open point:** claude.ai calls the server from few IP addresses, and the limit is 60 requests per minute per IP (server variable `DOJAZDOMAT_RATE_PER_MIN`); the shared limit is 600 per minute.

## OpenAI: ChatGPT and Codex directory

- **Submit at:** OpenAI Platform, Plugins, Upload new or existing plugin.
- **Upload:** `dist/dojazdomat-<version>-openai.zip`, built by `scripts/package.sh` from tracked files: `.codex-plugin/plugin.json` merged with `openai/codex-overlay.json`, `.mcp.json`, `skills/`, `assets/logo.svg`, `README.md`, `LICENSE`, `PRIVACY.md`, `TERMS.md`.
- **Listing fields:** all in `.codex-plugin/plugin.json` under `interface`. Category `Travel`; `Data & Analytics` is the alternative.
- **Review test cases:** 5 positive and 3 negative in `openai/codex-overlay.json`. The tool calls behind the positive cases and the Berlin case were run on the live server 1.9.0 on 2026-12-23; the booking and haiku cases need no tool call.
- **Prerequisites the owner must do:**
  1. Organisation owner with completed individual or business verification, in a global (not EU) data-residency project.
  2. Domain verification: serve the token from the portal as plain text at `https://dojazdomat.pl/.well-known/openai-apps-challenge` (done: the domain is verified). The token is in `~/dojazdomat/secrets/openai-apps-challenge.txt` on the server.
  3. Demo video: optional so far. `demo_recording_url` is a placeholder; the local 1.6.0 build (2026-12-11) has it too and 1.6.0 was published. Whether a URL was typed into the portal is not known. If the form or a reviewer asks for the video: record the five positive cases, host the MP4 on an https URL, replace `https://example.com/REPLACE-WITH-DEMO-VIDEO.mp4` in `openai/codex-overlay.json` and run `scripts/package.sh` again.
  4. Terms URL: `https://dojazdomat.pl/regulamin` (in Polish; live after the site deploy). If the reviewer asks for English, use `TERMS.md` on `main`.
  5. Rate limit: ChatGPT calls from few IP addresses; 60 requests per minute per IP can throttle many users at once. Raise `DOJAZDOMAT_RATE_PER_MIN` on the server if that happens; the shared limit of 600 per minute still protects the host.
- **After upload:** check that the MCPs tab says the server is referenced, resolve findings, attest, submit. After approval press Publish plugin.

## Codex marketplace from GitHub

No store review. After the push:

```bash
codex plugin marketplace add MikolajSapek/dojazdomat-mcp
codex plugin add dojazdomat@dojazdomat
```

Checked locally with codex-cli 0.172.0 in a temporary `CODEX_HOME`: the plugin installs and one MCP server `dojazdomat` is enabled.

## Cursor Marketplace

- **Apply at:** `https://cursor.com/marketplace/publish`. The publisher application is pending; submit the plugin only after it is approved.
- **Repository:** `https://github.com/MikolajSapek/dojazdomat-mcp`. Manifest: `.cursor-plugin/plugin.json` (valid against Cursor's `plugin.schema.json`); it points Cursor at `.mcp.json` and `skills/`.
- **Entry text:** name `dojazdomat`; display name `Dojazdomat`; description: the short description; logo: the SVG link; website `https://dojazdomat.pl`; category `integrations`; tags `warsaw`, `krakow`, `rent`, `commute`, `mcp`.

## cursor.directory

- **Status:** the old entry `dojazdomat-mcp` is hidden because the site's scan failed for every plugin: `https://github.com/cursor/community-plugins/issues/496`, open since 2026-11-03. The site answered 429 to direct checks on 2026-11-30.
- **After the push:** the root `plugin.json` changes the name to `dojazdomat`. Ask in the issue for a re-run, or submit the repository again if the entry does not follow the rename.

## Gemini CLI extensions gallery

- **Files:** `gemini-extension.json` at the repository root, context file `rules/GEMINI.md` (Antigravity also loads plugin rules from `rules/`). `gemini extensions validate .` passes on gemini 0.46.0.
- **No form.** The gallery crawls GitHub daily. The owner must: push; add the topic `gemini-cli-extension` to the repository's About section; tag the repository (for example `v1.3.0`).
- **Install:** `gemini extensions install https://github.com/MikolajSapek/dojazdomat-mcp`

## Official MCP registry, VS Code, GitHub

- **Official registry:** `io.github.MikolajSapek/dojazdomat` 1.8.0 is active and latest (checked 2026-12-23). Publish a new version with `cd ops/mcp-registry && mcp-publisher publish` in the site repo.
- **GitHub MCP registry:** `https://github.com/mcp/io.github.MikolajSapek/dojazdomat` is 404 and its API does not return the server. No self-serve submission path was found in the docs. Not verified whether VS Code reads the official registry directly.

## Glama

Listed at `https://glama.ai/mcp/connectors/io.github.MikolajSapek/dojazdomat`: healthy, TDQS A 3.7 (2026-12-12, when the server was 1.8.0 with 13 tools). It follows the official registry. The page does not show a version number.

## Docker MCP Catalog

- **Method:** pull request to `https://github.com/docker/mcp-registry` with `servers/dojazdomat/` (`server.yaml`, `tools.json` holding `[]`, `readme.md` with the documentation link). `task remote-wizard` generates the files. Remote servers need no Dockerfile.
- **Needs:** Docker Desktop, Task and Go on the owner's machine; the Docker team reviews every pull request.
- **Draft `server.yaml`:**

```yaml
name: dojazdomat
type: remote
meta:
  category: search
  tags:
    - warsaw
    - krakow
    - rent
    - commute
    - remote
about:
  title: Dojazdomat
  description: Warsaw and Kraków commute times, rent medians and ad links; rank offices from staff postcodes.
  icon: https://raw.githubusercontent.com/MikolajSapek/dojazdomat-mcp/main/assets/logo.svg
source:
  project: https://github.com/MikolajSapek/dojazdomat-mcp
remote:
  transport_type: streamable-http
  url: https://dojazdomat.pl/mcp
```

Check the category against the list the wizard offers.

## Cline MCP Marketplace

- **Method:** a new issue in `https://github.com/cline/mcp-marketplace` with the repository URL, a 400x400 PNG logo and a reason. No issue for Dojazdomat exists, open or closed.
- **Risk:** the marketplace installs by cloning a repository. A server with no local part may be refused.
- **Draft issue.** Title: `[Server Submission]: Dojazdomat`

```text
GitHub Repo URL: https://github.com/MikolajSapek/dojazdomat-mcp

Logo Image: (attach logo-400.png, made with: resvg -w 400 -h 400 assets/logo.svg logo-400.png)

Reason for Addition: Dojazdomat is a free remote MCP server (Streamable HTTP, no sign-in, 11 read-only tools) that joins public-transport commute times with asking rents in Warsaw and Kraków. An assistant can rank neighborhoods for a workplace, compare areas, list current rental ads near a point and rank offices for a team. It is listed in the official MCP registry as io.github.MikolajSapek/dojazdomat. Setup is one entry in the MCP settings: {"mcpServers": {"dojazdomat": {"type": "streamableHttp", "url": "https://dojazdomat.pl/mcp"}}}

I have tested giving Cline only the README.md and it set the server up: (confirm before filing)
```

Confirm the remote entry format in Cline's current docs before filing.

## Smithery

- **Status:** not found (`smithery.ai/server/dojazdomat` 404; the registry search API answered 500).
- **Method:** `smithery mcp publish https://dojazdomat.pl/mcp -n <namespace>/dojazdomat` from the Smithery CLI. It needs a Smithery login, so the owner runs it.

## mcp.so

- **Status:** not listed (site search: 0 results).
- **Method:** `https://mcp.so/submit`, type Remote Server. Repository URL `https://github.com/MikolajSapek/dojazdomat-mcp`, name `Dojazdomat`, endpoint `https://dojazdomat.pl/mcp`, plus the shared texts. The page offers a paid listing ($39, published at once); whether a free listing is reviewed was not verified.

## PulseMCP

- **Status:** not verified. The site returned 403 to every automated request and the old API is retired.
- **Method:** open `https://www.pulsemcp.com/submit` in a browser and use the shared texts. Search the site for Dojazdomat first: PulseMCP may already have it from the official registry.

## Skipped

- **Windsurf:** its docs now redirect to Devin's; no public submission path for third-party servers was found.
- **LobeHub:** the MCP marketplace pages answered 402 and 404; no submission path could be verified.
