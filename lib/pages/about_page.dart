import 'package:flutter/material.dart';
import 'package:myapp/widgets/main_layout.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            // Left Column: Image
            Expanded(
              flex: 2,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12.0),
                child: Image.network(
                  'https://picsum.photos/seed/about/800/1200',
                  fit: BoxFit.cover,
                  height: 600,
                ),
              ),
            ),
            const SizedBox(width: 32.0),
            // Right Column: Text Content
            Expanded(
              flex: 3,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    'About Nahila Hedayet',
                    style: Theme.of(context).textTheme.displayLarge,
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Nahila Hedayet is a visionary interior designer renowned for her ability to blend timeless elegance with modern sensibilities. With over 15 years of experience, Nahila has cultivated a signature style that is both luxurious and livable, creating spaces that are as beautiful as they are functional. Her philosophy centers on the belief that a well-designed space can elevate the human experience, and she works closely with each client to bring their unique vision to life.',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 16, height: 1.5),
                  ),
                  const SizedBox(height: 30),
                  Text(
                    'Accolades & Awards',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 15),
                  const ListTile(
                    leading: Icon(Icons.star, color: Color(0xFFB76E79)),
                    title: Text('Interior Designer of the Year - 2023'),
                  ),
                  const ListTile(
                    leading: Icon(Icons.star, color: Color(0xFFB76E79)),
                    title: Text('Excellence in Luxury Design Award - 2022'),
                  ),
                  const ListTile(
                    leading: Icon(Icons.star, color: Color(0xFFB76E79)),
                    title: Text('Best of Residential Design - 2020'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
