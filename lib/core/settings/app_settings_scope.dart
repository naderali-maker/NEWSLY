import 'package:flutter/material.dart';

/// Inherited scope exposing live theme mode and locale controls across the app.
class AppSettingsScope extends InheritedWidget {
  final ThemeMode themeMode;
  final Locale locale;
  final ValueChanged<ThemeMode> onThemeModeChanged;
  final ValueChanged<Locale> onLocaleChanged;

  const AppSettingsScope({
    super.key,
    required this.themeMode,
    required this.locale,
    required this.onThemeModeChanged,
    required this.onLocaleChanged,
    required super.child,
  });

  static AppSettingsScope? maybeOf(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<AppSettingsScope>();
  }

  @override
  bool updateShouldNotify(AppSettingsScope oldWidget) {
    return themeMode != oldWidget.themeMode || locale != oldWidget.locale;
  }
}
