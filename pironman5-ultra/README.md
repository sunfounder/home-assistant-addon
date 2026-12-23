# Pironman 5 Ultra for Home Assistant

Home Assistant add-on for the Pironman 5 Ultra. Like the other add-ons in this
repository it has its own image, `sunfounder/{arch}-pironman5-ultra`, built by
this add-on's Dockerfile (Pironman 5 Ultra software from the pironman5 `v1`
branch, 1.4.3).

## Install

1. Settings -> Add-ons -> Add-on store -> three dots -> Repositories
2. Add `https://github.com/sunfounder/home-assistant-addon`
3. Install **Pironman 5 Ultra**
4. Turn **Protection mode** off on the add-on page, then start the add-on

After starting the add-on, restart Home Assistant once: the add-on copies the bundled
**SunFounder Pironman 5** Home Assistant integration into `custom_components/` and then
Home Assistant discovers it (Settings -> Devices & services -> configure, host 127.0.0.1,
port 34001). It gives native sensor and control entities for Pironman 5 and PiPower 5.

## Notes

- The dashboard is on port 34001 and also available through the add-on ingress.
- Shutdown and reboot go through the Home Assistant Supervisor API
  (`sf_rpi_status.ha_api`); the Umbrel `nsenter` wrappers are skipped when
  `SUPERVISOR_TOKEN` is set.
- The PiPower 5 kernel driver and device tree overlay are not part of the image;
  they must be provided by the host kernel (HAOS).
