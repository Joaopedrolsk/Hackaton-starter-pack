import 'package:flutter/material.dart';

import '../features/home/home_page.dart';
import 'app_router.dart';
import 'app_theme.dart';

class HackathonStarterApp extends StatelessWidget {
  const HackathonStarterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hackathon Starter',
      theme: AppTheme.light,
      initialRoute: AppRouter.home,
      routes: {
        AppRouter.home: (_) => const HomePage(),
      },
    );
  }
}
