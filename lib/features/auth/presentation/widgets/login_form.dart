import 'package:flutter/material.dart';

import '../../../../app/theme/app_status_colors.dart';
import '../../../../app/theme/app_tokens.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../controllers/login_form_controller.dart';

class LoginForm extends StatelessWidget {
  const LoginForm({
    super.key,
    required this.controller,
    required this.isLoading,
    required this.onLogin,
    this.onRegister,
    this.emailError,
    this.passwordError,
    this.generalError,
    this.notice,
  });

  final LoginFormController controller;
  final bool isLoading;
  final VoidCallback onLogin;

  /// Opens sign-up on the web; null hides the link.
  final VoidCallback? onRegister;
  final String? emailError;
  final String? passwordError;
  final String? generalError;
  final String? notice;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final l10n = context.l10n;
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Above the fields, where it is read before trying again.
            if (notice != null) ...[
              _NoticeBanner(message: notice!),
              const SizedBox(height: AppSpacing.lg),
            ],
            if (generalError != null) ...[
              _ErrorBanner(message: generalError!),
              const SizedBox(height: AppSpacing.lg),
            ],
            _LoginTextField(
              key: const Key('email-field'),
              controller: controller.emailController,
              focusNode: controller.emailFocusNode,
              label: l10n.authEmailLabel,
              hintText: l10n.authEmailHint,
              icon: Icons.mail_outline,
              errorText: emailError,
              enabled: !isLoading,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
              autofillHints: const [AutofillHints.email],
              onSubmitted: (_) => controller.focusPassword(),
            ),
            const SizedBox(height: AppSpacing.lg),
            _LoginTextField(
              key: const Key('password-field'),
              controller: controller.passwordController,
              focusNode: controller.passwordFocusNode,
              label: l10n.authPasswordLabel,
              hintText: l10n.authPasswordHint,
              icon: Icons.lock_outline,
              errorText: passwordError,
              enabled: !isLoading,
              obscureText: controller.obscurePassword,
              textInputAction: TextInputAction.done,
              autofillHints: const [AutofillHints.password],
              onSubmitted: (_) {
                if (!isLoading) onLogin();
              },
              // The icon shows what tapping does, and says so aloud.
              suffix: IconButton(
                key: const Key('password-visibility-button'),
                onPressed: isLoading
                    ? null
                    : controller.togglePasswordVisibility,
                tooltip: controller.obscurePassword
                    ? l10n.authShowPassword
                    : l10n.authHidePassword,
                icon: Icon(
                  controller.obscurePassword
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.xl),
            FilledButton(
              key: const Key('login-button'),
              onPressed: isLoading ? null : onLogin,
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(48),
                shape: const RoundedRectangleBorder(
                  borderRadius: AppRadius.buttonAll,
                ),
                textStyle: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              child: isLoading
                  ? Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox.square(
                          dimension: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2.2,
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.sm + 2),
                        Flexible(child: Text(l10n.authLoggingIn)),
                      ],
                    )
                  : Text(l10n.authLoginButton),
            ),
            if (onRegister != null) ...[
              const SizedBox(height: AppSpacing.sm),
              Wrap(
                alignment: WrapAlignment.center,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(
                    l10n.authNoAccountPrompt,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                  TextButton(
                    key: const Key('register-button'),
                    style: TextButton.styleFrom(
                      minimumSize: const Size(48, 44),
                    ),
                    onPressed: isLoading ? null : onRegister,
                    child: Text(l10n.authRegisterRestaurant),
                  ),
                ],
              ),
            ],
          ],
        );
      },
    );
  }
}

/// Non-error informational or success notice (e.g. after password change).
class _NoticeBanner extends StatelessWidget {
  const _NoticeBanner({required this.message});
  final String message;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final t = context.tone(AppTone.success);
    return Semantics(
      liveRegion: true,
      container: true,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: t.background,
          border: Border.all(color: t.border),
          borderRadius: AppRadius.smAll,
        ),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.check_circle_outline, size: 20, color: t.foreground),
              const SizedBox(width: AppSpacing.sm + 2),
              Expanded(
                child: Text(
                  message,
                  key: const Key('login-notice'),
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: t.foreground,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// What went wrong on the last try, in the server's own words.
class _ErrorBanner extends StatelessWidget {
  const _ErrorBanner({required this.message});
  final String message;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final t = context.tone(AppTone.danger);
    return Semantics(
      liveRegion: true,
      container: true,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: t.background,
          border: Border.all(color: t.border),
          borderRadius: AppRadius.smAll,
        ),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.error_outline, size: 20, color: t.foreground),
              const SizedBox(width: AppSpacing.sm + 2),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.l10n.authLoginErrorTitle,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: t.foreground,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      message,
                      key: const Key('login-error'),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: t.foreground,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LoginTextField extends StatelessWidget {
  const _LoginTextField({
    super.key,
    required this.controller,
    required this.label,
    required this.hintText,
    required this.icon,
    required this.enabled,
    required this.textInputAction,
    required this.onSubmitted,
    this.errorText,
    this.focusNode,
    this.obscureText = false,
    this.keyboardType,
    this.autofillHints,
    this.suffix,
  });

  final TextEditingController controller;
  final String label, hintText;
  final IconData icon;
  final bool enabled;
  final String? errorText;
  final TextInputAction textInputAction;
  final ValueChanged<String> onSubmitted;
  final FocusNode? focusNode;
  final bool obscureText;
  final TextInputType? keyboardType;
  final Iterable<String>? autofillHints;
  final Widget? suffix;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final border = OutlineInputBorder(
      borderRadius: AppRadius.buttonAll,
      borderSide: BorderSide(color: colors.outline),
    );
    return TextField(
      controller: controller,
      focusNode: focusNode,
      enabled: enabled,
      obscureText: obscureText,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      autofillHints: autofillHints,
      autocorrect: false,
      enableSuggestions: !obscureText && keyboardType == null,
      onSubmitted: onSubmitted,
      style: Theme.of(context).textTheme.bodyLarge,
      decoration: InputDecoration(
        // The label stays above the box, so it is never lost while typing.
        labelText: label,
        floatingLabelBehavior: FloatingLabelBehavior.always,
        hintText: hintText,
        errorText: errorText,
        prefixIcon: Icon(icon),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: 14,
        ),
        suffixIcon: suffix,
        suffixIconConstraints: suffix == null
            ? null
            : const BoxConstraints(minHeight: 48, minWidth: 48),
        border: border,
        enabledBorder: border,
        disabledBorder: border.copyWith(
          borderSide: BorderSide(color: colors.outlineVariant),
        ),
        errorBorder: border.copyWith(
          borderSide: BorderSide(color: colors.error),
        ),
        focusedErrorBorder: border.copyWith(
          borderSide: BorderSide(color: colors.error, width: 1.5),
        ),
        focusedBorder: border.copyWith(
          borderSide: BorderSide(color: colors.primary, width: 1.5),
        ),
      ),
    );
  }
}
