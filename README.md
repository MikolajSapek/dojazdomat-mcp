<div align="center">

![Dojazdomat: ask your AI where to live. Commute time and rent in Warsaw and Kraków](https://raw.githubusercontent.com/MikolajSapek/dojazdomat-mcp/media/banner.webp)

# Dojazdomat

**Commute time and rent in Warsaw and Kraków, inside your AI assistant.**

[![ChatGPT](https://img.shields.io/badge/ChatGPT-10A37F?style=for-the-badge)](https://chatgpt.com/plugins/plugin_asdk_app_6b1c601613c48191850341a7fec823ce)
[![Claude](https://img.shields.io/badge/Claude-D97757?style=for-the-badge&logo=claude&logoColor=white)](#get-it)
[![Live map](https://img.shields.io/badge/Live_map-0D1014?style=for-the-badge)](https://dojazdomat.pl)

Published in the OpenAI plugin directory and the Claude connectors directory. Free, no account.

[Example](#example) | [Get it](#get-it) | [Tools](#tools) | [The data](#the-data) | [Privacy](https://github.com/MikolajSapek/dojazdomat-mcp/blob/main/PRIVACY.md)

</div>

Tell the assistant where you work and what you can pay. It answers with neighborhoods, door-to-door commute times, median rents and links to current ads.

## Example

> I work at Rondo ONZ in Warsaw and go by public transport. Where can I rent two rooms cheaply, up to 30 minutes away?

| Neighborhood | Commute | Median rent, 2 rooms | Ads |
|---|--:|--:|--:|
| Targówek Mieszkaniowy | 22 min | 3 750 zł | 26 |
| Słodowiec | 30 min | 3 750 zł | 24 |
| Koło | 21 min | 3 800 zł | 21 |
| Stare Bielany | 30 min | 3 900 zł | 22 |
| Nowolipki | 19 min | 4 000 zł | 43 |

Real output of `rank_neighborhoods`, data of 22 December 2026. The full answer also has one ad link from each of the top five neighborhoods.

More to ask:

- "We work in two places. Where should we live?"
- "Compare Kazimierz and Podgórze in Kraków for a commute to Rondo Mogilskie."
- "How has rent in Mokotów changed this month?"
- "Which office location is best for a team with these postcodes?"

## Get it

| Where | How |
|---|---|
| **ChatGPT** | Open [Dojazdomat in the ChatGPT directory](https://chatgpt.com/plugins/plugin_asdk_app_6b1c601613c48191850341a7fec823ce) and connect it |
| **Claude** (web, desktop, mobile) | Explore, Plugins, filter Connectors, search **Dojazdomat**, Connect |
| **Claude Code** | Two commands below |
| **Codex** | Two commands below |
| **Any other MCP client** | URL `https://dojazdomat.pl/mcp`, Streamable HTTP, no sign-in |

**Claude Code:**

```text
/plugin marketplace add MikolajSapek/dojazdomat-mcp
/plugin install dojazdomat@dojazdomat
```

**Codex:**

```bash
codex plugin marketplace add MikolajSapek/dojazdomat-mcp
codex plugin add dojazdomat@dojazdomat
```

<details>
<summary><b>Cursor, Gemini CLI, Antigravity, Qwen Code, OpenCode, Amp, Cline, Warp, JetBrains</b></summary>

<br>

**Cursor:** run `/add-plugin` in the agent chat and give this repository. Server only: add the `dojazdomat` entry from [`.mcp.json`](.mcp.json) to `.cursor/mcp.json`.

**Gemini CLI** (Code Assist Standard/Enterprise or API key; personal accounts moved to Antigravity in June 2026): `gemini extensions install https://github.com/MikolajSapek/dojazdomat-mcp`

**Google Antigravity** (App, IDE and `agy` CLI): add the server to `~/.gemini/config/mcp_config.json` (all projects) or `.agents/mcp_config.json` (one workspace):

```json
{
  "mcpServers": {
    "dojazdomat": {
      "serverUrl": "https://dojazdomat.pl/mcp"
    }
  }
}
```

Or install the whole plugin (server, skill and rules): `agy plugin install https://github.com/MikolajSapek/dojazdomat-mcp`. Skill only: `npx skills add MikolajSapek/dojazdomat-mcp -a antigravity`.

**Qwen Code:** `qwen extensions install MikolajSapek/dojazdomat-mcp` (server plus context file). Server only: `qwen mcp add --transport http dojazdomat https://dojazdomat.pl/mcp`

**OpenCode:** `opencode mcp add dojazdomat --url https://dojazdomat.pl/mcp`, or in `opencode.jsonc`:

```json
{
  "mcp": {
    "servers": {
      "dojazdomat": { "type": "remote", "url": "https://dojazdomat.pl/mcp" }
    }
  }
}
```

**Amp:** `amp mcp add dojazdomat https://dojazdomat.pl/mcp`

**Cline:** MCP Servers, Configure MCP Servers, then add the entry from [`llms-install.md`](llms-install.md) (`"type": "streamableHttp"`).

**Warp:** Settings, Agents, MCP servers, Add, Streamable HTTP server, URL `https://dojazdomat.pl/mcp`.

**JetBrains AI Assistant:** Settings, Tools, AI Assistant, Model Context Protocol (MCP), Add, HTTP, then paste `{"mcpServers":{"dojazdomat":{"url":"https://dojazdomat.pl/mcp"}}}`.

**Skill in other agents** (OpenCode, Amp, Goose, Kilo Code, Warp and others that read `.agents/skills`): `npx skills add MikolajSapek/dojazdomat-mcp`

**Anything else:** [`plugin.json`](plugin.json) and [`mcp.json`](mcp.json) follow the Agent Plugins 1.0.0 format. Any client that speaks MCP over Streamable HTTP can connect to the endpoint directly.

</details>

<details>
<summary><b>Add only the server, by URL</b></summary>

<br>

**Claude Code:** `claude mcp add --transport http dojazdomat https://dojazdomat.pl/mcp`

**Codex**, in `~/.codex/config.toml`:

```toml
[mcp_servers.dojazdomat]
url = "https://dojazdomat.pl/mcp"
```

**Claude (web and desktop):** Plugins, Add, Add custom connector, URL `https://dojazdomat.pl/mcp`.

**ChatGPT:** Settings, Apps & Connectors, Advanced, Developer mode, then Create: URL `https://dojazdomat.pl/mcp`, no authentication.

</details>

## Tools

All tools only read data.

| Tool | What it returns |
|---|---|
| `find_place` | Transit stops and neighborhoods matching a name, with their lat/lon. Start here. |
| `commute_time` | Minutes from home to work: public transport door to door (weekday 7 to 9), bike, walk or rush-hour car. |
| `rent_stats` | Asking-rent statistics (number of ads, median, p25, p75) within a radius of a point. |
| `list_offers` | Links to single rental ads near a point, cheapest first: a ready markdown `link`, `price_text`, rooms, area, neighborhood, portal. |
| `rank_neighborhoods` | Neighborhoods ranked for one workplace: median rent, commute minutes, value score, monthly cost, Pareto flag. |
| `rank_for_two` | Neighborhoods ranked for two people who work in two places, each with their own way of travel. |
| `compare_neighborhoods` | 2 to 4 named neighborhoods side by side: median rent, range, number of ads, commute to a workplace. |
| `reachable_neighborhoods` | Every neighborhood from which a point is reached within N minutes, fastest first. |
| `rent_trend` | Median asking rent per day for the city, a district or a neighborhood, and the change over the period. |
| `rank_office_locations` | Sample offices from finne.pl ranked by a team's commute, from the employees' postcodes. |
| `dataset_info` | Data dates, sources, number of ads per portal, method notes and caveats. |

For a single room instead of a flat, pass `kind="room"` to `rank_neighborhoods`, `reachable_neighborhoods`, `compare_neighborhoods`, `rent_stats` or `list_offers`. The median is then of the whole district.

Suggested flow: `find_place`, then `rank_neighborhoods` or `compare_neighborhoods`, then `rent_stats` or `list_offers`.

<details>
<summary><b>For developers</b></summary>

<br>

- **Server:** version 1.9.0, 60 requests per minute per IP, 600 per minute for all clients together.
- **Output:** typed JSON, every tool has an output schema. The map itself is on [dojazdomat.pl](https://dojazdomat.pl).
- **City:** every tool takes an optional `city`: `warszawa` (the default) or `krakow`. A point outside the chosen city is rejected. Warsaw spans lat 51.98 to 52.48, lon 20.62 to 21.48; Kraków lat 49.92 to 50.15, lon 19.76 to 20.24.
- **MCP registry:** `io.github.MikolajSapek/dojazdomat` in the [official registry](https://registry.modelcontextprotocol.io).

</details>

## The data

- **Rents** are monthly asking prices in PLN from public rental portals, not signed leases. They are refreshed every day.
- **Commutes** by public transport are door to door on a weekday morning, from official timetables. Bike, walking and rush-hour car are there too.
- **Small samples stay out:** a median needs at least 20 ads, the p25 to p75 range at least 10.
- **Ads** come as links to the portal, never with exact coordinates or a seller's phone number.

## What the plugin does on your machine

- **Reads:** nothing. The plugin does not read your files.
- **Writes:** nothing.
- **Runs:** nothing. There are no hooks, no commands, no local server and no installer. The skill is a Markdown file with instructions for the assistant.
- **Connects to:** `https://dojazdomat.pl/mcp` only, when the assistant calls a tool.
- **Sends:** the tool arguments the assistant fills in from your question: place names, coordinates, filters such as rooms or maximum rent, and, for `rank_office_locations`, the postcodes you gave. Nothing else from your conversation or your computer.

The files in `tests/` and `scripts/` are for maintainers of this repository. No assistant runs them. `tests/manifest-test.sh` checks the manifests and makes one request to the endpoint above to compare the tool list; `scripts/package.sh` builds a zip of the tracked files. `docs/publishing.md` is the maintainer's guide to the directories.

## Privacy and terms

[Privacy](https://github.com/MikolajSapek/dojazdomat-mcp/blob/main/PRIVACY.md) and [Terms](https://github.com/MikolajSapek/dojazdomat-mcp/blob/main/TERMS.md) (the website's terms, in Polish: <https://dojazdomat.pl/regulamin>). Problems and questions: [issues](https://github.com/MikolajSapek/dojazdomat-mcp/issues).

## License

Apache 2.0. See [LICENSE](LICENSE) and [NOTICE](NOTICE). The licence covers this repository. The data served by Dojazdomat comes from public rental portals and public transport timetables; see `dataset_info` for the sources.
