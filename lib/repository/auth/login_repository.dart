import 'package:cubit_clean_code/data/exceptions/app_exceptions.dart';
import 'package:flutter/material.dart';
import '../../data/network/network_services_api.dart';
import '../../res/app_url.dart';

class LoginRepository {
  final NetworkServicesApi _api = NetworkServicesApi();

  Future<dynamic> loginApiService(dynamic data) async {
    try {
      dynamic response = await _api.postApiService(AppUrl.loginEndPoint, data);

      return response;
    } catch (e) {
      rethrow;
    }
  }

  Future<dynamic> logoutApiService(dynamic data) async {
    try {
      dynamic response = await _api.postApiService(AppUrl.logoutEndPoint , data);

      return response;
    } catch (e) {
      rethrow;
    }
  }

  Future<dynamic> checkLoginApiService() async {
    try {
      final response = await _api.getApiService(AppUrl.checkLoginEndPoint);

      // 🧠 Check and log response data
      if (response != null) {
        debugPrint("✅ checkLoginApiService → Response: $response");
      } else {
        debugPrint("⚠️ checkLoginApiService → No response or null data received");
      }

      return response;
    } on AppException catch (e) {
      debugPrint("❌ checkLoginApiService → Error: $e");
      rethrow;
    }
  }

}
