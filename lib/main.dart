import 'package:flutter/material.dart';
import 'shared/services/notification_service.dart';
import 'theme/app_theme.dart';
import 'features/splash/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await NotificationService.init();
  runApp(const ZikApp());
}

class ZikApp extends StatelessWidget {
  const ZikApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ZIK – Zdrowie Intymne Kobiet',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const SplashScreen(),
    );
  }
}
