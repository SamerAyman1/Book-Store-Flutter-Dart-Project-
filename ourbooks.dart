import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
// ignore: unused_import
import 'book_details.dart';

class Product {
  final String name;
  final double price;

  Product({required this.name, required this.price});
}

class BooksList extends StatelessWidget {
  final List<Product> products = [
    Product(name: 'Harry Potter and the Chamber of Secrets', price: 20.00),
    Product(name: 'Harry Potter and the Prisoner of Azkaban', price: 25.50),
    Product(name: 'Harry Potter and the Philosophers Stone', price: 15.75),
    Product(name: 'Harry Potter and the Goblet of Fire', price: 22.00),
    Product(name: 'Harry Potter and the Order of the Phoenix', price: 25.99),
    Product(name: 'Harry Potter and the Half-Blood Prince', price: 22.20),
    Product(name: 'Harry Potter and the Deathly Hallows', price: 30.50),
  ];

  BooksList({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('OUR BOOKS')),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          return Padding(
            padding: const EdgeInsets.all(4.0),
            child: Card(
              color:
                  index.isEven
                      ? Colors.blue[100]
                      : const Color.fromARGB(255, 255, 203, 203),
              child: ListTile(
                title: Text(product.name),
                subtitle: Text('\$${product.price.toStringAsFixed(2)}'),
                onTap: () {
                  if (index == 0) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const BookDetails(),
                      ),
                    );
                  } else {
                    print('The book has been pressed ${product.name}');
                    //
                  }
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
