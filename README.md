# questingr

A local-first D&D companion app built with Flutter. Phase 1 is character
creation with everything saved on-device; later phases add combat, scenarios,
maps, inventory, guides, and player/DM handbooks, with an optional remote
database + accounts + sync.

Architecture in one line: feature-first `lib/` layout with a
repository/data-source seam — the UI only depends on repository interfaces, so
the local store (drift/sqflite today) can be swapped for a remote/sync
implementation later without touching UI code.

## Setup

Requires the Flutter SDK (stable) on PATH:

```bash
git clone git@github.com:JoSchae/questingr.git
cd questingr
flutter pub get
flutter run        # pick an Android device/emulator or iOS simulator
```

Verify with:

```bash
flutter analyze
flutter test
```

CI (GitHub Actions) runs `flutter analyze` + `flutter test` on every push.

## Content licensing

Reference data bundled under `assets/content/srd/` is from the **5e SRD**
(SRD 5.1), licensed under **Creative Commons Attribution 4.0 International
(CC BY 4.0)** — see `assets/content/srd/LICENSE` and the attribution shown
in-app under About. No non-SRD content and no official art is shipped.

## License

Code: MIT (see `LICENSE`).
