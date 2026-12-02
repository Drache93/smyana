#!/bin/bash
# Scouts every leg the films use (where.sh, four at a time) into <out folder>.
out=${1:-/home/user/film/where}
here="$(dirname "$0")"
printf '%s\n' \
 "bvplay 560 leg:beech_valley_out script:play spare:1" \
 "gorge 200 leg:gorge_out script:tour" \
 "bvtour 200 leg:beech_valley_out script:tour" \
 "firs 300 leg:fir_woods_out script:tour" \
 "village 120 leg:village_out script:tour" \
 "ruins 200 leg:ruins_out script:tour" \
 "ridge 320 leg:ridge script:play spare:1" \
 "pass 250 leg:pass_out script:tour" \
 "ruinsh 250 leg:ruins_home script:tour" \
 "gorgeh 250 leg:gorge_home script:tour" \
 "firsh 250 leg:fir_woods_home script:tour" \
 "bvh 250 leg:beech_valley_home script:tour" | xargs -P 4 -L 1 "$here/where.sh" "$out"
