import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:myapp/widgets/main_layout.dart';

class TestimonialsPage extends StatelessWidget {
  const TestimonialsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            Text(
              'What Our Clients Say',
              style: Theme.of(context).textTheme.displayLarge,
            ),
            const SizedBox(height: 30),
            Expanded(
              child: ListView(
                children: const <Widget>[
                  TestimonialCard(
                    quote: 'Nahila’s vision and attention to detail are unparalleled. Our home is now a sanctuary of style and comfort.',
                    clientName: 'The Smiths',
                    imageUrl: 'https://picsum.photos/seed/client1/200',
                  ),
                  TestimonialCard(
                    quote: 'Working with Privé was a dream. They took our vague ideas and turned them into a stunning reality.',
                    clientName: 'Jane Doe',
                    imageUrl: 'https://picsum.photos/seed/client2/200',
                  ),
                  TestimonialCard(
                    quote: 'The team’s professionalism and creativity exceeded all our expectations. We couldn’t be happier!',
                    clientName: 'John & Sarah',
                    imageUrl: 'https://picsum.photos/seed/client3/200',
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

class TestimonialCard extends StatelessWidget {
  final String quote;
  final String clientName;
  final String imageUrl;

  const TestimonialCard({
    super.key,
    required this.quote,
    required this.clientName,
    this.imageUrl = 'https://picsum.photos/seed/placeholder/200',
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.symmetric(vertical: 15, horizontal: 50),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(30.0),
        child: Column(
          children: <Widget>[
            CircleAvatar(
              radius: 40,
              backgroundImage: NetworkImage(imageUrl),
            ),
            const SizedBox(height: 20),
            const FaIcon(FontAwesomeIcons.quoteLeft, size: 25, color: Color(0xFFB76E79)),
            const SizedBox(height: 15),
            Text(
              quote,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 16, fontStyle: FontStyle.italic),
            ),
            const SizedBox(height: 15),
            Text(
              '- $clientName',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
