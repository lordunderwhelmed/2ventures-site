#!/bin/sh
# Marc 10.12.2026: before EVERY website change, permanently archive the live version. Usage: tools/archive_site.sh "reason"
# Creates an annotated tag archive-YYYYMMDD-HHMM on the current origin/main commit and pushes it; tags are never deleted.
set -e
cd "$(dirname "$0")/.."
git fetch -q origin
T="archive-$(date -u +%Y%m%d-%H%M)"
git tag -a "$T" origin/main -m "${1:-pre-change archive}"
git push -q origin "$T"
echo "archived live version as tag $T"
