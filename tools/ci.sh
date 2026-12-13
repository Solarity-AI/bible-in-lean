#!/usr/bin/env bash
# SPDX-FileCopyrightText: 2026 Solarity AI LLC <https://solarityai.com>
# SPDX-License-Identifier: LicenseRef-Solarity-AI-Use
# Every check CI runs after `lake build`. Run it locally the same way: bash tools/ci.sh
set -u
fail=0
run() { echo "▶ $*" >&2; "$@" || { echo "❌ failed: $*"; fail=1; }; }
tmp=$(mktemp -d)
run python3 tools/fetch_text.py --check
run python3 tools/gen_text.py --check
run bash tools/audit.sh
run lake exe textdump > "$tmp/kjv.tsv"
run python3 tools/check_text.py "$tmp/kjv.tsv"
run python3 tools/check_claims.py
run python3 tools/lint_words.py
run bash tools/check_export.sh
if [ "$fail" = 0 ]; then echo "✅ all checks passed"; else echo "❌ some checks failed"; fi
exit $fail
