# ahmnouira_theme

A small collection of reusable colors, spacing values, shadows, screen metrics, and light/dark Material themes for Flutter apps.

## Features

- A consistent `AppColors` palette and `AppSizes` spacing scale.
- Reusable `AppShadows` for cards and surfaces, plus an `AppGradients` preset.
- `AppTheme.light()` and `AppTheme.dark()` Material theme factories.
- `Screen` helpers for the current Flutter view's logical dimensions.

## Requirements

- Flutter 3.47 or newer
- Dart 3.13.7 or newer

## Installation

Add the package to your app:

```sh
flutter pub add ahmnouira_theme
```

## Usage

Import the package and apply one of the provided themes:

```dart
import 'package:flutter/material.dart';
import 'package:ahmnouira_theme/ahmnouira_theme.dart';

MaterialApp(
  theme: AppTheme.light(),
  darkTheme: AppTheme.dark(),
  themeMode: ThemeMode.system,
  home: Scaffold(
    appBar: AppBar(title: const Text('Themed app')),
    body: Padding(
      padding: const EdgeInsets.all(AppSizes.md),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: AppColors.white,
          boxShadow: [AppShadows.shadow4],
        ),
        child: const Padding(
          padding: EdgeInsets.all(AppSizes.lg),
          child: Text('Hello, ahmnouira_theme!'),
        ),
      ),
    ),
  ),
)
```

A complete sample app is available in [`example/`](example/).

## API notes

`Screen.width` and `Screen.height` return logical-pixel dimensions for Flutter's first view. For layout that must respond to the current widget's constraints or account for system insets, prefer `LayoutBuilder` and `MediaQuery` respectively.

## Development

Run the package checks from the package root:

```sh
flutter pub get
flutter analyze
flutter test
flutter pub publish --dry-run
```

Please open an issue or pull request in the [GitHub repository](https://github.com/ahmnouira/flutter_ahmnouira_theme) for bugs and contributions.

## License

MIT. See [`LICENSE`](LICENSE).
