# N.Planter Prototype

N.Planter began as an independent hackathon prototype developed at an event held at IIT Bombay. It is not affiliated with or endorsed by IIT Bombay, and no prize or award is claimed.

![N.Planter hero](docs/n-planter-hero.png)

The hero above was generated from the owner-supplied N.Planter design reference and cleaned into consistent app branding. The raw reference is intentionally not redistributed.

## What This Prototype Includes

- Home / device dashboard screen branded `N.Planter`
- Schedule screen with `Name`, `Time`, `Repeat`, `Area size`, and `Pattern`
- Run Details screen with a simulated route preview, simulated coverage, area, and estimated time
- One shared in-memory demo state across all three screens
- Responsive Material 3 UI in bright green, off-white, and dark teal

## Implemented vs Simulated

Implemented:

- Local Flutter UI and navigation
- Form validation for schedule name and area size
- In-memory schedule updates reflected across screens
- Simulated route and metrics rendering

Simulated only:

- Device telemetry
- Route execution
- Coverage calculations
- Any robot, Bluetooth, backend, IoT, or hardware control behavior

## Setup

```bash
flutter pub get
flutter run
```

## Test Commands

```bash
flutter analyze
flutter test
```
