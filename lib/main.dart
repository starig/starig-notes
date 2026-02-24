import 'package:flutter/material.dart';
import 'package:starig_notes/app.dart';
import 'package:starig_notes/config/dependency_injection/di.dart';
import 'package:starig_notes/i18n/generated/strings.g.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  LocaleSettings.useDeviceLocale();
  configureDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return TranslationProvider(
      child: const StarigNotesApp(),
    );
  }
}
