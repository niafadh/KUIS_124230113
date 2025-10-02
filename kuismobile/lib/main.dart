import 'package:flutter/material.dart';
import 'login_page.dart';
import 'home_page.dart';
import 'detail_page.dart';
import 'book.dart';

void main() {
  runApp(const bookApp());
}

class bookApp extends StatelessWidget {
  const bookApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Book Store',
      theme: ThemeData(primarySwatch: Colors.teal),
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginPage(),
        '/home': (context) => const HomePage(),
      },
      onGenerateRoute: (settings) {
        if (settings.name == '/detail') {
          final book = settings.arguments as Book;
          return MaterialPageRoute(
            builder: (context) => DetailPage(book: book),
          );
        }
        return null;
      },
    );
  }
}
