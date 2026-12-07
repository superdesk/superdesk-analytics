#!/usr/bin/env sh
set -e
set -x

echo "----------------------------"
echo "installing highcharts server:"
ANALYTICS_DIR="$(cd "$(dirname "$0")/.." && pwd)"
echo "$ANALYTICS_DIR"

export HIGHCHARTS_VERSION="${HIGHCHARTS_VERSION:-6.2.0}"
export HIGHCHARTS_FORCE_FETCH="${HIGHCHARTS_FORCE_FETCH:-false}"
export PUPPETEER_CACHE_DIR="${PUPPETEER_CACHE_DIR:-$ANALYTICS_DIR/puppeteer-cache}"
unset HIGHCHARTS_CDN_URL

TARGET_CACHE_DIR="$ANALYTICS_DIR/highcharts-cache"

# Clean up temporary warmup files on exit (whether success or failure)
WARMUP_JSON="$(mktemp /tmp/warmup.XXXXXX.json)"
WARMUP_PNG="$(mktemp /tmp/warmup.XXXXXX.png)"
trap 'rm -f "$WARMUP_JSON" "$WARMUP_PNG"' EXIT

echo "1. Create persistent directories"
mkdir -p "$TARGET_CACHE_DIR" "$PUPPETEER_CACHE_DIR"

echo "2. Install highcharts-export-server locally into $ANALYTICS_DIR/node_modules"
PUPPETEER_SKIP_DOWNLOAD=true npm install --no-save --prefix "$ANALYTICS_DIR" highcharts-export-server@6.0.0 yauzl

echo "3. Clean up any broken partial folders from earlier failed runs (safe if empty)"
rm -rf "$PUPPETEER_CACHE_DIR"/chrome "$PUPPETEER_CACHE_DIR"/chrome-headless-shell

echo "4. Install puppeteer/browser requirements"
"$ANALYTICS_DIR/node_modules/.bin/puppeteer" browsers install chrome-headless-shell

# Point HIGHCHARTS_CACHE_PATH relative to the installed package folder
#  (../../highcharts-cache resolves directly back to $ANALYTICS_DIR/highcharts-cache)
export HIGHCHARTS_CACHE_PATH="../../highcharts-cache"

echo "5. Pre-warm Highcharts 6.2.0 cache using the local binaries"
echo '{"title":{"text":"Warmup"},"series":[{"data":[1,2,3]}]}' > "$WARMUP_JSON"
"$ANALYTICS_DIR/node_modules/.bin/highcharts-export-server" \
    --infile "$WARMUP_JSON" \
    --outfile "$WARMUP_PNG" \
    --noLogo true \
    --puppeteerArgs=--no-sandbox,--disable-setuid-sandbox,--disable-dev-shm-usage

echo "6. Verify artifacts exist and fix permissions for non-root runtime user"
test -s "$WARMUP_PNG"
test -n "$(ls -A "$TARGET_CACHE_DIR")"
test -n "$(ls -A "$PUPPETEER_CACHE_DIR")"

echo "7. Making sure files are readable/executable by all users"
chmod -R a+rX "$TARGET_CACHE_DIR" "$PUPPETEER_CACHE_DIR" "$ANALYTICS_DIR/node_modules"

echo "Done installing highcharts server"
echo "---------------------------------"
