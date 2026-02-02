import 'package:flutter/material.dart';
// ignore: unused_import
import 'package:books_library/Screens/book_details.dart';
import 'buybook.dart';

class BookDetails extends StatelessWidget {
  const BookDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Book Details')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(
              'images/harry.jpg',
              height: 200,
              width: double.infinity,
              fit: BoxFit.fitHeight,
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Harry potter and the chamber of secrets',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'J.k.Rowling',
                        style: TextStyle(fontSize: 18, color: Colors.grey),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const BuyBook()),
                    );
                    print('The buy button has been pressed.');
                  },
                  child: const Text('Buy Now'),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Text('Category: fantasy', style: TextStyle(fontSize: 16)),
            const SizedBox(height: 16),
            const Text(
              'Harry returns to Hogwarts and faces a mysterious threat that threatens the students life The Chamber of Secrets is opened, and the schools small force takes over. Harry discovers secrets about his past, his powers and his archenemy Lord Voldemort.',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.favorite_border),
                  label: const Text('Add to favorites'),
                ),
                ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.shopping_cart_outlined),
                  label: const Text('Add to cart'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
