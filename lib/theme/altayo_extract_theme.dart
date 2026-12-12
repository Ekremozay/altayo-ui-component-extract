import 'package:flutter/material.dart';

import '../tokens/altayo_tokens.dart';

class AltayoExtractTheme {
  const AltayoExtractTheme._();

  static ThemeData light() {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: AltayoColors.primary,
      primary: AltayoColors.primary,
      secondary: AltayoColors.secondary,
      error: AltayoColors.error,
      surface: AltayoColors.surface,
      brightness: Brightness.light,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AltayoColors.background,
      textTheme: Typography.material2021().black,
    );
  }
}

extension AltayoExtractContext on BuildContext {
  ThemeData get altayoTheme => Theme.of(this);
  ColorScheme get altayoColors => altayoTheme.colorScheme;
  TextTheme get altayoText => altayoTheme.textTheme;
}
