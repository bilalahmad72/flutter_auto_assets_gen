# Flutter Auto Assets Generator

A Flutter project demonstrating how to automatically generate type-safe asset references using `build_runner`, `flutter_gen`,
and `flutter_gen_runner`.

## Features

- Type-safe asset references
- Automatic code generation
- No more string typos
- IDE autocomplete support

## Installation

### Step 1: Create Flutter Project

```bash
flutter create flutter_auto_assets
cd flutter_auto_assets
```

### Step 2: Add Dependencies

Add the main dependency:

```bash
flutter pub add flutter_gen
```

Add dev dependencies:

```bash
flutter pub add dev:build_runner dev:flutter_gen_runner
```

### Step 3: Add SVG Support (for SVG icons)

```bash
flutter pub add flutter_svg
```

## Project Setup

### Configure pubspec.yaml

Update your `pubspec.yaml` file:

```yaml
flutter:
  uses-material-design: true

  assets:
    - assets/
    - assets/images/
    - assets/icons/
```

## Folder Structure

Organize your assets like this:

```
flutter_auto_assets/
├── assets/
│   ├── icons/
│   │   ├── app_icon.png
│   │   ├── svg_icon.svg
│   │   └── close.svg
│   ├── images/
│   │   ├── image.png
│   │   └── app_image.png
│   ├── app_logo.png
│   └── new_logo.png
├── lib/
│   ├── gen/
│   │   └── assets.gen.dart (auto-generated)
│   └── main.dart
└── pubspec.yaml
```

## Generate Assets

After adding your assets, run these commands:

```bash
flutter pub get
flutter pub run build_runner build
```

This will create a `gen` folder inside `lib` with an `assets.gen.dart` file containing all your asset references.

### Regenerate Assets

Whenever you add new assets:

```bash
flutter pub get
flutter pub run build_runner build
```

## Usage

### Import Generated Assets

```dart
import 'package:flutter_auto_assets/gen/assets.gen.dart';
import 'package:flutter_svg/flutter_svg.dart';
```

### Using Assets in Your Code

```dart
import 'package:flutter/material.dart';
import 'package:flutter_auto_assets/gen/assets.gen.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AssetsUsageScreen extends StatelessWidget {
  const AssetsUsageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text("Auto Assets"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 30,
          children: [
            // SVG Icons from assets/icons/
            Row(
              spacing: 40,
              children: [
                SvgPicture.asset(Assets.icons.close),
                SvgPicture.asset(Assets.icons.addCard),
                SvgPicture.asset(Assets.icons.arrowDown),
                SvgPicture.asset(Assets.icons.card),
              ],
            ),

            // Images from assets/images/
            Image.asset(Assets.images.figma.path),
            Image.asset(Assets.images.mailChamp.path),
            Image.asset(Assets.images.person.path),

            // Assets from assets/
            Image.asset(Assets.logo.path),
            Image.asset(Assets.logo1.path),
          ],
        ),
      ),
    );
  }
}
```

### Usage Patterns

#### For SVG Icons (assets/icons/)

```bash
SvgPicture.asset(Assets.icons.svgIcon)
```

#### For PNG/JPG Images (assets/images/)

```bash
Image.asset(Assets.images.image.path)
```

#### For Root Assets (assets/)

```bash
Image.asset(Assets.appLogo.path)
```

## Troubleshooting

### Assets not generating?

Run clean build:

```bash
flutter pub run build_runner clean
flutter pub run build_runner build --delete-conflicting-outputs
```

### Assets not showing?

1. Verify assets exist in correct folders
2. Check `pubspec.yaml` has correct paths with trailing slashes
3. Run `flutter clean` and `flutter pub get`

## License

MIT License