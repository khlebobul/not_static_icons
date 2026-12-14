# Development Conventions

## Naming

For Lucide name `arrow-down-0-1`:

| Item | Value |
|---|---|
| Dart file | `arrow_down_0_1_icon.dart` |
| Widget | `ArrowDown01Icon` |
| Painter | `ArrowDown01Painter` or private `_ArrowDown01Painter` |
| Export | `export "icons/arrow_down_0_1_icon.dart";` |
| Demo name | `arrow-down-0-1` |

Follow nearby icons for acronym/number capitalization. Public widget names are API: do not rename existing classes casually.

## Icon Rules

- Extend `AnimatedSVGIcon`; reuse `BadgeBaseIcon` only for badge variants sharing its exact outline animation.
- Keep one icon implementation per file.
- Accept the base constructor surface used by nearby icons: key, size, color, hover color, duration, stroke width, interaction flags, `onTap`, `interactive`, and controller.
- Use `package:flutter/widgets.dart` for icon implementations. Keep the default color nullable so `IconTheme` works.
- Draw from source SVG geometry. Do not approximate recognizable paths when exact coordinates are available.
- Keep idle frame complete. Animation may transform parts, but must return cleanly to source geometry.
- Scale geometry; avoid pixel constants tied to size 40.
- Implement selective `shouldRepaint`; do not return `true` unconditionally.
- Add `dart:math` only when animation math needs it. No new dependency for drawing.
- Prefer local painter helpers. Add shared core code only after multiple icons need identical behavior.

## Repository Rules

- `lib/src/all_icons.dart` is alphabetical by file path.
- Keep `not_static_icons_app/lib/data/icons_data.dart` grouped: Lucide first, custom last.
- Do not edit `ICON_CHECKLIST.md` manually for Lucide synchronization; regenerate it with `make check-icons` when a Lucide checkout is available.
- Do not bump versions, refresh locks, or run `make all` while merely adding an icon; `make all` performs release mutations.
- Format touched Dart files and run package analysis before handoff.

## Vercel Web Deployment

- Set the Vercel Root Directory to `not_static_icons_app` and include files outside the root directory so the `not_static_icons` path dependency resolves.
- `not_static_icons_app/vercel.json` defines installation, the release build command, and the `build/web` output directory, overriding dashboard build settings.
- CI uses Flutter `3.50.2`; update the clone, fetch, and checkout versions together when upgrading.
- Web builds do not need Android, Chrome, or Linux desktop tooling. Do not gate installation on `flutter doctor`.
- Use `flutter build web --release`; omit the removed `--web-renderer` and `--pwa-strategy` options.

## Local Commands

```bash
dart format <touched-dart-files>
flutter analyze
flutter test
cd not_static_icons_app && flutter analyze
cd not_static_icons_app && flutter run -d chrome
make check-icons LUCIDE_REPO_PATH=/absolute/path/to/lucide
```

---

[Back to SKILLS.md](../../SKILLS.md)

