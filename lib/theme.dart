import "package:flutter/material.dart";

class MaterialTheme {
  final TextTheme textTheme;

  const MaterialTheme(this.textTheme);

  static ColorScheme lightScheme() {
    return const ColorScheme(
      brightness: Brightness.light,
      primary: Color(0xff465d91),
      surfaceTint: Color(0xff465d91),
      onPrimary: Color(0xffffffff),
      primaryContainer: Color(0xffd9e2ff),
      onPrimaryContainer: Color(0xff2d4678),
      secondary: Color(0xff575e71),
      onSecondary: Color(0xffffffff),
      secondaryContainer: Color(0xffdbe2f9),
      onSecondaryContainer: Color(0xff3f4759),
      tertiary: Color(0xff5d621c),
      onTertiary: Color(0xffffffff),
      tertiaryContainer: Color(0xffe3e892),
      onTertiaryContainer: Color(0xff464a03),
      error: Color(0xffba1a1a),
      onError: Color(0xffffffff),
      errorContainer: Color(0xffffdad6),
      onErrorContainer: Color(0xff93000a),
      surface: Color(0xfff4fbf9),
      onSurface: Color(0xff161d1c),
      onSurfaceVariant: Color(0xff44474f),
      outline: Color(0xff757780),
      outlineVariant: Color(0xffc5c6d0),
      shadow: Color(0xff000000),
      scrim: Color(0xff000000),
      inverseSurface: Color(0xff2b3231),
      inversePrimary: Color(0xffafc6ff),
      primaryFixed: Color(0xffd9e2ff),
      onPrimaryFixed: Color(0xff001a43),
      primaryFixedDim: Color(0xffafc6ff),
      onPrimaryFixedVariant: Color(0xff2d4678),
      secondaryFixed: Color(0xffdbe2f9),
      onSecondaryFixed: Color(0xff141b2c),
      secondaryFixedDim: Color(0xffbfc6dc),
      onSecondaryFixedVariant: Color(0xff3f4759),
      tertiaryFixed: Color(0xffe3e892),
      onTertiaryFixed: Color(0xff1b1d00),
      tertiaryFixedDim: Color(0xffc6cc79),
      onTertiaryFixedVariant: Color(0xff464a03),
      surfaceDim: Color(0xffd5dbda),
      surfaceBright: Color(0xfff4fbf9),
      surfaceContainerLowest: Color(0xffffffff),
      surfaceContainerLow: Color(0xffeff5f4),
      surfaceContainer: Color(0xffe9efee),
      surfaceContainerHigh: Color(0xffe3e9e8),
      surfaceContainerHighest: Color(0xffdde4e3),
    );
  }

  ThemeData light() {
    return theme(lightScheme());
  }

  static ColorScheme lightMediumContrastScheme() {
    return const ColorScheme(
      brightness: Brightness.light,
      primary: Color(0xff1a3566),
      surfaceTint: Color(0xff465d91),
      onPrimary: Color(0xffffffff),
      primaryContainer: Color(0xff546ca1),
      onPrimaryContainer: Color(0xffffffff),
      secondary: Color(0xff2f3648),
      onSecondary: Color(0xffffffff),
      secondaryContainer: Color(0xff666d80),
      onSecondaryContainer: Color(0xffffffff),
      tertiary: Color(0xff353900),
      onTertiary: Color(0xffffffff),
      tertiaryContainer: Color(0xff6c7129),
      onTertiaryContainer: Color(0xffffffff),
      error: Color(0xff740006),
      onError: Color(0xffffffff),
      errorContainer: Color(0xffcf2c27),
      onErrorContainer: Color(0xffffffff),
      surface: Color(0xfff4fbf9),
      onSurface: Color(0xff0c1212),
      onSurfaceVariant: Color(0xff34363e),
      outline: Color(0xff50525a),
      outlineVariant: Color(0xff6b6d75),
      shadow: Color(0xff000000),
      scrim: Color(0xff000000),
      inverseSurface: Color(0xff2b3231),
      inversePrimary: Color(0xffafc6ff),
      primaryFixed: Color(0xff546ca1),
      onPrimaryFixed: Color(0xffffffff),
      primaryFixedDim: Color(0xff3c5487),
      onPrimaryFixedVariant: Color(0xffffffff),
      secondaryFixed: Color(0xff666d80),
      onSecondaryFixed: Color(0xffffffff),
      secondaryFixedDim: Color(0xff4d5567),
      onSecondaryFixedVariant: Color(0xffffffff),
      tertiaryFixed: Color(0xff6c7129),
      onTertiaryFixed: Color(0xffffffff),
      tertiaryFixedDim: Color(0xff545912),
      onTertiaryFixedVariant: Color(0xffffffff),
      surfaceDim: Color(0xffc1c8c7),
      surfaceBright: Color(0xfff4fbf9),
      surfaceContainerLowest: Color(0xffffffff),
      surfaceContainerLow: Color(0xffeff5f4),
      surfaceContainer: Color(0xffe3e9e8),
      surfaceContainerHigh: Color(0xffd8dedd),
      surfaceContainerHighest: Color(0xffccd3d2),
    );
  }

  ThemeData lightMediumContrast() {
    return theme(lightMediumContrastScheme());
  }

  static ColorScheme lightHighContrastScheme() {
    return const ColorScheme(
      brightness: Brightness.light,
      primary: Color(0xff0d2a5b),
      surfaceTint: Color(0xff465d91),
      onPrimary: Color(0xffffffff),
      primaryContainer: Color(0xff2f487a),
      onPrimaryContainer: Color(0xffffffff),
      secondary: Color(0xff252c3d),
      onSecondary: Color(0xffffffff),
      secondaryContainer: Color(0xff42495b),
      onSecondaryContainer: Color(0xffffffff),
      tertiary: Color(0xff2b2f00),
      onTertiary: Color(0xffffffff),
      tertiaryContainer: Color(0xff484d05),
      onTertiaryContainer: Color(0xffffffff),
      error: Color(0xff600004),
      onError: Color(0xffffffff),
      errorContainer: Color(0xff98000a),
      onErrorContainer: Color(0xffffffff),
      surface: Color(0xfff4fbf9),
      onSurface: Color(0xff000000),
      onSurfaceVariant: Color(0xff000000),
      outline: Color(0xff292c33),
      outlineVariant: Color(0xff474951),
      shadow: Color(0xff000000),
      scrim: Color(0xff000000),
      inverseSurface: Color(0xff2b3231),
      inversePrimary: Color(0xffafc6ff),
      primaryFixed: Color(0xff2f487a),
      onPrimaryFixed: Color(0xffffffff),
      primaryFixedDim: Color(0xff163162),
      onPrimaryFixedVariant: Color(0xffffffff),
      secondaryFixed: Color(0xff42495b),
      onSecondaryFixed: Color(0xffffffff),
      secondaryFixedDim: Color(0xff2b3244),
      onSecondaryFixedVariant: Color(0xffffffff),
      tertiaryFixed: Color(0xff484d05),
      onTertiaryFixed: Color(0xffffffff),
      tertiaryFixedDim: Color(0xff323500),
      onTertiaryFixedVariant: Color(0xffffffff),
      surfaceDim: Color(0xffb3bab9),
      surfaceBright: Color(0xfff4fbf9),
      surfaceContainerLowest: Color(0xffffffff),
      surfaceContainerLow: Color(0xffecf2f1),
      surfaceContainer: Color(0xffdde4e3),
      surfaceContainerHigh: Color(0xffcfd6d5),
      surfaceContainerHighest: Color(0xffc1c8c7),
    );
  }

  ThemeData lightHighContrast() {
    return theme(lightHighContrastScheme());
  }

  static ColorScheme darkScheme() {
    return const ColorScheme(
      brightness: Brightness.dark,
      primary: Color(0xffafc6ff),
      surfaceTint: Color(0xffafc6ff),
      onPrimary: Color(0xff132f60),
      primaryContainer: Color(0xff2d4678),
      onPrimaryContainer: Color(0xffd9e2ff),
      secondary: Color(0xffbfc6dc),
      onSecondary: Color(0xff293042),
      secondaryContainer: Color(0xff3f4759),
      onSecondaryContainer: Color(0xffdbe2f9),
      tertiary: Color(0xffc6cc79),
      onTertiary: Color(0xff2f3300),
      tertiaryContainer: Color(0xff464a03),
      onTertiaryContainer: Color(0xffe3e892),
      error: Color(0xffffb4ab),
      onError: Color(0xff690005),
      errorContainer: Color(0xff93000a),
      onErrorContainer: Color(0xffffdad6),
      surface: Color(0xff0e1514),
      onSurface: Color(0xffdde4e3),
      onSurfaceVariant: Color(0xffc5c6d0),
      outline: Color(0xff8f9099),
      outlineVariant: Color(0xff44474f),
      shadow: Color(0xff000000),
      scrim: Color(0xff000000),
      inverseSurface: Color(0xffdde4e3),
      inversePrimary: Color(0xff465d91),
      primaryFixed: Color(0xffd9e2ff),
      onPrimaryFixed: Color(0xff001a43),
      primaryFixedDim: Color(0xffafc6ff),
      onPrimaryFixedVariant: Color(0xff2d4678),
      secondaryFixed: Color(0xffdbe2f9),
      onSecondaryFixed: Color(0xff141b2c),
      secondaryFixedDim: Color(0xffbfc6dc),
      onSecondaryFixedVariant: Color(0xff3f4759),
      tertiaryFixed: Color(0xffe3e892),
      onTertiaryFixed: Color(0xff1b1d00),
      tertiaryFixedDim: Color(0xffc6cc79),
      onTertiaryFixedVariant: Color(0xff464a03),
      surfaceDim: Color(0xff0e1514),
      surfaceBright: Color(0xff343a3a),
      surfaceContainerLowest: Color(0xff090f0f),
      surfaceContainerLow: Color(0xff161d1c),
      surfaceContainer: Color(0xff1a2120),
      surfaceContainerHigh: Color(0xff252b2b),
      surfaceContainerHighest: Color(0xff2f3635),
    );
  }

  ThemeData dark() {
    return theme(darkScheme());
  }

  static ColorScheme darkMediumContrastScheme() {
    return const ColorScheme(
      brightness: Brightness.dark,
      primary: Color(0xffd0dcff),
      surfaceTint: Color(0xffafc6ff),
      onPrimary: Color(0xff032355),
      primaryContainer: Color(0xff7890c7),
      onPrimaryContainer: Color(0xff000000),
      secondary: Color(0xffd5dcf3),
      onSecondary: Color(0xff1e2536),
      secondaryContainer: Color(0xff8990a5),
      onSecondaryContainer: Color(0xff000000),
      tertiary: Color(0xffdce28d),
      onTertiary: Color(0xff252800),
      tertiaryContainer: Color(0xff909649),
      onTertiaryContainer: Color(0xff000000),
      error: Color(0xffffd2cc),
      onError: Color(0xff540003),
      errorContainer: Color(0xffff5449),
      onErrorContainer: Color(0xff000000),
      surface: Color(0xff0e1514),
      onSurface: Color(0xffffffff),
      onSurfaceVariant: Color(0xffdbdce6),
      outline: Color(0xffb0b1bb),
      outlineVariant: Color(0xff8e9099),
      shadow: Color(0xff000000),
      scrim: Color(0xff000000),
      inverseSurface: Color(0xffdde4e3),
      inversePrimary: Color(0xff2e4779),
      primaryFixed: Color(0xffd9e2ff),
      onPrimaryFixed: Color(0xff00102f),
      primaryFixedDim: Color(0xffafc6ff),
      onPrimaryFixedVariant: Color(0xff1a3566),
      secondaryFixed: Color(0xffdbe2f9),
      onSecondaryFixed: Color(0xff091121),
      secondaryFixedDim: Color(0xffbfc6dc),
      onSecondaryFixedVariant: Color(0xff2f3648),
      tertiaryFixed: Color(0xffe3e892),
      onTertiaryFixed: Color(0xff111200),
      tertiaryFixedDim: Color(0xffc6cc79),
      onTertiaryFixedVariant: Color(0xff353900),
      surfaceDim: Color(0xff0e1514),
      surfaceBright: Color(0xff3f4645),
      surfaceContainerLowest: Color(0xff040808),
      surfaceContainerLow: Color(0xff181f1e),
      surfaceContainer: Color(0xff232929),
      surfaceContainerHigh: Color(0xff2d3433),
      surfaceContainerHighest: Color(0xff383f3e),
    );
  }

  ThemeData darkMediumContrast() {
    return theme(darkMediumContrastScheme());
  }

  static ColorScheme darkHighContrastScheme() {
    return const ColorScheme(
      brightness: Brightness.dark,
      primary: Color(0xffecefff),
      surfaceTint: Color(0xffafc6ff),
      onPrimary: Color(0xff000000),
      primaryContainer: Color(0xffaac2fc),
      onPrimaryContainer: Color(0xff000a23),
      secondary: Color(0xffecefff),
      onSecondary: Color(0xff000000),
      secondaryContainer: Color(0xffbbc2d8),
      onSecondaryContainer: Color(0xff040b1b),
      tertiary: Color(0xfff0f69f),
      onTertiary: Color(0xff000000),
      tertiaryContainer: Color(0xffc2c876),
      onTertiaryContainer: Color(0xff0b0c00),
      error: Color(0xffffece9),
      onError: Color(0xff000000),
      errorContainer: Color(0xffffaea4),
      onErrorContainer: Color(0xff220001),
      surface: Color(0xff0e1514),
      onSurface: Color(0xffffffff),
      onSurfaceVariant: Color(0xffffffff),
      outline: Color(0xffefeff9),
      outlineVariant: Color(0xffc1c2cc),
      shadow: Color(0xff000000),
      scrim: Color(0xff000000),
      inverseSurface: Color(0xffdde4e3),
      inversePrimary: Color(0xff2e4779),
      primaryFixed: Color(0xffd9e2ff),
      onPrimaryFixed: Color(0xff000000),
      primaryFixedDim: Color(0xffafc6ff),
      onPrimaryFixedVariant: Color(0xff00102f),
      secondaryFixed: Color(0xffdbe2f9),
      onSecondaryFixed: Color(0xff000000),
      secondaryFixedDim: Color(0xffbfc6dc),
      onSecondaryFixedVariant: Color(0xff091121),
      tertiaryFixed: Color(0xffe3e892),
      onTertiaryFixed: Color(0xff000000),
      tertiaryFixedDim: Color(0xffc6cc79),
      onTertiaryFixedVariant: Color(0xff111200),
      surfaceDim: Color(0xff0e1514),
      surfaceBright: Color(0xff4b5151),
      surfaceContainerLowest: Color(0xff000000),
      surfaceContainerLow: Color(0xff1a2120),
      surfaceContainer: Color(0xff2b3231),
      surfaceContainerHigh: Color(0xff363d3c),
      surfaceContainerHighest: Color(0xff414847),
    );
  }

  ThemeData darkHighContrast() {
    return theme(darkHighContrastScheme());
  }


  ThemeData theme(ColorScheme colorScheme) => ThemeData(
     useMaterial3: true,
     brightness: colorScheme.brightness,
     colorScheme: colorScheme,
     textTheme: textTheme.apply(
       bodyColor: colorScheme.onSurface,
       displayColor: colorScheme.onSurface,
     ),
     scaffoldBackgroundColor: colorScheme.background,
     canvasColor: colorScheme.surface,
  );

  /// Custom Color 1
  static const customColor1 = ExtendedColor(
    seed: Color(0xff0097d2),
    value: Color(0xff0097d2),
    light: ColorFamily(
      color: Color(0xff226488),
      onColor: Color(0xffffffff),
      colorContainer: Color(0xffc7e7ff),
      onColorContainer: Color(0xff004c6c),
    ),
    lightMediumContrast: ColorFamily(
      color: Color(0xff226488),
      onColor: Color(0xffffffff),
      colorContainer: Color(0xffc7e7ff),
      onColorContainer: Color(0xff004c6c),
    ),
    lightHighContrast: ColorFamily(
      color: Color(0xff226488),
      onColor: Color(0xffffffff),
      colorContainer: Color(0xffc7e7ff),
      onColorContainer: Color(0xff004c6c),
    ),
    dark: ColorFamily(
      color: Color(0xff92cef6),
      onColor: Color(0xff00344c),
      colorContainer: Color(0xff004c6c),
      onColorContainer: Color(0xffc7e7ff),
    ),
    darkMediumContrast: ColorFamily(
      color: Color(0xff92cef6),
      onColor: Color(0xff00344c),
      colorContainer: Color(0xff004c6c),
      onColorContainer: Color(0xffc7e7ff),
    ),
    darkHighContrast: ColorFamily(
      color: Color(0xff92cef6),
      onColor: Color(0xff00344c),
      colorContainer: Color(0xff004c6c),
      onColorContainer: Color(0xffc7e7ff),
    ),
  );


  List<ExtendedColor> get extendedColors => [
    customColor1,
  ];
}

class ExtendedColor {
  final Color seed, value;
  final ColorFamily light;
  final ColorFamily lightHighContrast;
  final ColorFamily lightMediumContrast;
  final ColorFamily dark;
  final ColorFamily darkHighContrast;
  final ColorFamily darkMediumContrast;

  const ExtendedColor({
    required this.seed,
    required this.value,
    required this.light,
    required this.lightHighContrast,
    required this.lightMediumContrast,
    required this.dark,
    required this.darkHighContrast,
    required this.darkMediumContrast,
  });
}

class ColorFamily {
  const ColorFamily({
    required this.color,
    required this.onColor,
    required this.colorContainer,
    required this.onColorContainer,
  });

  final Color color;
  final Color onColor;
  final Color colorContainer;
  final Color onColorContainer;
}
