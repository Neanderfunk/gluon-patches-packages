#!/bin/bash
#
# Setup-Mode per WLAN, Firmware-Anteil: dnsmasq des Setup-Modes an br-setup
# binden, Portal-Umleitung auf SERVER_ADDR. Das Setup-WLAN selbst liefert das
# Paket neanderfunk-setup-wifi. Setzt auf setup-mode-hostnames und
# setup-mode-captive auf. Einzelheiten im Patchkopf.
#
# Wird aus dem Gluon-Verzeichnis heraus aufgerufen, so wie apply.sh es tut.

. "$(dirname "${BASH_SOURCE[0]}")/../lib-patch.sh"

echo "Setup-Mode: dnsmasq an br-setup, Portal-Umleitung fuer neanderfunk-setup-wifi"

apply_patch "$PATCH_DIR/setup-mode-wifi.patch" \
  "package/gluon-setup-mode/files/lib/gluon/setup-mode/init.d/dnsmasq" \
  'interface=br-setup'
