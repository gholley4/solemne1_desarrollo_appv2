import 'package:flutter/material.dart';

class ImageWidgetsScreen extends StatelessWidget {
  const ImageWidgetsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('')),
      body: Center(
        child: Column(
          children: [
            Image(
              image: NetworkImage(
                'https://cl.pinterest.com/pin/100979216638115853/',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
