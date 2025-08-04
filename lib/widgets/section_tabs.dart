import 'package:flutter/material.dart';
import 'package:solemne1_desarrollo_appv2/widgets/tab_button.dart';

class SectionTabs extends StatelessWidget {
  const SectionTabs({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48, // Ajusta si lo deseas
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        color: Colors.white,
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: const [
              TabButton(label: 'Animales', route: '/animales'),
              TabButton(label: 'Ciencia', route: '/ciencia'),
              TabButton(label: 'Historia', route: '/historia'),
              TabButton(label: 'Medio Ambiente', route: '/medioambiente'),
            ],
          ),
        ),
      ),
    );
  }
}
