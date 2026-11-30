# Namer App

A Flutter app that generates random English word pairs and lets you save your
favorites.

This project was completed as an in-class exercise for **EE471 — Modern
Software Development Practices and Technologies**, in **Week 10**, following
Google's [Write your first Flutter app](https://codelabs.developers.google.com/codelabs/flutter-codelab-first)
codelab.

## Features

- Generates a random `WordPair` using [`english_words`](https://pub.dev/packages/english_words).
- Shows the current pair on a themed `BigCard`.
- Like/unlike the current pair and browse saved pairs on the Favorites page.
- Responsive navigation with a `NavigationRail` that expands at 600 dp and wider.
- App state managed with [`provider`](https://pub.dev/packages/provider) and `ChangeNotifier`.

## Project Structure

```
lib/
  main.dart            # App entry point, state, pages, and widgets
test/
  widget_test.dart     # Widget tests for generation, favorites, and navigation
```

Key classes in `lib/main.dart`:

| Class | Responsibility |
| --- | --- |
| `MyApp` | Wires `ChangeNotifierProvider<MyAppState>` into `MaterialApp`. |
| `MyAppState` | Holds the current `WordPair` and the favorites list. |
| `MyHomePage` | Hosts the `NavigationRail` and switches between pages. |
| `GeneratorPage` | Displays the current pair with Like/Next actions. |
| `FavoritesPage` | Lists liked pairs or an empty state. |
| `BigCard` | Themed card that renders the current pair. |

## Getting Started

This project uses [FVM](https://fvm.app/) to pin the Flutter SDK. If you don't
use FVM, replace `fvm flutter` with `flutter` in the commands below.

```bash
fvm flutter pub get
fvm flutter run
```

## Quality Checks

```bash
fvm dart format --output=none --set-exit-if-changed .
fvm dart analyze --fatal-infos
fvm flutter test
```

## Resources

- [Codelab: Write your first Flutter app](https://codelabs.developers.google.com/codelabs/flutter-codelab-first)
- [Flutter documentation](https://docs.flutter.dev/)
- [Provider documentation](https://pub.dev/packages/provider)
