#!/usr/bin/env bash
# Find the cleanest places to start a segment around where the team found text in PHerc. 1447, and save them
# as VC3D point collections to load next to the CT. About 30 seconds on 4 CPU cores.
set -euo pipefail
scrollscout near PHerc1447 20250521151220 4144 2742 12557 --out near_1447.json
scrollscout export-vc3d near_1447.json
