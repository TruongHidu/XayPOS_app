import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/services.dart';

import '../../../../app/providers.dart';
import '../../../../app/theme/app_tokens.dart';
import '../../../../core/config/environment.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/platform/external_link_opener.dart';
import '../controllers/auth_state.dart';
import '../controllers/login_form_controller.dart';
import '../widgets/account_deletion_restore_dialog.dart';
import '../widgets/brand_logo.dart';
import '../widgets/legal_links.dart';
import '../widgets/login_form.dart';
import '../widgets/support_footer.dart';

/// Phone: the brand once on top, the form, support at the bottom. A wide
/// landscape screen puts the brand in a panel on the left and keeps the
/// form at a readable width on the right.
class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  late final LoginFormController _formController;

  @override
  void initState() {
    super.initState();
    _formController = LoginFormController();
  }

  @override
  void dispose() {
    _formController.dispose();
    super.dispose();
  }

  Future<void> _register() async {
    final l10n = context.l10n;
    final uri = Uri.tryParse(Environment.registerUrl);
    if (uri == null || !uri.hasScheme) {
      _showMessage(l10n.authRegisterUnavailable);
      return;
    }
    var opened = false;
    try {
      opened = await ref.read(externalLinkOpenerProvider)(uri);
    } on Object {
      opened = false;
    }
    if (!opened && mounted) {
      _showMessage(l10n.authRegisterOpenFailed(uri.host));
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _login() async {
    FocusScope.of(context).unfocus();
    final credentials = _formController.credentials;
    final controller = ref.read(authControllerProvider);
    await controller.login(credentials);
    if (!mounted) return;
    if (controller.state.status == AuthStatus.authenticated) {
      _formController.clearPassword();
      TextInput.finishAutofillContext();
      return;
    }
    final pending = controller.state.accountDeletionPending;
    if (pending != null) {
      final restored = await showDialog<bool>(
        context: context,
        barrierDismissible: false,
        builder: (_) => AccountDeletionRestoreDialog(
          details: pending,
          onRestore: () => controller.cancelAccountDeletionAndLogin(credentials),
        ),
      );
      if (!mounted) return;
      if (restored == true) {
        _formController.clearPassword();
        TextInput.finishAutofillContext();
        _showMessage(context.l10n.authRestoreSuccess);
      } else {
        controller.clearAccountDeletionPending();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authControllerProvider).state;
    final loginError =
        authState.failureStage == AuthFailureStage.login &&
            authState.accountDeletionPending == null
        ? authState.message
        : null;
    final isLoading = authState.status == AuthStatus.authenticating;
    final form = AutofillGroup(
      child: LoginForm(
        controller: _formController,
        isLoading: isLoading,
        emailError: authState.fieldErrors['email'],
        passwordError: authState.fieldErrors['password'],
        generalError: loginError,
        notice: authState.notice,
        onLogin: _login,
        onRegister: _register,
      ),
    );

    final greeting = context.l10n.authLoginGreeting;
    // Read above the Scaffold, which hides the keyboard from its body.
    final keyboard = MediaQuery.viewInsetsOf(context).bottom > 0;
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final wide =
                constraints.maxWidth >= 840 &&
                constraints.maxWidth > constraints.maxHeight;
            return wide
                ? _WideLayout(form: form, greeting: greeting)
                : _PhoneLayout(
                    form: form,
                    greeting: greeting,
                    minHeight: constraints.maxHeight,
                    keyboard: keyboard,
                    stackSupport: SupportLinks.shouldStack(
                      context,
                      constraints.maxWidth - 2 * AppSpacing.xxl,
                    ),
                  );
          },
        ),
      ),
    );
  }
}

class _PhoneLayout extends StatelessWidget {
  const _PhoneLayout({
    required this.form,
    required this.greeting,
    required this.minHeight,
    required this.keyboard,
    required this.stackSupport,
  });
  final Widget form;
  final String greeting;
  final double minHeight;
  final bool keyboard, stackSupport;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // With the keyboard up, the brand shrinks to one line so the fields and
    // the button stay in view.
    return SingleChildScrollView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xxl),
      child: ConstrainedBox(
        constraints: BoxConstraints(minHeight: minHeight),
        child: IntrinsicHeight(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (keyboard) ...[
                const SizedBox(height: AppSpacing.lg),
                const Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: XayPosWordmark(height: 36),
                ),
                const SizedBox(height: AppSpacing.lg),
              ] else ...[
                const Spacer(),
                const SizedBox(height: AppSpacing.xxl),
                const Center(child: AppLogo(size: 64)),
                const SizedBox(height: AppSpacing.sm + 2),
                Text(
                  'Xây POS',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  greeting,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: AppSpacing.xxl),
              ],
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 480),
                child: form,
              ),
              const Spacer(),
              if (!keyboard) ...[
                const SizedBox(height: AppSpacing.xxl),
                SupportLinks(stackActions: stackSupport),
                const SizedBox(height: AppSpacing.xs),
                const LegalLinks(),
                const SizedBox(height: AppSpacing.lg),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _WideLayout extends StatelessWidget {
  const _WideLayout({required this.form, required this.greeting});
  final Widget form;
  final String greeting;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          flex: 5,
          child: ColoredBox(
            color: colors.primaryContainer,
            child: const Padding(
              padding: EdgeInsets.all(AppSpacing.xxxl),
              child: Column(
                children: [
                  Spacer(),
                  AppLogo(size: 96),
                  SizedBox(height: AppSpacing.lg),
                  _BrandName(),
                  Spacer(),
                  SupportLinks(stackActions: true),
                  SizedBox(height: AppSpacing.xs),
                  LegalLinks(),
                ],
              ),
            ),
          ),
        ),
        Expanded(
          flex: 6,
          child: Center(
            child: SingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              padding: const EdgeInsets.all(AppSpacing.xxxl),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 420),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      greeting,
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xxl),
                    form,
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _BrandName extends StatelessWidget {
  const _BrandName();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Text(
      'Xây POS',
      textAlign: TextAlign.center,
      style: theme.textTheme.headlineMedium?.copyWith(
        fontWeight: FontWeight.w700,
        color: theme.colorScheme.onPrimaryContainer,
      ),
    );
  }
}
