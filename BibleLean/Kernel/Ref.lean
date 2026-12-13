/-
  SPDX-FileCopyrightText: 2026 Solarity AI LLC <https://solarityai.com>
  SPDX-License-Identifier: LicenseRef-Solarity-AI-Use
-/
/-! Verse references, verses and cited sources. -/
namespace BibleLean

inductive Book where
  | exodus | leviticus | deuteronomy
  deriving DecidableEq, Repr

def Book.name : Book → String
  | .exodus => "Exodus" | .leviticus => "Leviticus" | .deuteronomy => "Deuteronomy"

/-- A verse reference in the standard chapter and verse numbering. -/
structure VerseRef where
  book : Book
  chapter : Nat
  verse : Nat
  deriving DecidableEq, Repr

def VerseRef.key (r : VerseRef) : String := s!"{r.book.name} {r.chapter}:{r.verse}"

/-- A public page with the King James Version text of the verse. -/
def VerseRef.url (r : VerseRef) : String :=
  s!"https://www.biblegateway.com/passage/?search={r.book.name}+{r.chapter}%3A{r.verse}&version=KJV"

/-- A verse and its exact King James Version text. -/
structure Verse where
  ref : VerseRef
  text : String
  deriving Repr

/-- Shorthands for writing references. -/
def ex (c v : Nat) : VerseRef := ⟨.exodus, c, v⟩
def lv (c v : Nat) : VerseRef := ⟨.leviticus, c, v⟩
def dt (c v : Nat) : VerseRef := ⟨.deuteronomy, c, v⟩

end BibleLean
