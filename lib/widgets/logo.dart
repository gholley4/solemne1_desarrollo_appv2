import 'package:flutter/material.dart';
class NationalGeoLogo extends StatelessWidget {
  final bool goHome;
  const NationalGeoLogo({super.key, this.goHome = false});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: goHome
          ? () {
              Navigator.pushNamedAndRemoveUntil(
                context,
                '/home',
                (route) => false,
              );
            }
          : null,
      child: Image.network(
        'https://i.pinimg.com/474x/d2/d8/d6/d2d8d6792e712a86387eb56d95a250fe.jpg',
        height: 36,
        fit: BoxFit.contain,
      ),
    );
  }
}
