#!/usr/bin/env bash
# Writes the sizes into README.md (between the markers) and the pull request body to pr-body.md.
# Usage: scripts/report.sh <old-index.json> <check-result-file>
set -euo pipefail
old="${1:-/dev/null}"; check="${2:-/dev/null}"
idx=curvyo-catalogue.json
[ -s "$old" ] || { old=$(mktemp); echo '{"fonts":[]}' > "$old"; }
sizes=$(jq -r '[.fonts[] | .ttf_size + .stitch_size] as $s
  | "- Fonts in the catalogue: \(.fonts | length)\n- Total size of the font files: \(($s | add // 0)) bytes\n- Largest font: \(($s | max // 0)) bytes"' "$idx")
awk -v s="$sizes" '/<!-- sizes:start -->/{print; print s; skip=1; next} /<!-- sizes:end -->/{skip=0} !skip' README.md > README.tmp
mv README.tmp README.md
{
  echo "Weekly update from inkstitch/embroidery-fonts (converter \`$(sed -n 's/^commit = "\(.*\)"/\1/p' tool.toml | cut -c1-12)\`)."
  echo
  echo "### Fonts entering"
  jq -rs '([.[0].fonts[].path]) as $o | [.[1].fonts[].path | select(. as $p | $o | index($p) | not)]
    | if length == 0 then "- none" else map("- " + .) | join("\n") end' <(jq . "$old") "$idx"
  echo
  echo "### Fonts leaving"
  jq -rs '([.[1].fonts[].path]) as $n | [.[0].fonts[].path | select(. as $p | $n | index($p) | not)]
    | if length == 0 then "- none" else map("- " + .) | join("\n") end' <(jq . "$old") "$idx"
  echo
  echo "### Fonts whose licence changed"
  jq -rs '(.[0].fonts | map({(.path): .licence.spdx}) | add // {}) as $o
    | [.[1].fonts[] | select($o[.path] != null and $o[.path] != .licence.spdx) | "- \(.path): \($o[.path]) -> \(.licence.spdx)"]
    | if length == 0 then "- none" else join("\n") end' <(jq '.' "$old") "$idx"
  echo
  echo "### Changed folders"
  git status --porcelain -- fonts | awk '{print $2}' | cut -d/ -f1-2 | sort -u | sed 's/^/- /'
  echo
  echo "### Sizes"
  echo "$sizes"
  echo
  echo "### Check"
  echo '```'
  cat "$check"
  echo '```'
} > pr-body.md
