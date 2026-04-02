import 'package:ecomm/core/theme/app_colors.dart';
import 'package:ecomm/core/helper/app_dialog_helper.dart';
import 'package:ecomm/core/utils/utils.dart';
import 'package:ecomm/core/widgets/app_button.dart';
import 'package:ecomm/core/widgets/app_text_field.dart';
import 'package:ecomm/features/auth/domain/usecases/login_usecase.dart';
import 'package:ecomm/features/auth/presentation/provider/auth_notifier.dart';
import 'package:ecomm/features/auth/presentation/provider/state/auth_state.dart';
import 'package:ecomm/core/route/app_route_name.dart';
import 'package:ecomm/features/auth/presentation/widget/auth_form_card.dart';
import 'package:ecomm/features/auth/presentation/widget/auth_redirect_text.dart';
import 'package:ecomm/features/auth/presentation/widget/login_brand_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    _listenToStateChange();
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isTablet = constraints.maxWidth >= 700;

            return Center(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(
                  horizontal: isTablet ? 32.w : 24.w,
                  vertical: 24.h,
                ),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 520),
                  child: AutofillGroup(
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          SizedBox(height: isTablet ? 40.h : 24.h),
                          const LoginBrandHeader(),
                          SizedBox(height: 42.h),
                          _loginForm(),
                          SizedBox(height: 18.h),
                          AuthRedirectText(
                            question: "Don't have an account?",
                            actionLabel: 'Register',
                            onTap: () =>
                                context.pushNamed(AppRouteName.register),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  void _listenToStateChange() {
    ref.listen<AuthState>(authNotifierProvider, (previous, next) {
      next.loginState.whenOrNull(
        success: () {
          AppDialogHelper.showSuccess(context, 'Login successful.');
          ref.read(authNotifierProvider.notifier).resetLoginState();
          context.goNamed(AppRouteName.home);
        },
        error: (failure) {
          AppDialogHelper.showError(context, failure.message);
          ref.read(authNotifierProvider.notifier).resetLoginState();
        },
      );
    });
  }

  Widget _loginForm() {
    final authState = ref.watch(authNotifierProvider);
    final isLoading = authState.loginState.maybeWhen(
      loading: () => true,
      orElse: () => false,
    );
    return AuthFormCard(
      children: [
        /// ─── Email ─────────────────────────────────────────────
        AppTextField(
          controller: _emailController,
          hintText: 'Email address',
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.next,
          autofillHints: const [AutofillHints.email],
          prefixIcon: Icon(Icons.mail_outline_rounded, size: 22.sp),
          validator: (p0) => Utils.validate(p0, field: "email"),
        ),
        SizedBox(height: 18.h),

        /// ─── Password ─────────────────────────────────────────────
        AppTextField(
          controller: _passwordController,
          hintText: 'Password',
          obscureText: _obscurePassword,
          textInputAction: TextInputAction.done,
          autofillHints: const [AutofillHints.password],
          prefixIcon: Icon(Icons.lock_outline_rounded, size: 22.sp),
          suffixIcon: IconButton(
            onPressed: () => setState(() {
              _obscurePassword = !_obscurePassword;
            }),
            icon: Icon(
              _obscurePassword
                  ? Icons.visibility_outlined
                  : Icons.visibility_off_outlined,
              size: 22.sp,
            ),
          ),
          validator: (p0) => Utils.validate(p0, field: "password"),
          onFieldSubmitted: (_) => _onSubmit.call(),
        ),
        SizedBox(height: 28.h),
        AppButton(
          label: 'Sign In',
          isLoading: isLoading,
          onPressed: _onSubmit,
          gradient: AppColors.primaryGradient,
          height: 58.h,
          borderRadius: 20.r,
        ),
      ],
    );
  }

  void _onSubmit() {
    FocusScope.of(context).unfocus();

    if (!_formKey.currentState!.validate()) {
      return;
    }

    ref
        .read(authNotifierProvider.notifier)
        .login(
          LoginParams(
            email: _emailController.text.trim(),
            password: _passwordController.text.trim(),
          ),
        );
  }
}
