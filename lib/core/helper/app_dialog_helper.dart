import 'package:ecomm/core/widgets/app_status_dialog.dart';
import 'package:flutter/material.dart';

class AppDialogHelper {
  AppDialogHelper._();
  static bool _isShowing = false;

  static Future<void> showLoading(BuildContext context) async {
    await _dismiss(context);
    _isShowing = true;
    showDialog(
      context: context,
      useRootNavigator: true,
      barrierDismissible: false,
      builder: (_) => const AppStatusDialog(
        type: AppDialogType.loading,
        message: 'Please wait...',
      ),
    ).whenComplete(() {
      _isShowing = false;
    });
  }

  static Future<void> showSuccess(BuildContext context, String message) async {
    await _dismiss(context);
    _isShowing = true;
    showDialog(
      context: context,
      useRootNavigator: true,
      barrierDismissible: false,
      builder: (_) =>
          AppStatusDialog(type: AppDialogType.success, message: message),
    ).whenComplete(() {
      _isShowing = false;
    });
    await Future.delayed(const Duration(milliseconds: 800));
    if (!context.mounted) return;
    await _dismiss(context);
  }

  static Future<void> showError(BuildContext context, String message) async {
    await _dismiss(context);
    _isShowing = true;
    showDialog(
      context: context,
      useRootNavigator: true,
      builder: (_) =>
          AppStatusDialog(type: AppDialogType.error, message: message),
    ).whenComplete(() {
      _isShowing = false;
    });
    await Future.delayed(const Duration(milliseconds: 800));
    if (!context.mounted) return;
    await _dismiss(context);
  }

  static Future<void> _dismiss(BuildContext context) async {
    final navigator = Navigator.of(context, rootNavigator: true);

    if (_isShowing && navigator.canPop()) {
      navigator.pop();
      await Future<void>.delayed(Duration.zero);
      _isShowing = false;
    }
  }
}
