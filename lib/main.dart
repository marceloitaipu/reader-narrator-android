import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'presentation/theme/app_theme.dart';
import 'presentation/pages/reader_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Error handling
  FlutterError.onError = (FlutterErrorDetails details) {
    FlutterError.presentError(details);
    debugPrint('Flutter Error: ${details.exception}');
    debugPrint('Stack trace: ${details.stack}');
  };
  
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
