import 'package:flutter_templet/injection_container.dart' as di;
import 'package:flutter_templet/src/core/error/failures.dart';
import 'package:flutter_templet/src/core/utils/app_strings.dart';
import 'package:flutter_templet/src/data/auth/data/model/user_data_model.dart';
import 'package:flutter_templet/src/data/auth/data/repositories/user_auth_repository_impl.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  final AuthUserRepository repository;
  LoginCubit(this.repository) : super(LoginInitial());

  static LoginCubit get(BuildContext context) => BlocProvider.of(context);

  Future<void> continueAsGuest() => _run(repository.loginAsGuest, _saveSession);

  Future<void> sendCode(String phone) => _run(
    () => repository.sendOtp(phone),
    (_) async => emit(OtpSent(phone: phone)),
  );

  Future<void> verifyCode({required String phone, required String code}) =>
      _run(() => repository.verifyOtp(phone: phone, code: code), _saveSession);

  Future<void> _saveSession(LoginResponseModel session) async {
    final prefs = di.sl<SharedPreferences>();
    await prefs.setString(AppStrings.token, session.token);
    await prefs.setBool(AppStrings.isGuest, session.customer.isGuest);
    emit(LoginSuccess(userDataModel: session));
  }

  /// Shows loading, runs the request and ignores repeated taps.
  Future<void> _run<T>(
    Future<Either<Failure, T>> Function() request,
    Future<void> Function(T value) onSuccess,
  ) async {
    if (state is LoginLoading) return;
    emit(LoginLoading());

    try {
      final result = await request();
      await result.fold<Future<void>>(
        (failure) async => emit(LoginError(failure: failure)),
        onSuccess,
      );
    } catch (error, stackTrace) {
      // Stops the spinner from staying on screen after an unexpected error.
      addError(error, stackTrace);
      emit(LoginError(failure: ServerFailure()));
    }
  }
}
