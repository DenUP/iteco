import 'dart:async';
import 'package:flutter/material.dart';
import 'onboarding_page.dart';

class SplashPage extends StatefulWidget {
  @override
  _SplashPageState createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    // Имитация загрузки: через 1.2 секунды переходим на онбординг
    Timer(const Duration(milliseconds: 1200), () {
      Navigator.of(
        context,
      ).pushReplacement(MaterialPageRoute(builder: (_) => OnboardingPage()));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            // Логотип — заменить на ваш Asset или SVG
            Icon(
              Icons.local_shipping,
              size: 96,
              color: Theme.of(context).primaryColor,
            ),
            const SizedBox(height: 16),
            Text(
              'ИТЕКО',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              'НАШИ СОТРУДНИКИ — НАША ЦЕННОСТЬ',
              style: TextStyle(fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }
}
