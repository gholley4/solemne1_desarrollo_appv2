import 'package:flutter/material.dart';
import 'package:solemne1_desarrollo_appv2/widgets/logo.dart';
import 'package:solemne1_desarrollo_appv2/widgets/news_card.dart';
import 'package:solemne1_desarrollo_appv2/widgets/tab_button.dart';

class MedioAmbienteScreen extends StatelessWidget {
  const MedioAmbienteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      endDrawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: const [
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.yellow),
              child: Text(
                'Menú',
                style: TextStyle(fontSize: 24, color: Colors.black),
              ),
            ),
          ],
        ),
      ),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: NationalGeoLogo(goHome: true),
        ),
        title: const SizedBox.shrink(),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.black),
            onPressed: () {},
          ),
          Builder(
            builder: (context) => IconButton(
              icon: const Icon(Icons.menu, color: Colors.black),
              onPressed: () => Scaffold.of(context).openEndDrawer(),
            ),
          ),
        ],
      ),
      body: ListView(
        children: const [
          SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TabButton(label: 'Animales', route: '/animales'),
              TabButton(label: 'Ciencia', route: '/ciencia'),
              TabButton(label: 'Historia', route: '/historia'),
              TabButton(label: 'Medio Ambiente', route: '/medioambiente'),
            ],
          ),

          SizedBox(height: 12),

          NewsCard(
            imageUrl: 'assets/images/imagen10.webp',
            category: 'Medio Ambiente',
            title: '¿Qué es un terremoto?',
          ),

          NewsCard(
            imageUrl: 'assets/images/imagen11.webp',
            category: 'Medio Ambiente',
            title: 'Un ecosistema que resiste a los tsunamis: ¿Por qué está desapareciendo?',
          ),

          NewsCard(
            imageUrl: 'assets/images/imagen12.webp',
            category: 'Medio Ambiente',
            title: 'Misterio en Australia: por qué los famosos lagos rosados están desapareciendo',
          ),
          NewsCard(
            imageUrl: 'assets/images/imagen9.webp',
            category: 'Medio Ambiente',
            title: 'Cuáles son las regiones del planeta más propensas a tsunamis',
          ),
        ],
      ),
    );
  }
}
