import 'dart:developer';

import 'package:flutter_templet/injection_container.dart' as di;
import 'package:flutter_templet/src/core/utils/app_strings.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppIntercepters extends Interceptor {
  @override
  Future<void> onRequest(options, handler) async {
    final prefs = di.sl<SharedPreferences>();
    // Match SplashScreen's legacy fallback if both old session keys exist.
    final token = prefs.getString(AppStrings.token);
    final locale = prefs.getString(AppStrings.locale) ?? "en";
    options.headers['X-Language'] = locale;
    // Never log bearer tokens or reuse a header from a previous session.
    options.headers.remove('Authorization');
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    log("Token $token");
    return handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    // debugPrint(
    //   'RESPONSE[${response.statusCode}] => PATH: ${response.requestOptions.path}',
    // );
    super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    // debugPrint(
    //   'ERROR[${err.response?.statusCode}] => PATH: ${err.requestOptions.path}',
    // );
    super.onError(err, handler);
  }
}
