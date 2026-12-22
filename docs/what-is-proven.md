# What is proven

Each claim of this project, with its proof. `lake build` checks the theorems, and `bash tools/ci.sh` runs the other checks. [GitHub Actions](https://github.com/Solarity-AI/bible-in-lean/actions/workflows/lean.yml) runs both on every pull request.

Lean proves statements about the rules as they are written down here. It says nothing about the Bible itself or about which reading is right.

| Claim | Proof | State |
| --- | --- | --- |
| The calendar is a counter that walks year by year as the verses count; its closed form, for every year | `walk_fifty`, `walk_fortyNine` in `BibleLean/Calendar/Theorems.lean` | proven |
| 50-year cycle: the Jubilee is every multiple of 50; sabbatical years are years 7, 14, ..., 49 of each cycle | `jubilee_fifty_iff`, `sabbatical_fifty_iff` | proven |
| 49-year cycle: Jubilees in years 50, 99, 148, ...; sabbatical years are the multiples of 7 | `jubilee_fortyNine_iff`, `sabbatical_fortyNine_iff` | proven |
| Both: the first Jubilee is year 50, the next comes 50 (or 49) years later with none between | `first_jubilee_is_fiftieth`, `jubilee_gap_fifty`, `jubilee_gap_fortyNine` | proven |
| Both: exactly 7 sabbatical years in the 49 years before every Jubilee, the last just before it | `seven_sabbaticals_before_jubilee`, `sabbaticals_before_jubilee`, `sabbatical_just_before_jubilee` | proven |
| The readings agree up to year 50, then part (year 56 vs year 57) | `readings_agree_until_fifty_then_part`, and every difference in `results/differences.csv` | proven |
| Loans: the release year is the first sabbatical year; within 6 years (49-year cycle), within 7 and 7 only from a Jubilee year (50-year cycle) | `releaseWait_correct`, `release_within_six_fortyNine`, `release_within_seven_fifty` | proven |
| The next Jubilee after any sale is a Jubilee of the counter with none between | `nextJubilee_spec` in `BibleLean/Calendar/Price.lean` | proven |
| Redemption: never negative, never more than the price, same rate both ways, 0 at the Jubilee, never more later | `overplus_nonneg`, `overplus_le_price`, `overplus_eq`, `fair_split`, `overplus_at_jubilee`, `overplus_antitone` | proven |
| Counted past the Jubilee, the same formula turns negative: the Jubilee keeps it fair | `overplus_negative_past_jubilee` | proven |
| A later sale in the same cycle never costs more (Leviticus 25:16) | `price_falls_toward_jubilee`, `nextJubilee_same` | proven |
| Every verse a rule or note cites is one of the 26 KJV verses in Lean, and each is used | `cites_known_verses`, `every_verse_used` in `BibleLean/Notes.lean` | proven |
| The verse text is the pinned file, byte for byte | `tools/check_text.py` and `tools/fetch_text.py --check` | proven |
| Every theorem that the README, this page and the website name exists | `tools/check_claims.py` | proven |
| The website shows the data that Lean exports | `tools/check_export.sh` compares `docs/site.json` and `results/differences.csv` with a new export | proven |
| No `sorry`, no `native_decide`, no axioms | `tools/audit.sh` | proven |

## Not proven yet

| Claim | What is missing | State |
| --- | --- | --- |
| The rules written here are what each tradition teaches | A review by scholars of each tradition; the project is a draft and has not had one | not proven |
| The price is "fair" in a wider sense | Only the encoded meaning is proven: the same `rate` per year both ways, by years and not by crops | not proven |
| A field cannot be redeemed within 2 years of its sale (Arakhin 9:1) | The site notes it, and it is not encoded | not proven |
| Whether or how these laws were kept in history | Lean cannot check it | not proven |
