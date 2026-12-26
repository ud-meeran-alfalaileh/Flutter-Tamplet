import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_templet/src/config/localization/language/languages.dart';
import 'package:flutter_templet/src/config/sizes/sizes.dart';
import 'package:flutter_templet/src/core/utils/app_colors.dart';
import 'package:flutter_templet/src/core/utils/app_strings.dart';
import 'package:flutter_templet/src/core/utils/constants.dart';
import 'package:flutter_templet/src/core/utils/extension_navigator.dart';
import 'package:flutter_templet/src/data/auth/data/repositories/user_auth_repository_impl.dart';
import 'package:flutter_templet/src/data/auth/presentation/cubit/login_cubit.dart';
import 'package:flutter_templet/src/view/main/main_page.dart';
import 'package:material_ui/material_ui.dart';

class MainAuthPage extends StatefulWidget {
  const MainAuthPage({super.key, required this.isGuest});
  final bool isGuest;

  @override
  State<MainAuthPage> createState() => _MainAuthPageState();
}

class _MainAuthPageState extends State<MainAuthPage> {
  Languages get loc => Languages.of(context)!;

  // Height of the cream section at the bottom of the design.
  static const double _formHeight = 343;

  final TextEditingController _phone = TextEditingController();
  final TextEditingController _code = TextEditingController();

  /// Set once the SMS is sent. The form then asks for the code.
  String? _codePhone;

  @override
  void dispose() {
    _phone.dispose();
    _code.dispose();
    super.dispose();
  }

  /// Jordanian mobile number without +962, or null if it isn't valid.
  String? get _validPhone {
    final number = _phone.text.replaceAll(' ', '');
    final local = number.startsWith('0') ? number.substring(1) : number;
    return RegExp(r'^7[789]\d{7}$').hasMatch(local) ? local : null;
  }

  void _sendCode() {
    final phone = _validPhone;
    if (phone == null) {
      _showMessage(loc.invalidMobileNumber);
      return;
    }
    FocusScope.of(context).unfocus();
    // The API takes the local format: 07XXXXXXXX.
    LoginCubit.get(context).sendCode('0$phone');
  }

  void _verifyCode() {
    final code = _code.text.trim();
    if (code.isEmpty) return;
    FocusScope.of(context).unfocus();
    LoginCubit.get(context).verifyCode(phone: _codePhone!, code: code);
  }

  void _changeNumber() {
    _code.clear();
    setState(() => _codePhone = null);
  }

  void _google() {
    _showMessage(loc.comingSoon);
  }

  void _apple() {
    _showMessage(loc.comingSoon);
  }

  void _guest() {
    LoginCubit.get(context).continueAsGuest();
  }

  void _onState(BuildContext context, LoginState state) {
    if (state is OtpSent) {
      setState(() => _codePhone = state.phone);
    } else if (state is LoginSuccess) {
      context.restartToLogin(MainPage());
    } else if (state is LoginError) {
      // The repository already shows a toast when offline.
      if (state.failure is NoInternetFailure) return;
      _showMessage(
        state.failure is SmsUnavailableFailure
            ? loc.phoneSignInUnavailable
            : loc.somethingWentWrong,
      );
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return BlocListener<LoginCubit, LoginState>(
      listener: _onState,
      child: PopScope(
        canPop: _codePhone == null,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop) _changeNumber();
        },
        child: AnnotatedRegion<SystemUiOverlayStyle>(
          value: SystemUiOverlayStyle.light,
          child: Scaffold(
            backgroundColor: AppColors.background,
            body: Stack(
              children: [
                LayoutBuilder(
                  builder: (context, constraints) {
                    final heroHeight = math.max(
                      240.0,
                      constraints.maxHeight - _formHeight - bottomInset,
                    );

                    return SingleChildScrollView(
                      keyboardDismissBehavior:
                          ScrollViewKeyboardDismissBehavior.onDrag,
                      child: Column(
                        children: [
                          _hero(context, heroHeight),
                          Center(
                            child: ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: 480),
                              child: Padding(
                                padding: EdgeInsets.fromLTRB(
                                  22,
                                  24,
                                  22,
                                  16 + bottomInset,
                                ),
                                child: _codePhone == null
                                    ? _form()
                                    : _codeForm(),
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
                BlocBuilder<LoginCubit, LoginState>(
                  builder: (context, state) => state is LoginLoading
                      ? Constants.loadingWidget(context)
                      : const SizedBox.shrink(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _hero(BuildContext context, double height) {
    final isTablet = MediaQuery.sizeOf(context).shortestSide >= 600;

    return Container(
      width: context.screenWidth,
      height: height,
      color: AppColors.primary,
      child: Stack(
        children: [
          Positioned(
            right: 0,
            bottom: 0,
            child: Image.asset(
              'assets/img/login_burger.png',
              width: context.screenWidth * (isTablet ? 0.45 : 0.64),
              // Keeps the burger below the title on short screens.
              height: math.min(height - 140, context.screenHeight * 0.45),
              fit: BoxFit.contain,
              alignment: Alignment.bottomRight,
            ),
          ),
          SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(22, 24, 22, 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (widget.isGuest)
                    IconButton(
                      onPressed: () {
                        context.pop();
                      },
                      icon: Container(
                        padding: EdgeInsets.all(4),
                        color: AppColors.white,
                        child: Icon(
                          Icons.arrow_back_ios_rounded,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  Text(
                    loc.hungryTitle,
                    style: TextStyle(
                      fontFamily: AppStrings.headingFontFamily,
                      color: AppColors.white,
                      fontSize: 56,
                      // Arabic letters need more space between lines.
                      height:
                          Localizations.localeOf(context).languageCode == 'ar'
                          ? 1.3
                          : 0.92,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _form() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(loc.mobileNumber, style: _style(14, FontWeight.w700)),
        const SizedBox(height: 8),
        _phoneField(),
        const SizedBox(height: 18),
        _button(
          label: loc.sendMeCode,
          background: AppColors.primary,
          foreground: AppColors.white,
          onPressed: _sendCode,
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            const Expanded(child: Divider(color: AppColors.lightGrey)),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text(
                loc.or,
                style: _style(14, FontWeight.w400, AppColors.secText),
              ),
            ),
            const Expanded(child: Divider(color: AppColors.lightGrey)),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _button(
                label: 'Google',
                // Add Google's official "G" logo at this path.
                icon: Image.asset(
                  'assets/images/auth/google.png',
                  width: 22,
                  height: 22,
                  errorBuilder: (_, _, _) => const SizedBox.shrink(),
                ),
                background: AppColors.white,
                foreground: AppColors.secondary,
                onPressed: _google,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _button(
                label: 'Apple',
                icon: const Icon(Icons.apple, size: 24),
                background: AppColors.secondary,
                foreground: AppColors.white,
                onPressed: _apple,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        if (!widget.isGuest)
          TextButton(
            onPressed: _guest,
            child: Text(
              loc.continueAsGuest,
              style: _style(15, FontWeight.w700, AppColors.primaryDark),
            ),
          ),
      ],
    );
  }

  Widget _codeForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(loc.verificationCode, style: _style(14, FontWeight.w700)),
        const SizedBox(height: 8),
        TextField(
          controller: _code,
          autofocus: true,
          textDirection: TextDirection.ltr,
          textAlign: TextAlign.center,
          keyboardType: TextInputType.number,
          textInputAction: TextInputAction.done,
          onSubmitted: (_) => _verifyCode(),
          autofillHints: const [AutofillHints.oneTimeCode],
          inputFormatters: [
            FilteringTextInputFormatter.digitsOnly,
            LengthLimitingTextInputFormatter(6),
          ],
          style: _style(20, FontWeight.w700),
          decoration: const InputDecoration(
            filled: true,
            fillColor: AppColors.white,
          ),
        ),
        const SizedBox(height: 18),
        _button(
          label: loc.verifyCode,
          background: AppColors.primary,
          foreground: AppColors.white,
          onPressed: _verifyCode,
        ),
        const SizedBox(height: 10),
        TextButton(
          onPressed: _changeNumber,
          child: Text(
            loc.changeNumber,
            style: _style(15, FontWeight.w700, AppColors.primaryDark),
          ),
        ),
      ],
    );
  }

  Widget _phoneField() {
    const border = OutlineInputBorder(
      borderRadius: BorderRadius.zero,
      borderSide: BorderSide(color: AppColors.lightGrey, width: 1.5),
    );

    // Phone numbers read left to right, even in Arabic.
    return Directionality(
      textDirection: TextDirection.ltr,
      child: TextField(
        controller: _phone,
        keyboardType: TextInputType.phone,
        textInputAction: TextInputAction.done,
        onSubmitted: (_) => _sendCode(),
        autofillHints: const [AutofillHints.telephoneNumberNational],
        inputFormatters: [
          FilteringTextInputFormatter.allow(RegExp(r'[0-9 ]')),
          LengthLimitingTextInputFormatter(12),
        ],
        style: _style(16, FontWeight.w400),
        decoration: InputDecoration(
          filled: true,
          fillColor: AppColors.white,
          contentPadding: const EdgeInsets.symmetric(vertical: 16),
          // prefixIcon stays visible even when the field isn't focused.
          prefixIcon: Padding(
            padding: const EdgeInsets.only(left: 14, right: 14),
            child: Text('+962', style: _style(16, FontWeight.w700)),
          ),
          prefixIconConstraints: const BoxConstraints(),
          hintText: '7X XXX XXXX',
          hintStyle: _style(16, FontWeight.w400, AppColors.hint),
          enabledBorder: border,
          focusedBorder: border.copyWith(
            borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
          ),
        ),
      ),
    );
  }

  Widget _button({
    required String label,
    required Color background,
    required Color foreground,
    required VoidCallback onPressed,
    Widget? icon,
  }) {
    return SizedBox(
      height: 54,
      child: FilledButton(
        onPressed: onPressed,
        style: FilledButton.styleFrom(
          backgroundColor: background,
          foregroundColor: foreground,
          shape: const RoundedRectangleBorder(),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[icon, const SizedBox(width: 10)],
            Text(label, style: _style(16, FontWeight.w700, foreground)),
          ],
        ),
      ),
    );
  }

  TextStyle _style(
    double size,
    FontWeight weight, [
    Color color = AppColors.secondary,
  ]) => TextStyle(
    fontFamily: AppStrings.fontFamily,
    fontSize: size,
    fontWeight: weight,
    color: color,
  );
}
