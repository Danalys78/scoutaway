# Using Mapbox with Flutter

This document provides a guide on how to use the Mapbox Flutter SDK in your project.

## Installation

To use the Mapbox Flutter SDK, you need to add the `mapbox_maps_flutter` package to your `pubspec.yaml` file.

```yaml
dependencies:
  mapbox_maps_flutter: ^2.11.0
```

Then, run `flutter pub get` to install the package.

## Configuration

### Mapbox Access Token

You need to configure your Mapbox access token. You can do this in two ways:

1.  **In your Dart code:**

    ```dart
    import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart';

    void main() {
      MapboxOptions.setAccessToken("YOUR_ACCESS_TOKEN");
      runApp(const MyApp());
    }
    ```

2.  **Using `--dart-define`:**

    When running your app, you can pass the access token as a dart define.

    ```bash
    flutter run --dart-define ACCESS_TOKEN=YOUR_ACCESS_TOKEN
    ```

### Location Permissions

#### Android

Add the following to your `android/app/src/main/AndroidManifest.xml` file:

```xml
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
```

#### iOS

Add the following to your `ios/Runner/Info.plist` file:

```xml
<key>NSLocationWhenInUseUsageDescription</key>
<string>Shows your location on the map and helps you find your way.</string>
```

## Usage

To add a map to your application, use the `MapWidget`.

```dart
import 'package:flutter/material.dart';
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  MapboxMap? mapboxMap;

  _onMapCreated(MapboxMap mapboxMap) {
    this.mapboxMap = mapboxMap;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: MapWidget(
        onMapCreated: _onMapCreated,
        styleUri: MapboxStyles.MAPBOX_STREETS,
      ),
    );
  }
}
```

For more information, please refer to the official documentation on [pub.dev](https://pub.dev/packages/mapbox_maps_flutter).
