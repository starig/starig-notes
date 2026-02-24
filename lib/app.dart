import 'package:flutter/material.dart';
import 'package:starig_notes/config/theme/theme.dart';
import 'package:starig_notes/features/home/home.dart';
import 'package:starig_notes/i18n/generated/strings.g.dart';

class StarigNotesApp extends StatelessWidget {
  const StarigNotesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      locale: TranslationProvider.of(context).flutterLocale,
      title: 'Starig Notes',
      theme: darkTheme,
      home: Home(),
    );
  }
}
