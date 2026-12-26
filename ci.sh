#!/bin/sh
# Builds the app for the device in rosie-apps' shared workflow (app.yml), in place of cargo:
# leaves target/$TARGET/release/koreader and koreader.files/. $TC is the toolchain.
set -eu
sudo apt-get update -q
sudo apt-get install -y -q qemu-user-static
RUST_TARGET="$TARGET" ./build.sh
# A package that does not start, turn a page and leave is not released.
SMOKE_OUT="$RUNNER_TEMP/smoke" ./smoke.sh -a
