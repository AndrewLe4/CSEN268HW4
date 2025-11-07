import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gorouter_example/auth/bloc/auth_bloc.dart';
import 'package:gorouter_example/auth/bloc/auth_event.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ElevatedButton(
        onPressed: () {
          // Dispatch the logout event. The router redirect will handle the rest.
          context.read<AuthBloc>().add(LogoutRequested());
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.purple,
        ),
        child: const Text(
          'Logout',
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}