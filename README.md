# Metro Mitra — Delhi Metro guide

A Flutter app for the Delhi Metro in Hindi and English. It plans routes, works out fares, shows the network map, lists gate details for each station and finds stations near you. Everything except walking directions works offline.

![Metro Mitra screens](lib/Images/MetroWay%20Delhi%20UI%20Showcase.png)

## Features

- **Route planner.** Shows the fastest route and the route with the fewest interchanges, with directions for each step: where to board, the train direction ("towards…"), where to change and where to get off.
- **Fare calculator.** Weekday and Sunday/holiday fares based on the shortest track distance, plus Airport Express fares.
- **Metro map.** An interactive network map you can zoom, pan and search, with station names in Hindi and English.
- **Station gates and info.** Gate numbers and where each gate leads for 230 stations. Step-free gates and closed gates are marked. Each station also lists its lines, first and last train times, landmarks and facilities.
- **Nearby stations.** Uses your location to find the closest stations and the walking distance to each.
- **Train timings.** First and last trains for each station, line and direction.
- **Guides.** Smart card recharge, WhatsApp QR tickets, tourist places, railway station access, travel tips, parking and banned items.
- **Bilingual.** One tap switches the whole app between Hindi and English.

Lines covered: Red, Yellow, Blue, Green, Violet, Pink, Magenta, Grey and Airport Express.

## Getting started

You need the Flutter SDK (Dart `^3.12.2`; built with Flutter 3.44) and an Android device or emulator. The project only targets Android.

```bash
flutter pub get
flutter run
```

Run the tests with:

```bash
flutter test test/
```

## Project layout

```
lib/
  main.dart          App entry point and language switching
  data/              Offline network data: lines, stations, distances, fares,
                     coordinates, gates, Hindi station names
  models/            Metro data models
  services/          Route finding, location lookup, walking directions
  state/             App state (language, settings) saved with shared_preferences
  screens/           One file per screen
  widgets/           Shared widgets, illustrations and the app icon painter
  l10n/              English and Hindi UI strings
test/                Unit, localization and screen smoke tests
tool/                Icon, store asset and signing-key scripts
play_store/          Store listing text, icon, feature graphic and screenshots
```

All metro data lives in Dart files under `lib/data/`, so the app needs no backend. `lib/services/route_finder.dart` searches the network once for journey time and once for interchanges. If both searches return the same route, the app shows it once.

## Dependencies

| Package | Used for |
| --- | --- |
| `geolocator` | Current location for the nearby stations screen |
| `url_launcher` | Opening walking directions in Google Maps |
| `shared_preferences` | Saving the language and other settings |
| `flutter_localizations` | Hindi and English locale support |

## Regenerating icons and store assets

The launcher icon is drawn in code by `lib/widgets/app_icon_painter.dart`. After changing it, regenerate the images:

```bash
flutter test tool/generate_icons_test.dart          # Android launcher icons
flutter test tool/generate_store_assets_test.dart   # Play Store icon and feature graphic
```

The store asset script loads a Devanagari font from macOS, so run it on a Mac.

## Release build

Release builds are signed with an upload key read from `android/key.properties`. Git ignores that file. To create the key and the properties file:

```bash
bash tool/create_upload_key.sh
```

The script writes the keystore to `~/upload-keystore.jks`. Back up the keystore and its password, because every Play Store update must be signed with the same key. If `key.properties` is missing, the release build falls back to the debug key.

```bash
flutter build appbundle --release
```

The bundle is written to `build/app/outputs/bundle/release/`.

## Data sources and disclaimer

Metro Mitra is an independent app. It is not affiliated with, endorsed by or connected to Delhi Metro Rail Corporation (DMRC). Fares, timings and journey times are estimates, so check with DMRC before you travel.

Gate details come from DMRC's public website. Station locations and Hindi names are © [OpenStreetMap](https://www.openstreetmap.org/copyright) contributors, available under the ODbL.

The app uses your location only to find nearby stations. It does not store or share it.
