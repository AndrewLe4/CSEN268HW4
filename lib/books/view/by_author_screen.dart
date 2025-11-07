import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ByAuthorScreen extends StatelessWidget {
  const ByAuthorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Padding(
          padding: EdgeInsets.all(8.0),
          child: Text('Sorted by Author'),
        ),
        // List of books sorted by author
        Expanded(
          child: ListView.builder(
            itemCount: 4,
            itemBuilder: (context, index) {
              return Card(
                child: ListTile(
                  title: const Text('Da Vinci Code'),
                  subtitle: const Text('Dan Brown'),
                  onTap: () => context.goNamed('byAuthorDetail'),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}