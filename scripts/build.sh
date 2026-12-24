#!/usr/bin/env bash
# Builds dist/ from T3 Code's source plus source/triage.patch. Using the frontend doesn't need this.
#
#   scripts/build.sh             the T3 Code version dist/ was made for
#   scripts/build.sh 0.1.18      another version, if the patch still fits
#
# Needs Git, Node 26 and pnpm. T3 Code is downloaded to .build/, which you can delete afterwards.
set -euo pipefail
cd "$(dirname "$0")/.."
ROOT="$PWD"
VERSION="${1:-$(cat source/t3code-version)}"
VERSION="${VERSION#v}"
WORK="$ROOT/.build/t3code-$VERSION"

rm -rf "$WORK"
git clone --quiet --depth 1 --branch "v$VERSION" -c advice.detachedHead=false \
  https://github.com/pingdotgg/t3code.git "$WORK"
cd "$WORK"
git apply "$ROOT/source/triage.patch" || {
  echo "The patch doesn't fit T3 Code $VERSION. dist/ is unchanged." >&2
  exit 1
}
pnpm install --frozen-lockfile

# A build with these set would talk to that server instead of the app's own.
unset VITE_HTTP_URL VITE_WS_URL
export APP_VERSION="$VERSION" T3CODE_WEB_SOURCEMAP=false
(cd apps/web && "$WORK/node_modules/.bin/vp" build)

rm -rf apps/web/dist/.vite apps/web/dist/.well-known "$ROOT/dist"
mv apps/web/dist "$ROOT/dist"
echo "Built dist/ for T3 Code $VERSION."
