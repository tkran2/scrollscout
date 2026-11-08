#!/usr/bin/env bash
# Check every segment in a VC3D volume package and list the ones worth running ink detection on.
#
#   examples/triage_segments.sh /path/to/scroll.volpkg PHerc0800 20250521135224
#
# Writes triage.csv (one row per segment) and prints the segments that likely follow their sheet.
set -euo pipefail
volpkg="$1" scroll="$2" volume="$3"
scrollscout --quiet check-segment "$volpkg"/paths/* --scroll "$scroll" --volume "$volume" --csv triage.csv
echo
echo "Worth running ink detection on:"
awk -F, 'NR > 1 && $4 == "likely follows the sheet" {print "  " $1}' triage.csv
