/-
  SPDX-FileCopyrightText: 2026 Solarity AI LLC <https://solarityai.com>
  SPDX-License-Identifier: LicenseRef-Solarity-AI-Use
-/
import BibleLean
/-! Prints the Lean verse values as TSV, so tools/check_text.py can compare them byte for byte
    with data/kjv/verses.tsv: `lake exe textdump` -/
open BibleLean BibleLean.Text

def main : IO Unit := do
  let out ← IO.getStdout
  for v in kjv do
    out.putStr s!"{v.ref.book.name}\t{v.ref.chapter}\t{v.ref.verse}\t{v.text}\n"
