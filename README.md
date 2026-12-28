# Gluon-Patches zu den Neanderfunk-Paketen

*Patches für Gluon v2026.1.x / OpenWrt 25.12, die zu Paketen aus dem Feed
[Neanderfunk/packages](https://github.com/Neanderfunk/packages) gehören: eine
erweiterte Statusseite (neanderfunk-respondd, neanderfunk-ssid-changer), der
Config-Mode und Netzdienste im Setup-Mode (neanderfunk-setup-mode,
neanderfunk-setup-wifi). Im Einsatz bei Freifunk im Neanderland (Neanderfunk).
`apply.sh` wendet alle in fester Reihenfolge an.*

Änderungen an Gluon-Dateien, die Pakete aus dem Feed
[Neanderfunk/packages](https://github.com/Neanderfunk/packages) ergänzen. Sie
liegen nicht im Feed selbst: Der Feed wird unter `gluon/packages/<name>`
eingehängt, die Patches laufen aber vom Gluon-Verzeichnis aus.

Die Branches folgen Gluon: `v2026.1.x` passt zu Gluon v2026.1.x (OpenWrt 25.12,
Kernel 6.12) und zum Feed-Branch `v2026.1.x`; `v2025.1.x` zu Gluon v2025.1.x
(OpenWrt 24.10, Kernel 6.6).

SSID und HT-Modus je Radio zeigt Gluon seit 2025.1 selbst (7c040c2d);
`statuspage-ssid` ergänzt nur die Offline-SSID-Zeile und robustere Zeilen.

## Anwenden

Alles auf einmal, aus dem Gluon-Verzeichnis:

```
cd gluon
<dieses Repo>/apply.sh pre-update
make update
<dieses Repo>/apply.sh post-update
```

Alle Skripte laufen post-update; `pre-update` tut hier nichts und ist nur da,
damit alle Patch-Repos gleich aufgerufen werden.

Einzeln: das Skript samt seiner Patchdateien und `lib-patch.sh` kopieren,
Struktur `<gruppe>/…` und `lib-patch.sh` eine Ebene darüber beibehalten, und
aus dem Gluon-Verzeichnis aufrufen, etwa `cd gluon && <repo>/setup-mode-network/setup-mode-hostnames.sh`.
Die Skripte sind idempotent: Ist ein Patch schon drin, melden sie das und
machen weiter. Scheitert einer, brechen sie mit Fehler ab. Das gilt auch für
die ganze `status-page/`-Kette (zweimal hintereinander auf Gluon v2026.1
geprüft, 25.12.2026).

## Inhalt

| Skript | Zweck | nutzt aus dem Feed |
| --- | --- | --- |
| `status-page/statuspage-moredetails.sh` | Statusseite: weitere MACs und Gluon-Version | |
| `status-page/statuspage-ssid.sh` | Statusseite: SSID, HT-Modus und ssid-changer | |
| `status-page/statuspage-hwdetails.sh` | Statusseite: CPU-Typ, Kernzahl und BIOS | |
| `status-page/statuspage-ethlinks.sh` | Statusseite: Ethernet-Geschwindigkeit je Port | |
| `status-page/statuspage-ssidchanger-zaehler.sh` | Statusseite: Zustand und Zähler des ssid-changer seit Boot | `neanderfunk-ssid-changer` |
| `status-page/statuspage-respondd.sh` | Statusseite: Werte aus neanderfunk-respondd, live, inkl. Temperatur | `neanderfunk-respondd` |
| `status-page/web-static-version.sh` | Statusseite und Config-Mode: CSS/JS mit Versionsanhang gegen den Browser-Cache | |
| `status-page/statuspage-i18n.sh` | Statusseite: Texte der Neanderfunk-Zeilen aus dem eigenen Katalog statt fest im Template | `neanderfunk-status-page` |
| `status-page/statuspage-darkmode.sh` | Statusseite: Darkmode nach `prefers-color-scheme`, Farben aus dem Darkmode von `neanderfunk-config-mode-theme` | |
| `status-page/statuspage-ssid-owe-private.sh` | Statusseite: SSID des OWE-BSS und des privaten WLANs je Radio, sonst "aus"; nie den Schlüssel | `neanderfunk-status-page` |
| `status-page/statuspage-gateway-name.sh` | Statusseite: Gateway mit Hostnamen (per respondd vom Gateway selbst), MAC als Tooltip | `neanderfunk-status-page` (CGI `gateway-name`) |
| `status-page/statuspage-distance-wired.sh` | Statusseite: Entfernung nur bei WLAN-Nachbarn setzen; behebt einen TypeError aus Gluon bei Nachbarn am Kabel | |
| `status-page/statuspage-portroles.sh` | Statusseite: Rolle je Ethernet-Port (DSA) bzw. je Portgruppe (swconfig) | `neanderfunk-status-page`, je Port verschieden mit `neanderfunk-port-roles` |
| `status-page/statuspage-linkformat.sh` | Statusseite: Ethernet-Link als „1000 FDX“ / „100 HDX“ | `neanderfunk-respondd` |
| `status-page/statuspage-clientbands.sh` | Statusseite: Zeile „Wireless 2.4 GHz“ nur, wenn das Gerät das Band hat (5 und 6 GHz macht Gluon selbst) | |
| `status-page/statuspage-nextnode.sh` | Statusseite: Zeile „Next node“ mit IPv4, IPv6 und Namen als Links | `neanderfunk-status-page` |
| `status-page/statuspage-compact.sh` | Statusseite: senkrechte Abstände etwa halbiert | |
| `status-page/statuspage-ddhcpd.sh` | Statusseite: Block „DHCP (ddhcpd)“ mit Pool, Leases, Roaming seit Start und IPv4-Clients, live | `neanderfunk-respondd`, `neanderfunk-status-page`, `neanderfunk-ddhcpd` |
| `status-page/statuspage-domaincode.sh` | Statusseite: Domain-Code hinter dem Domainnamen, etwa „Neanderfunk Diaspora (21_dias)“ | |
| `status-page/statuspage-domainhelper.sh` | Statusseite: höchstens eine Zeile „Domain-Helfer“, nur wenn neanderfunk-domainhelper gerade etwas tut | neanderfunk-respondd 2, neanderfunk-domainhelper |
| `status-page/statuspage-menu-top.sh` | Statusseite: Menü für weitere Seiten (Gluon 2026.1) direkt unter der Kopfzeile statt am Seitenende | |
| `setup-mode-network/setup-mode-hostnames.sh` | `gluon.setup` und `setup.gluon` per DNS auf 192.168.1.1 | |
| `setup-mode-network/setup-mode-captive.sh` | Portal-Erkennung der Clients führt auf die Setup-Seite | |
| `setup-mode-network/setup-mode-wifi.sh` | dnsmasq an br-setup, Portal-Umleitung | `neanderfunk-setup-wifi` |
| `setup-mode-network/setup-mode-lan.sh` | DHCP-Server an den LAN-Ports nur, wenn dort kein anderer antwortet; setzt auf `setup-mode-wifi` auf | `neanderfunk-setup-mode` |
| `setup-mode-network/setup-mode-tls.sh` | Config-Mode auch per https auf Port 443, selbstsigniertes Zertifikat aus `px5g` in /tmp | Feature `tls` (sonst nur Port 80) |
| `config-mode/network-one-role.sh` | Seite „Netzwerk“: genau eine Rolle je Schnittstelle (Radio-Buttons Uplink, Mesh, Client), Uplink + Mesh nur per SSH; im Browser bestätigt (D-Link M60, 19.11.2026) | passt zu `neanderfunk-port-roles` |
| `config-mode/domain-select-current.sh` | Domain-Auswahl: aktuelle Domain immer in der Liste und vorbelegt, auch versteckt (frischer Knoten in `default_domain`) | |
| `config-mode/domain-select-code.sh` | Domain-Auswahl: Code vor dem Namen („01_vel: Velbert“), sortiert nach Code; setzt auf `domain-select-current` auf | |
| `config-mode/domain-select-hint.sh` | Hinweis unter der Domain-Auswahl, nur solange eine bestimmte Domain gewählt ist (Text aus site/i18n `gluon-config-mode:domain-hint:<code>`); setzt auf `domain-select-code` auf | |
| `config-mode/autoupdater-hinweis.sh` | Seite „Automatische Updates“: Erklärung, wozu sie gut sind (Sicherheitsupdates, Knoten bleibt bei Änderungen im Netz nicht zurück); neue msgid in pot/de/fr von `gluon-web-autoupdater` | |
| `config-mode/geo-location-domain-map.sh` | Karte im Wizard startet auf der aktuellen Domain und folgt der Domain-Auswahl, solange keine Position gesetzt ist; Domain-Schlüssel `neanderfunk_map` | Multi-Domain-Site mit `neanderfunk_map` je Domain |
| `respondd/respondd-wifi-frequency.sh` | respondd meldet die Frequenz (MHz) je WLAN-Interface in `neighbours.wifi`, damit die Karte das Band einer Verbindung zeigen kann. Übernommen von 4830.org ([ffgtso/site-4830-v2025.1](https://github.com/ffgtso/site-4830-v2025.1) `28c7644`) | Auswertung in yanic/meshviewer offen |
| `hostname/default-hostname.sh` | Vorgabe-Hostname neuer Knoten `<Präfix><Modell>-<4 Stellen der node_id>` (etwa `<Präfix>WDR3600-1a2b`) | `neanderfunk-default-hostname` |

`setup-mode-hostnames` und `setup-mode-captive` brauchen kein Paket; sie
gehören hierher, weil `setup-mode-wifi` auf ihnen aufbaut und die Setup-Seite aus
`neanderfunk-setup-mode` das Ziel ist.

## Abhängigkeiten

* **`status-page/`** ist eine Kette auf dieselbe Datei: `moredetails` →
  `ssid` → `hwdetails` → `ethlinks` → `ssidchanger-zaehler` → `respondd` →
  `web-static-version` → `i18n` → `ssid-owe-private` (setzt auf `i18n` auf,
  läuft nach `darkmode`) → `gateway-name` → `distance-wired` → `portroles` → `linkformat` →
  `clientbands` → `nextnode` → `compact` → `ddhcpd` → `domaincode` →
  `domainhelper` → `menu-top`, wie in `apply.sh`. In dieser Reihenfolge oder als Ganzes übernehmen. Einzeln
  gehen nur `moredetails`, `ssid`, `web-static-version`, `darkmode` und
  `domaincode`.
  `statuspage-i18n` braucht das Feed-Paket `neanderfunk-status-page` für die
  Übersetzungen; ohne es erscheinen die Zeilen englisch.
  `statuspage-darkmode` ändert nur das Stylesheet und braucht selbst nichts
  aus der Kette, aber `compact` setzt darauf auf. `web-static-version` ist
  entbehrlich.
  Ohne `neanderfunk-respondd` entfallen Ethernet-Tabelle und Hardware-Zeilen;
  ohne `neanderfunk-ssid-changer` bleibt es bei einer Zahl statt der Zähler.
* **`config-mode/`**: `domain-select-current` → `domain-select-code` →
  `domain-select-hint` ändern dieselbe Datei, nur in dieser Reihenfolge. Die
  übrigen Skripte sind unabhängig.
* **`setup-mode-network/`**: `setup-mode-captive` baut auf
  `setup-mode-hostnames` auf, `setup-mode-wifi` auf beiden, `setup-mode-tls`
  auf `setup-mode-captive` und `setup-mode-wifi`.
  `setup-mode-wifi` ist nur mit dem Paket `neanderfunk-setup-wifi` sinnvoll;
  ohne das Paket ändert es nichts.
* **`hostname/`**: ein einzelner Patch an `gluon/util.lua`, hängt an keinem
  anderen; ohne das Paket `neanderfunk-default-hostname` ändert er nichts.
  Ab Gluon 2025.1.
* Zwischen den Gruppen gibt es keine Abhängigkeit, und keine der
  Dateien wird von den anderen Neanderfunk-Patch-Repos
  ([gluon-patches-hardware](https://github.com/Neanderfunk/gluon-patches-hardware),
  [gluon-patches-fixes](https://github.com/Neanderfunk/gluon-patches-fixes))
  berührt.

## Umstieg auf Gluon 2026.1 (25.12.2026)

Alle Patches werden weiter gebraucht, keiner ist ganz in Gluon aufgegangen.

* **Statusseite:** Kopf und Fuß stehen jetzt in `view/layout.html`, die Daten
  für das JavaScript an `#request-data` statt am `<body>`. `web-static-version`
  hängt die Version des Stylesheets deshalb im Layout an, `darkmode` färbt auch
  die neue Navigation im Fuß. `clientbands` ist auf die 2,4-GHz-Zeile
  geschrumpft, 5 und 6 GHz macht Gluon selbst. Der Seitentitel ist nur noch der
  Hostname, so wie Gluon ihn setzt.
* **Setup-Mode:** Die Skripte liegen unter `setup-mode/init.d/`, in `rc.d/` stehen
  nur noch Symlinks. Inhaltlich unverändert.
* `status-page.min.js` ist aus `status-page.js` mit terser erzeugt
  (`terser status-page.js -c -m`), die CSS von Hand.

Geprüft: Kette zweimal auf Gluon v2026.1 und zusammen mit
gluon-patches-hardware und -fixes angewendet, Offline-Tests in `config-mode/`,
Statusseite per Bind-Mount auf einem Knoten mit Gluon 2025.1 im Browser (hell
und dunkel). Der Setup-Mode ist auf 2026.1 noch nicht am Gerät geprüft.

## Einzelne Patches

### status-page/statuspage-portroles

Rolle je Ethernet-Port in der Statusseite: bei DSA
eine dritte Spalte je Port mit der Rolle ausgeschrieben ("Uplink/VPN", "Mesh",
"Client", mehrere durch Komma). Bei swconfig-Geräten (WDR3600 u. a.), wo
respondd keine einzelnen Ports kennt, eine Zeile je Gruppe ("LAN Mesh",
"WAN Uplink/VPN"). Quelle ist gluon.iface_* beim Laden der Seite. Texte im
Katalog neanderfunk-status-page. Getestet am Cudy WR3000S (DSA) und WDR3600
(swconfig).

Die Merkmale von statuspage-moredetails,
-hwdetails und -ethlinks standen nach der ganzen Kette nicht mehr im Baum
(spätere Patches schreiben die Stellen um). Ein zweiter Lauf auf demselben
Baum brach deshalb ab. Jetzt Merkmale, die nach dem Patch und im Endstand
stehen (mesh_if.other, cpu_model, ethlinks); doppelt angewendet geprüft.

### status-page/statuspage-linkformat

Ethernet-Link kurz wie auf Switch-Aufklebern:
"1000 FDX" / "100 HDX" mit bekannter Duplex-Angabe (DSA, eigene Karten),
sonst "1000TX". Lua-Format und JS-Formatierer nfLink (auch min.js).

### status-page/statuspage-clientbands

"Wireless 2.4 GHz" unter Clients nur, wenn das Gerät ein Radio in diesem Band
hat. 5 und 6 GHz blendet Gluon seit 2026.1 selbst so aus, 2.4 GHz nicht: auf
CPE510/NanoStation M5, ERX und x86 stünde dort dauerhaft 0.

### status-page/statuspage-nextnode

Unter "IP address" die Zeile "Next node": IPv4 und IPv6 des Next-Node aus
`site.next_node` (domainspezifisch über `gluon.site`) als Links in einer
Zeile (Leerzeichen dazwischen), darunter
`http://<erster Name>/` (bei uns `http://nextnode/`). Unter diesen Adressen
ist der Webserver jedes Knotens ebenfalls erreichbar. Fehlen beide Adressen,
entfällt die Zeile. Text aus `neanderfunk-status-page`. Am TL-WDR3600 per
Bind-Mount geprüft.

### status-page/statuspage-compact

Senkrechte Abstände etwa halbiert (Leerzeile nach jedem Eintrag 16 -> 8 px,
Überschriften, Tabellenzeilen, Spalten oben/unten, Kopfzeile), damit die
linke Spalte auf einem 1080er-Monitor auch im Browserfenster ohne Scrollen
passt. SCSS und vorkompilierte CSS; setzt auf
`statuspage-darkmode` auf. An einer FRITZ!Box 4040 per Bind-Mount geprüft:
bei 1920x950 endet die linke Spalte bei ~805 px.

### status-page/statuspage-ddhcpd

Unter „Clients“ ein Block „DHCP (ddhcpd)“, wenn `neanderfunk-ddhcpd`
installiert ist: Zustand (läuft, Lernphase, aus; vom Laden der Seite),
Blöcke frei/eigene/fremd, Leases vergeben/angeboten/frei und „nicht lokal“,
Roaming seit Start rein/raus, IPv4-Clients und wie viele davon aus dem
ddhcpd-Bereich. Zahlen live aus `statistics.neanderfunk.ddhcpd` und
`clients_ipv4` (`neanderfunk-respondd`), Texte aus
`neanderfunk-status-page`. Läuft der Daemon nicht, nur „Status: aus“.
Nicht am Gerät geprüft.

### status-page/statuspage-domaincode

In der Zeile „Domain“ steht hinter dem Anzeigenamen der Code der Domain in
Klammern, etwa „Neanderfunk Diaspora (21_dias)“. In der Multi-Domain-Firmware
tragen mehrere Domains denselben Anzeigenamen, gefragt wird nach
der Nummer. Ohne Domains (Single-Domain-Site) fehlt die Zeile wie bisher.
An einem Testknoten per Bind-Mount geprüft.

### status-page/statuspage-domainhelper

Unter „Domain“ höchstens eine Zeile „Domain-Helfer“, und nur, wenn
neanderfunk-domainhelper gerade etwas tut (aus
`statistics.neanderfunk.domainhelper`, neanderfunk-respondd 2): „Netz kommt
aus 18_nefuk, Wechsel in 23 min“, „Domainbrücke zu 18_nefuk an lan3
getrennt“, „Domainbrücke zu 21_dias an eth0“ oder „Ohne Gateway seit
12 min“, in dieser Rangfolge. Im Normalbetrieb erscheint nichts; der letzte
Domainwechsel steht nur in respondd und im Login-Banner. Vom Laden der
Seite. Setzt auf `statuspage-domaincode` auf.
Geprüft: Logik mit nachgestellten Werten (lua5.1), die Seite rendert auf
einem M60 ohne Fehler; die Zeile selbst braucht den Build mit
neanderfunk-respondd 2.

### status-page/statuspage-menu-top

Gluon 2026.1 zeigt auf der Statusseite ein Menü, sobald ein Paket einen
Controller in `/lib/gluon/status-page/controller/` ablegt, aber am
Seitenende. Der Patch setzt es in `layout.html` direkt unter die Kopfzeile,
die Einträge nebeneinander, bei Platzmangel umbrochen. Der Mechanismus bleibt
der von Gluon. Ohne weitere Seiten bleibt die Seite unverändert.
Setzt auf `web-static-version`, `statuspage-darkmode` und
`statuspage-compact` auf.
Geprüft am 28.12.2026 in einer VM mit Gluon 2026.1 und einem Test-Controller
im Browser: 390, 900 und 1400 px, hell und dunkel, dazu ohne Controller.

### config-mode/domain-select-current

Gluons Domain-Auswahl nimmt die aktuelle Domain nur dann trotz
`hide_domain` in die Liste und als Vorbelegung, wenn der Knoten als
konfiguriert gilt. Ein frisch geflashter Knoten ohne erkannte Altwerte steht
nach `005-set-domain` in `default_domain` (Multi-Image: `25_hvb`, versteckt).
Ohne Vorbelegung zeigte der Browser den ersten Eintrag nach Namen, und wer
einfach speicherte, landete dort. Jetzt steht die aktuelle Domain immer in der
Liste und ist vorbelegt; andere versteckte Domains bleiben versteckt.
Offline-Test ohne Gluon (fünf Fälle: frisch, Altwerte
erkannt, Altwerte auf versteckte Domain, konfiguriert, konfiguriert in
`default_domain`):

```
lua5.1 config-mode/domain-select-current.test.lua <gluon>/package/gluon-config-mode-domain-select/luasrc/lib/gluon/config-mode/wizard/0200-domain-select.lua
```

Gegen die ungepatchte Datei scheitert der Fall „frisch“.

### config-mode/domain-select-code

Jeder Eintrag der Domain-Auswahl trägt den Code vor dem Namen, etwa
„01_vel: Velbert“, und die Liste ist nach Code sortiert. Mehrere Domains
tragen denselben Namen, gefragt wird nach der Nummer. Ein langer
Name wird im geschlossenen Feld hinten eher abgeschnitten, der Code bleibt
lesbar. Der Wert der Option bleibt der Code. Setzt auf
`domain-select-current` auf (dieselbe Datei).
Offline-Test ohne Gluon (gegen die Datei ohne diesen Patch schlägt er fehl):

```
lua5.1 config-mode/domain-select-code.test.lua <gluon>/package/gluon-config-mode-domain-select/luasrc/lib/gluon/config-mode/wizard/0200-domain-select.lua
```

### config-mode/domain-select-hint

Unter der Domain-Auswahl erscheint ein gelber Hinweis (`model/warning`),
solange eine Domain gewählt ist, für die die Site einen Text hat: Schlüssel
`gluon-config-mode:domain-hint:<code>` in `site/i18n/*.po`, etwa
`gluon-config-mode:domain-hint:25_hvb`. Der Hinweis hängt per `depends` an
der Auswahl und blendet sich beim Umschalten ohne Neuladen ein und aus. Ohne
Schlüssel kein Hinweis; der Text ist reiner Text und wird escaped. Anlass:
eine Domain, die niemand von Hand wählen soll.
Setzt auf `domain-select-code` auf (dieselbe Datei). Offline-Test ohne Gluon (gegen die Datei ohne diesen Patch
schlägt er fehl):

```
lua5.1 config-mode/domain-select-hint.test.lua <gluon>/package/gluon-config-mode-domain-select/luasrc/lib/gluon/config-mode/wizard/0200-domain-select.lua
```

### config-mode/geo-location-domain-map

Gluon erlaubt Mittelpunkt und Zoom der Karte nur in der Site, im
Multi-Domain-Image startete die Karte also für alle Domains gleich. Neuer,
optionaler Domain-Schlüssel (check_site `in_domain`, `zoom` optional):

```lua
neanderfunk_map = { center = { lat = 51.45, lon = 9.77 }, zoom = 5 },
```

Die Karte startet auf dem Ausschnitt der aktuellen Domain (ohne Eintrag auf
dem der Site). Schaltet man im Wizard die Domain-Auswahl um, wandert der
Ausschnitt zur gewählten Domain, aber nur, solange der Knoten keine Position
hat und niemand auf die Karte geklickt oder Koordinaten eingetippt hat; die
Koordinaten selbst ändert das nie. Die Werte aller Domains kommen serverseitig
aus `/lib/gluon/domains/*.json`, nachgeladen wird nichts. Offline-Test der Domainwerte (zehn Prüfungen):

```
lua5.1 config-mode/geo-location-domain-map.test.lua <gluon>/package/gluon-config-mode-geo-location-osm/luasrc/usr/lib/lua/gluon/config-mode/geo-location-osm.lua
```

Das Verhalten im Browser ist noch nicht am Gerät geprüft.

## Herkunft und Lizenz

Herausgelöst aus Neanderfunk/FirmwareConfigs (bis September 2026
Neanderfunk/firmware), Stand `851194f217a7fb165d101ed9c7b12a2597a9029e`,
Verzeichnisse `patches/status-page/` und `patches/setup-mode-network/`. Die
Geschichte der einzelnen Dateien steht dort.

`lib-patch.sh` ist eine Kopie; jedes Patch-Repo trägt seine eigene, damit es
allein nutzbar bleibt.

Skripte (`apply.sh`, `lib-patch.sh`, `*/*.sh`): BSD-3-Clause, siehe
`LICENSE`. Patchdateien stehen unter der Lizenz des Projekts, das sie
ändern: Gluon BSD-2-Clause.
