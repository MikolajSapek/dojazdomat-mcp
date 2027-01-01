# Listing update 1.10.0 (Warsaw and Kraków, data only, single rooms)

Paste-ready texts for the OpenAI (ChatGPT and Codex) app listing and the Claude directory listing. Nothing here is submitted automatically. Do the updates after the server 1.10.0 is live (`https://dojazdomat.pl/mcp` reports version 1.10.0 and 11 tools) and this repository is pushed to `main`.

## Shared texts

- **Name:** Dojazdomat
- **Tagline:** Rent vs commute in two cities
- **One line (94 characters, for the MCP registry, limit 100):** Warsaw and Kraków commute times, rent medians and ad links; rank offices from staff postcodes.
- **Short description:** Warsaw and Kraków commute times, rent medians and links to rental ads for AI assistants: rank neighborhoods for a workplace, compare areas and rank offices from staff postcodes.
- **Tags:** warsaw, krakow, rent, commute, transit, housing, poland
- **Categories:** travel, real estate, data (OpenAI category: Travel)
- **Server URL:** `https://dojazdomat.pl/mcp` (Streamable HTTP, no authentication, read-only)

## Long description

Dojazdomat answers one question: where in Warsaw or Kraków is rent low for the commute you accept?

It joins door-to-door commute times with asking rents from Polish rental portals. Commutes cover public transport on a weekday morning, bike, walking and rush-hour car.

WHAT YOU CAN DO
- Rank neighborhoods: name a workplace and see median rent, commute minutes and monthly cost.
- Search for two: find neighborhoods that suit two people with two workplaces.
- Compare neighborhoods side by side.
- Set a limit: list every neighborhood within N minutes.
- Check the rent trend over time.
- Find ads: get links to current ads for flats or single rooms near a point.
- Choose an office: rank sample offices by a team's commute, using employees' postcodes.

ABOUT THE DATA
- Cities: Warsaw and Kraków.
- Prices: monthly asking prices in PLN.
- Medians: only from groups of at least 20 ads.
- Date: the dataset_info tool shows how current the data is.

Every tool is read-only and needs no account.

## Example prompts

1. Where in Warsaw can I rent cheaply within 30 minutes of Rondo ONZ?
2. Where in Kraków can I rent cheaply within 30 minutes of Rondo Mogilskie?
3. Compare rent and commute for Saska Kępa, Muranów and Stary Mokotów

More Kraków prompts for the Claude listing: "How long does it take to get from Rondo Mogilskie to Nowa Huta by public transport on a weekday morning?" and "Show two-room flats to rent in Kraków near Kazimierz for at most 4000 PLN a month."

## OpenAI app listing (ChatGPT and Codex)

The published version is 1.6.0 (seen 2026-12-22). Its texts speak only about Warsaw.

1. Build the zip: `scripts/package.sh` writes `dist/dojazdomat-1.10.0-openai.zip`. It adds "auth type none" to the upload copy of `.mcp.json`, so there is nothing to edit there.
2. OpenAI Platform, Plugins, Dojazdomat, Upload new version, choose the zip. The listing fields, test cases and release notes come from the zip; the texts on this page are for any field the form leaves empty.
3. MCP tab: press Rescan. It should list 11 read-only tools with a `city` argument (`kind` on seven of them) and output schemas, and no map tools.
4. Submit for review. After approval press Publish plugin.

- **Release notes:** 1.10.0, changes since 1.6.0. Kraków joins Warsaw: every tool takes an optional city argument (warszawa or krakow, default warszawa). The server returns data only, with no map in the chat: 11 read-only tools with typed results. Single rooms: five tools take kind=room, and the median is then of the whole district. Every ad has a ready link and a price text, rankings add one ad from each of the top 5 neighborhoods, and rent results carry the date of the data. The skill and the listing texts cover both cities.
- **Test cases:** `openai/codex-overlay.json` has 5 positive cases (one is a Kraków commute time with `city` krakow) and 3 negative cases (Berlin, a booking request, a haiku).
- **Demo video:** `demo_recording_url` is still a placeholder. The local 1.6.0 build has the same placeholder and 1.6.0 was published, so try the upload as it is. If the form or a reviewer asks for the video, see "Demo video" in `docs/publishing.md`.

## Claude directory (`https://claude.ai/directory/manage`)

- Open the Dojazdomat connector listing, Edit.
- **Tagline, short and long description, example prompts:** the texts above.
- **Release note:** "1.9.0: data only. The map in the chat is gone (11 read-only tools). Single rooms: five tools take kind=room, and the median is then of the whole district. Every ad has a ready link and a price text, rent results carry the date of the data, and all tools have typed output schemas. Warsaw and Kraków."
- **Plugin bundle:** push this repository, then press Re-validate; the manifests read 1.9.1.
