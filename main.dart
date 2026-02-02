import 'package:flutter/material.dart';
// ignore: unused_import
import 'Screens/OrderConfirmation.dart';
import 'Screens/ourbooks.dart';
// ignore: unused_import
import 'Screens/buybook.dart';
// ignore: unused_import
import 'package:books_library/Screens/book_details.dart';
import 'package:url_launcher/url_launcher.dart';

final GlobalKey<NavigatorState> _navigatorKey = GlobalKey<NavigatorState>();

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  _launchWhatsApp() async {
    const phoneNumber = '+201091971580';
    final url = 'whatsapp://send?phone=$phoneNumber';
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url));
    } else {
      print('Could not launch WhatsApp.');
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: _navigatorKey,
      home: Stack(
        children: [
          Image.asset(
            'images/books.jpg',
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
          ),
          Scaffold(
            backgroundColor: Colors.transparent,
            appBar: AppBar(
              title: const Text(
                'BOOK STORE',
                style: TextStyle(color: Colors.white),
              ),
              centerTitle: true,
              backgroundColor: Colors.transparent,
              elevation: 0,
            ),
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      _navigatorKey.currentState?.push(
                        MaterialPageRoute(builder: (context) => BooksList()),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 33, 177, 243),
                    ),
                    child: const Text(
                      "OUR BOOKS!",
                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 5),
                  Container(
                    padding: const EdgeInsets.all(10),
                    color: const Color.fromARGB(
                      255,
                      33,
                      177,
                      243,
                    ).withOpacity(0.8),
                    child: const Text(
                      'Find your joy between the pages!',
                      style: TextStyle(fontSize: 20, color: Colors.white),
                    ),
                  ),
                  const SizedBox(height: 20),
                  TextButton(
                    onPressed: _launchWhatsApp,
                    child: const Text(
                      'Contact Us',
                      style: TextStyle(
                        fontSize: 16,
                        color: Color.fromARGB(255, 0, 0, 0),
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      debugShowCheckedModeBanner: false,
    );
  }
}
