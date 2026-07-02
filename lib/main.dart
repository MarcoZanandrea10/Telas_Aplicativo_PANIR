import 'package:flutter/material.dart';

import 'core/app_theme.dart';
import 'pages/home_page.dart';

void main() {
  runApp(const PanpirApp());
}

class PanpirApp extends StatelessWidget {
  const PanpirApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PANPIR',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.theme,
      home: const HomePage(),
    );
  }
}