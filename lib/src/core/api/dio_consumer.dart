// import 'package:flutter/foundation.dart';
import 'package:flutter_templet/injection_container.dart' as di;
import 'package:flutter_templet/src/core/api/status_code.dart';
import 'package:flutter_templet/src/core/error/exceptions.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import 'api_consumer.dart';
import 'app_interceptors.dart';
import 'end_points.dart';

class DioConsumer implements ApiConsumer {
  final Dio client;

  DioConsumer({required this.client}) {
    client.options
      ..baseUrl = EndPoints.baseUrl
      ..responseType = ResponseType.plain
      ..followRedirects = false
      ..receiveDataWhenStatusError = true
      ..headers = {'Accept': 'application/json'}
      ..validateStatus = (status) {
        return status != null && status < StatusCode.internalServerError;
      };

    client.interceptors.add(di.sl<AppIntercepters>());

    if (kDebugMode) {
      client.interceptors.add(
        LogInterceptor(
          requestHeader: false,
          requestBody: true,
          responseBody: true,
        ),
      );
    }
  }

  @override
  Future get(String path, {Map<String, dynamic>? queryParameters}) async {
    try {
      return await client.get(path, queryParameters: queryParameters);
    } on DioException catch (error) {
      _handleDioError(error);
    }
  }

  @override
  Future<dynamic> post(
    String path, {
    dynamic body,
    Map<String, dynamic>? queryParameters,
    bool formDataIsEnabled = false,
  }) async {
    try {
      return await client.post(
        path,
        queryParameters: queryParameters,
        data: body,
      );
    } on DioException catch (error) {
      _handleDioError(error);
    }
  }

  @override
  Future put(
    String path, {
    dynamic body,
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      return await client.put(
        path,
        queryParameters: queryParameters,
        data: body,
      );
    } on DioException catch (error) {
      _handleDioError(error);
    }
  }

  @override
  Future patch(
    String path, {
    dynamic body,
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      return await client.patch(
        path,
        queryParameters: queryParameters,
        data: body,
      );
    } on DioException catch (error) {
      _handleDioError(error);
    }
  }

  @override
  Future delete(
    String path, {
    dynamic body,
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      return await client.delete(
        path,
        queryParameters: queryParameters,
        data: body,
      );
    } on DioException catch (error) {
      _handleDioError(error);
    }
  }

  Never _handleDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        throw const FetchDataException();

      case DioExceptionType.badResponse:
        switch (error.response?.statusCode) {
          case StatusCode.badRequest:
            throw const BadRequestException();
          case StatusCode.unauthorized:
          case StatusCode.forbidden:
            throw const UnauthorizedException();
          case StatusCode.notFound:
            throw const NotFoundException();
          case StatusCode.confilct:
            throw const ConflictException();
          case StatusCode.internalServerError:
            throw const InternalServerErrorException();
        }
        break;

      case DioExceptionType.cancel:
        break;

      case DioExceptionType.badCertificate:
      case DioExceptionType.connectionError:
      case DioExceptionType.unknown:
        throw const NoInternetConnectionException();
      case DioExceptionType.transformTimeout:
        throw UnimplementedError();
    }

    throw const FetchDataException();
  }
}
