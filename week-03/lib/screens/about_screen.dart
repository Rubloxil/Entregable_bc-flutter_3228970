import 'package:flutter/material.dart';

// ============================================
// SCREEN: AboutScreen (tab "Acerca de")
// ============================================
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(16),
      child: Center(
        child: Text(
          'Floristería 🌸 — vendemos arreglos florales para toda ocasión: '
          'bodas, cumpleaños, aniversarios y condolencias. Cada arreglo se '
          'prepara con flores frescas del día.',
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
