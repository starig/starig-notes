import 'package:flutter/material.dart';

final darkTheme = ThemeData(
  brightness: .dark,
  iconButtonTheme: _iconButtonThemeDark,
);

final _iconButtonThemeDark = IconButtonThemeData(
  style: IconButton.styleFrom(
    enabledMouseCursor: SystemMouseCursors.click,
  ),
);
