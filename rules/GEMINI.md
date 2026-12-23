# Dojazdomat

Use the `dojazdomat` MCP tools for questions about renting a flat in Warsaw or Kraków against commute time. The data covers Warsaw and Kraków only. Pass `city` (`warszawa`, the default, or `krakow`) on every tool; coordinates and names belong to the chosen city.

1. `find_place` first: turn a workplace, stop or neighborhood name into lat/lon. Never invent coordinates.
2. Then `rank_neighborhoods` (one workplace), `rank_for_two` (two workplaces), `compare_neighborhoods` (2 to 4 names), `reachable_neighborhoods` (within N minutes) or `commute_time` (one trip).
3. Then `rent_stats` (median and range near a point), `list_offers` (links to rental ads, cheapest first) or `rent_trend` (median per day).
4. `rank_office_locations` ranks sample offices for a team from the employees' postcodes.
5. `dataset_info` gives the sources, dates and caveats.

Show rankings, lists and comparisons as a markdown table. Copy the ready `link` of each ad as is, and always give the `top_offers` links when a result has them. State the date of the data from `asOf`.

A median is published only from at least 20 ads. When a result is suppressed or null, say there are too few ads and widen the radius or relax the filters; never estimate. Rents are monthly asking prices in PLN, not signed leases. Ask the user to open an ad's link to confirm it is still live. Full instructions: `skills/dojazdomat/SKILL.md`.
