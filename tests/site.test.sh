#!/usr/bin/env bash
set -euo pipefail

FILE="index.html"

[[ -f "$FILE" ]] || { echo "Missing $FILE"; exit 1; }

# Basic content checks for key sections and SEO tags.
grep -q 'id="research-interest"' "$FILE"
grep -q 'id="publications"' "$FILE"
grep -q 'id="software"' "$FILE"
grep -q 'id="teaching"' "$FILE"
grep -q 'id="contact-information"' "$FILE"
grep -q 'property="og:title"' "$FILE"
grep -q 'name="twitter:card"' "$FILE"

echo "All website tests passed."
