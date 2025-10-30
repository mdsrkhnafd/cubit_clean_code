part of 'login_cubit.dart';

class LoginState extends Equatable {
  final UserModel? user;
  final String email;
  final String password;
  final bool isPasswordVisible;
  final PostApiStatus status;
  final String? message;
  final bool isLoggedIn;



  const LoginState({
    this.user,
    this.email = '',
    this.password = '',
    this.isPasswordVisible = false,
    this.status = PostApiStatus.initial,
    this.message,
    this.isLoggedIn = false,
  });



  LoginState copyWith({
    UserModel? user,
    String? email,
    String? password,
    bool? isPasswordVisible,
    PostApiStatus? status,
    String? message,
    bool? isLoggedIn,
  }) {
    return LoginState(
      user: user ?? this.user,
      email: email ?? this.email,
      password: password ?? this.password,
      isPasswordVisible: isPasswordVisible ?? this.isPasswordVisible,
      status: status ?? this.status,
      message: message ?? this.message,
      isLoggedIn: isLoggedIn ?? this.isLoggedIn,
    );
  }

  @override
  List<Object?> get props => [user, email, password, isPasswordVisible, status, message, isLoggedIn];
}