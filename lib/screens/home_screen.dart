import 'package:flutter/material.dart';
import 'package:solemne1_desarrollo_appv2/widgets/logo.dart';
import 'package:solemne1_desarrollo_appv2/widgets/news_card.dart';
import 'package:solemne1_desarrollo_appv2/widgets/section_header.dart';
import 'package:solemne1_desarrollo_appv2/widgets/tab_button.dart';


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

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
                'Menú Completamente inútil jeje',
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
          child: NationalGeoLogo(goHome: false),
        ),
        title: const SizedBox.shrink(),
        actions: [
          Builder(
            builder: (context) => IconButton(
              icon: const Icon(Icons.menu, color: Colors.black),
              onPressed: () => Scaffold.of(context).openEndDrawer(),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(vertical: 8),
            color: Colors.white,
            child: SizedBox(
              height: 40,
              
              child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: const [
                  SizedBox(width: 8),
                  TabButton(label: 'Ciencia', route: '/ciencia'),
                  TabButton(label: 'Animales', route: '/animales'),
                  TabButton(label: 'Medio Ambiente', route: '/medioambiente'),
                  TabButton(label: 'Historia', route: '/historia'),
                ],
              ),
            ),
            )
          ),
          const Divider(height: 0),
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: const [
                NewsCard(
                  imageUrl:
                      'assets/images/imagen1.webp',
                  category: 'Historia',
                  title: 'Titanic: lo que hemos aprendido (y perdido)...',
                ),
                NewsCard(
                  imageUrl:
                      'assets/images/imagen2.webp',
                  category: 'Ciencia',
                  title: '¿El superpoder secreto de la cerveza?',
                ),
                SectionHeader(title: 'Más Noticias'),
                NewsCard(
                  imageUrl:
                      'assets/images/imagen3.webp',
                  category: 'Ciencia',
                  title:
                      'Por qué volver a hablar con viejos amigos mejora tu salud...',
                  darkMode: true,
                ),
                NewsCard(
                  imageUrl:
                      'assets/images/imagen4.webp',
                  category: 'Animales',
                  title:
                      'Conoce 4 datos esenciales sobre el tití león dorado, un pequeño primate en peligro de extinción',
                  darkMode: true,
                ),
                NewsCard(
                  imageUrl:
                      'assets/images/imagen5.webp',
                  category: 'Animales',
                  title: 'Atenea y el búho: descubre el significado oculto...',
                  darkMode: true,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
