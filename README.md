<h1 align="center">
  <img src="assets/icon.svg" width="128" height="128" alt="The icon of ha-pulsar-nixie: a nixie tube that shows an 8">
  <br>
  PulsarNixieClock for Home Assistant
  <br>
</h1>

<h4 align="center">Control the PulsarNixieClock with its original firmware, locally and without the cloud.</h4>

<div align="center">

[![Marketplace](https://img.shields.io/badge/Marketplace-custom_repository-18BCF2?logo=homeassistant&logoColor=white)](https://www.home-assistant.io/integrations/marketplace/)
[![Home Assistant](https://img.shields.io/badge/Home_Assistant-2025.2+-18BCF2?logo=homeassistant&logoColor=white)](https://www.home-assistant.io/)
[![CI](https://github.com/markusressel/ha-pulsar-nixie/actions/workflows/ci.yml/badge.svg)](https://github.com/markusressel/ha-pulsar-nixie/actions/workflows/ci.yml)
[![Release](https://img.shields.io/github/v/release/markusressel/ha-pulsar-nixie)](https://github.com/markusressel/ha-pulsar-nixie/releases)
[![License](https://img.shields.io/badge/license-AGPLv3-blue.svg)](/LICENSE)

</div>

<p align="center">
  <a href="#installation"><b>Install</b></a> ·
  <a href="#entities"><b>Entities</b></a> ·
  <a href="https://github.com/markusressel/esphome-pulsar-nixie"><b>ESPHome firmware</b></a> ·
  <a href="https://www.etsy.com/de-en/listing/1688699031/nixie-tube-clock-pulsar-in-16-6-tubes"><b>The clock on Etsy</b></a>
</p>

<p align="center"><img src="https://github.com/user-attachments/assets/dc26b52f-6da8-4b92-8503-02cc8602415c" width="420" alt="The PulsarNixieClock: six nixie tubes in a wooden case"></p>

A custom integration for the PulsarNixieClock with six IN-16 tubes. It controls the settings of the clock's configuration
page through the same local HTTP API.

> [!TIP]
> **Want more from your clock?** [**esphome-pulsar-nixie**](https://github.com/markusressel/esphome-pulsar-nixie) is an open source
> firmware that replaces the original one: animations, brightness for each tube, any number from Home Assistant on the
> tubes, and an estimate of the tube wear. Check its repository for the
> [supported hardware revisions](https://github.com/markusressel/esphome-pulsar-nixie#supported-hardware).

## Which one do I need?

| | ha-pulsar-nixie (this one) | [esphome-pulsar-nixie](https://github.com/markusressel/esphome-pulsar-nixie) |
|---|---|---|
| Firmware of the clock | **The original one stays** | Replaced by an open source one |
| Installation | From the Home Assistant Marketplace, the clock stays closed | Over USB, the tubes have to come out once |
| Integration | This one, asks the clock every 30 seconds | **None to install**: uses the ESPHome integration of Home Assistant, changes arrive at once |
| Timer | ✅ Yes | ✅ Yes |
| Date on the tubes | ✅ Yes | ✅ Yes |
| Temperature on the tubes | ✅ Yes | ✅ Yes |
| 12 hour display | ✅ Yes | ✅ Yes |
| Night times | ✅ Yes | ❌ No, use an automation |
| Web interface of the clock | ✅ Yes | ❌ No, use Home Assistant |
| Animations for switching on and off | ❌ No | ✅ Yes |
| Brightness of each tube | ❌ No | ✅ Yes |
| Showing any number | ❌ No | ✅ Yes |
| Estimate of the tube wear | ❌ No | ✅ Yes |

They don't work together: this integration needs the original firmware.

## Requirements

- Home Assistant 2025.2 or newer
- A PulsarNixieClock with its original firmware, in the same network. Tested with firmware `6c3sq-1.4.0` on the board
  "IN-16x6 v1.0" (printed on the board).

## Installation

[![Open this repository in the Marketplace](https://my.home-assistant.io/badges/marketplace_repository.svg)](https://my.home-assistant.io/redirect/marketplace_repository/?owner=markusressel&repository=ha-pulsar-nixie&category=integration)

1. Use the button above, or open Settings > Marketplace, select "Add from link" and enter
   `https://github.com/markusressel/ha-pulsar-nixie`. The [Marketplace](https://www.home-assistant.io/integrations/marketplace/)
   is part of Home Assistant since 2026.11, and replaces HACS.
2. Install "PulsarNixieClock" and restart Home Assistant.
3. Home Assistant discovers the clock, as long as its hostname starts with "nixie". Otherwise add the integration under
   Settings > Devices & services, with the IP address or hostname of the clock.

> [!NOTE]
> **Home Assistant 2026.10 or older:** add this repository to [HACS](https://www.hacs.xyz/docs/use/) as a custom repository
> (type "Integration"). When you update Home Assistant, it moves over to the Marketplace by itself.
>
> **By hand:** copy `custom_components/pulsar_nixie` into the `custom_components` directory of your configuration.

## Entities

| Entity                                                                                                  | Setting of the configuration page        |
|---------------------------------------------------------------------------------------------------------|------------------------------------------|
| Sensor: temperature, humidity, pressure; Wi-Fi signal (disabled by default)                             | Monitor page (firmware 1.4.0 and later)  |
| Select: time zone, hour format                                                                          | Time settings                            |
| Button: sync time                                                                                       | Time settings: "Sync time"               |
| Select: lamps at night, date, temperature, pressure, show every, nixie effect, digit effect, dot mode   | Settings                                 |
| Switch: hour beep, humidity                                                                             | Settings                                 |
| Number: temperature correction                                                                          | Settings                                 |
| Time: night from, night to                                                                              | Settings                                 |
| Light: LED backlight (on/off, day brightness, color, effects: static color, color change, rainbow, fade) | Led settings                             |
| Number: LED night brightness                                                                            | Led settings                             |
| Switch: timer, timer alarm; Number: timer hours, minutes, seconds                                       | Timer                                    |
| Switch: cathode protection; Select: its digit, value and period                                         | Service                                  |

Not included on purpose: the Wi-Fi settings (saving them restarts the clock, and a wrong value takes it off the
network) and the firmware upload.

### Good to know

- The clock doesn't report changes by itself, so it is polled every 30 seconds.
- Saving the time zone or hour format also sets the clock to Home Assistant's current time, like the configuration
  page does with the browser's time.
- The LED light turns on again with the effect it had before it was turned off. Choosing a color switches to
  "Static color" unless the effect shows the color ("Static color", "Fade").

## Development

You need [uv](https://docs.astral.sh/uv/) and [just](https://github.com/casey/just).

```shell
just test      # runs the tests
just lint      # ruff
just format    # fixes what ruff can fix, and formats the code
```

GitHub runs both for every push and pull request, and validates the integration with hassfest and the HACS action.

This is a hobby project, not made or supported by the maker of the clock.

## License

[AGPL-3.0](LICENSE)
