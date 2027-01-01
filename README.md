# Cropper · N.Planter prototype

Cropper is a student agricultural robotics project. This repository preserves a later Flutter interface prototype, N.Planter, for planning simulated agricultural-device tasks. The app is not the recovered original robot software.

## Project evidence

![Official school award photo — Agritech Pioneers](docs/cropper-award-photo.jpeg)

*Official PIET school award photo, credited to [PIET Sanskriti's National Innovation Champions page](https://pietsanskritinfl.com/national-inovation-champions/). This is documentary evidence, not a generated app screenshot.*

- **30 November 2024:** Agritech Pioneers, the school team associated with Cropper, received first consolation prize (₹11,000) in the school category. See the [official school poster](https://pietsanskritinfl.com/national-inovation-champions/) and [organizer report, page 7](https://www.piet.co.in/wp-content/uploads/2025/01/National-Innovation-Award-2024.pdf#page=7).
- **Subsequent prototype:** N.Planter preserves the owner-supplied agricultural device interface design in a local Flutter simulation. It has independent hackathon-prototype context, described in the [original project guide](docs/N-PLANTER-PROTOTYPE.md). The award above belongs to Cropper's documented school project, not a verified award for this Flutter prototype.
- **Source recovery:** The original TeraTendor project, Arduino firmware, and Blender source were not recovered. No claim is made that the Flutter source here is the original robot code or that it has been connected to historical hardware.

## What I learned with Cropper

During the original school robotics project, I learned app development using Flutter and Dart, interface design with Figma, Arduino programming in C, and 3D modeling in Blender. I also practiced hardware–software integration, teamwork, prototyping and presenting the project to judges. These are skills from the development journey, not a claim that the unrecovered firmware or Blender project is contained here.

## N.Planter app concept

![N.Planter design concept](docs/n-planter-hero.png)

*Generated concept image based on the owner's design reference, from the existing N.Planter repository; not a runtime screenshot.*

The app includes a dashboard, schedule editor, run details, validation and local state. Device telemetry, route execution, coverage and any Bluetooth/IoT/hardware controls are simulated only. No firmware or backend is included.

## Run and test

Install a compatible Flutter SDK (Dart ^3.13.0) and a supported device toolchain.

```bash
flutter pub get
flutter run
flutter analyze
flutter test
```

This repository is based on the [original N.Planter source at commit 2503117](https://github.com/dakshdoesdev/n-planter/tree/25031173997fc286d76ec07c77f3990bcc1c2245). The original application files, license, test and commit history are preserved. Flutter was unavailable in the consolidation environment, so tests and actual app rendering were not rerun here.
