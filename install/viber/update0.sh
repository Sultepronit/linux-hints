#!/bin/bash

URL="https://download.cdn.viber.com/desktop/Linux/viber.AppImage"
APP="viber.AppImage"

ETAG="$APP.etag"
TMP="$APP.tmp"
TMP_ETAG="$ETAG.tmp"

# Завантаження з перевіркою ETag
HTTP_CODE=$(curl \
    --location \
    --silent \
    --show-error \
    --fail \
    --etag-compare "$ETAG" \
    --etag-save "$TMP_ETAG" \
    --output "$TMP" \
    --write-out '%{http_code}' \
    "$URL")

case "$HTTP_CODE" in
    200)
        chmod +x "$TMP"
        mv "$TMP" "$APP"
        mv "$TMP_ETAG" "$ETAG"
        echo "AppImage оновлено."
        ;;
    304)
        rm -f "$TMP" "$TMP_ETAG"
        echo "Оновлення не потрібне."
        ;;
    *)
        rm -f "$TMP" "$TMP_ETAG"
        echo "Неочікуваний HTTP-статус: $HTTP_CODE"
        exit 1
        ;;
esac
