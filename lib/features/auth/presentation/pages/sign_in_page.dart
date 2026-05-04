import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../bloc/auth_bloc.dart';
import '../widgets/or_divider.dart';
import '../widgets/social_buttons.dart';

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});
  static const String routeName = '/sign-in';

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    context.read<AuthBloc>().add(
      AuthEvent.signInRequested(
        email: _emailController.text.trim(),
        password: _passwordController.text,
      ),
    );
  }

  String? _validateEmail(String? value, AppLocalizations l) {
    if (value == null || value.trim().isEmpty) {
      return l.authValidationEmailRequired;
    }
    if (!Validators.isEmail(value)) return l.authValidationEmailInvalid;
    return null;
  }

  String? _validatePassword(String? value, AppLocalizations l) {
    if (value == null || value.isEmpty) {
      return l.authValidationPasswordRequired;
    }
    if (!Validators.isPasswordStrongEnough(value)) {
      return l.authValidationPasswordTooShort;
    }
    return null;
  }

  String _errorMessage(AuthErrorKind kind, AppLocalizations l) =>
      switch (kind) {
        AuthErrorKind.invalidCredentials => l.authErrorInvalidCredentials,
        AuthErrorKind.network => l.authErrorNetwork,
        AuthErrorKind.sessionExpired => l.authSessionExpired,
        AuthErrorKind.unknown => l.authErrorUnknown,
      };

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return BlocConsumer<AuthBloc, AuthState>(
      listenWhen: (prev, curr) =>
          curr is AuthUnauthenticated && curr.errorKind != null,
      listener: (context, state) {
        if (state is AuthUnauthenticated && state.errorKind != null) {
          ScaffoldMessenger.of(context)
            ..clearSnackBars()
            ..showSnackBar(
              SnackBar(content: Text(_errorMessage(state.errorKind!, l))),
            );
        }
      },
      builder: (context, state) {
        final loading = state is AuthAuthenticating;
        return Scaffold(
          body: SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 440),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(24, 48, 24, 32),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          l.appName.toUpperCase(),
                          style: theme.textTheme.labelMedium,
                        ),
                        const SizedBox(height: 24),
                        Text(
                          l.authSignInTitle,
                          style: theme.textTheme.displayMedium,
                        ),
                        const SizedBox(height: 32),
                        AppTextField(
                          label: l.authEmailLabel,
                          controller: _emailController,
                          keyboardType: TextInputType.emailAddress,
                          textInputAction: TextInputAction.next,
                          autofillHints: const [AutofillHints.email],
                          enabled: !loading,
                          validator: (v) => _validateEmail(v, l),
                        ),
                        const SizedBox(height: 18),
                        AppTextField(
                          label: l.authPasswordLabel,
                          controller: _passwordController,
                          obscure: true,
                          textInputAction: TextInputAction.done,
                          autofillHints: const [AutofillHints.password],
                          enabled: !loading,
                          validator: (v) => _validatePassword(v, l),
                          onSubmitted: (_) => _submit(),
                        ),
                        const SizedBox(height: 24),
                        AppButton(
                          label: l.authSignInCta,
                          loading: loading,
                          onPressed: _submit,
                        ),
                        const SizedBox(height: 20),
                        OrDivider(label: l.authOrDivider),
                        const SizedBox(height: 20),
                        SocialButtons(
                          googleLabel: l.authContinueWithGoogle,
                          appleLabel: l.authContinueWithApple,
                          disabled: loading,
                          onGoogle: () => context.read<AuthBloc>().add(
                            const AuthEvent.googleSignInRequested(),
                          ),
                          onApple: () => context.read<AuthBloc>().add(
                            const AuthEvent.appleSignInRequested(),
                          ),
                        ),
                        const SizedBox(height: 28),
                        Center(
                          child: TextButton(
                            onPressed: loading
                                ? null
                                : () => context.go('/sign-up'),
                            child: Text(l.authSwitchToSignUp),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
