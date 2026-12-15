<!-- SPDX-FileCopyrightText: 2026 Solarity AI LLC <https://solarityai.com> -->
<!-- SPDX-License-Identifier: LicenseRef-Solarity-AI-Use -->
# Design: bible-in-lean.solarityai.com

The site is 1 deep field-green color world: the land at rest, with copper for the Jubilee trumpet.

| Token | Value |
| --- | --- |
| Canvas | Field green gradient `#0b1f17` → `#10301f` → `#1a2e1c`, olive and teal glows (never white) |
| Highlight | Copper `#F5A35C`: the Jubilee, big numbers, active buttons, table headings |
| Sabbatical year | Sage `#8FD6A4` cell and every "✓ proved" chip (1 meaning per color) |
| Working year | Olive `#3f6140` cell |
| Links and the loan panel | Mint `#9FE0C8` |
| Text | Cream `#F3EEDF`; secondary `#B9C7B0` |
| Headings | Fraunces 600 |
| Body | Public Sans 400–800, 17 px (19 px at 2000 px and wider) |
| Radius | 22 px panels, 18 px cards and tiles, 12 px year cells, pill chips |

Rules:

- No pink or magenta anywhere, and no white page background.

- 1 showpiece: the "Count the years" grid, 7 weeks of 7 years plus the Jubilee row, with a reading switch and a cycle stepper.

- Every rule, theorem and tradition note is a collapsible card: closed shows the title and 1 tag, open shows the detail.

- Traditions are shown side by side with their source and no verdict; the tradition filter shows a count ("3 of 12 notes") and keeps its state in the address.

- Every year count on the page comes from `docs/site.json`, made by `lake exe export`; the page only multiplies by the user's price per year. Verse text is never typed into the HTML (`tools/check_claims.py`).

- State is shown as icon + word chips ("✓ never negative (proved)").

- Data pages: a page whose list or table can grow past about 20 items ships with every data operation that fits its data: search, filters, sorting, grouping, paging or "show more", a count ("12 of 340"), bulk actions and filter state kept in the address; check this whenever such a page is built or changed.

- Check every change at 360, 1536 and 2560 px.
