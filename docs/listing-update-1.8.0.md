# Listing update 1.8.0 (Kraków)

Paste-ready texts for the Claude directory listing and the OpenAI (ChatGPT and Codex) app listing. Nothing here is submitted automatically. Do the updates after the server 1.8.0 is live (`https://dojazdomat.pl/mcp` reports version 1.8.0 and every tool has a `city` argument), then push this repository to `main`.

## Shared texts

- **Name:** Dojazdomat
- **Tagline (30 characters):** Warsaw, Kraków rent vs commute
- **One line (94 characters, for the MCP registry, limit 100):** Warsaw and Kraków commute times, rent medians and ad links; rank offices from staff postcodes.
- **Short description:** Warsaw and Kraków commute times, rent medians and links to rental ads for AI assistants: rank neighborhoods for a workplace, compare areas and rank offices from staff postcodes.
- **Tags:** warsaw, krakow, rent, commute, transit, housing, poland
- **Categories:** travel, real estate, data (OpenAI category: Travel)
- **Server URL:** `https://dojazdomat.pl/mcp` (Streamable HTTP, no authentication, read-only)

## Long description

Dojazdomat answers one question: where in Warsaw or Kraków is rent low for the commute you accept? It joins door-to-door commute times (public transport on a weekday morning, bike, walk or rush-hour car) with asking rents from Polish rental portals. Name a workplace and it ranks neighborhoods by median rent, commute minutes and monthly cost, for one person or for two people with two workplaces. It compares neighborhoods side by side, lists every neighborhood within N minutes, shows the rent trend, and gives links to current rental ads near a point. For companies it ranks sample offices by the commute of a team, from the employees' postcodes. Every tool is read-only and needs no account. Medians come only from groups of at least 20 ads. The data covers Warsaw and Kraków (every tool takes a city argument, default Warsaw); prices are asking prices in PLN per month, and the dataset_info tool gives the date of the data.

## Example prompts

1. Where in Warsaw can I rent cheaply within 30 minutes of Rondo ONZ?
2. Where in Kraków can I rent cheaply within 30 minutes of Rondo Mogilskie?
3. Compare rent and commute for Saska Kępa, Muranów and Stary Mokotów

More Kraków prompts for the Claude listing: "How long does it take to get from Rondo Mogilskie to Nowa Huta by public transport on a weekday morning?" and "Show two-room flats to rent in Kraków near Kazimierz for at most 4000 PLN a month."

## Claude directory (`https://claude.ai/directory/manage`)

- Open the Dojazdomat connector listing, Edit.
- **Tagline, short and long description, example prompts:** the texts above.
- **Release note:** "1.8.0: Kraków joins Warsaw. Every tool takes an optional `city` argument (`warszawa` or `krakow`, default `warszawa`). Commute times, rent medians, ad links, the trend and office ranking work in both cities."
- **Plugin bundle:** push this repository, then press Re-validate; the manifests read 1.8.0.

## OpenAI app listing (ChatGPT and Codex)

- Upload a new version: build with `scripts/package.sh` (zip `dist/dojazdomat-1.8.0-openai.zip`), then fill the form with the texts above.
- **Release notes:** 1.8.0: Kraków joins Warsaw. Every tool takes an optional city argument (warszawa or krakow, default warszawa). The skill and the listing texts cover both cities.
- **Test cases:** `openai/codex-overlay.json` has 5 positive cases (one is a Kraków commute time with `city` krakow) and 3 negative cases (Berlin, a booking request, a haiku).
- **Domain and scan:** the domain stays verified; the MCP scan should list the same 11 read-only tools, now with a `city` argument.
