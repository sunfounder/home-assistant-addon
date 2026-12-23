# PiPower 5 for Home Assistant

Home Assistant add-on for a standalone PiPower 5. It runs the unified pironman5 v1 software in
the pipower5 persona (`--variant pipower5`) and ships the **SunFounder PiPower 5** Home Assistant
integration (battery, voltages, charging, shutdown percentage, buzzer).

## Install

1. Settings -> Add-ons -> Add-on store -> three dots -> Repositories
2. Add `https://github.com/sunfounder/home-assistant-addon`
3. Install **PiPower 5** and start it
4. Restart Home Assistant once (the add-on copies the integration into `custom_components/`);
   after the restart Home Assistant discovers **SunFounder PiPower 5** - configure it with the
   default host 127.0.0.1 and port 34001

## Notes

- The dashboard is on port 34001 and also available through the add-on ingress.
- The PiPower 5 kernel driver is not part of the image; it must be provided by the host kernel
  (HAOS).
