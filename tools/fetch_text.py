#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2026 Solarity AI LLC <https://solarityai.com>
# SPDX-License-Identifier: LicenseRef-Solarity-AI-Use
"""The King James Version verses this project uses, pinned by SHA-256.

  python3 tools/fetch_text.py --check     checks data/kjv/verses.tsv against its pinned hash (CI)
  python3 tools/fetch_text.py --refresh   downloads Project Gutenberg ebook 10, checks its hash,
                                          and writes data/kjv/verses.tsv again

The extract keeps each verse's words exactly as in the Gutenberg file; only the line breaks
inside a verse become single spaces. Sources and licenses: data/SOURCES.md.
"""
import hashlib
import re
import sys
import tempfile
import urllib.request
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
OUT = ROOT / "data/kjv/verses.tsv"
URL = "https://www.gutenberg.org/cache/epub/10/pg10.txt"
SOURCE_SHA = "0204adaed1f25700aa854218cae63c7172228c41088f335e99167a071eed83c0"
EXTRACT_SHA = "a6201193d463f1180b29c1e97f3027c57f953e00ea7c24704ac28843fd33e8b9"

# Book heading in the Gutenberg file -> (short name, the next book's heading)
BOOKS = {
    "Exodus": ("The Second Book of Moses: Called Exodus", "The Third Book of Moses: Called Leviticus"),
    "Leviticus": ("The Third Book of Moses: Called Leviticus", "The Fourth Book of Moses: Called Numbers"),
    "Deuteronomy": ("The Fifth Book of Moses: Called Deuteronomy", "The Book of Joshua"),
}

# Every verse this project cites, in canonical order.
WANTED = (
    [("Exodus", 23, v) for v in (10, 11)]
    + [("Leviticus", 25, v) for v in (2, 3, 4, 8, 9, 10, 11, 12, 13, 14, 15, 16, 20, 21, 22, 23, 24, 25, 26, 27, 28)]
    + [("Deuteronomy", 15, v) for v in (1, 2, 9)]
)


def sha(b: bytes) -> str:
    return hashlib.sha256(b).hexdigest()


def book_text(lines: list[str], start: str, end: str) -> str:
    # Each heading appears twice: once in the table of contents, then at the book itself.
    s = [i for i, l in enumerate(lines) if l.strip() == start][1]
    e = [i for i, l in enumerate(lines) if l.strip() == end][1]
    return " ".join(l.strip() for l in lines[s + 1:e] if l.strip())


def extract(raw: str) -> str:
    lines = raw.split("\n")
    rows = []
    cache: dict[str, dict[tuple[int, int], str]] = {}
    for book, ch, v in WANTED:
        if book not in cache:
            text = book_text(lines, *BOOKS[book])
            parts = re.split(r"(?:(?<=\s)|^)(\d+):(\d+) ", text)
            verses = {}
            for i in range(1, len(parts) - 2, 3):
                verses[(int(parts[i]), int(parts[i + 1]))] = re.sub(r"\s+", " ", parts[i + 2]).strip()
            cache[book] = verses
        rows.append(f"{book}\t{ch}\t{v}\t{cache[book][(ch, v)]}")
    return "\n".join(rows) + "\n"


def main() -> int:
    if "--refresh" in sys.argv:
        with tempfile.TemporaryDirectory() as d:
            p = Path(d) / "pg10.txt"
            urllib.request.urlretrieve(URL, p)
            raw = p.read_bytes()
        if sha(raw) != SOURCE_SHA:
            print(f"❌ source hash changed: {sha(raw)} (pinned {SOURCE_SHA}); check the new file by hand")
            return 1
        out = extract(raw.decode("utf-8")).encode("utf-8")
        OUT.parent.mkdir(parents=True, exist_ok=True)
        OUT.write_bytes(out)
        print(f"✅ wrote {OUT.relative_to(ROOT)}: {len(WANTED)} verses, SHA-256 {sha(out)}")
        return 0
    got = sha(OUT.read_bytes())
    if got != EXTRACT_SHA:
        print(f"❌ {OUT.relative_to(ROOT)} SHA-256 {got}, pinned {EXTRACT_SHA}")
        return 1
    n = len(OUT.read_text(encoding="utf-8").splitlines())
    print(f"✅ {OUT.relative_to(ROOT)}: {n} verses, SHA-256 matches")
    return 0


if __name__ == "__main__":
    sys.exit(main())
