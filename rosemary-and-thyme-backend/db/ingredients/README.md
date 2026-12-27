# Starter ingredients

Run `catalog.sql` after `db/schema.sql` and before inserting recipes. Docker Compose does this automatically on a fresh database. Repeated imports add missing names and promote matching automatic entries to seeds. Removing a name from the file does not demote or delete a previously imported seed. On an existing installation, the daily vector refresh picks up new matches.

Each language has a block of newline-separated names. The database normalizes them using the same function as recipe writes. Keep one name per line and no empty lines. Exclude quantities, units and containers. The catalog is intentionally incomplete. Names were filtered automatically and common ingredients across the supported languages were added or corrected manually. Local speakers should review the translations. All other supported languages can grow their catalog from public recipes.

## Automatic additions

Public recipes may contribute normalized names of 2–40 characters and at most four words. Letters may be separated by spaces, apostrophes or hyphens. The filter also rejects common leading measures in Croatian, Bosnian, Serbian (Latin script) and English. These checks are heuristic. Private recipes never contribute names.

An existing exact or fuzzy match prevents insertion. Otherwise, a language with seeds requires a trigram distance of at most 0.7 to its closest seed. Languages without seeds accept valid unmatched names. User additions participate in suggestions and vector matching but cannot extend the seed similarity boundary. The original recipe text and normalized vector entry are retained even when a name is rejected.

## Reset automatic additions

Run [reset.sql](reset.sql) manually during a maintenance window to delete **all** non-seed names in every language and recompute recipe vectors from the original ingredients. This empties catalogs without seeds. The transaction waits for the scheduled refresh and blocks recipe and ingredient writes until it finishes. It leaves recipe content and versions unchanged. Subsequent public writes can add eligible names again.

## Data attribution

This starter dataset is adapted from [Open Food Facts contributors](https://world.openfoodfacts.org/) ([ingredients taxonomy](https://static.openfoodfacts.org/data/taxonomies/ingredients.json)) and shared under the [Open Database License 1.0](https://opendatacommons.org/licenses/odbl/1-0/). It includes [Wikidata](https://www.wikidata.org/wiki/Wikidata:Licensing) labels (CC0) matched by ingredient identifier. Changes include filtering, language selection, normalization, deduplication and manual edits.

## Review scope

All 32,793 starting names across 50 languages underwent individual AI review for spelling, language, culinary use and standalone ingredient names. The review removed questionable entries and merged duplicates after normalization. The source data does not retain a concept identifier for each translation. The review cannot establish exact translation equivalence or guarantee regional and species names. Native speakers have not independently verified these lists.

[Review log](review.csv) records the decision for each original name. Of the original entries, 29,999 were kept, 1,526 corrected, 1,256 removed and 12 merged with another name. Only `catalog.sql` is imported.

The reviewed starter catalog contains 31,525 names. Importing it into an existing database leaves previously inserted names intact.

## Initial counts

| Language | Names |
| --- | ---: |
| af | 256 |
| ar | 577 |
| bg | 949 |
| bn | 277 |
| bs | 197 |
| ca | 910 |
| cs | 824 |
| da | 965 |
| de | 974 |
| el | 593 |
| en | 955 |
| es | 956 |
| et | 591 |
| fa | 541 |
| fi | 963 |
| fr | 975 |
| he | 614 |
| hi | 386 |
| hr | 966 |
| hu | 875 |
| hy | 379 |
| id | 509 |
| it | 957 |
| ja | 930 |
| ka | 304 |
| ko | 658 |
| lt | 562 |
| lv | 529 |
| mk | 393 |
| ms | 388 |
| nb | 756 |
| nl | 972 |
| pl | 961 |
| pt | 885 |
| ro | 623 |
| ru | 908 |
| sk | 462 |
| sl | 702 |
| sq | 240 |
| sr | 525 |
| sv | 959 |
| sw | 108 |
| ta | 244 |
| th | 429 |
| tl | 182 |
| tr | 549 |
| uk | 658 |
| ur | 170 |
| vi | 444 |
| zh | 795 |
