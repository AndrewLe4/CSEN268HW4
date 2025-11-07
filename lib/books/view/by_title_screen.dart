import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ByTitleScreen extends StatelessWidget {
  const ByTitleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Padding(
          padding: EdgeInsets.all(8.0),
          child: Text('Sorted by Title'),
        ),
        // List of books sorted by title
        Expanded(
          child: ListView.builder(
            itemCount: 4,
            itemBuilder: (context, index) {
              return Card(
                child: ListTile(
                  title: const Text('Da Vinci Code'),
                  subtitle: const Text('Dan Brown'),
                  onTap: () => context.goNamed('byTitleDetail'),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}