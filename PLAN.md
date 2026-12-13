# Bible in Lean: plan

Status: requested 2026-12-13 as the sister of [quran-in-lean](https://github.com/Solarity-AI/quran-in-lean). Topic: the sabbatical year and the Jubilee; public under Solarity AI at bible-in-lean.solarityai.com. Draft, not yet checked by scholars.

---

## 1. One-minute summary

```mermaid
flowchart LR
  T["KJV verses<br/>(Gutenberg, SHA-256 pinned)"] --> C["Counter<br/>walks year by year<br/>as Lev 25:8 counts"]
  C --> R1["50-year reading<br/>(the Rabbis, Maimonides)"]
  C --> R2["49-year reading<br/>(Rabbi Yehuda)"]
  R1 --> P["Proofs for every year:<br/>Jubilee, 7 sabbaths,<br/>loan release, fair price"]
  R2 --> P
  P --> W["Website<br/>from lake exe export"]
```

| Question | Answer Lean gives |
| --- | --- |
| Is the Jubilee every 50th year? | Yes in the 50-year reading; in the 49-year reading, year 50 and then every 49 years |
| 7 sabbaths of years before each Jubilee? | Yes, in both, for every Jubilee |
| Is the redemption price ever negative? | Never, up to the Jubilee; past it, the same formula would be |

---

## 2. Five-minute summary

### How it works

```mermaid
flowchart TB
  subgraph Text["Text layer (checked byte for byte)"]
    A1[pg10.txt, SHA-256 pinned] --> A2[data/kjv/verses.tsv, 26 verses]
    A2 --> A3[BibleLean/Text/Verses.lean, generated]
  end
  subgraph Rules["Encoding (cited)"]
    B1[Counter: sabbaths numbered, years in the week]
    B2[Reading: fifty or fortyNine]
    B3[Price: rate × years to the Jubilee]
  end
  subgraph Proofs["Proved by Lean's kernel"]
    C1[Closed forms of the counter]
    C2[Jubilee, gaps, 7 sabbaths]
    C3[Loan release bounds]
    C4[Overplus fair and never negative]
    C5[Every cited verse exists]
  end
  A3 --> C5
  B1 --> C1 --> C2 --> C3
  B2 --> C1
  B3 --> C4
  C2 --> E[docs/site.json, results/differences.csv]
```

| Part | File | What it holds |
| --- | --- | --- |
| Counter | `BibleLean/Calendar/Basic.lean` | `Counter`, `Reading`, `kind`, `isJubilee`, `isSabbatical` |
| Calendar proofs | `BibleLean/Calendar/Theorems.lean` | 22 theorems: closed forms, Jubilee, 7 sabbaths, loan release |
| Price proofs | `BibleLean/Calendar/Price.lean` | 10 theorems: next Jubilee, overplus, fairness |
| Rules and notes | `BibleLean/Notes.lean` | 6 rules, 12 tradition notes, 2 citation theorems |
| Site | `docs/index.html`, `docs/site.json` | Calendar grid, loan release, price calculator |

### Choices

| Choice | Why |
| --- | --- |
| 2 readings, both proved | The verses do not say whether the Jubilee is also year 1; the Talmud records both answers |
| Price by years, not crops | Maimonides, Shemita veYovel 11:4–6; the only classical rule found on this point |
| Price in `Int` | "Never negative" is then a real theorem, not a property of the type |
| Calendar as a counter | Closed forms are proved, not assumed |
| KJV from Gutenberg | Public domain in the US; hash-pinned like the Quran text in quran-in-lean |

---

## 3. Spec for agentic implementation

### 3.1 Hard rules

1. Verse text is never typed by hand: `tools/fetch_text.py` extracts it from the pinned file, `tools/gen_text.py` writes the Lean file, `tools/check_text.py` compares them byte for byte.

2. No `sorry`, no `native_decide`, no `axiom` declarations (`tools/audit.sh`).

3. Every tradition note paraphrases 1 checked source in 1–3 sentences, links it, cites verses, and gives no verdict. A source that could not be checked is left out.

4. Banned wording (`tools/lint_words.py`): any phrase that calls a difference between readings an error or contradiction in the text, or picks the correct reading.

5. Every theorem named in the README or on the site must exist (`tools/check_claims.py`); the page never holds verse text of its own.

6. `docs/site.json` and `results/differences.csv` must equal `lake exe export` output (`tools/check_export.sh`).

### 3.2 Definitions

- `Counter.kind`: jubilee when 7 sabbaths are numbered; sabbatical when this is the 7th year of the week; else work.

- `Counter.next .fifty` after a Jubilee: `⟨0, 0⟩`; `.fortyNine`: `⟨0, 1⟩` (the Jubilee was year 1 of the new week).

- `kind r n := (walk r (n - 1)).kind`, year 1 is the first year of the count.

- `releaseWait`, `nextJubilee`: closed forms, each proved against the counter (`releaseWait_correct`, `nextJubilee_spec`).

- `price r rate s := rate * (nextJubilee r s - s)`; `overplus r rate s t := price r rate s - rate * (t - s)`.

### 3.3 Checks

| Check | Command |
| --- | --- |
| Proofs | `lake build` |
| Everything else | `bash tools/ci.sh` |
| Site data | `bash tools/export_site.sh`, then commit `docs/site.json` and `results/differences.csv` |
| Deploy | `npx wrangler deploy` (Cloudflare account in `wrangler.toml`), then `curl -sI https://bible-in-lean.solarityai.com` returns 200 |

### 3.4 Next

| Step | Verses |
| --- | --- |
| Release of Hebrew servants in the seventh year | Exodus 21:2, Deuteronomy 15:12–18 |
| Houses in walled cities: redeemable for 1 year only | Leviticus 25:29–31 |
| The Mishnah's 2-year minimum as a third price reading | Mishnah Arakhin 9:1 |
| Scholar review of every note | All |
