import 'package:flutter/material.dart';
import 'package:my_cafe_app/pages/about_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        backgroundColor: Colors.brown,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Image.network(
            'https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?w=600',
            height: 220,
            fit: BoxFit.cover,
          ),
          const SizedBox(height: 16),
          const Center(
            child: Text(
              'Home Page',
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 8),
          const Center(
            child: Text(
              'Welcome to My Cafe',
              style: TextStyle(fontSize: 18, color: Colors.brown),
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Our Menu',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            children: const [
              MenuItem(
                image:
                    'https://images.unsplash.com/photo-1510707577719-ae7c14805e3a?w=400',
                name: 'Espresso',
                price: '30 EGP',
              ),
              MenuItem(
                image:
                    'https://images.unsplash.com/photo-1541167760496-1628856ab772?w=400',
                name: 'Latte',
                price: '45 EGP',
              ),
              MenuItem(
                image:
                    'https://images.unsplash.com/photo-1578985545062-69928b1d9587?w=400',
                name: 'Cake',
                price: '50 EGP',
              ),
              MenuItem(
                image:
                    'https://images.unsplash.com/photo-1564890369478-c89ca6d9cde9?w=400',
                name: 'Tea',
                price: '20 EGP',
              ),
            ],
          ),
          const SizedBox(height: 24),
          Center(
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const AboutPage()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.brown,
                foregroundColor: Colors.white,
                minimumSize: const Size(200, 50),
              ),
              child: const Text('Go to About', style: TextStyle(fontSize: 19)),
            ),
          ),
        ],
      ),
    );
  }
}

class MenuItem extends StatelessWidget {
  final String image;
  final String name;
  final String price;

  const MenuItem({
    super.key,
    required this.image,
    required this.name,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: Image.network(
              image,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return const Icon(Icons.coffee, size: 45, color: Colors.brown);
              },
            ),
          ),
          const SizedBox(height: 6),
          Text(
            name,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          Text(
            price,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 15, color: Colors.grey),
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}