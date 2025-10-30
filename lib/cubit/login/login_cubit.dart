import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/exceptions/app_exceptions.dart';
import '../../data/response/enums.dart';
import '../../models/user/user_model.dart';
import '../../repository/auth/login_repository.dart';
import '../../services/app_storage/app_storage.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  final LoginRepository _repository;

  LoginCubit(this._repository) : super(const LoginState());

  void updateEmail(String email) {
    emit(state.copyWith(email: email));
  }

  void updatePassword(String password) {
    emit(state.copyWith(password: password));
  }

  void togglePasswordVisibility() {
    // 👇 emit new state but only visibility changed
    emit(state.copyWith(isPasswordVisible: !state.isPasswordVisible));
  }

  Future<void> login() async {
    emit(state.copyWith(status: PostApiStatus.loading));

    try {
      final response = await _repository.loginApiService({
        'email': state.email,
        'password': state.password,
      });

      print(response['message']);

      if (response != null && response['success'] == true) {
        final token = response['token'];
        final email = response['user']['email'];

        // final prefs = await SharedPreferences.getInstance();
        // await prefs.setString('token', token);
        // await prefs.setString('email', email);
        // Create storage
        // final storage = FlutterSecureStorage();
        // // Write value
        // await storage.write(key: 'token', value: token);
        // await storage.write(key: 'email', value: email);

        await AppStorage.setItem('token', token);
        await AppStorage.setItem('email', email);

        emit(state.copyWith(
            status: PostApiStatus.completed,
            message: response['message'] ?? 'Login successful',
            isLoggedIn: true,
        ));
      } else {
        emit(
          state.copyWith(
            status: PostApiStatus.error,
            message: response['message'] ?? 'Invalid credentials',
            isLoggedIn: false,
          ),
        );
      }


    } on AppException catch (e) {
      emit(
        state.copyWith(
          status: PostApiStatus.error,
          message: e.toString(),
          // isLoggedIn: false,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: PostApiStatus.error,
          message: "Something went wrong",
          isLoggedIn: false,
        ),
      );
    }
  }

  Future<void> logout() async {
    // emit(state.copyWith(loginStatus: Status.loading));

    try {
      // final prefs = await SharedPreferences.getInstance();
      // Create storage
      //final storage = FlutterSecureStorage();
      final response = await _repository.logoutApiService({});

      if (response['success'] == true) {

        // Clear local storage
        // await prefs.clear();
        // Delete all
        //await storage.deleteAll();

        await AppStorage.clear();

        emit(
          state.copyWith(
            status: PostApiStatus.completed,
            message: response['message'] ?? 'Logged out successfully',
          ),
        );
      }
    } on AppException catch (e) {
      emit(state.copyWith(status: PostApiStatus.error, message: e.toString()));
    } catch (e) {
      emit(
        state.copyWith(
          status: PostApiStatus.error,
          message: "Something went wrong",
        ),
      );
    }
  }

  void resetStatus() {
    emit(state.copyWith(status: PostApiStatus.initial, message: null));
  }

  Future<void> checkLoginStatus() async {
    emit(state.copyWith(status: PostApiStatus.loading));

    try {
      final response = await _repository.checkLoginApiService();

      if (response != null && response['success'] == true && response['user'] != null) {
        final user = UserModel.fromJson(response['user']);
        debugPrint("✅ User data found: ${response['user']}");

        emit(state.copyWith(
          status: PostApiStatus.completed,
          user: user,
          message: response['message'] ?? 'User fetched successfully',
        ));
      } else {
        debugPrint("⚠️ No user data found in response: $response");

        emit(state.copyWith(
          status: PostApiStatus.error,
          message: response?['message'] ?? 'No user data available',
        ));
      }
    } on UnauthorisedException catch (e) {
      debugPrint("❌ AppException: ${e.toString()}");
      emit(state.copyWith(
        status: PostApiStatus.error,
        message: e.toString(),
      ));
    } catch (e) {
      // 🧠 Print real error and display it on screen
      debugPrint("❌ Exception while fetching user: $e");
      emit(state.copyWith(
        status: PostApiStatus.error,
        message: e.toString(), // ✅ Show the exact backend message (like Unauthorized)
      ));
    }
  }
}
