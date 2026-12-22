<p align="center"><a href="https://solarityai.com"><img src="docs/assets/solarity-ai-logo.png" alt="Solarity AI" height="44"></a></p>

# Bible in Lean

**Live demo:** https://bible-in-lean.solarityai.com/

The sabbatical year (Exodus 23:10–11, Deuteronomy 15:1–2) and the Jubilee (Leviticus 25:8–13, 25:14–16, 25:23–28), written in Lean 4.

Lean proves, for every year, that the Jubilee comes after 7 sabbaths of years, and that the price to buy back land is fair and never negative.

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

## Start with 1 command

```
lake build
```

On a fresh clone it checks every proof and ends with "Build completed successfully". It needs [elan](https://lean-lang.org/install/), which fetches the right Lean version.

[What is proven, and what is not](docs/what-is-proven.md): each claim with its theorem or check.

## What "fair" means

"Fair" in the encoding means: the sale price is `rate × years to the Jubilee`, and the redeemer pays the same `rate` for each year not yet used, so nothing is lost and nothing is paid twice.

The price is divided by years, not by crops, as Maimonides rules (Shemita veYovel 11:4–6).

The Mishnah's rule that a field cannot be redeemed within 2 years of its sale (Arakhin 9:1) is noted on the site but not encoded.

The verse text is the King James Version from Project Gutenberg, SHA-256 pinned; `tools/check_text.py` compares the Lean values with the pinned extract. Sources and licenses: [data/SOURCES.md](data/SOURCES.md).

## Build

```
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
