#!/usr/bin/env bash
# Spock models under spec/: fixed models hold, bug_* fixtures fail on
# their pinned invariant.
#
#   bash scripts/verify-spock.sh
#
# Install the pinned checker once:
#   cargo install --locked spock-cli --version 0.18.0
set -euo pipefail
cd "$(dirname "$0")/.."
SPOCK="${SPOCK:-$(command -v spock || true)}"
[ -n "$SPOCK" ] && [ -x "$SPOCK" ] ||
  { echo "verify-spock: spock not found. Install it: cargo install --locked spock-cli --version 0.18.0" >&2; exit 1; }
"$SPOCK" check spec/ --quiet
