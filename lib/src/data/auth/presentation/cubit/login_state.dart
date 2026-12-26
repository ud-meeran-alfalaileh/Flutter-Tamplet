part of 'login_cubit.dart';

abstract class LoginState extends Equatable {
  const LoginState();

  @override
  List<Object?> get props => [];
}

class LoginInitial extends LoginState {}

class LoginLoading extends LoginState {}

/// The SMS code was sent to [phone].
class OtpSent extends LoginState {
  final String phone;

  const OtpSent({required this.phone});

  @override
  List<Object?> get props => [phone];
}

class LoginSuccess extends LoginState {
  final LoginResponseModel userDataModel;

  const LoginSuccess({required this.userDataModel});

  @override
  List<Object?> get props => [userDataModel];
}

class LoginError extends LoginState {
  final Failure failure;

  const LoginError({required this.failure});

  @override
  List<Object?> get props => [failure];
}
