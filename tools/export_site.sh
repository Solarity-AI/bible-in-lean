#!/usr/bin/env bash
# SPDX-FileCopyrightText: 2026 Solarity AI LLC <https://solarityai.com>
# SPDX-License-Identifier: LicenseRef-Solarity-AI-Use
# Writes the website's data from the proved Lean code.
set -euo pipefail
lake exe export > docs/site.json
mkdir -p results
lake exe export differences > results/differences.csv
echo "✅ wrote docs/site.json and results/differences.csv"
