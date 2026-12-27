#!/bin/bash
#
# Statusseite: Menü für weitere Seiten oben statt am Seitenende, siehe Kopf
# des Patches.
#
# Setzt auf dem Zustand nach web-static-version.sh, statuspage-darkmode.sh und
# statuspage-compact.sh auf.
#
# Wird aus dem Gluon-Verzeichnis heraus aufgerufen, so wie apply.sh es tut:
#   cd gluon && <dieses Repo>/status-page/statuspage-menu-top.sh

. "$(dirname "${BASH_SOURCE[0]}")/../lib-patch.sh"

echo "Gluon-Statuspage: Menü oben"

apply_patch "$PATCH_DIR/statuspage-menu-top.patch" \
  "package/gluon-status-page/files/lib/gluon/status-page/www/static/status-page.css" \
  "nav+.container{margin-top:0}"
