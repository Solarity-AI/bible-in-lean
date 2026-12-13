/-
  SPDX-FileCopyrightText: 2026 Solarity AI LLC <https://solarityai.com>
  SPDX-License-Identifier: LicenseRef-Solarity-AI-Use
-/
import BibleLean
/-! Writes the website's data from the proved code.
    `lake exe export`             years, loan releases, sale years, rules, notes, verses (docs/site.json)
    `lake exe export differences` every year where the 2 readings differ (results/differences.csv) -/
open BibleLean BibleLean.Text BibleLean.Calendar

/-- Years shown on the website: 7 cycles of the 50-year reading. -/
def horizon : Nat := 350

def esc (s : String) : String :=
  s.foldl (fun acc c =>
    acc ++ match c with
      | '"' => "\\\"" | '\\' => "\\\\" | '\n' => "\\n" | '\r' => "\\r" | '\t' => "\\t"
      | c => if c.toNat < 32 then "" else c.toString) ""

def str (s : String) : String := "\"" ++ esc s ++ "\""
def arr (l : List String) : String := "[" ++ ",".intercalate l ++ "]"
def obj (l : List (String × String)) : String :=
  "{" ++ ",".intercalate (l.map fun (k, v) => str k ++ ":" ++ v) ++ "}"
def nums (l : List Nat) : String := arr (l.map toString)

def years : List Nat := (List.range horizon).map (· + 1)

def letter (r : Reading) (n : Nat) : Char :=
  match kind r n with
  | .work => 'w' | .sabbatical => 's' | .jubilee => 'j'

def readingJson (r : Reading) (title : String) : String :=
  obj [("id", str r.name), ("title", str title), ("period", toString (period r)),
       ("kinds", str (String.ofList (years.map (letter r)))),
       ("release", nums (years.map (releaseWait r))),
       ("next", nums (years.map (nextJubilee r)))]

def refJson (r : VerseRef) : String := obj [("ref", str r.key), ("url", str r.url)]

def siteJson : String :=
  obj [
    ("horizon", toString horizon),
    ("readings", arr [
      readingJson .fifty "50-year cycle: the Jubilee stands alone",
      readingJson .fortyNine "49-year cycle: the Jubilee is also year 1"]),
    ("verses", arr (kjv.map fun v =>
      obj [("ref", str v.ref.key), ("url", str v.ref.url), ("text", str v.text)])),
    ("rules", arr (rules.map fun r =>
      obj [("id", str r.id), ("title", str r.title), ("body", str r.body),
           ("verses", arr (r.verses.map refJson))])),
    ("notes", arr (notes.map fun n =>
      obj [("id", str n.id), ("tradition", str n.tradition), ("title", str n.title),
           ("body", str n.body), ("source", str n.source), ("url", str n.url),
           ("verses", arr (n.verses.map refJson))]))
  ] ++ "\n"

def differencesCsv : String :=
  let rows := years.filterMap fun n =>
    if kind .fifty n != kind .fortyNine n then
      some s!"{n},{(kind .fifty n).name},{(kind .fortyNine n).name}"
    else none
  "year,fifty,fortyNine\n" ++ "\n".intercalate rows ++ "\n"

def main (args : List String) : IO Unit := do
  let out ← IO.getStdout
  match args with
  | ["differences"] => out.putStr differencesCsv
  | _ => out.putStr siteJson
