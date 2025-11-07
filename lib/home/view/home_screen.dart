import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

// Main scaffold
class HomeScreen extends StatelessWidget {
  final Widget child;
  const HomeScreen({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final String location = GoRouterState.of(context).matchedLocation;
    final bool isProfile = location.startsWith('/profile');
    
    return Scaffold(
      appBar: AppBar(
        title: Text(isProfile ? 'Profile' : 'Books'),
      ),
      body: child,
      // Bottom navigation; three tabs
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xFFFCE4EC),
        selectedItemColor: const Color.fromARGB(255, 235, 179, 245),
        unselectedItemColor: Colors.black,
        currentIndex: _calculateSelectedIndex(context),
        onTap: (int index) {
          // Navigate to selected tab
          switch (index) {
            case 0:
              context.goNamed('byAuthor');
              break;
            case 1:
              context.goNamed('byTitle');
              break;
            case 2:
              context.goNamed('profile');
              break;
          }
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'By Author',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.title),
            label: 'By Title',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_circle),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  // Which tab highlighted
  int _calculateSelectedIndex(BuildContext context) {
    final String location = GoRouterState.of(context).matchedLocation;
    if (location.startsWith('/profile')) {
      return 2;
    }
    if (location.startsWith('/byTitle')) {
      return 1;
    }
    return 0; // default to author
  }
}