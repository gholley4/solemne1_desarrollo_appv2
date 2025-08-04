import 'package:flutter/material.dart';
import 'package:solemne1_desarrollo_appv2/widgets/logo.dart';
import 'package:solemne1_desarrollo_appv2/widgets/news_card.dart';
import 'package:solemne1_desarrollo_appv2/widgets/tab_button.dart';

class AnimalesScreen extends StatelessWidget {
  const AnimalesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      endDrawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: const [
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.yellow),
              child: Text('Menú', style: TextStyle(fontSize: 24, color: Colors.black)),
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
          IconButton(icon: const Icon(Icons.search, color: Colors.black), onPressed: () {}),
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
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 8),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  TabButton(label: 'Ciencia', route: '/ciencia'),
                  TabButton(label: 'Animales', route: '/animales'),
                  TabButton(label: 'Medio Ambiente', route: '/medioambiente'),
                  TabButton(label: 'Historia', route: '/historia'),
                ],
              ),
            ),
          ),
          SizedBox(height: 8),
          NewsCard(
            imageUrl: 'assets/images/imagen13.webp',
            category: 'Animales',
            title: 'Día Internacional del Tigre: ¿Qué tigres se han extinguido en la naturaleza y por qué?',
          ),
          NewsCard(
            imageUrl: 'assets/images/imagen14.webp',
            category: 'Animales',
            title: 'Los “superpoderes” de las orcas: 5 datos sobre el mayor depredador del océano',
          ),
          NewsCard(
            imageUrl: 'assets/images/imagen15.webp',
            category: 'Animales',
            title: '¿Todas las arañas tejen telas? Descubre qué hay de cierto en este y otros mitos populares',
          ),
        ],
      ),
    );
  }
}
