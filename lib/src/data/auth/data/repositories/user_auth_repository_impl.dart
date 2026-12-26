import 'package:dartz/dartz.dart';
import 'package:flutter_templet/src/core/error/exceptions.dart';
import 'package:flutter_templet/src/data/auth/data/datasources/auth_user_remote_date_source.dart';
import 'package:flutter_templet/src/data/auth/data/model/profile_model.dart';
import 'package:flutter_templet/src/data/auth/data/model/user_data_model.dart';

import '../../../../core/api/netwok_info.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/utils/constants.dart';

/// Phone sign-in is switched off on the server.
class SmsUnavailableFailure extends ServerFailure {}

class NoInternetFailure extends ServerFailure {}

class AuthUserRepository {
  AuthUserRemoteDataSource dataSource;
  final NetworkInfo networkInfo;

  AuthUserRepository({required this.dataSource, required this.networkInfo});

  Future<Either<Failure, LoginResponseModel>> loginAsGuest() =>
      _guard(() => dataSource.loginAsGuest());

  Future<Either<Failure, Unit>> sendOtp(String phone) => _guard(() async {
    await dataSource.sendOtp(phone);
    return unit;
  });

  Future<Either<Failure, LoginResponseModel>> verifyOtp({
    required String phone,
    required String code,
  }) => _guard(() => dataSource.verifyOtp(phone: phone, code: code));

  Future<Either<Failure, UserProfileModel>> getProfile() =>
      _guard(() => dataSource.getProfile());

  Future<Either<Failure, String>> logOut({int? deviceId}) =>
      _guard(() => dataSource.logOut(deviceId: deviceId));

  Future<Either<Failure, String>> deletMyAccount(
    String password,
    String email,
  ) => _guard(() => dataSource.deletAccount(password, email));

  Future<Either<Failure, T>> _guard<T>(Future<T> Function() action) async {
    if (!await networkInfo.isConnected) {
      Constants.showToast(
        msg: const NoInternetConnectionException().toString(),
      );
      return left(NoInternetFailure());
    }

    try {
      return right(await action());
    } on UnauthorizedException {
      return left(UnauthorizedFailure());
    } on SmsUnavailableException {
      return left(SmsUnavailableFailure());
    } on ServerException {
      return left(ServerFailure());
    }
  }
}
