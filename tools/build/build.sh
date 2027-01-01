#!/bin/sh
set -e
cd "$(dirname "$0")"
../bootstrap/javascript.sh build.ts "$@"

# Hosts with a ready-made SS13 setup (Physgun) look for tgstation.dmb/.rsc.
# Hard links, so the second name takes no extra disk space.
cd ../..
for ext in dmb rsc; do
	if [ -f "roguetown.$ext" ]; then
		ln -f "roguetown.$ext" "tgstation.$ext" || cp -f "roguetown.$ext" "tgstation.$ext"
	fi
done
