# Pironman 5 Ultra for Home Assistant

Home Assistant add-on for the Pironman 5 Ultra. The add-on uses the same Docker
image as the Umbrel app: `sunfounder/pironman5:1.3.21` (the add-on version is
the image tag, as the Supervisor requires).

## Install

1. Settings -> Add-ons -> Add-on store -> three dots -> Repositories
2. Add `https://github.com/sunfounder/home-assistant-addon`
3. Install **Pironman 5 Ultra**
4. Turn **Protection mode** off on the add-on page, then start the add-on

## Notes

- The dashboard is on port 34001 and also available through the add-on ingress.
- Shutdown and reboot go through the Home Assistant Supervisor API
  (`sf_rpi_status.ha_api`); the Umbrel `nsenter` wrappers are skipped when
  `SUPERVISOR_TOKEN` is set.
- The PiPower 5 kernel driver and device tree overlay are not part of the image;
  they must be provided by the host kernel (HAOS).
