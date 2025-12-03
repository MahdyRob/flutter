import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:myapp/widgets/main_layout.dart';

class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            // Left Column: Contact Info
            Expanded(
              flex: 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text('Get in Touch', style: Theme.of(context).textTheme.displayLarge),
                  const SizedBox(height: 30),
                  const ContactDetail(icon: FontAwesomeIcons.locationDot, text: '123 Design Avenue, Suite 100, New York, NY 10001'),
                  const SizedBox(height: 20),
                  const ContactDetail(icon: FontAwesomeIcons.phoneFlip, text: '+1 (234) 567-890'),
                  const SizedBox(height: 20),
                  const ContactDetail(icon: FontAwesomeIcons.envelope, text: 'contact@prive.com'),
                ],
              ),
            ),
            const SizedBox(width: 32.0),
            // Right Column: Contact Form
            Expanded(
              flex: 3,
              child: Card(
                elevation: 4,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.all(32.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text('Send Us a Message', style: Theme.of(context).textTheme.titleLarge),
                      const SizedBox(height: 20),
                      const TextField(
                        decoration: InputDecoration(labelText: 'Your Name', border: OutlineInputBorder()),
                      ),
                      const SizedBox(height: 20),
                      const TextField(
                        decoration: InputDecoration(labelText: 'Your Email', border: OutlineInputBorder()),
                      ),
                      const SizedBox(height: 20),
                      const TextField(
                        decoration: InputDecoration(labelText: 'Your Message', border: OutlineInputBorder()),
                        maxLines: 5,
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton(onPressed: () {}, child: const Text('Submit')),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ContactDetail extends StatelessWidget {
  final IconData icon;
  final String text;

  const ContactDetail({super.key, required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        FaIcon(icon, size: 20, color: const Color(0xFFB76E79)),
        const SizedBox(width: 15),
        Expanded(child: Text(text, style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 16))),
      ],
    );
  }
}
