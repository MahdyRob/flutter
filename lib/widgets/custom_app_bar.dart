import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      title: Text(
        'Privé By Nahila Hedayet',
        style: Theme.of(context).textTheme.titleLarge,
      ),
      actions: <Widget>[
        TextButton(onPressed: () => context.go('/'), child: const Text('Home')),
        TextButton(onPressed: () => context.go('/services'), child: const Text('Services')),
        TextButton(onPressed: () => context.go('/portfolio'), child: const Text('Portfolio')),
        TextButton(onPressed: () => context.go('/testimonials'), child: const Text('Testimonials')),
        TextButton(onPressed: () => context.go('/about'), child: const Text('About')),
        TextButton(onPressed: () => context.go('/contact'), child: const Text('Contact')),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
