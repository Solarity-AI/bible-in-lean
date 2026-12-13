#!/usr/bin/env bash
# SPDX-FileCopyrightText: 2026 Solarity AI LLC <https://solarityai.com>
# SPDX-License-Identifier: LicenseRef-Solarity-AI-Use
# The committed site data must equal what `lake exe export` makes now.
set -u
tmp=$(mktemp -d)
lake exe export > "$tmp/site.json" && lake exe export differences > "$tmp/differences.csv" || exit 1
bad=0
if cmp -s "$tmp/site.json" docs/site.json; then echo "✅ docs/site.json matches lake exe export"
else echo "❌ docs/site.json is out of date: run bash tools/export_site.sh"; bad=1; fi
if cmp -s "$tmp/differences.csv" results/differences.csv; then
  echo "✅ results/differences.csv matches lake exe export differences"
else echo "❌ results/differences.csv is out of date: run bash tools/export_site.sh"; bad=1; fi
exit $bad
