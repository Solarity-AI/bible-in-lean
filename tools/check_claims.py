#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2026 Solarity AI LLC <https://solarityai.com>
# SPDX-License-Identifier: LicenseRef-Solarity-AI-Use
"""Every theorem name the README, the proof page or the website names must exist as a Lean `theorem`; the page holds
no full verse of its own (verses render from docs/site.json); and every short quote in the page's
section intros ("...") is word for word in a KJV verse (parts split at " ... ").

  python3 tools/check_claims.py
"""
import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent


def main() -> int:
    lean = "\n".join(p.read_text(encoding="utf-8") for p in (ROOT / "BibleLean").rglob("*.lean"))
    defined = set(re.findall(r"^theorem\s+([A-Za-z_][\w']*)", lean, re.M))
    bad = []
    for doc in ["README.md", "docs/what-is-proven.md", "docs/index.html"]:
        text = (ROOT / doc).read_text(encoding="utf-8")
        for name in set(re.findall(r"<code>([a-z][\w']*_[\w']*)</code>|`([a-z][\w']*_[\w']*)`", text)):
            n = name[0] or name[1]
            if n not in defined and n not in {"native_decide"}:
                bad.append(f"{doc}: `{n}` is not a theorem in BibleLean/")
    site = json.loads((ROOT / "docs/site.json").read_text(encoding="utf-8"))
    html = (ROOT / "docs/index.html").read_text(encoding="utf-8")
    for v in site["verses"]:
        if v["text"] in html:
            bad.append(f"docs/index.html quotes {v['ref']} by hand; render it from site.json")
    texts = [v["text"] for v in site["verses"]]
    intros = re.findall(r'<p class="sub">(.*?)</p>', html, re.S)
    for intro in intros:
        for q in re.findall(r'"([^"]+)"', intro):
            for part in q.split(" ... "):
                if not any(part in t for t in texts):
                    bad.append(f"docs/index.html quotes {part!r}, which is in no KJV verse in site.json")
    if bad:
        print("❌ claims:")
        for b in bad:
            print("  ", b)
        return 1
    print(f"✅ claims: every named theorem exists ({len(defined)} theorems in BibleLean/)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
