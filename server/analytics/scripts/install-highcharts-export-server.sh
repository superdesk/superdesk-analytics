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
WARMUP_CFG="$(mktemp /tmp/warmup-cfg.XXXXXX.json)"
trap 'rm -f "$WARMUP_JSON" "$WARMUP_PNG" "$WARMUP_CFG"' EXIT

echo "1. Create persistent directories"
mkdir -p "$TARGET_CACHE_DIR" "$PUPPETEER_CACHE_DIR"

echo "2. Install highcharts-export-server locally into $ANALYTICS_DIR/node_modules"
PUPPETEER_SKIP_DOWNLOAD=true npm install --no-save --prefix "$ANALYTICS_DIR" highcharts-export-server@6.0.0 yauzl

echo "3. Clean up any broken partial folders from earlier failed runs (safe if empty)"
rm -rf "$PUPPETEER_CACHE_DIR"/chrome "$PUPPETEER_CACHE_DIR"/chrome-headless-shell

if ( . /etc/os-release && [ "$ID" = "ubuntu" ] && [ "$VERSION_ID" = "24.04" ] ); then
    echo "4a. Install shared libraries required by chrome-headless-shell"
    apt-get install -y \
        ca-certificates \
        fonts-liberation \
        libasound2t64 \
        libatk-bridge2.0-0 \
        libatk1.0-0 \
        libcairo2 \
        libcups2 \
        libdbus-1-3 \
        libdrm2 \
        libgbm1 \
        libglib2.0-0 \
        libgtk-3-0t64 \
        libnspr4 \
        libnss3 \
        libpango-1.0-0 \
        libx11-6 \
        libxcb1 \
        libxcomposite1 \
        libxdamage1 \
        libxext6 \
        libxfixes3 \
        libxkbcommon0 \
        libxrandr2 \
        xdg-utils
fi

echo "4. Install puppeteer/browser requirements"
"$ANALYTICS_DIR/node_modules/.bin/puppeteer" browsers install chrome-headless-shell

# Point HIGHCHARTS_CACHE_PATH relative to the installed package folder
#  (../../highcharts-cache resolves directly back to $ANALYTICS_DIR/highcharts-cache)
export HIGHCHARTS_CACHE_PATH="../../highcharts-cache"

echo "5. Pre-warm Highcharts 6.2.0 cache using the local binaries"
echo '{"title":{"text":"Warmup"},"series":[{"data":[1,2,3]}]}' > "$WARMUP_JSON"
cat << 'EOF' > "$WARMUP_CFG"
{
  "puppeteer": {
    "args": [
      "--no-sandbox",
      "--disable-setuid-sandbox",
      "--disable-dev-shm-usage"
    ]
  }
}
EOF
"$ANALYTICS_DIR/node_modules/.bin/highcharts-export-server" \
    --loadConfig "$WARMUP_CFG" \
    --infile "$WARMUP_JSON" \
    --outfile "$WARMUP_PNG" \
    --noLogo true

echo "6. Verify artifacts exist and fix permissions for non-root runtime user"
test -s "$WARMUP_PNG"
test -n "$(ls -A "$TARGET_CACHE_DIR")"
test -n "$(ls -A "$PUPPETEER_CACHE_DIR")"

echo "7. Making sure files are readable/executable by all users"
chmod -R a+rX "$TARGET_CACHE_DIR" "$PUPPETEER_CACHE_DIR" "$ANALYTICS_DIR/node_modules"

echo "Done installing highcharts server"
echo "---------------------------------"
