import '../../domain/entities/user.dart';

enum AuthStatus { authenticated, unauthenticated }

class AuthState {
  final AuthStatus status;
  final User? user;

  const AuthState({required this.status, this.user});
}

class AuthBloc {
  AuthState _state = const AuthState(status: AuthStatus.unauthenticated);

  AuthState get state => _state;

  void login(User user) {
    _state = AuthState(status: AuthStatus.authenticated, user: user);
  }

  void logout() {
    _state = const AuthState(status: AuthStatus.unauthenticated);
  }
}
