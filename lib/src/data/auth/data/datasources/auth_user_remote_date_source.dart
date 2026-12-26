import 'dart:convert';
import 'dart:io';

import 'package:flutter_templet/src/data/auth/data/model/profile_model.dart';
import 'package:flutter_templet/src/data/auth/data/model/user_data_model.dart';
import 'package:dio/dio.dart' as dio;

import '../../../../core/api/dio_consumer.dart';
import '../../../../core/api/end_points.dart';
import '../../../../core/error/exceptions.dart';

/// Thrown while the backend has phone sign-in switched off.
class SmsUnavailableException extends ServerException {
  const SmsUnavailableException([super.message]);
}

class AuthUserRemoteDataSource {
  final DioConsumer dioConsumer;
  AuthUserRemoteDataSource({required this.dioConsumer});

  Future<LoginResponseModel> loginAsGuest({String? deviceName}) {
    return _authenticate(EndPoints.loginGuest, _device(deviceName));
  }

  Future<void> sendOtp(String phone) async {
    await _request(
      () => dioConsumer.post(EndPoints.sendOtp, body: {'phone': phone}),
    );
  }

  Future<LoginResponseModel> verifyOtp({
    required String phone,
    required String code,
    String? deviceName,
  }) {
    return _authenticate(EndPoints.verifyOtp, {
      'phone': phone,
      'code': code,
      ..._device(deviceName),
    });
  }

  Future<String> deletAccount(String password, String email) async {
    final data = await _request(
      () => dioConsumer.delete(
        EndPoints.deleteAccount,
        body: {'password': password, 'email': email},
      ),
    );
    return data['message']?.toString() ?? 'Account deleted successfully.';
  }

  Future<String> logOut({int? deviceId}) async {
    // device_id is optional for older installs.
    final data = await _request(
      () => dioConsumer.post(
        EndPoints.logout,
        body: deviceId == null ? <String, dynamic>{} : {'device_id': deviceId},
      ),
    );
    if (data['success'] != true) {
      throw const ServerException('Logout confirmation is invalid.');
    }
    return data['message']?.toString() ?? 'Logged out successfully.';
  }

  Future<UserProfileModel> getProfile() async {
    final data = await _request(() => dioConsumer.get(EndPoints.getProfile));
    final profile = data['data'];
    if (profile is! Map<String, dynamic>) {
      throw const ServerException('Invalid profile response.');
    }
    return UserProfileModel.fromJson(profile);
  }

  Map<String, dynamic> _device(String? deviceName) => {
    'device_name': deviceName ?? (Platform.isIOS ? 'iPhone' : 'Android'),
    'platform': Platform.isIOS ? 'ios' : 'android',
  };
  Future<LoginResponseModel> _authenticate(
    String path,
    Map<String, dynamic> body,
  ) async {
    final data = await _request(() => dioConsumer.post(path, body: body));
    final session = data['data'];
    if (session is! Map<String, dynamic> || session['token'] is! String) {
      throw const ServerException('Invalid sign-in response.');
    }
    return LoginResponseModel.fromJson(session);
  }

  /// Runs a request and turns any failure into an app exception.
  Future<Map<String, dynamic>> _request(Future<dynamic> Function() call) async {
    try {
      final response = await call() as dio.Response;
      final data = _decode(response.data);
      final status = response.statusCode ?? 0;
      if (status >= 200 && status < 300) return data;
      throw _error(status, data, response.statusMessage);
    } on dio.DioException catch (e) {
      throw _error(
        e.response?.statusCode,
        _decode(e.response?.data),
        e.message,
      );
    }
  }

  Map<String, dynamic> _decode(dynamic raw) {
    try {
      final value = raw is String ? jsonDecode(raw) : raw;
      return value is Map<String, dynamic> ? value : <String, dynamic>{};
    } on FormatException {
      // For example, an HTML error page or an empty body.
      return <String, dynamic>{};
    }
  }

  Object _error(int? status, Map<String, dynamic> data, String? fallback) {
    final message = data['message']?.toString() ?? fallback ?? 'Request failed';
    if (status == 401) return const UnauthorizedException();
    if (data['code'] == 'sms_unavailable') {
      return SmsUnavailableException(message);
    }
    return ServerException(message);
  }
}
