#!/usr/bin/env bash
# This project's checks, run by sessions/check. Add your own; any that fails stops the rest.
# CHANGED_FILES lists what the branch changed, one to a line, or is unset when everything runs.
set -euo pipefail
cd "$(dirname "$0")"

[[ "$(uname)" == Darwin ]] || { echo "An iOS project is checked on a Mac."; exit 1; }

if [[ -f Package.swift ]]; then
    echo "== swift test"
    swift test
else
    echo "== No Package.swift, so no tests were run. Add yours to checks.sh."
    exit 1
fi

echo "== iOS simulator build"
# Unsigned, as it only has to build. An app that will be run is signed, or it loses its entitlements.
sessions/platforms/ios/build-app "generic/platform=iOS Simulator" CODE_SIGNING_ALLOWED=NO
