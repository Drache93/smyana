#!/bin/sh
# Plays Smyana.  ./play.sh [windowed] [debug] [script:tour] [shot:<png> at:<seconds>]
#   A fast playthrough: ./play.sh windowed script:play fast:40 [fresh]  (the men walk every leg, fight what they meet,
#   camp at night, and "play:" lines log the run; fresh keeps them fed; a stuck run says where everyone is and stops)
#   Creel is installed, not kept here (npm install -g github:Casaide/creel, or npm link in a clone: tools/creel.sh).
#   The first run fetches and builds Lobster into .lobster/ (tools/lobster.sh; it says what to install if git, cmake or
#   a compiler is missing). LOBSTER=<path to a lobster binary> uses that one instead, as does one at ~/Dev/lobster/bin/lobster.
cd "$(dirname "$0")" || exit 1
tools/creel.sh >/dev/null || exit 1
LOBSTER="$(tools/lobster.sh)" || exit 1
export LOBSTER
mkdir -p bake_cache baked
exec creel run "$@"
