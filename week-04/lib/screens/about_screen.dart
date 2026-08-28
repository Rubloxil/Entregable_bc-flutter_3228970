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
          'bodas, cumpleaños, aniversarios y condolencias. Marca tus '
          'arreglos favoritos para encontrarlos rápido.',
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
