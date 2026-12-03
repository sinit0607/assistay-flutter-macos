import 'package:flutter/material.dart';
import 'sample_theme/sample_theme_theme.dart' as t_0;

class AppThemes {
  static final ThemeData lightTheme = ThemeData(
    splashColor: Colors.transparent,
    highlightColor: Colors.transparent,
    hoverColor: Colors.transparent,
    extensions: [
      t_0.SampleThemeTheme.lightTheme,
    ],
  );

  static final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    splashColor: Colors.transparent,
    highlightColor: Colors.transparent,
    hoverColor: Colors.transparent,
    extensions: [
      t_0.SampleThemeTheme.darkTheme,
    ],
  );
}
