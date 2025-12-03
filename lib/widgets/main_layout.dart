import 'package:flutter/material.dart';
import 'package:myapp/widgets/custom_app_bar.dart';
import 'package:myapp/widgets/footer.dart';

class MainLayout extends StatelessWidget {
  final Widget child;

  const MainLayout({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(),
      body: child,
      bottomNavigationBar: const Footer(),
    );
  }
}
