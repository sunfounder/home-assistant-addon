## [1.4.3] - 2026-12-23

- Bundle and auto-install the official SunFounder Pironman 5 Home Assistant integration (custom_components/sunfounder_pironman5) and register Supervisor discovery

## [1.4.2] - 2026-12-22

- Update to Pironman 5 1.4.2: the CLI ↔ dashboard config sync fixes (the running service reloads config.json after CLI changes; the pipower5 CLI uses the pironman5 config when installed)

## [1.4.1] - 2026-12-22

- Use a dedicated add-on image `sunfounder/{arch}-pironman5-ultra` (built from this add-on's Dockerfile, like the other Pironman 5 add-ons) instead of the standalone `sunfounder/pironman5` image

- Update to Pironman 5 1.4.1: InfluxDB is started directly when systemd is not running, fixing the empty dashboard in container installs

## [1.4.0] - 2026-12-22

- Update to Pironman 5 1.4.0 (Ultra merged into v1; PiPower 5 firmware CLI and the RGB start retry are now in the default branches)

## [1.3.21] - 2026-12-21

- First Pironman 5 Ultra add-on, using the shared sunfounder/pironman5 image
