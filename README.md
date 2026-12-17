# Dojazdomat

Plugin for AI assistants that connects them to [Dojazdomat](https://dojazdomat.pl): commute time versus rent in Warsaw and Kraków. Ask where you can rent cheaply and still get to work in 30 minutes, compare neighborhoods, or get links to current rental ads.

The plugin holds two things: the address of the Dojazdomat MCP server and one skill that tells the assistant how to use it. The server is hosted by Dojazdomat. Nothing is installed or run on your computer.

Endpoint: `https://dojazdomat.pl/mcp` (Streamable HTTP, no sign-in, read-only, 60 requests per minute per IP, 600 per minute for all clients together). Server version 1.8.0. Warsaw and Kraków; every tool takes an optional `city` argument (`warszawa`, the default, or `krakow`).

## Tools

| Tool | What it returns |
|---|---|
| `find_place` | Transit stops and neighborhoods matching a name, with their lat/lon. Start here. |
| `commute_time` | Minutes from home to work: public transport door to door (weekday 7 to 9), bike, walk or rush-hour car. |
| `rent_stats` | Asking-rent statistics (number of ads, median, p25, p75) within a radius of a point. |
| `list_offers` | Links to single rental ads near a point, cheapest first: price, rooms, area, neighborhood, portal, link. |
| `rank_neighborhoods` | Neighborhoods ranked for one workplace: median rent, commute minutes, value score, monthly cost, Pareto flag. |
| `rank_for_two` | Neighborhoods ranked for two people who work in two places, each with their own way of travel. |
| `compare_neighborhoods` | 2 to 4 named neighborhoods side by side: median rent, range, number of ads, commute to a workplace. |
| `reachable_neighborhoods` | Every neighborhood from which a point is reached within N minutes, fastest first. |
| `rent_trend` | Median asking rent per day for the city, a district or a neighborhood, and the change over the period. |
| `rank_office_locations` | Sample offices from finne.pl ranked by a team's commute, from the employees' postcodes. |
| `dataset_info` | Data dates, sources, number of ads per portal, method notes and caveats. |
| `show_map` | Draws a ranking, reach, comparison or offer list on an interactive map with the site's commute colours and rail lines, plus ad links under the map. The assistant calls it after its answer, when you ask for the map. |
| `map_layers` | Data for that map only (commute colours, lines); hidden from the model in hosts that support MCP Apps. |

**Answer first, map on request:** the assistant first gives its recommendation with `top_offers` (one ad link from each of the top 5 neighborhoods), asks whether you commute by public transport or by car when you did not say, and then asks whether to open the map. In clients that support MCP Apps (Claude, ChatGPT, VS Code) `show_map` draws the result with the commute colours, metro, tram and rail lines of dojazdomat.pl. Other clients get the same text and JSON. Offers never show their position, only the link.

Cities: pass `city` (`warszawa` or `krakow`) on every tool; names, coordinates and neighborhoods belong to the chosen city, and a point outside its area is rejected. Warsaw spans lat 51.98 to 52.48, lon 20.62 to 21.48; Kraków lat 49.92 to 50.15, lon 19.76 to 20.24.

Suggested flow: `find_place`, then `rank_neighborhoods` or `compare_neighborhoods`, then `rent_stats` or `list_offers`. Call `dataset_info` for the date of the data.

A median is published only from a group of at least 20 ads, and the p25 to p75 range from at least 10. `list_offers` returns single ads with a link to the portal. The server never returns the coordinates of an ad or a seller's phone number. Rents are monthly asking prices in PLN, not signed leases.

## Where to get it

| Platform | How | Status |
|---|---|---|
| Claude (claude.ai, desktop, mobile) | Explore, Plugins, filter Connectors, search **Dojazdomat**, Connect | Published in the Claude connectors directory (2026-12-11) |
| Claude Code | Plugin from this repository, or `claude mcp add` | Available |
| ChatGPT | Developer mode connector, URL `https://dojazdomat.pl/mcp` | OpenAI plugin directory: version 1.6.0 uploaded, domain verified, waiting for review |
| Codex | Plugin from this repository | Available |
| Cursor, Gemini CLI, Qwen Code | Plugin or extension from this repository | Available |
| Google Antigravity | Plugin from this repository (`agy plugin install`), or the server by URL | Available; submitted to the Antigravity marketplace |
| OpenCode, Amp, Cline, Warp, JetBrains | Add the server by URL (snippets below) | Available |
| Any MCP client | Streamable HTTP, `https://dojazdomat.pl/mcp` | Listed in the [official MCP registry](https://registry.modelcontextprotocol.io) as `io.github.MikolajSapek/dojazdomat` 1.8.0 |

In Claude, take Dojazdomat from the connectors directory: no URL needed. Elsewhere, add it by URL as shown below.

## Install

**Claude Code** (plugin: server plus skill):

```text
/plugin marketplace add MikolajSapek/dojazdomat-mcp
/plugin install dojazdomat@dojazdomat
```

Server only: `claude mcp add --transport http dojazdomat https://dojazdomat.pl/mcp`

**Claude (claude.ai and desktop):** Explore, Plugins, filter Connectors, search Dojazdomat, Connect. Manual alternative: Plugins, Add, Add custom connector, URL `https://dojazdomat.pl/mcp`.

**Codex** (plugin):

```bash
codex plugin marketplace add MikolajSapek/dojazdomat-mcp
codex plugin add dojazdomat@dojazdomat
```

Server only, in `~/.codex/config.toml`:

```toml
[mcp_servers.dojazdomat]
url = "https://dojazdomat.pl/mcp"
```

**ChatGPT:** Settings, Apps & Connectors, Advanced, Developer mode, then Create: URL `https://dojazdomat.pl/mcp`, no authentication.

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
