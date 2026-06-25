import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:task_apk/core/constants/humaniod_theme.dart';

import 'features/dashboard/presentation/screens/humanoid_dashboard_screen.dart';

void main() {
  runApp(const ProviderScope(child: HumanoidApp()));
}

class HumanoidApp extends StatelessWidget {
  const HumanoidApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mypcot Dashboard',
      debugShowCheckedModeBanner: false,
      theme: HumanoidTheme.light(),
      home: const HumanoidDashboardScreen(),
    );
  }
}
