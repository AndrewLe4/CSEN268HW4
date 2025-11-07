import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:gorouter_example/auth/bloc/auth_bloc.dart';
import 'package:gorouter_example/auth/bloc/auth_state.dart';
import 'package:gorouter_example/books/view/by_author_screen.dart';
import 'package:gorouter_example/books/view/by_title_screen.dart';
import 'package:gorouter_example/books/view/book_detail_screen.dart';
import 'package:gorouter_example/home/view/home_screen.dart';
import 'package:gorouter_example/login/view/login_screen.dart';
import 'package:gorouter_example/profile/view/profile_screen.dart';

// Navigator keys
final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _shellNavigatorKey = GlobalKey<NavigatorState>();

class AppRouter {
  final AuthBloc authBloc;
  late final GoRouter router;

  AppRouter(this.authBloc) {
    router = GoRouter(
      navigatorKey: _rootNavigatorKey,
      refreshListenable: GoRouterRefreshStream(authBloc.stream),
      initialLocation: '/login',
      routes: [
        // Starting login route
        GoRoute(
          name: 'login',
          path: '/login',
          builder: (context, state) => const LoginScreen(),
        ),
        // Wrapping all authenticated screens
        ShellRoute(
          navigatorKey: _shellNavigatorKey,
          builder: (context, state, child) {
            return HomeScreen(child: child);
          },
          routes: [
            // Sorting by author
            GoRoute(
              name: 'byAuthor',
              path: '/',
              builder: (context, state) => const ByAuthorScreen(),
              routes: [
                GoRoute(
                  name: 'byAuthorDetail',
                  path: 'detail',
                  parentNavigatorKey: _rootNavigatorKey, // full screen modal
                  builder: (context, state) => const BookDetailScreen(),
                ),
              ],
            ),
            // Sorting by title
            GoRoute(
              name: 'byTitle',
              path: '/byTitle',
              builder: (context, state) => const ByTitleScreen(),
              routes: [
                GoRoute(
                  name: 'byTitleDetail',
                  path: 'detail',
                  parentNavigatorKey: _rootNavigatorKey, // full screen modal
                  builder: (context, state) => const BookDetailScreen(),
                ),
              ],
            ),
            // User profile
            GoRoute(
              name: 'profile',
              path: '/profile',
              builder: (context, state) => const ProfileScreen(),
            ),
          ],
        ),
      ],
      // auth redirects
      redirect: (context, state) {
        final bool loggedIn = authBloc.state.status == AuthStatus.loggedIn;
        final bool loggingIn = state.matchedLocation == '/login';

        if (!loggedIn && !loggingIn) {
          return '/login';
        }

        if (loggedIn && loggingIn) {
          return '/';
        }

        return null;
      },
    );
  }
}

// Refresh router from auth state change
class GoRouterRefreshStream extends ChangeNotifier {
  GoRouterRefreshStream(Stream<dynamic> stream) {
    notifyListeners();
    _subscription = stream.asBroadcastStream().listen(
          (dynamic _) => notifyListeners(),
        );
  }

  late final StreamSubscription<dynamic> _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}