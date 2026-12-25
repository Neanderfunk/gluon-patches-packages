#!/bin/bash
#
# Statusseite: Zeile "Wireless 2.4 GHz" nur, wenn das Geraet das Band hat (5 und
# 6 GHz macht Gluon selbst), siehe Kopf des Patches.
#
# Setzt auf dem Zustand nach statuspage-linkformat.sh auf.
#
# Wird aus dem Gluon-Verzeichnis heraus aufgerufen, so wie apply.sh es tut:
#   cd gluon && <dieses Repo>/status-page/statuspage-clientbands.sh

. "$(dirname "${BASH_SOURCE[0]}")/../lib-patch.sh"

echo "Gluon-Statuspage: Clients 2.4 GHz nur bei vorhandenem Band"

apply_patch "$PATCH_DIR/statuspage-clientbands.patch" \
  "package/gluon-status-page/files/lib/gluon/status-page/view/status-page.html" \
  "device_uses_band(uci, '2g')"
