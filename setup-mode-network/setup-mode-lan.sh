#!/bin/bash
#
# Setup-Mode: dnsmasq an den LAN-Ports nur, wenn neanderfunk-setup-mode dort
# keinen anderen DHCP-Server gefunden hat. Setzt auf setup-mode-wifi auf.
# Einzelheiten im Patchkopf.
#
# Wird aus dem Gluon-Verzeichnis heraus aufgerufen, so wie apply.sh es tut.

. "$(dirname "${BASH_SOURCE[0]}")/../lib-patch.sh"

echo "Setup-Mode: DHCP-Server am LAN nur ohne fremden DHCP-Server"

apply_patch "$PATCH_DIR/setup-mode-lan.patch" \
  "package/gluon-setup-mode/files/lib/gluon/setup-mode/init.d/dnsmasq" \
  'lan-state'
