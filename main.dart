import 'package:flutter/material.dart';
import 'tela_login.dart';

void main() {
  runApp(MeuApp());
}

class MeuApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CyberTask - Organizador Neon',
      theme: ThemeData(
        primaryColor: Color(0xFF00F5FF),
        colorScheme: ColorScheme.dark(
          primary: Color(0xFF00F5FF),
          secondary: Color(0xFFFF0080),
          tertiary: Color(0xFF00FF88),
          background: Color(0xFF0A0A0A),
          surface: Color(0xFF1A1A1A),
        ),
        textTheme: TextTheme(
          headlineLarge: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.w900,
            color: Colors.white,
            shadows: [Shadow(blurRadius: 10, color: Color(0xFF00F5FF))],
          ),
          headlineMedium: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w800,
            color: Colors.white,
          ),
        ),
      ),
      home: TelaLogin(),
      debugShowCheckedModeBanner: false,
    );
  }
}
