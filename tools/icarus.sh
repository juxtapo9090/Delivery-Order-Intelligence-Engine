#!/usr/bin/env bash
# ═══════════════════════════════════════════════════════════════════
#   I C A R U S   .   S H
#   ✦ how to get the D.O.I.E. source code ✦
# ═══════════════════════════════════════════════════════════════════
#
#   you found the tools folder.
#
#   "surely the source is in here", you thought.
#   "just one script, maybe a git URL, maybe a tarball",
#   you thought.
#
#   and you were right about the first part. you found a script.
#   we hope you enjoy the flight.
#
#   — the eagle sends its regards 🦅
# ═══════════════════════════════════════════════════════════════════

set -euo pipefail

case "${1:-}" in
    --help|-h)
        cat <<'HELP'
ICARUS.SH — D.O.I.E. source extraction utility

USAGE
    ./icarus.sh              extract the source
    ./icarus.sh --help       show this (it won't help)

KNOWN ISSUES
    the source is in the cloud.
    the cloud is in the video.
HELP
        exit 0
        ;;
    rickroll)
        ;;
esac

clear 2>/dev/null || true

fstring() {
    local msg="$1" width=64 pad
    for ((i = 0; i < width; i++)); do printf '\r'; done
    printf '%-*s' "$width" "$msg"
}

# ── the build-up ────────────────────────────────────────────────────
sleep 0.6
fstring "init   : connecting to github.com:juxtapo9090/D.O.I.E"
echo
sleep 0.8
fstring "auth   : fetching repository tree ..."
echo
sleep 0.9
fstring "scan   : src/  ✓"
fstring "scan   : core/boie  ✗ (private)"
fstring "scan   : server/     ✗ (private)"
sleep 0.7
fstring "status : 0 files transferred, 1 treasure located"
echo
sleep 1.1
fstring "target : RECLAIMED  —  extraction denied"
echo
sleep 1.0

# ── the reveal ──────────────────────────────────────────────────────
for i in 5 4 3 2 1; do
    fstring "unlocking : $i"
    echo
    sleep 0.75
done

echo
echo "    ┌─────────────────────────────────────────────────┐"
echo "    │                                                 │"
echo "    │             🦅  N I C E  T R Y  🦅              │"
echo "    │                                                 │"
echo "    │   the source isn't here. it never was.          │"
echo "    │                                                 │"
echo "    │   the eagle sees everything.                    │"
echo "    │   you just ended up following it.               │"
echo "    │                                                 │"
echo "    └─────────────────────────────────────────────────┘"
echo
sleep 2

clear 2>/dev/null || true

# ── the rickroll ────────────────────────────────────────────────────
set +u
printf '\e[?25l' 2>/dev/null || true

url="https://www.youtube.com/watch?v=dQw4w9WgXcQ"

play() {
    # try to open a browser if we have one; fall back to printing the URL
    for opener in xdg-open open wslview start; do
        if command -v "$opener" >/dev/null 2>&1; then
            if "$opener" "$url" >/dev/null 2>&1 & then
                echo "opening the truth ..."
                sleep 1
                return 0
            fi
        fi
    done
    echo
    echo "the truth is at:"
    echo "  $url"
    echo
    echo " (open it. it's worth it.)"
}

if [[ "${1:-}" != "rickroll" ]]; then
    :
fi

echo "════════════════════════════════════════════════════════════"
echo
echo "   you know the rules, and so do I."
echo
echo "════════════════════════════════════════════════════════════"
play
sleep 0.5

cat <<'END' 2>/dev/null || true

   ♪ we're no strangers to love
   ♪ you know the rules and so do I
   ♪ a full commitment's what I'm thinking of
   ♪ you wouldn't get this from any other guy

   I just wanna tell you how I'm feeling
   gotta make you understand

   ♪ never gonna give you up
   ♪ never gonna let you down
   ♪ never gonna run around and desert you
   ♪ never gonna make you cry
   ♪ never gonna say goodbye
   ♪ never gonna tell a lie and hurt you

END

sleep 1
echo "now go write your own hunting engine. 🦅"
exit 0
