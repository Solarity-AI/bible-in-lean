<!--
  SPDX-FileCopyrightText: 2026 Solarity AI LLC <https://solarityai.com>
  SPDX-License-Identifier: LicenseRef-Solarity-AI-Use
-->
# Sources

Every text this project uses, with its edition, license, link and SHA-256.

`python3 tools/fetch_text.py --check` checks the hash; CI runs it on every pull request.

## English text: King James Version

| Field | Value |
| --- | --- |
| Work | The Holy Bible, King James Version (1611; the 1769 Oxford text as published by Project Gutenberg) |
| Source file | Project Gutenberg ebook 10, *The King James Version of the Bible*: https://www.gutenberg.org/ebooks/10 |
| Download | https://www.gutenberg.org/cache/epub/10/pg10.txt |
| Source SHA-256 | `0204adaed1f25700aa854218cae63c7172228c41088f335e99167a071eed83c0` (pg10.txt, fetched 2026-12-13) |
| Extract | `data/kjv/verses.tsv`: 26 verses, 1 per line (book, chapter, verse, text) |
| Extract SHA-256 | `a6201193d463f1180b29c1e97f3027c57f953e00ea7c24704ac28843fd33e8b9` |
| Verses | Exodus 23:10–11; Leviticus 25:2–4, 25:8–16, 25:20–28; Deuteronomy 15:1–2, 15:9 |

The extract keeps each verse's words, spelling and punctuation exactly as in the Gutenberg file ("jubile", curly apostrophes); only the line breaks inside a verse become single spaces.

`python3 tools/fetch_text.py --refresh` downloads the file again, refuses it if its hash changed, and rebuilds the extract.

`tools/gen_text.py` turns the extract into `BibleLean/Text/Verses.lean`; `lake exe textdump` and `tools/check_text.py` compare the Lean values with the extract byte for byte.

### Public-domain check (2026-12-13)

| Check | Result |
| --- | --- |
| US status | Public domain: published long before 1931 |
| Project Gutenberg | Lists ebook 10 as "Public domain in the USA" |
| United Kingdom | The King James Version is under Crown letters patent in the UK; this project quotes only 26 verses, each with its reference, for commentary |

## Commentaries and rulings

No commentary or legal text is copied, except 1 short public-domain sentence of the Westminster Confession (1646). A note paraphrases a position in 1–3 sentences and links its source.

| Work | Tradition | Public link used |
| --- | --- | --- |
| Babylonian Talmud, Nedarim 61a, Rosh Hashanah 9a, Arakhin 12b | Rabbinic | https://www.sefaria.org/Nedarim.61a |
| Maimonides, *Mishneh Torah*, Sabbatical Year and Jubilee 9:4, 10:5–7, 11:4–6 | Rabbinic | https://www.sefaria.org/Mishneh_Torah,_Sabbatical_Year_and_the_Jubilee.10.7 |
| Mishnah Sheviit 10:3 (prozbul) | Rabbinic | https://www.sefaria.org/Mishnah_Sheviit.10.3 |
| Mishnah Arakhin 9:1; Rashi on Leviticus 25:15 | Rabbinic | https://www.sefaria.org/Mishnah_Arakhin.9.1 |
| Westminster Confession of Faith (1646) 19.4 | Reformed Protestant | https://www.opc.org/wcf.html |
| Book of Jubilees (overview) | Second Temple | https://en.wikipedia.org/wiki/Book_of_Jubilees |
| Jubilee in the Catholic Church (overview) | Catholic | https://en.wikipedia.org/wiki/Jubilee_in_the_Catholic_Church |
| Jubilee 2000 (overview) | Modern | https://en.wikipedia.org/wiki/Jubilee_2000 |

Each paraphrase was checked against the linked page on 2026-12-13. The 3 overview links are secondary sources; a scholar review should replace them with primary ones.
