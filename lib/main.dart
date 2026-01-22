import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'presentation/theme/app_theme.dart';
import 'presentation/pages/reader_page.dart';

void main() {
  runApp(
    const ProviderScope(
      child: ReaderNarratorApp(),
    ),
  );
}

/// Main app widget
class ReaderNarratorApp extends StatelessWidget {
  const ReaderNarratorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Leitor & Narrador',
      theme: AppTheme.lightTheme(),
      darkTheme: AppTheme.darkTheme(),
      themeMode: ThemeMode.system,
      home: const ReaderPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}
