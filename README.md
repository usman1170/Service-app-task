# Home Service Provider

Flutter implementation of a home services mobile UI using `GetX`, modular feature folders, reusable core components, and generated asset access via FlutterGen.

## Prerequisites

- Flutter SDK installed
- Dart SDK installed
- Android Studio, Xcode, or VS Code
- At least one emulator, simulator, or physical device connected

Check your environment:

```bash
flutter doctor
```

## Setup

Install dependencies:

```bash
flutter pub get
```

If you add, rename, or remove assets and want to refresh generated asset references:

```bash
dart run build_runner build
```

## Run The App

List available devices:

```bash
flutter devices
```

Run on the selected device:

```bash
flutter run
```

Run on a specific device:

```bash
flutter run -d <device_id>
```

Build release APK:

```bash
flutter build apk
```

## Main Packages

- `get`: routing, bindings, controllers, and reactive state
- `flutter_svg`: SVG rendering
- `gap`: spacing widgets
- `flutter_gen_runner`: generated typed asset access
- `build_runner`: code generation runner

## Project Structure

```text
lib/
  app/
    core/
      components/
      theme/
      transitions/
      utils/
    modules/
      home/
      category_service/
      profile_details/
      tabs/
    routes/
```

## GetX Structure

This project follows a modular `GetX` feature structure similar to `Get CLI` conventions:

- `bindings/`: registers controllers and dependencies for a module
- `controllers/`: screen logic and reactive state using `.obs`
- `views/`: screen-level layout
- `widgets/`: module-specific reusable widgets
- `models/`: local UI models for the module

Reusable shared widgets live in `lib/app/core/components`, while screen-specific widgets remain inside their own module to keep the code isolated and maintainable.

## Architecture Notes

The app is organized with clean, maintainable separation:

- feature-first modules
- shared theme and colors in `core/theme`
- shared transitions in `core/transitions`
- shared widgets in `core/components`
- route registration in `app/routes`

Current implementation uses `GetX` clean modular structure for presentation and navigation. It is not a full domain/data clean architecture layering yet, but it follows clean code practices and keeps responsibilities separated properly for UI work.

## Assets

Assets are accessed through generated references from FlutterGen, for example:

- `Assets.images...`
- `Assets.svgs...`

This avoids hardcoded asset strings in UI code.

## Notes

- Custom font family used: `Gilroy`
- Android internet permission is already added in `AndroidManifest.xml`
- If generated assets ever feel outdated, rerun:

```bash
dart run build_runner build --delete-conflicting-outputs
```
