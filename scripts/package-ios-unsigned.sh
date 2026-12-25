#!/usr/bin/env bash
# Packs build/ios/iphoneos/Runner.app into an .ipa without an Apple account.
# The ad-hoc signature only carries the entitlements: sideloading tools read
# them from there, and without them Apple Health can't be used.
set -euo pipefail

OUT="${1:?usage: package-ios-unsigned.sh <file.ipa>}"
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
STAGE="$(mktemp -d)"
trap 'rm -rf "$STAGE"' EXIT

mkdir "$STAGE/Payload"
cp -R "$ROOT/build/ios/iphoneos/Runner.app" "$STAGE/Payload/"
APP="$STAGE/Payload/Runner.app"

for item in "$APP"/Frameworks/*; do
  codesign --force --sign - "$item"
done
codesign --force --sign - --entitlements "$ROOT/ios/Runner/Runner.entitlements" "$APP"
codesign --verify --deep --strict "$APP"
codesign -d --entitlements - "$APP" 2>/dev/null | grep healthkit >/dev/null

rm -f "$OUT"
ditto -c -k --keepParent "$STAGE/Payload" "$OUT"
ls -lh "$OUT"
