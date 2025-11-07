import 'package:flutter/material.dart';

// Basic book detail screen. No info.
class BookDetailScreen extends StatelessWidget {
  const BookDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Book'),
      ),
      body: const Center(
        child: Text('Details about the book.'),
      ),
    );
  }
}