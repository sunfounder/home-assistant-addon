#!/bin/bash
# SunFounder PiPower 5 Home Assistant add-on bootstrap.
# Installs the bundled companion integration into HA's config dir (one restart needed),
# then registers Supervisor discovery and starts the pipower5 persona service.

DOMAIN=sunfounder_pipower5
DISPLAY_NAME="SunFounder PiPower 5"
SRC=/opt/sunfounder-ha/$DOMAIN
DST=/homeassistant/custom_components/$DOMAIN

if [ -d "$SRC" ] && [ -d /homeassistant ]; then
    if ! cmp -s "$SRC/manifest.json" "$DST/manifest.json"; then
        mkdir -p /homeassistant/custom_components
        rm -rf "$DST"
        cp -r "$SRC" "$DST"
        echo "[ha-bootstrap] installed integration $DOMAIN -> $DST"
        if [ -n "$SUPERVISOR_TOKEN" ]; then
            curl -s -X POST http://supervisor/core/api/services/persistent_notification/create \
                -H "Authorization: Bearer $SUPERVISOR_TOKEN" \
                -H "Content-Type: application/json" \
                -d "{\"title\":\"$DISPLAY_NAME\",\"message\":\"The $DISPLAY_NAME Home Assistant integration has been installed. Restart Home Assistant to load it, then add it from Settings > Devices & services.\"}" >/dev/null 2>&1 || true
        fi
    fi
    if [ -n "$SUPERVISOR_TOKEN" ]; then
        curl -s -X POST http://supervisor/discovery \
            -H "Authorization: Bearer $SUPERVISOR_TOKEN" \
            -H "Content-Type: application/json" \
            -d "{\"service\":\"$DOMAIN\",\"config\":{}}" >/dev/null 2>&1 || true
    fi
fi

modprobe i2c-dev 2>/dev/null || true
CONFIG_PATH="${CONFIG_PATH:-/data/config.json}"
mkdir -p "$(dirname "$CONFIG_PATH")"
exec /opt/pipower5/venv/bin/pipower5 --config-path "$CONFIG_PATH" start
