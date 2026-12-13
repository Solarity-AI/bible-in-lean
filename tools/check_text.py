#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2026 Solarity AI LLC <https://solarityai.com>
# SPDX-License-Identifier: LicenseRef-Solarity-AI-Use
"""The verse text Lean holds must equal the pinned extract byte for byte.

  lake exe textdump > /tmp/kjv.tsv && python3 tools/check_text.py /tmp/kjv.tsv
"""
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent


def main() -> int:
    got = Path(sys.argv[1]).read_bytes()
    want = (ROOT / "data/kjv/verses.tsv").read_bytes()
    if got != want:
        a, b = got.decode().splitlines(), want.decode().splitlines()
        for i, (x, y) in enumerate(zip(a, b), 1):
            if x != y:
                print(f"❌ line {i}: Lean has {x[:60]!r}, the extract has {y[:60]!r}")
                break
        else:
            print(f"❌ Lean has {len(a)} verses, the extract {len(b)}")
        return 1
    print(f"✅ Lean verse text matches data/kjv/verses.tsv byte for byte ({len(want.splitlines())} verses)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
