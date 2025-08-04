import 'package:flutter/material.dart';
import 'package:solemne1_desarrollo_appv2/widgets/logo.dart';
import 'package:solemne1_desarrollo_appv2/widgets/news_card.dart';
import 'package:solemne1_desarrollo_appv2/widgets/tab_button.dart';

class CienciaScreen extends StatelessWidget {
  const CienciaScreen({super.key});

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
          child: NationalGeoLogo(goHome: true), // Para volver al home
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
      body: ListView(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            color: Colors.white,
            child: const SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children:[
                  TabButton(label: 'Ciencia', route: '/ciencia'),
                  TabButton(label: 'Animales', route: '/animales'),
                  TabButton(label: 'Medio Ambiente', route: '/medioambiente'),
                  TabButton(label: 'Historia', route: '/historia'),
                ],
              ),
            ),
          ),

          const Divider(height: 0), 
          const SizedBox(height: 12),

          const NewsCard(
            imageUrl:
                'assets/images/imagen6.webp',
            category: 'Viajes',
            title:
                'Silencio en extinción: los últimos lugares del planeta que aún conservan su paisaje sonoro natural',
          ),

          const NewsCard(
            imageUrl:
                'assets/images/imagen2.webp',
            category: 'Ciencia',
            title:
                '¿El superpoder secreto de la cerveza? Estos son los beneficios del lúpulo para la salud',
          ),

          const NewsCard(
            imageUrl:
                'assets/images/imagen7.webp',
            category: 'Ciencia',
            title:
                'Tsunami tras el terremoto en Rusia: qué dicen los expertos sobre el riesgo sísmico en el Pacífico',
          ),

          const NewsCard(
            imageUrl:
                'assets/images/imagen3.webp',
            category: 'Ciencia',
            title:
                'Por qué volver a hablar con viejos amigos mejora tu salud (y cómo lograrlo), según la ciencia',
          ),

          const NewsCard(
            imageUrl:
                'assets/images/imagen8.webp',
            category: 'Espacio',
            title:
                'La mejor ventana para ver Plutón en todo el año se está cerrando',
          ),
        ],
      ),
    );
  }
}
