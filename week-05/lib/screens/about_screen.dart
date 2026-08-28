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
          'Floristería 🌸 — arreglos florales para toda ocasión, ahora con '
          'carga asíncrona vía Riverpod y favoritos migrados desde Provider.',
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
