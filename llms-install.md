# Installing the Dojazdomat MCP server

Instructions for an AI assistant (such as Cline) that sets up this server for a user.

Dojazdomat is a hosted, read-only MCP server. Nothing is installed or run on the user's computer: there is no package, no API key and no sign-in. Add one remote server entry that points at the endpoint.

- Name: `dojazdomat`
- Transport: Streamable HTTP
- URL: `https://dojazdomat.pl/mcp`

## Cline

Add this entry to `cline_mcp_settings.json` (MCP Servers, Configure, Configure MCP Servers). Keep `type` as `streamableHttp`: without it Cline assumes SSE and the connection fails.

```json
{
  "mcpServers": {
    "dojazdomat": {
      "type": "streamableHttp",
      "url": "https://dojazdomat.pl/mcp",
      "disabled": false,
      "autoApprove": []
    }
  }
}
```

## Check that it works

1. Call `dataset_info`. It returns the date of the data and its sources.
2. Call `find_place` with `query` set to `Rondo Daszyńskiego`. It returns stops and neighborhoods in Warsaw with lat/lon.

If both calls answer, the server is ready. Usage notes for the assistant are in `skills/dojazdomat/SKILL.md` in this repository: start with `find_place`, pass `city` (`warszawa` or `krakow`), and ask the user how they commute before ranking neighborhoods. The server returns data only: show results as a table, copy each ad's `link` as is and state the date from `asOf`.

## Limits

60 requests per minute per IP. The data covers Warsaw and Kraków only. Rents are monthly asking prices in PLN from public rental portals.
