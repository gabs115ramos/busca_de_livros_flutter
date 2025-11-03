import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/book_search_provider.dart';
import 'screens/book_search_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => BookSearchProvider(),
      child: const BookSearchApp(),
    ),
  );
}

class BookSearchApp extends StatelessWidget {
  const BookSearchApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Busca de Livros',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const BookSearchScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}