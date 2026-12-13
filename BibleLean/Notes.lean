/-
  SPDX-FileCopyrightText: 2026 Solarity AI LLC <https://solarityai.com>
  SPDX-License-Identifier: LicenseRef-Solarity-AI-Use
-/
import BibleLean.Text.Verses
/-!
# Rules, readings and how traditions read the verses

Every rule and every note cites verses; `cites_known_verses` proves each cited verse is one of the
King James Version verses kept word for word in `Text/Verses.lean`.

A note paraphrases a source in 1–3 sentences and links it. No note judges between traditions.
-/
namespace BibleLean
open BibleLean.Text

/-- A rule of the encoding, and the verses it comes from. -/
structure Rule where
  id : String
  title : String
  body : String
  verses : List VerseRef

/-- How a tradition reads the verses: a short paraphrase, never a quote, with its source. -/
structure Note where
  id : String
  tradition : String
  title : String
  body : String
  source : String
  url : String
  verses : List VerseRef

def rules : List Rule := [
  ⟨"week", "Six years of sowing, then a year of rest",
    "The land is sown and reaped for 6 years; the seventh year it rests.",
    [ex 23 10, ex 23 11, lv 25 2, lv 25 3, lv 25 4]⟩,
  ⟨"jubilee", "Seven sabbaths of years, then the fiftieth year",
    "Count 7 sabbaths of years, 49 years; the year after them, the fiftieth, is the Jubilee.",
    [lv 25 8, lv 25 9, lv 25 10, lv 25 11, lv 25 12]⟩,
  ⟨"fallow", "2 years without sowing",
    "The seventh sabbatical year and the Jubilee follow each other, so the land rests 2 years running; the sixth year's harvest is promised for 3 years.",
    [lv 25 11, lv 25 20, lv 25 21, lv 25 22]⟩,
  ⟨"release", "Loans are released in the seventh year",
    "Every creditor releases what he lent to his neighbour in the year of release.",
    [dt 15 1, dt 15 2, dt 15 9]⟩,
  ⟨"price", "The price follows the years left to the Jubilee",
    "Land is bought by the number of years until the Jubilee: more years, a higher price; fewer, a lower one.",
    [lv 25 13, lv 25 14, lv 25 15, lv 25 16]⟩,
  ⟨"redeem", "Redemption: give back the overplus",
    "The land cannot be sold for ever. The seller, or a near kinsman, may buy it back by counting the years since the sale and returning the rest; if not, it returns at the Jubilee.",
    [lv 25 23, lv 25 24, lv 25 25, lv 25 26, lv 25 27, lv 25 28]⟩
]

def notes : List Note := [
  ⟨"rabbis-fifty", "Rabbinic", "The Jubilee is not counted in the next week of years",
    "The Rabbis read \"the fiftieth year\" as a year of its own: the next seven-year count starts the year after it, so each cycle is 50 years. This is the project's 50-year reading.",
    "Babylonian Talmud, Nedarim 61a (also Rosh Hashanah 9a, Arakhin 12b)",
    "https://www.sefaria.org/Nedarim.61a", [lv 25 10, lv 25 11]⟩,
  ⟨"yehuda-fortynine", "Rabbinic", "The Jubilee is also year 1 of the next week of years",
    "Rabbi Yehuda holds that the Jubilee year is counted both as the fiftieth year and as the first year of the next seven-year count, so the cycles repeat every 49 years. This is the project's 49-year reading.",
    "Babylonian Talmud, Nedarim 61a (also Rosh Hashanah 9a, Arakhin 12b)",
    "https://www.sefaria.org/Nedarim.61a", [lv 25 8, lv 25 10]⟩,
  ⟨"rambam-fifty", "Rabbinic", "Maimonides rules with the Rabbis",
    "Maimonides rules that the Jubilee year is not counted among the years of the seven-year cycle: year 49 is a sabbatical year, year 50 the Jubilee, and year 51 begins the next cycle.",
    "Maimonides, Mishneh Torah, Sabbatical Year and Jubilee 10:7",
    "https://www.sefaria.org/Mishneh_Torah,_Sabbatical_Year_and_the_Jubilee.10.7", [lv 25 8, lv 25 10]⟩,
  ⟨"rambam-no-jubilee", "Rabbinic", "After the Temple: seven-year cycles only",
    "Maimonides records the tradition of the Geonim that, after the destruction of the Second Temple, only seven-year cycles are counted, with no fiftieth year. Lean checks the 2 Jubilee readings, not this count.",
    "Maimonides, Mishneh Torah, Sabbatical Year and Jubilee 10:5–6",
    "https://www.sefaria.org/Mishneh_Torah,_Sabbatical_Year_and_the_Jubilee.10.5", [dt 15 1, lv 25 4]⟩,
  ⟨"jubilees-book", "Second Temple", "The Book of Jubilees counts in 49-year periods",
    "The Book of Jubilees tells history in jubilees of 49 years each, 7 weeks of years.",
    "Book of Jubilees (overview)",
    "https://en.wikipedia.org/wiki/Book_of_Jubilees", [lv 25 8]⟩,
  ⟨"release-at-end", "Rabbinic", "\"At the end of every seven years\": the release comes at the year's close",
    "Deuteronomy 15:1 says \"at the end of every seven years\", and 15:9 calls the seventh year itself \"the year of release\". Maimonides reads both together: the seventh year releases loans only at its end, at sunset as the eighth year begins; a loan made during the seventh year can be collected until then.",
    "Maimonides, Mishneh Torah, Sabbatical Year and Jubilee 9:4",
    "https://www.sefaria.org/Mishneh_Torah,_Sabbatical_Year_and_the_Jubilee.9.4", [dt 15 1, dt 15 9]⟩,
  ⟨"prozbul", "Rabbinic", "The prozbul keeps a loan alive past the release",
    "The Mishnah says a loan backed by a prozbul is not released, and that Hillel the Elder made the prozbul when he saw people refusing to lend to one another.",
    "Mishnah Sheviit 10:3",
    "https://www.sefaria.org/Mishnah_Sheviit.10.3", [dt 15 2, dt 15 9]⟩,
  ⟨"two-years", "Rabbinic", "No redemption within 2 years of the sale",
    "The Mishnah rules that a seller may not redeem a field in less than 2 years from the sale, counting years of crops; a year of blight or a sabbatical year does not count toward the 2. Lean's encoding allows redemption at any time, so this rule is not checked.",
    "Mishnah Arakhin 9:1; Rashi on Leviticus 25:15",
    "https://www.sefaria.org/Mishnah_Arakhin.9.1", [lv 25 15, lv 25 27]⟩,
  ⟨"by-years", "Rabbinic", "The price is divided by years, not by crops",
    "Maimonides divides the price evenly across the years left until the Jubilee, and reckons by years rather than by the size of the harvests. Lean's price follows this.",
    "Maimonides, Mishneh Torah, Sabbatical Year and Jubilee 11:4–6",
    "https://www.sefaria.org/Mishneh_Torah,_Sabbatical_Year_and_the_Jubilee.11.4", [lv 25 15, lv 25 16, lv 25 27]⟩,
  ⟨"westminster", "Reformed Protestant", "The judicial laws and their general equity",
    "The Westminster Confession teaches that God gave Israel, as a body politic, judicial laws that \"expired together with the State of that people; not obliging any other now, further than the general equity thereof may require.\"",
    "Westminster Confession of Faith (1646) 19.4",
    "https://www.opc.org/wcf.html", [lv 25 23, dt 15 2]⟩,
  ⟨"holy-year", "Catholic", "The Holy Year, called a Jubilee",
    "The Catholic Church has kept Holy Years, called Jubilees, since Pope Boniface VIII proclaimed one in 1300; they are a time of pilgrimage and pardon rather than a land or debt law.",
    "Jubilee in the Catholic Church (overview)",
    "https://en.wikipedia.org/wiki/Jubilee_in_the_Catholic_Church", [lv 25 10]⟩,
  ⟨"jubilee-2000", "Modern", "Jubilee 2000 and debt relief",
    "The Jubilee 2000 campaign for cancelling the debts of the poorest countries took its name and idea from the Jubilee of Leviticus.",
    "Jubilee 2000 (overview)",
    "https://en.wikipedia.org/wiki/Jubilee_2000", [lv 25 10, dt 15 2]⟩
]

/-- Every verse a rule or note cites is one of the King James Version verses in `Text/Verses.lean`. -/
def cited : List VerseRef := rules.flatMap (·.verses) ++ notes.flatMap (·.verses)

theorem cites_known_verses : cited.all (fun r => kjv.any (·.ref == r)) = true := by decide

/-- Every verse kept in `Text/Verses.lean` is cited by some rule. -/
theorem every_verse_used : kjv.all (fun v => (rules.flatMap (·.verses)).contains v.ref) = true := by
  decide

end BibleLean
