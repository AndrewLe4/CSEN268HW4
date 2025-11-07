import 'package:equatable/equatable.dart';

enum AuthStatus { loggedIn, loggedOut }

class AuthState extends Equatable {
  const AuthState._({required this.status});

  const AuthState.loggedIn() : this._(status: AuthStatus.loggedIn);

  const AuthState.loggedOut() : this._(status: AuthStatus.loggedOut);

  final AuthStatus status;

  @override
  List<Object> get props => [status];
}