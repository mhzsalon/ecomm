import 'package:ecomm/core/theme/app_colors.dart';
import 'package:ecomm/core/helper/app_dialog_helper.dart';
import 'package:ecomm/core/utils/utils.dart';
import 'package:ecomm/core/widgets/app_button.dart';
import 'package:ecomm/core/widgets/app_text_field.dart';
import 'package:ecomm/features/auth/presentation/widget/auth_form_card.dart';
import 'package:ecomm/features/profile/domain/entities/user_entity.dart';
import 'package:ecomm/features/profile/presentation/provider/profile_notifier.dart';
import 'package:ecomm/features/profile/presentation/provider/state/profile_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EditProfileScreen extends ConsumerStatefulWidget {
  const EditProfileScreen({super.key, required this.user});

  final UserEntity user;

  @override
  ConsumerState<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends ConsumerState<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _fullNameController;
  late final TextEditingController _emailController;

  @override
  void initState() {
    super.initState();
    _fullNameController = TextEditingController(text: widget.user.fullName);
    _emailController = TextEditingController(text: widget.user.email);
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(profileNotifierProvider);
    final isLoading = state.updateProfileState.maybeWhen(
      loading: () => true,
      orElse: () => false,
    );
    _listenToStateChange();
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Profile')),
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 24.h),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AuthFormCard(
                  children: [
                    Text(
                      'Update your account information',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontSize: 22.sp,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      'Make sure your name and email stay current so your profile stays in sync.',
                      style: Theme.of(
                        context,
                      ).textTheme.bodyMedium?.copyWith(height: 1.5),
                    ),
                    SizedBox(height: 24.h),
                    AppTextField(
                      controller: _fullNameController,
                      hintText: 'Full name',
                      textInputAction: TextInputAction.next,
                      prefixIcon: Icon(
                        Icons.person_outline_rounded,
                        size: 22.sp,
                      ),
                      validator: (p0) => Utils.validate(p0, field: "name"),
                    ),
                    SizedBox(height: 18.h),
                    AppTextField(
                      controller: _emailController,
                      hintText: 'Email address',
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.done,
                      prefixIcon: Icon(Icons.mail_outline_rounded, size: 22.sp),
                      validator: (p0) => Utils.validate(p0, field: "email"),
                      onFieldSubmitted: (_) => _submit(),
                    ),
                  ],
                ),
                SizedBox(height: 24.h),
                AppButton(
                  label: 'Save Changes',
                  isLoading: isLoading,
                  onPressed: isLoading ? null : _submit,
                  gradient: AppColors.primaryGradient,
                  height: 58.h,
                  borderRadius: 18.r,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _submit() {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;

    ref
        .read(profileNotifierProvider.notifier)
        .updateProfile(
          fullName: _fullNameController.text.trim(),
          email: _emailController.text.trim(),
        );
  }

  void _listenToStateChange() {
    ref.listen(
      profileNotifierProvider.select((value) => value.updateProfileState),
      (previous, next) {
        next.maybeWhen(
          orElse: () {},
          success: () {
            AppDialogHelper.showSuccess(
              context,
              'Profile updated successfully',
            );
            ref.read(profileNotifierProvider.notifier).resetUpdateState();
          },
          error: (failure) {
            AppDialogHelper.showError(context, failure.message);
            ref.read(profileNotifierProvider.notifier).resetUpdateState();
          },
        );
      },
    );
  }
}
