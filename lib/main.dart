import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'config/app_theme_config.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppThemeConfig.instance.loadConfig();
  runApp(const WhatsAppClone());
}

class WhatsAppClone extends StatelessWidget {
  const WhatsAppClone({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: AppThemeConfig.instance.loadConfig(),
      builder: (context, snapshot) {
        final themeConfig = AppThemeConfig.instance;
        
        return MaterialApp(
          title: 'WhatsApp Clone',
          debugShowCheckedModeBanner: false,
          theme: themeConfig.themeData,
          home: const SplashScreen(),
        );
      },
    );
  }
}


