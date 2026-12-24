# Sanitized configuration excerpts

These files illustrate the configuration observed on the Windows agent during the project. They are **not complete replacement configurations**.

- [fim-excerpt.xml](fim-excerpt.xml): real-time monitoring of the synthetic lab directory; scheduled scan frequency of 43,200 seconds (12 hours).
- [event-channels-excerpt.xml](event-channels-excerpt.xml): Windows Application, Security and System event channels and observed Security channel filter (4624 and 4625 remain eligible).

On the Windows agent, the actual configuration is located at `C:\Program Files (x86)\ossec-agent\ossec.conf`. Back up the local file under administrative privileges before making changes. Merge the custom directory into the existing `syscheck` block. Retain the normal defaults and existing event channels; do not duplicate blocks blindly.

The real manager address, agent authentication key, dashboard credentials, full system configuration and local backup are deliberately excluded.
