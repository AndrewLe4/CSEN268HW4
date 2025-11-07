import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gorouter_example/auth/bloc/auth_event.dart';
import 'package:gorouter_example/auth/bloc/auth_state.dart';

// authentication state management
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc() : super(const AuthState.loggedOut()) {
    // login requests
    on<LoginRequested>((event, emit) {
      emit(const AuthState.loggedIn());
    });

    // logout requests
    on<LogoutRequested>((event, emit) {
      emit(const AuthState.loggedOut());
    });
  }
}