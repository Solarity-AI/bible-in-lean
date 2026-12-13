/-
  SPDX-FileCopyrightText: 2026 Solarity AI LLC <https://solarityai.com>
  SPDX-License-Identifier: LicenseRef-Solarity-AI-Use
-/
import BibleLean.Kernel.Ref
/-!
# The sabbatical and Jubilee count, as the verses describe it

* Exodus 23:10–11, Leviticus 25:3–4: six years of sowing, then the seventh year rests.
* Leviticus 25:8: "number seven sabbaths of years ... seven times seven years ... forty and nine years".
* Leviticus 25:10–11: "hallow the fiftieth year ... it shall be a jubile unto you".

The calendar is not given as a formula. It is a counter that walks year by year, exactly as the
verses count: years in the current week of years, and sabbaths of years numbered so far.
The closed forms ("every 50th year") are then proved about this counter in `Theorems.lean`.

The verses leave one thing open: does the Jubilee year also count as year 1 of the next week of
years? The 2 answers are 2 readings, each its own encoding, each proved on its own.
-/
namespace BibleLean.Calendar
open BibleLean

/-- Years in a week of years (Exodus 23:10–11, Leviticus 25:3–4). -/
def weekLength : Nat := 7
/-- Sabbaths of years counted before the Jubilee (Leviticus 25:8). -/
def sabbathsPerJubilee : Nat := 7

/-- How the Jubilee year relates to the next week of years. -/
inductive Reading where
  /-- The Jubilee is its own year; the next week of years starts the year after it.
      The Rabbis in Nedarim 61a, Rosh Hashanah 9a and Arakhin 12b; Maimonides, Shemita veYovel 10:7. -/
  | fifty
  /-- The Jubilee year is also year 1 of the next week of years.
      Rabbi Yehuda in Nedarim 61a, Rosh Hashanah 9a and Arakhin 12b. -/
  | fortyNine
  deriving DecidableEq, Repr

def Reading.name : Reading → String
  | .fifty => "fifty" | .fortyNine => "fortyNine"

/-- What a year is. -/
inductive Kind where
  | work        -- sow and reap
  | sabbatical  -- the land rests; loans are released at its end (Deuteronomy 15:1–2)
  | jubilee     -- the fiftieth year (Leviticus 25:10–13)
  deriving DecidableEq, Repr

def Kind.name : Kind → String
  | .work => "work" | .sabbatical => "sabbatical" | .jubilee => "jubilee"

/-- The counter, after some years: sabbaths of years numbered, and years counted in the current week. -/
structure Counter where
  sabbaths : Nat
  years : Nat
  deriving DecidableEq, Repr

/-- The kind of the next year, read off the counter. -/
def Counter.kind (c : Counter) : Kind :=
  if c.sabbaths = sabbathsPerJubilee then .jubilee
  else if c.years + 1 = weekLength then .sabbatical
  else .work

/-- The counter after 1 more year. -/
def Counter.next (r : Reading) (c : Counter) : Counter :=
  if c.sabbaths = sabbathsPerJubilee then
    match r with
    | .fifty => ⟨0, 0⟩      -- the Jubilee stands alone; count again from the next year
    | .fortyNine => ⟨0, 1⟩  -- the Jubilee is also year 1 of the new week of years
  else if c.years + 1 = weekLength then ⟨c.sabbaths + 1, 0⟩
  else ⟨c.sabbaths, c.years + 1⟩

/-- The counter after `n` years, starting from the first year of the count. -/
def walk (r : Reading) : Nat → Counter
  | 0 => ⟨0, 0⟩
  | n + 1 => (walk r n).next r

/-- The kind of year `n` (year 1 is the first year of the count). -/
def kind (r : Reading) (n : Nat) : Kind := (walk r (n - 1)).kind

def isJubilee (r : Reading) (n : Nat) : Bool := n ≥ 1 && kind r n == .jubilee
def isSabbatical (r : Reading) (n : Nat) : Bool := n ≥ 1 && kind r n == .sabbatical

/-- The length of 1 Jubilee cycle in each reading. -/
def period : Reading → Nat
  | .fifty => 50
  | .fortyNine => 49

end BibleLean.Calendar
