<p align="center"><a href="https://solarityai.com"><img src="docs/assets/solarity-ai-logo.png" alt="Solarity AI" height="44"></a></p>

# Bible in Lean

The sabbatical year (Exodus 23:10–11, Deuteronomy 15:1–2) and the Jubilee (Leviticus 25:8–13, 25:14–16, 25:23–28), written in Lean 4.

Lean proves, for every year, that the Jubilee comes after 7 sabbaths of years, and that the price to buy back land is fair and never negative.

Website: https://bible-in-lean.solarityai.com

> **Draft, not yet checked by scholars.** The encoding, the readings and the notes on each tradition still need review by scholars of those traditions.

## What Lean checks, and what it does not

| Lean checks | Lean does not check |
| --- | --- |
| That this written-down count always works, for every year | The Bible itself |
| That the redemption price adds up and is never negative | Which tradition's reading is right |
| That the verse text matches the pinned source, byte for byte | Whether or how these laws were kept in history |

The verses leave 1 question open: is the Jubilee year also year 1 of the next week of years?

Both answers are encoded and proved on their own: the 50-year cycle (the Rabbis in Nedarim 61a; Maimonides) and the 49-year cycle (Rabbi Yehuda in Nedarim 61a).

A difference between the 2 readings is shown side by side, never as a fault in the text.

## What is proved

| Result | Where |
| --- | --- |
| The calendar is a counter that walks year by year as the verses count; its closed form, for every year | `walk_fifty`, `walk_fortyNine` in `BibleLean/Calendar/Theorems.lean` |
| 50-year cycle: the Jubilee is every multiple of 50; sabbatical years are years 7, 14, ..., 49 of each cycle | `jubilee_fifty_iff`, `sabbatical_fifty_iff` |
| 49-year cycle: Jubilees in years 50, 99, 148, ...; sabbatical years are the multiples of 7 | `jubilee_fortyNine_iff`, `sabbatical_fortyNine_iff` |
| Both: the first Jubilee is year 50, the next comes 50 (or 49) years later with none between | `first_jubilee_is_fiftieth`, `jubilee_gap_fifty`, `jubilee_gap_fortyNine` |
| Both: exactly 7 sabbatical years in the 49 years before every Jubilee, the last just before it | `seven_sabbaticals_before_jubilee`, `sabbaticals_before_jubilee`, `sabbatical_just_before_jubilee` |
| The readings agree up to year 50, then part (year 56 vs year 57) | `readings_agree_until_fifty_then_part`, and every difference in `results/differences.csv` |
| Loans: the release year is the first sabbatical year; within 6 years (49-year cycle), within 7 and 7 only from a Jubilee year (50-year cycle) | `releaseWait_correct`, `release_within_six_fortyNine`, `release_within_seven_fifty` |
| The next Jubilee after any sale is a Jubilee of the counter with none between | `nextJubilee_spec` in `BibleLean/Calendar/Price.lean` |
| Redemption: never negative, never more than the price, same rate both ways, 0 at the Jubilee, never more later | `overplus_nonneg`, `overplus_le_price`, `overplus_eq`, `fair_split`, `overplus_at_jubilee`, `overplus_antitone` |
| Counted past the Jubilee, the same formula turns negative: the Jubilee keeps it fair | `overplus_negative_past_jubilee` |
| A later sale in the same cycle never costs more (Leviticus 25:16) | `price_falls_toward_jubilee`, `nextJubilee_same` |
| Every verse a rule or note cites is one of the 26 KJV verses in Lean, and each is used | `cites_known_verses`, `every_verse_used` in `BibleLean/Notes.lean` |

"Fair" in the encoding means: the sale price is `rate × years to the Jubilee`, and the redeemer pays the same `rate` for each year not yet used, so nothing is lost and nothing is paid twice.

The price is divided by years, not by crops, as Maimonides rules (Shemita veYovel 11:4–6).

The Mishnah's rule that a field cannot be redeemed within 2 years of its sale (Arakhin 9:1) is noted on the site but not encoded.

The verse text is the King James Version from Project Gutenberg, SHA-256 pinned; `tools/check_text.py` compares the Lean values with the pinned extract. Sources and licenses: [data/SOURCES.md](data/SOURCES.md).

No `sorry`, no `native_decide`, no axioms.

## Build

```
lake build                    # checks every proof
bash tools/export_site.sh     # docs/site.json and results/differences.csv, from the proved code
bash tools/ci.sh              # hashes, generated files, text round trip, claims, wording lint, audit
```

Toolchain: `leanprover/lean4:v4.35.0` (see `lean-toolchain`).

Deploy: `npx wrangler deploy` serves `docs/` at bible-in-lean.solarityai.com (see `wrangler.toml`).

## Coming next

The sabbatical release of Hebrew servants (Exodus 21:2, Deuteronomy 15:12) and the redemption of houses in walled cities (Leviticus 25:29–31).

Sister project: [Quran in Lean](https://github.com/Solarity-AI/quran-in-lean). Inspired by [lean-us-law](https://github.com/lexifina/lean-us-law).

## License

Free to download and use, personally or inside your organization, under the [Solarity AI Use License](LICENSE). Selling, redistributing or publishing modified versions needs written permission from Solarity AI LLC.

---
Made by [Solarity AI](https://solarityai.com) · Always Better.
© 2026 Solarity AI LLC. Solarity AI™ and the Solarity AI logo are trademarks of Solarity AI LLC. Free to use under the [Solarity AI Use License](LICENSE); see [TRADEMARKS.md](TRADEMARKS.md).
