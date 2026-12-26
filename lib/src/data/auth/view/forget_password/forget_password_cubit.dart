// import 'package:equatable/equatable.dart';
// import 'package:flutter/widgets.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_templet/src/data/auth/data/repositories/user_auth_repository_impl.dart';

// import '../../../../core/error/failures.dart';

// part 'forget_password_state.dart';

// class ForgetPasswordCubit extends Cubit<ForgetPasswordState> {
//   AuthUserRepository authUserUseCase;
//   ForgetPasswordCubit(this.authUserUseCase) : super(ForgetPasswordInitial());

//   static ForgetPasswordCubit get(BuildContext context) =>
//       BlocProvider.of(context);
//   //! ForgetPassword
//   GlobalKey<FormState> formForgetPassword = GlobalKey();
//   TextEditingController emailController = TextEditingController();

//   Future<void> sendEmail() async {
//     if (formForgetPassword.currentState?.validate() != true) {
//       emit(
//         ForgetPasswordError(
//           message: 'Please fill all required fields correctly.',
//         ),
//       );
//       return;
//     }

//     emit(ForgetPasswordLoading());
//     final login = await authUserUseCase.forgetPassword(
//       emailController.text.trim(),
//     );

//     login.fold(
//       (failure) {
//         final mess = _mapFailureToMessage(failure);
//         emit(ForgetPasswordError(message: mess));
//       },
//       (success) async {
//         emit(ForgetPasswordSuccess());
//       },
//     );
//   }

//   String _mapFailureToMessage(Failure failure) {
//     switch (failure.runtimeType) {
//       case ServerFailure _:
//         return 'pleace check password or phone ';
//       case OfflineFailure _:
//         return '';
//       default:
//         return "Unexpected Error , Please try again later .";
//     }
//   }
// }
