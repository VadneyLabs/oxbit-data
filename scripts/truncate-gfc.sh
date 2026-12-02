#!/usr/bin/env bash
# Truncate an ICGEM .gfc gravity field to a maximum degree (all orders up to the degree are kept, so the result
# is the complete triangle that oxbit's / Orekit's ICGEM loader needs).
#
#   scripts/truncate-gfc.sh <input.gfc> <max_degree> > <output.gfc>
#
# Header lines are copied, `max_degree` is rewritten, and a note naming the truncation is added to the free-text
# free-text preamble (before `begin_of_head` / `product_type`); `gfc` data lines with L > max_degree are dropped. The coefficient text of
# the kept lines is copied unchanged, so a truncated field gives bit-identical accelerations to the full model
# evaluated to the same degree/order.
# Used to produce gravity/EIGEN-6C4_to120.gfc and gravity/EIGEN-6C4_to360.gfc from ICGEM's EIGEN-6C4.gfc (see MANIFEST.toml).
set -euo pipefail
[ $# -eq 2 ] || { echo "usage: $0 <input.gfc> <max_degree>" >&2; exit 2; }
awk -v n="$2" '
  !head && !noted && (/^begin_of_head/ || /^product_type/) { noted = 1; print "NOTE: truncated to degree and order " n " by oxbit-data/scripts/truncate-gfc.sh; coefficients are unchanged."; print "" }
  /^max_degree/ { print "max_degree                  " n; next }
  /^end_of_head/ { head = 1; print; next }
  head && $1 == "gfc" { if ($2 + 0 <= n) print; next }
  { print }
' "$1"
