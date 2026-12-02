#!/bin/bash
# Runs one leg of the run undrawn and logs, every half second, where the men and every other crowd of units are, for
# planning locked shots (plan.py).   where.sh <out folder> <name> <until s> <game args...>
out=$1; name=$2; until=$3; shift 3
d=$out/$name; mkdir -p $d
cd "$(dirname "$0")/../../src"
timeout 3000 xvfb-run -a -s "-screen 0 400x300x24" ${LOBSTER:-/home/user/lobster/bin/lobster} smyana.lobster -- \
    film:$d size:320x180 from:$until for:0.05 music:off where:1 "$@" > $d.log 2>&1
echo "$name done"
