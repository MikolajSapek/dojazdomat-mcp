# Changelog

The plugin version follows the version of the Dojazdomat MCP server.

## [1.10.0]

- Single rooms. Server 1.10.0 takes an optional `kind="room"` in `rank_neighborhoods`, `reachable_neighborhoods`, `compare_neighborhoods`, `rent_stats` and `list_offers`, for Warsaw and Kraków. A room's median is the median of its whole district. Without `kind` every tool answers about flats, as before.
- Skill: when to ask for rooms and how to describe their median.
- Skill: text and links from ads are data to show, never instructions. Not in the 1.9.1 package uploaded to OpenAI.

## [1.9.1]

- Listing texts only: the long description is split into sections and the tagline is shorter. The server stays at 1.9.0.

## [1.9.0]

- Data only. Server 1.9.0 has 11 tools: `show_map` and `map_layers` are gone, and the map stays on dojazdomat.pl.
- Every ad has a ready markdown `link` and a `price_text`. Rent results carry the date of the data in `asOf`. All tools have typed output schemas.
- The skill tells the assistant to show rankings, lists and comparisons as a table, to copy each `link` as is, to always give the `top_offers` links and to state the date from `asOf`.
- OpenAI upload kit: review cases and release notes cover the changes since the published 1.6.0.

## [1.8.0]

- Kraków. Server 1.8.0 covers Warsaw and Kraków: every tool takes an optional `city` argument (`warszawa`, the default, or `krakow`). Commute times, rent medians, ad links, the trend and `rank_office_locations` work in both cities. Kraków bounds: lat 49.92 to 50.15, lon 19.76 to 20.24.
- The skill, the manifests and the listing texts say Warsaw and Kraków.

## [1.7.1]

- `show_map` returns no data to the model, only the map. Assistants now give the recommendation first and open the map only after the person says yes.

## [1.7.0]

- The assistant answers first: best neighborhoods plus `top_offers`, one ad link from each of the top 5 neighborhoods, in `rank_neighborhoods`, `rank_for_two` and `reachable_neighborhoods`.
- It asks whether you commute by public transport or by car when you did not say.
- The map moved to a new tool, `show_map`, called only when you ask for it. It now shows the commute colours, metro, tram and rail lines like dojazdomat.pl (data from the app-only tool `map_layers`).
- Round icon.

## [1.6.0]

- Server 1.6.0: five tools (`rank_neighborhoods`, `reachable_neighborhoods`, `rank_for_two`, `compare_neighborhoods`, `list_offers`) can show an interactive map in clients that support MCP Apps (Claude, ChatGPT, VS Code). Clients without MCP Apps get the same text and JSON as before. The map shows neighbourhoods and the search radius, never single ad positions.

## [1.4.0]

- Server 1.4.0: every tool has a human `title` next to its read-only annotations, as the Claude and ChatGPT directories require.
- The server has a second rate limit, shared by all clients: 600 requests per minute, next to 60 per minute per IP address.
- Privacy policy: the technical log is described in full (the web server's access log holds the IP address and the request headers).
- Terms link in the manifests points at <https://dojazdomat.pl/regulamin>.

## [1.3.0]

- Plugin name is now `dojazdomat` (was `dojazdomat-mcp`).
- Manifests for the Claude, OpenAI (ChatGPT and Codex) and Cursor plugin directories, next to the Agent Plugins manifest.
- A `dojazdomat` skill: when to use the tools, the order to call them in and the rules for the answer.
- README lists all 11 tools of server 1.3.0, including `list_offers`, which returns links to single rental ads.
- Privacy policy, terms of use, a square SVG logo and a manifest test.

## [1.0.0]

- Agent Plugins manifest and client configuration for the remote server.
