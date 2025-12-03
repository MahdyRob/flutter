import 'package:flutter/material.dart';
import 'package:myapp/widgets/main_layout.dart';
import 'package:go_router/go_router.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      child: Stack(
        children: <Widget>[
          // Background Image
          Image.network(
            'https://picsum.photos/seed/picsum/1920/1080',
            fit: BoxFit.cover,
            height: double.infinity,
            width: double.infinity,
            alignment: Alignment.center,
          ),
          // Overlay
          Container(
            color: Colors.black.withAlpha(77),
          ),
          // Content
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Text(
                  'Prive By Nahila Hedayet',
                  style: Theme.of(context).textTheme.displayLarge?.copyWith(color: Colors.white),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                Text(
                  'Timeless Elegance, Modern Style',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(color: Colors.white),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 40),
                ElevatedButton(
                  onPressed: () => context.go('/portfolio'),
                  child: const Text('View Our Work'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
