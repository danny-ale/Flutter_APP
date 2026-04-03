import 'package:flutter/material.dart';

import 'router/app_router.dart';

class UberCloneApp extends StatelessWidget {
  const UberCloneApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MoveNow',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0B1F3A)),
        scaffoldBackgroundColor: const Color(0xFFF4F6F8),
      ),
      initialRoute: AppRouter.splash,
      routes: AppRouter.routes,
    );
  }
}
