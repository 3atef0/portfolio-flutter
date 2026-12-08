# portfolio-flutter

My portfolio site, rebuilt as a real Flutter app and shipped to the web with Flutter Web.

The live site at [ahmed-atef-basha.surge.sh](https://ahmed-atef-basha.surge.sh) is hand-written
HTML and CSS. This repository is the same page written in Dart with Flutter widgets: same
layout, same type, same six projects, plus an English/Arabic toggle.

## What is in here

- `lib/content.dart` — all the copy (English and Arabic), the project list, the stack and the timeline.
- `lib/ui.dart` — colours, text styles, and the small widgets used across sections (reveal on scroll, tags, buttons, marquee).
- `lib/sections_top.dart`, `lib/sections_mid.dart`, `lib/sections_bottom.dart` — the page sections.
- `lib/main.dart` — the app shell, scroll controller and language state.
- `assets/` — fonts and the project artwork.
- `web/` — the HTML host page, icons and manifest.

## Run it

Install the Flutter SDK (3.29 or newer), then:

```bash
flutter pub get
flutter run -d chrome          # development
flutter build web --release    # production build in build/web
```

The build output in `build/web` can be served by any static host.

## Note on Flutter Web

The first load pulls the Flutter engine and the compiled Dart bundle (a few MB), so it is slower
to open than the HTML site, especially on a phone. That is why the HTML build is the one linked
from the portfolio, and this repository is here to show the Flutter implementation.
