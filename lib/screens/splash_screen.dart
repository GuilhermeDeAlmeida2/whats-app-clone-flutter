import 'package:flutter/material.dart';
import 'dart:async';
import 'contacts_list_screen.dart';
import '../config/app_theme_config.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Navega para a tela de contatos após 3 segundos
    Timer(const Duration(seconds: 3), () {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (context) => const ContactsListScreen(),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final themeConfig = AppThemeConfig.instance;
    final splashLogo = themeConfig.splashLogoConfig;
    
    return Scaffold(
      backgroundColor: themeConfig.primaryColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Logo do WhatsApp configurável
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: themeConfig.hexToColor(splashLogo['background_color'] ?? '#FFFFFF'),
                borderRadius: BorderRadius.circular(
                  (splashLogo['border_radius'] ?? 30).toDouble(),
                ),
              ),
              child: Icon(
                themeConfig.appLogoIcon,
                size: (splashLogo['size'] ?? 80).toDouble(),
                color: themeConfig.hexToColor(splashLogo['color'] ?? '#075E54'),
              ),
            ),
            const SizedBox(height: 30),
            Text(
              'WhatsApp',
              style: themeConfig.appTitleStyle.copyWith(
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'Clone',
              style: themeConfig.appSubtitleStyle.copyWith(
                color: Colors.white70,
              ),
            ),
            const SizedBox(height: 100),
            CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}


