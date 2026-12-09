# Changelog

The plugin version follows the version of the Dojazdomat MCP server.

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
