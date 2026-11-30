# Privacy policy

This policy covers the Dojazdomat plugin and the Dojazdomat MCP server at `https://dojazdomat.pl/mcp`. The website has its own policy, in Polish, at <https://dojazdomat.pl/polityka-prywatnosci>; it names the operator and the contact address.

## The plugin

The plugin is a server address and a set of instructions for an AI assistant (Claude, ChatGPT, Codex or Cursor). It has no account, no telemetry and no analytics. It reads and writes no files on your computer and runs no code there.

## What the server receives

Only what the assistant sends as tool arguments:

- names of places, stops and neighborhoods;
- coordinates of a workplace or a home;
- filters: way of travel, minutes, rent limit, rooms, area, radius;
- for `rank_office_locations`: the postcodes you gave, one per employee.

The server does not receive your conversation, your files or your identity. It has no accounts and sets no cookies.

## What the server keeps

- **Tool arguments:** not stored. Each request is answered from data held in memory and then discarded. Request bodies are not written to logs, so place names, coordinates and postcodes are not logged. Postcodes are processed in memory only.
- **Technical log:** one entry per HTTP request with the time, your IP address as the web server sees it, the method, the path (`/mcp`), the status code and the request headers, which include the name of the client program. When a tool fails, the log also holds the name of the tool and the program error. Log files are rotated and overwritten automatically. The log is used only to diagnose faults and is not combined with other data.
- **Rate limit:** the server counts requests per IP address (per /64 network for IPv6) to enforce 60 requests per minute, and all requests together to enforce 600 per minute. The counters live in memory for 60 seconds and are never written to disk.

## Who else sees the traffic

- **Cloudflare** carries the traffic to the server and sees your IP address, under [Cloudflare's privacy policy](https://www.cloudflare.com/privacypolicy/).
- **Your assistant provider** (Anthropic, OpenAI or Cursor) processes the conversation and the tool results under its own policy. When the assistant runs in the cloud, the server sees the provider's address, not yours.

No data is sold or shared with anyone else.

## What the server returns

Commute times, rent statistics and, from `list_offers`, single rental ads as the portals publish them: price, rooms, area, neighborhood, portal and link. It returns no coordinates of an ad, no seller names and no phone numbers. Office offers from `rank_office_locations` come from finne.pl with a link.

## Your control

Disable or remove the plugin, or remove the server from your assistant, and nothing more is sent. For any question about your data, use the contact address in the website policy or open an issue at <https://github.com/MikolajSapek/dojazdomat-mcp/issues>.
