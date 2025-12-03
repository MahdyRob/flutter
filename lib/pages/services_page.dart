import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:myapp/widgets/main_layout.dart';

class ServicesPage extends StatelessWidget {
  const ServicesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              'Our Services',
              style: Theme.of(context).textTheme.displayLarge,
            ),
            const SizedBox(height: 30),
            Expanded(
              child: GridView.count(
                crossAxisCount: 3,
                crossAxisSpacing: 20,
                mainAxisSpacing: 20,
                children: const <Widget>[
                  ServiceCard(
                    icon: FontAwesomeIcons.couch,
                    title: 'Interior Design',
                    description: 'Full-service interior design for residential and commercial spaces.',
                  ),
                  ServiceCard(
                    icon: FontAwesomeIcons.paintRoller,
                    title: 'Color Consultation',
                    description: 'Expert advice on color palettes to transform your space.',
                  ),
                  ServiceCard(
                    icon: FontAwesomeIcons.lightbulb,
                    title: 'Lighting Design',
                    description: 'Custom lighting solutions to enhance mood and functionality.',
                  ),
                  ServiceCard(
                    icon: FontAwesomeIcons.cartShopping,
                    title: 'Furniture Sourcing',
                    description: 'Sourcing unique and high-quality furniture to match your style.',
                  ),
                  ServiceCard(
                    icon: FontAwesomeIcons.house,
                    title: 'Home Staging',
                    description: 'Prepare your home for sale with professional staging services.',
                  ),
                   ServiceCard(
                    icon: FontAwesomeIcons.rulerCombined,
                    title: 'Space Planning',
                    description: 'Optimizing your floor plan for flow and functionality.',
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

class ServiceCard extends StatefulWidget {
  final IconData icon;
  final String title;
  final String description;

  const ServiceCard({super.key, required this.icon, required this.title, required this.description});

  @override
  ServiceCardState createState() => ServiceCardState();
}

class ServiceCardState extends State<ServiceCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: Card(
        elevation: _isHovered ? 8 : 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              FaIcon(widget.icon, size: 40, color: const Color(0xFFB76E79)),
              const SizedBox(height: 20),
              Text(widget.title, style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 10),
              Text(
                widget.description,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
