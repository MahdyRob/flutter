import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class Footer extends StatelessWidget {
  const Footer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      color: Theme.of(context).colorScheme.background.withOpacity(0.5),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          FaIcon(FontAwesomeIcons.facebook, size: 20),
          SizedBox(width: 20),
          FaIcon(FontAwesomeIcons.instagram, size: 20),
          SizedBox(width: 20),
          FaIcon(FontAwesomeIcons.twitter, size: 20),
          SizedBox(width: 40),
          Text('© 2024 Privé By Nahila Hedayet. All Rights Reserved.'),
        ],
      ),
    );
  }
}
