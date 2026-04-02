import 'package:ecomm/core/theme/app_colors.dart';
import 'package:ecomm/core/route/app_route_name.dart';
import 'package:ecomm/core/helper/app_dialog_helper.dart';
import 'package:ecomm/core/utils/utils.dart';
import 'package:ecomm/core/widgets/app_button.dart';
import 'package:ecomm/core/widgets/app_text_field.dart';
import 'package:ecomm/features/auth/domain/usecases/register_usecase.dart';
import 'package:ecomm/features/auth/presentation/provider/auth_notifier.dart';
import 'package:ecomm/features/auth/presentation/provider/state/auth_state.dart';
import 'package:ecomm/features/auth/presentation/widget/auth_form_card.dart';
import 'package:ecomm/features/auth/presentation/widget/auth_redirect_text.dart';
import 'package:ecomm/features/auth/presentation/widget/login_brand_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key});

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _fullNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    _listenToStateChange();
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        top: false,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isTablet = constraints.maxWidth >= 700;

            return Center(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(
                  horizontal: isTablet ? 32.w : 24.w,
                  vertical: 16.h,
                ),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 520),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const LoginBrandHeader(
                          title: 'Create Account',
                          subtitle: 'Start shopping with your new account',
                        ),
                        SizedBox(height: 32.h),
                        _registerForm(),
                        SizedBox(height: 22.h),
                        AuthRedirectText(
                          question: "Already have an account?",
                          actionLabel: 'Login',
                          onTap: () => context.pop(),
                        ),
                      ],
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

  void _submit() {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) {
      return;
    }
    ref
        .read(authNotifierProvider.notifier)
        .register(
          RegisterParams(
            fullName: _fullNameController.text.trim(),
            email: _emailController.text.trim(),
            password: _passwordController.text.trim(),
            confirmPassword: _confirmPasswordController.text.trim(),
          ),
        );
  }

  void _listenToStateChange() {
    ref.listen<AuthState>(authNotifierProvider, (previous, next) {
      next.registerState.whenOrNull(
        success: () {
          AppDialogHelper.showSuccess(context, 'Account created successfully.');
          ref.read(authNotifierProvider.notifier).resetRegisterState();
          context.goNamed(AppRouteName.home);
        },
        error: (failure) {
          AppDialogHelper.showError(context, failure.message);
          ref.read(authNotifierProvider.notifier).resetRegisterState();
        },
      );
    });
  }

  Widget _registerForm() {
    final authState = ref.watch(authNotifierProvider);
    final isLoading = authState.registerState.maybeWhen(
      loading: () => true,
      orElse: () => false,
    );
    return AuthFormCard(
      children: [
        /// ─── Fullname ─────────────────────────────────────────────
        AppTextField(
          controller: _fullNameController,
          hintText: 'Full name',
          textInputAction: TextInputAction.next,
          autofillHints: const [AutofillHints.name],
          prefixIcon: Icon(Icons.person_outline_rounded, size: 22.sp),

          validator: (p0) => Utils.validate(p0, field: "name"),
        ),
        SizedBox(height: 18.h),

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
          textInputAction: TextInputAction.next,
          autofillHints: const [AutofillHints.newPassword],
          prefixIcon: Icon(Icons.lock_outline_rounded, size: 22.sp),
          suffixIcon: IconButton(
            onPressed: () {
              setState(() {
                _obscurePassword = !_obscurePassword;
              });
            },
            icon: Icon(
              _obscurePassword
                  ? Icons.visibility_outlined
                  : Icons.visibility_off_outlined,
              size: 22.sp,
            ),
          ),
          validator: (p0) => Utils.validate(p0, field: "password"),
        ),
        SizedBox(height: 18.h),

        /// ─── Confirm password ─────────────────────────────────────────────
        AppTextField(
          controller: _confirmPasswordController,
          hintText: 'Confirm password',
          obscureText: _obscureConfirmPassword,
          textInputAction: TextInputAction.done,
          autofillHints: const [AutofillHints.newPassword],
          prefixIcon: Icon(Icons.lock_person_outlined, size: 22.sp),
          suffixIcon: IconButton(
            onPressed: () {
              setState(() {
                _obscureConfirmPassword = !_obscureConfirmPassword;
              });
            },
            icon: Icon(
              _obscureConfirmPassword
                  ? Icons.visibility_outlined
                  : Icons.visibility_off_outlined,
              size: 22.sp,
            ),
          ),
          validator: (value) => Utils.validate(
            value,
            field: "confirmPassword",
            confirmPw: _passwordController.text,
          ),
          onFieldSubmitted: (_) => _submit.call(),
        ),
        SizedBox(height: 28.h),

        /// ─── Create Btn ─────────────────────────────────────────────
        AppButton(
          label: 'Create Account',
          isLoading: isLoading,
          onPressed: isLoading ? null : _submit,
          gradient: AppColors.primaryGradient,
          height: 58.h,
          borderRadius: 20.r,
        ),
      ],
    );
  }
}
